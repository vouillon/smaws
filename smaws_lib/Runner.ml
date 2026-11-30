(** Runs {!Operation.t} values. Written once over an I/O signature, so each concurrency library
    (Eio, Lwt, Async, blocking code) only provides an [IO] instance and a [Transport]. This is where
    credentials, the clock and, later, retries and pagination belong. *)

module type IO = sig
  type 'a t

  val return : 'a -> 'a t
  val bind : 'a t -> ('a -> 'b t) -> 'b t
end

module type Transport = sig
  type 'a io
  type t

  val send : t -> Operation.request -> (Operation.response, Http.http_failure) result io

  val sleep : t -> float -> unit io
  (** Wait, without blocking other requests of the same backend (used between retries) *)
end

module Make (IO : IO) (T : Transport with type 'a io := 'a IO.t) = struct
  let ( let* ) = IO.bind

  type provider = unit -> (Auth.t, string) result IO.t
  (** A credential source. Errors are messages, as the chain only reports why every source failed.
  *)

  let failure message =
    (`HttpError (Http.HttpException (Auth.AuthError message)), Response.make_metadata None)

  (** Send [operation] with [input], retrying per [retry] (see {!Retry}): serialised once (so
      idempotency tokens are stable), then credentials, endpoint and signature per attempt. Without
      [retry], a fresh state from [config]'s settings is used, so the retry quota and the adaptive
      rate limiter only span this call; contexts keep one state per client. *)
  let call ?retry (transport : T.t) ~(config : Config.t) ~(credentials : provider)
      ~(now : unit -> float) (operation : ('input, 'output, 'error) Operation.t) (input : 'input) =
    let retry =
      match retry with
      | Some retry -> retry
      | None -> Retry.create ~mode:config.retry_mode ~max_attempts:config.max_attempts ()
    in
    let unsigned = operation.serialize input in
    let wait seconds = if seconds > 0. then T.sleep transport seconds else IO.return () in
    let rec attempt number ~retry_cost =
      let* () =
        wait
          (Option.fold retry.limiter ~none:0. ~some:(fun l ->
               Retry.Rate_limiter.acquire l ~now:(now ())))
      in
      let* credentials =
        if operation.signed then
          IO.bind (credentials ()) (fun c -> IO.return (Result.map Option.some c))
        else IO.return (Ok None)
      in
      match credentials with
      | Error message -> IO.return (Error (failure message))
      | Ok credentials -> (
          match Operation.prepare ~config ~credentials ~now:(now ()) operation input unsigned with
          | Error message ->
              IO.return
                (Error
                   ( `HttpError (Http.HttpException (Endpoints.Endpoint_error message)),
                     Response.make_metadata None ))
          | Ok request -> (
              let* response = T.send transport request in
              let outcome, kind =
                match response with
                | Error ((Http.InvalidUri _ | Http.NoSupportedProtocol) as failure) ->
                    (Error (`HttpError failure, Response.make_metadata None), Retry.Not_retryable)
                | Error failure ->
                    ( Error (`HttpError failure, Response.make_metadata None),
                      Retry.classify_transport ~timeout:(failure = Http.Timeout) )
                | Ok response -> (
                    let parsed = operation.parse response in
                    match parsed with
                    | Ok _ -> (parsed, Retry.Not_retryable)
                    | Error (_, metadata) ->
                        ( parsed,
                          Retry.classify ~modelled:operation.retryable_errors
                            ~status:(Some response.status) ~error_code:metadata.error_code () ))
              in
              Option.iter
                (fun limiter ->
                  Retry.Rate_limiter.update limiter ~now:(now ())
                    ~throttled:(kind = Retry.Throttling))
                retry.limiter;
              match (outcome, kind) with
              | Ok _, _ ->
                  Retry.Quota.release retry.quota ~cost:retry_cost;
                  IO.return outcome
              | Error _, Retry.Not_retryable -> IO.return outcome
              | Error _, kind when number < retry.max_attempts -> (
                  match Retry.Quota.acquire retry.quota kind with
                  | Some cost ->
                      let* () = wait (Retry.backoff retry ~retry:number) in
                      attempt (number + 1) ~retry_cost:(Some cost)
                  | None -> IO.return outcome)
              | Error _, _ -> IO.return outcome))
    in
    attempt 1 ~retry_cost:None

  (** The pages of [paginator] from [input], one {!call} per page, as a dispenser: each application
      fetches the next page, and [None] means there are no more. A failed page is returned and ends
      the pagination. The pages share one retry state (as calls on a context do). *)
  let pages ?retry transport ~config ~credentials ~now (paginator : _ Paginator.t) input =
    let retry =
      match retry with
      | Some retry -> retry
      | None -> Retry.create ~mode:config.Config.retry_mode ~max_attempts:config.max_attempts ()
    in
    let next = ref (Some input) in
    fun () ->
      match !next with
      | None -> IO.return None
      | Some input ->
          next := None;
          let* result = call ~retry transport ~config ~credentials ~now paginator.operation input in
          (match result with
          | Ok response -> next := paginator.next input response.Response.response
          | Error _ -> ());
          IO.return (Some result)

  (** Poll [waiter]'s operation with [input] until an acceptor says the wait succeeded or failed,
      for at most [max_wait] seconds (see {!Waiter}). [Ok] carries the last result, which can be an
      error when that is what the waiter expects (e.g. a resource that no longer exists). [random]
      (uniform in \[0, 1\]) jitters the delays. *)
  let wait ?retry ?(random = Retry.default_random) transport ~config ~credentials ~now ~max_wait
      (waiter : _ Waiter.t) input =
    let retry =
      match retry with
      | Some retry -> retry
      | None -> Retry.create ~mode:config.Config.retry_mode ~max_attempts:config.max_attempts ()
    in
    let start = now () in
    let rec poll attempt ~last =
      let* result = call ~retry transport ~config ~credentials ~now waiter.operation input in
      match (Waiter.state waiter result, result) with
      | Some Success, _ -> IO.return (Ok result)
      | Some Failure, _ -> IO.return (Error (Waiter.Failure_state result))
      | None, Error (error, metadata) ->
          IO.return (Error (Waiter.Operation_failed (error, metadata)))
      | (Some Retry | None), _ ->
          let remaining = max_wait -. (now () -. start) in
          if last || remaining <= 0. then IO.return (Error (Waiter.Max_wait_exceeded result))
          else (
            let delay = Waiter.delay waiter ~random ~attempt ~remaining in
            let* () = T.sleep transport delay in
            poll (attempt + 1) ~last:(delay >= remaining))
    in
    poll 1 ~last:false

  let of_result (resolve : unit -> (Auth.t, string) result) : provider =
   fun () -> IO.return (resolve ())

  (** The first source that yields credentials; otherwise every source's error. *)
  let chain (providers : (string * provider) list) : provider =
   fun () ->
    let rec loop errors = function
      | [] -> IO.return (Error (String.concat "; " (List.rev errors)))
      | (name, provider) :: rest -> (
          let* result = provider () in
          match result with
          | Ok credentials -> IO.return (Ok credentials)
          | Error message -> loop ((name ^ ": " ^ message) :: errors) rest)
    in
    loop [] providers

  (** Cache [provider]'s credentials and refresh them [refresh_before] seconds before they expire.
      If a refresh fails, the current credentials are kept until they actually expire, waiting
      [retry_cooldown] seconds before trying again so a degraded source isn't hammered on every
      call. With promise-based [IO], concurrent callers share an in-flight refresh; direct-style
      backends deduplicate refreshes themselves (see [Smaws_eio.context]). *)
  let cached ?(refresh_before = 300.) ?(retry_cooldown = 15.) ~(now : unit -> float)
      (provider : provider) : provider =
    let current = ref None and pending = ref None and retry_after = ref None in
    let expires_within margin (credentials : Auth.t) =
      Option.fold credentials.expiration ~none:false ~some:(fun t -> now () >= t -. margin)
    in
    let in_cooldown () = Option.fold !retry_after ~none:false ~some:(fun t -> now () < t) in
    fun () ->
      match (!current, !pending) with
      | Some credentials, _
        when (not (expires_within refresh_before credentials))
             || ((not (expires_within 0. credentials)) && in_cooldown ()) ->
          IO.return (Ok credentials)
      | _, Some refresh -> refresh
      | stale, None -> (
          (* With a promise-based IO the refresh is still running when created: concurrent callers
             then share it. With an eager IO it has already finished, and must not be kept. *)
          let finished = ref false in
          try
            let refresh =
              let* result = provider () in
              finished := true;
              pending := None;
              match (result, stale) with
              | Ok credentials, _ ->
                  retry_after := None;
                  current := Some credentials;
                  IO.return (Ok credentials)
              | Error _, Some credentials when not (expires_within 0. credentials) ->
                  retry_after := Some (now () +. retry_cooldown);
                  IO.return (Ok credentials)
              | (Error _ as error), _ -> IO.return error
            in
            if not !finished then pending := Some refresh;
            refresh
          with exn ->
            pending := None;
            raise exn)

  let get transport ?(headers = []) ?(method_ = `GET) ?(body = `None) uri :
      (string, string) result IO.t =
    let request : Operation.request = { method_; uri; headers; body } in
    let* response = T.send transport request in
    IO.return
      (match response with
      | Ok { status; body; _ } when status >= 200 && status < 300 -> Ok body
      | Ok { status; _ } -> Error (Printf.sprintf "%s returned HTTP %d" (Uri.to_string uri) status)
      | Error failure -> Error (Fmt.str "%s: %a" (Uri.to_string uri) Http.pp_http_failure failure))

  let read_file path =
    match In_channel.with_open_text path In_channel.input_all with
    | contents -> Ok (String.trim contents)
    | exception Sys_error message -> Error message

  (** The container credentials endpoint: ECS and Fargate task roles, EKS Pod Identity, Lambda
      SnapStart ([AWS_CONTAINER_CREDENTIALS_RELATIVE_URI], or [..._FULL_URI] with
      [AWS_CONTAINER_AUTHORIZATION_TOKEN] or [AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE]). *)
  let container ?(getenv = Sys.getenv_opt) transport : provider =
   fun () ->
    let var = Credentials.getenv_nonempty getenv in
    let endpoint =
      match
        (var "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI", var "AWS_CONTAINER_CREDENTIALS_FULL_URI")
      with
      | Some relative, _ ->
          if not (String.starts_with ~prefix:"/" relative) then
            Error (relative ^ " is not a valid container credentials relative URI")
          else (
            match Uri.of_string ("http://169.254.170.2" ^ relative) with
            | exception Failure _ ->
                Error (relative ^ " is not a valid container credentials relative URI")
            | uri ->
                if Uri.host uri = Some "169.254.170.2" then Ok (Some uri)
                else Error (relative ^ " is not a valid container credentials relative URI"))
      | None, Some full -> (
          match Uri.of_string full with
          | exception Failure _ -> Error (full ^ " is not a valid container credentials URI")
          | uri ->
              if Credentials.allowed_container_host uri then Ok (Some uri)
              else Error (full ^ " is not an allowed container credentials host"))
      | None, None -> Ok None
    in
    let token =
      match
        (var "AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE", var "AWS_CONTAINER_AUTHORIZATION_TOKEN")
      with
      | Some path, _ -> Result.map Option.some (read_file path)
      | None, token -> Ok token
    in
    match (endpoint, token) with
    | Ok None, _ -> IO.return (Error "not running with a container credentials endpoint")
    | Error message, _ | _, Error message -> IO.return (Error message)
    | Ok (Some uri), Ok token ->
        let headers = Option.fold token ~none:[] ~some:(fun t -> [ ("Authorization", t) ]) in
        let* body = get transport ~headers uri in
        IO.return (Result.bind body Credentials.of_json)

  (** EC2 instance metadata, IMDSv2 only: a session token, then the instance role's credentials.
      [AWS_EC2_METADATA_DISABLED=true] turns it off and [AWS_EC2_METADATA_SERVICE_ENDPOINT]
      overrides the endpoint. *)
  let instance_metadata ?(getenv = Sys.getenv_opt) transport : provider =
   fun () ->
    let var = Credentials.getenv_nonempty getenv in
    if Option.map String.lowercase_ascii (var "AWS_EC2_METADATA_DISABLED") = Some "true" then
      IO.return (Error "disabled by AWS_EC2_METADATA_DISABLED")
    else (
      let base =
        Option.value (var "AWS_EC2_METADATA_SERVICE_ENDPOINT") ~default:"http://169.254.169.254"
      in
      let base =
        if String.ends_with ~suffix:"/" base then String.sub base 0 (String.length base - 1)
        else base
      in
      let uri path =
        match Uri.of_string (base ^ path) with
        | uri -> Ok uri
        | exception Failure _ -> Error (base ^ " is not a valid EC2 metadata endpoint URI")
      in
      let* token =
        match uri "/latest/api/token" with
        | Error _ as err -> IO.return err
        | Ok token_uri ->
            get transport ~method_:`PUT
              ~headers:[ ("x-aws-ec2-metadata-token-ttl-seconds", "21600") ]
              token_uri
      in
      match token with
      | Error message -> IO.return (Error message)
      | Ok token -> (
          let headers = [ ("x-aws-ec2-metadata-token", String.trim token) ] in
          let roles = "/latest/meta-data/iam/security-credentials/" in
          let* role =
            match uri roles with
            | Error _ as err -> IO.return err
            | Ok roles_uri -> get transport ~headers roles_uri
          in
          match
            Result.map (fun body -> String.trim (List.hd (String.split_on_char '\n' body))) role
          with
          | Error message -> IO.return (Error message)
          | Ok "" -> IO.return (Error "the instance has no IAM role")
          | Ok role -> (
              match uri (roles ^ role) with
              | Error _ as err -> IO.return err
              | Ok creds_uri ->
                  let* body = get transport ~headers creds_uri in
                  IO.return (Result.bind body Credentials.of_json))))

  let no_credentials : provider = fun () -> IO.return (Error "unsigned operation")
  let default_session_name now = Printf.sprintf "smaws-%.0f" (now () *. 1000.)

  let with_account_of arn (credentials : Auth.t) =
    match credentials.account_id with
    | Some _ -> credentials
    | None -> { credentials with Auth_common.account_id = Credentials.account_of_arn arn }

  let sts_credentials arn = function
    | Ok ({ response = Ok credentials; _ } : _ Response.t) -> Ok (with_account_of arn credentials)
    | Ok { response = Error message; _ } -> Error message
    | Error (error, _) -> Error ("STS: " ^ Sts.error_to_string error)

  (** STS [AssumeRoleWithWebIdentity] (EKS IRSA and other OIDC providers): [role_arn] and
      [token_file] default to [AWS_ROLE_ARN] and [AWS_WEB_IDENTITY_TOKEN_FILE], the session name to
      [AWS_ROLE_SESSION_NAME]. The token file is read on every refresh, as it is rotated. *)
  let web_identity ?(getenv = Sys.getenv_opt) ?role_arn ?token_file ?session_name
      ~(config : Config.t) ~now transport : provider =
   fun () ->
    let var = Credentials.getenv_nonempty getenv in
    let either given name = match given with Some _ -> given | None -> var name in
    match (either role_arn "AWS_ROLE_ARN", either token_file "AWS_WEB_IDENTITY_TOKEN_FILE") with
    | Some role_arn, Some token_file -> (
        match read_file token_file with
        | Error message -> IO.return (Error message)
        | Ok web_identity_token ->
            let role_session_name =
              match either session_name "AWS_ROLE_SESSION_NAME" with
              | Some name -> name
              | None -> default_session_name now
            in
            let* result =
              call transport ~config ~credentials:no_credentials ~now
                Sts.assume_role_with_web_identity
                { role_arn; role_session_name; web_identity_token; duration_seconds = None }
            in
            IO.return (sts_credentials role_arn result))
    | _ -> IO.return (Error "AWS_ROLE_ARN / AWS_WEB_IDENTITY_TOKEN_FILE not set")

  (** STS [AssumeRole], signed with the [source] credentials. *)
  let assume_role ~(config : Config.t) ~now ~(source : provider) ~(role : Sts.assume_role) transport
      : provider =
   fun () ->
    let* result = call transport ~config ~credentials:source ~now Sts.assume_role role in
    IO.return (sts_credentials role.role_arn result)

  let json_string fields name =
    match List.assoc_opt name fields with Some (`String s) -> Some s | _ -> None

  let rfc3339 seconds =
    Option.fold (Ptime.of_float_s seconds) ~none:"" ~some:(fun t ->
        Ptime.to_rfc3339 ~tz_offset_s:0 t)

  (* The partition's DNS suffix for an SSO region (amazonaws.com, amazonaws.com.cn, ...). *)
  let sso_host prefix region =
    Option.map
      (fun (p : Endpoints.Partition.t) ->
        Printf.sprintf "https://%s.%s.%s" prefix region p.dns_suffix)
      (Endpoints.Partition.of_region region)

  (* Refresh an expired token of an [sso_session] through SSO-OIDC, and update the cache file. *)
  let refresh_sso_token transport ~now ~region ~cache_file fields =
    match
      ( json_string fields "refreshToken",
        json_string fields "clientId",
        json_string fields "clientSecret",
        sso_host "oidc" region )
    with
    | Some refresh_token, Some client_id, Some client_secret, Some oidc -> (
        let body =
          Yojson.Safe.to_string
            (`Assoc
               [
                 ("clientId", `String client_id);
                 ("clientSecret", `String client_secret);
                 ("grantType", `String "refresh_token");
                 ("refreshToken", `String refresh_token);
               ])
        in
        let* response =
          get transport ~method_:`POST ~body:(`String body)
            ~headers:[ ("Content-Type", "application/json") ]
            (Uri.of_string (oidc ^ "/token"))
        in
        match Result.map Yojson.Safe.from_string response with
        | Ok (`Assoc reply) -> (
            match (json_string reply "accessToken", List.assoc_opt "expiresIn" reply) with
            | Some token, Some (`Int seconds) ->
                let updated =
                  List.filter
                    (fun (k, _) -> not (List.mem k [ "accessToken"; "expiresAt"; "refreshToken" ]))
                    fields
                  @ [
                      ("accessToken", `String token);
                      ("expiresAt", `String (rfc3339 (now () +. float_of_int seconds)));
                    ]
                  @ Option.fold
                      (json_string reply "refreshToken")
                      ~none:
                        (Option.fold (json_string fields "refreshToken") ~none:[] ~some:(fun t ->
                             [ ("refreshToken", `String t) ]))
                      ~some:(fun t -> [ ("refreshToken", `String t) ])
                in
                let write_cache_atomically path json =
                  let dir = Filename.dirname path in
                  let tmp =
                    Filename.concat dir
                      (Printf.sprintf ".smaws-sso-%d-%s.tmp" (Unix.getpid ()) (Uuid.generate ()))
                  in
                  try
                    let fd = Unix.openfile tmp [ Unix.O_WRONLY; Unix.O_CREAT; Unix.O_EXCL ] 0o600 in
                    let oc = Unix.out_channel_of_descr fd in
                    Fun.protect
                      ~finally:(fun () -> Out_channel.close_noerr oc)
                      (fun () ->
                        Yojson.Safe.to_channel oc json;
                        Out_channel.flush oc);
                    Sys.rename tmp path
                  with Sys_error _ | Unix.Unix_error _ -> (
                    try Sys.remove tmp with Sys_error _ -> ())
                in
                write_cache_atomically cache_file (`Assoc updated);
                IO.return (Ok token)
            | _ -> IO.return (Error "SSO-OIDC token refresh: unexpected response"))
        | Ok _ -> IO.return (Error "SSO-OIDC token refresh: unexpected response")
        | Error message -> IO.return (Error ("SSO-OIDC token refresh: " ^ message))
        | exception Yojson.Json_error message ->
            IO.return (Error ("SSO-OIDC token refresh: " ^ message)))
    | _ -> IO.return (Error "SSO token expired; run `aws sso login`")

  (** IAM Identity Center (SSO): the access token cached by [aws sso login] (refreshed through
      SSO-OIDC for [sso_session] profiles), exchanged for the role's credentials. *)
  let sso ?(getenv = Sys.getenv_opt) ~now ~profile values transport : provider =
   fun () ->
    let v = Credentials.trimmed values in
    let settings =
      match v "sso_session" with
      | Some session -> (
          match Credentials.sso_session ~getenv session with
          | Ok (Some section) ->
              Ok
                ( Credentials.trimmed section "sso_region",
                  Credentials.trimmed section "sso_start_url",
                  session,
                  true )
          | Ok None -> Error (Printf.sprintf "sso-session %S not found" session)
          | Error message -> Error message)
      | None ->
          Option.fold (v "sso_start_url")
            ~none:(Error (Printf.sprintf "profile %S has no sso_start_url" profile))
            ~some:(fun url -> Ok (v "sso_region", Some url, url, false))
    in
    match (settings, v "sso_account_id", v "sso_role_name") with
    | Error message, _, _ -> IO.return (Error message)
    | Ok (None, _, _, _), _, _ | Ok (_, None, _, _), _, _ ->
        IO.return (Error (Printf.sprintf "profile %S: incomplete SSO settings" profile))
    | _, None, _ | _, _, None ->
        IO.return
          (Error (Printf.sprintf "profile %S needs sso_account_id and sso_role_name" profile))
    | Ok (Some region, Some _, cache_key, refreshable), Some account_id, Some role_name -> (
        let cache =
          match Credentials.sso_cache_file ~getenv cache_key with
          | None -> Error "HOME is not set"
          | Some file -> (
              match Yojson.Safe.from_file file with
              | `Assoc fields -> Ok (file, fields)
              | _ -> Error (file ^ ": unexpected content")
              | exception (Sys_error _ | Yojson.Json_error _) ->
                  Error "no cached SSO token; run `aws sso login`")
        in
        match cache with
        | Error message -> IO.return (Error message)
        | Ok (cache_file, fields) -> (
            let expires_at =
              Option.bind (json_string fields "expiresAt") (fun s ->
                  match Ptime.of_rfc3339 s with
                  | Ok (t, _, _) -> Some (Ptime.to_float_s t)
                  | Error _ -> None)
            in
            let* token =
              match (json_string fields "accessToken", expires_at) with
              | Some token, Some expiry when now () < expiry -. 60. -> IO.return (Ok token)
              | _ when refreshable -> refresh_sso_token transport ~now ~region ~cache_file fields
              | _ -> IO.return (Error "SSO token expired; run `aws sso login`")
            in
            match (token, sso_host "portal.sso" region) with
            | Error message, _ -> IO.return (Error message)
            | Ok _, None -> IO.return (Error ("unknown SSO region " ^ region))
            | Ok token, Some portal -> (
                let uri =
                  Uri.add_query_params'
                    (Uri.of_string (portal ^ "/federation/credentials"))
                    [ ("account_id", account_id); ("role_name", role_name) ]
                in
                let* body = get transport ~headers:[ ("x-amz-sso_bearer_token", token) ] uri in
                match Result.map Yojson.Safe.from_string body with
                | Error message -> IO.return (Error message)
                | exception Yojson.Json_error message -> IO.return (Error message)
                | Ok (`Assoc reply) -> (
                    match List.assoc_opt "roleCredentials" reply with
                    | Some (`Assoc role) -> (
                        match
                          (json_string role "accessKeyId", json_string role "secretAccessKey")
                        with
                        | Some access_key_id, Some secret_access_key ->
                            let expiration =
                              match List.assoc_opt "expiration" role with
                              | Some (`Int ms) -> Some (float_of_int ms /. 1000.)
                              | Some (`Intlit ms) ->
                                  Option.map (fun ms -> ms /. 1000.) (float_of_string_opt ms)
                              | _ -> None
                            in
                            IO.return
                              (Ok
                                 (Auth.make ?session_token:(json_string role "sessionToken")
                                    ?expiration ~account_id ~access_key_id ~secret_access_key ()))
                        | _ -> IO.return (Error "SSO GetRoleCredentials: no credentials"))
                    | _ -> IO.return (Error "SSO GetRoleCredentials: unexpected response"))
                | Ok _ -> IO.return (Error "SSO GetRoleCredentials: unexpected response"))))

  (** A named profile of the shared files, resolved as the AWS SDKs do: [role_arn] (with
      [web_identity_token_file], [source_profile] (chains allowed, cycles reported) or
      [credential_source]), then SSO ([sso_session] or legacy [sso_start_url]), then
      [credential_process], then static keys. [mfa_token] supplies the code for [mfa_serial].
      [metadata] (by default [transport]) reaches the container and instance metadata endpoints. *)
  let rec profile ?(getenv = Sys.getenv_opt) ?mfa_token ?(visited = []) ?metadata
      ~(config : Config.t) ~now ~name transport : provider =
   fun () ->
    let metadata = Option.value metadata ~default:transport in
    if List.mem name visited then
      IO.return
        (Error ("source_profile cycle: " ^ String.concat " -> " (List.rev (name :: visited))))
    else (
      match Credentials.profile_values ~getenv ~profile:name () with
      | Error message -> IO.return (Error message)
      | Ok [] -> IO.return (Error (Printf.sprintf "profile %S not found in the shared files" name))
      | Ok values -> (
          let v = Credentials.trimmed values in
          match (v "role_arn", v "web_identity_token_file") with
          | Some role_arn, Some token_file ->
              web_identity ~getenv ~role_arn ~token_file ?session_name:(v "role_session_name")
                ~config ~now transport ()
          | Some role_arn, None -> (
              let source =
                match (v "source_profile", v "credential_source") with
                | Some source, _ when String.equal source name ->
                    Ok (of_result (fun () -> Credentials.static_keys ~profile:name values))
                | Some source, _ ->
                    Ok
                      (profile ~getenv ?mfa_token ~visited:(name :: visited) ~metadata ~config ~now
                         ~name:source transport)
                | None, Some "Environment" ->
                    Ok (of_result (fun () -> Credentials.environment ~getenv ()))
                | None, Some "Ec2InstanceMetadata" -> Ok (instance_metadata ~getenv metadata)
                | None, Some "EcsContainer" -> Ok (container ~getenv metadata)
                | None, Some other -> Error ("unknown credential_source " ^ other)
                | None, None ->
                    Error
                      (Printf.sprintf
                         "profile %S: role_arn without source_profile or credential_source" name)
              in
              let role mfa : Sts.assume_role =
                {
                  role_arn;
                  role_session_name =
                    (match v "role_session_name" with
                    | Some s -> s
                    | None -> default_session_name now);
                  external_id = v "external_id";
                  duration_seconds = Option.bind (v "duration_seconds") int_of_string_opt;
                  mfa;
                }
              in
              match (source, v "mfa_serial", mfa_token) with
              | Error message, _, _ -> IO.return (Error message)
              | Ok source, None, _ ->
                  assume_role ~config ~now ~source ~role:(role None) transport ()
              | Ok source, Some serial, Some token -> (
                  let* code = token serial in
                  match code with
                  | Error message -> IO.return (Error message)
                  | Ok code ->
                      assume_role ~config ~now ~source
                        ~role:(role (Some (serial, code)))
                        transport ())
              | Ok _, Some serial, None ->
                  IO.return
                    (Error
                       (Printf.sprintf "profile %S needs an MFA code for %s (no mfa_token given)"
                          name serial)))
          | None, _ ->
              if Option.is_some (v "sso_session") || Option.is_some (v "sso_start_url") then
                sso ~getenv ~now ~profile:name values transport ()
              else
                IO.return
                  (match v "credential_process" with
                  | Some command -> Credentials.process command
                  | None -> Credentials.static_keys ~profile:name values)))

  (** The default chain, in the AWS SDKs' order, cached and renewed before expiry: environment, web
      identity, the [AWS_PROFILE] profile (any of the kinds {!profile} resolves), the container
      endpoint, EC2 instance metadata. [metadata] (by default [transport]) reaches the last two,
      which want a short timeout: off AWS compute, they are only probed. A service-specific custom
      [config.endpoint] is cleared for internal STS calls so it does not hijack role assumption. *)
  let default ?(getenv = Sys.getenv_opt) ?mfa_token ?metadata ~(config : Config.t) ~now transport :
      provider =
    let metadata = Option.value metadata ~default:transport in
    let sts_config = { config with Config.endpoint = None } in
    cached ~now
      (chain
         [
           ("environment", of_result (fun () -> Credentials.environment ~getenv ()));
           ("web identity", web_identity ~getenv ~config:sts_config ~now transport);
           ( "profile",
             profile ~getenv ?mfa_token ~metadata ~config:sts_config ~now
               ~name:(Credentials.profile_name ~getenv ())
               transport );
           ("container endpoint", container ~getenv metadata);
           ("instance metadata", instance_metadata ~getenv metadata);
         ])
end
