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
end

module Make (IO : IO) (T : Transport with type 'a io := 'a IO.t) = struct
  let ( let* ) = IO.bind

  type provider = unit -> (Auth.t, string) result IO.t
  (** A credential source. Errors are messages, as the chain only reports why every source failed.
  *)

  let failure message =
    (`HttpError (Http.HttpException (Auth.AuthError message)), Response.make_metadata None)

  let call (transport : T.t) ~(config : Config.t) ~(credentials : provider) ~(now : unit -> float)
      (operation : ('input, 'output, 'error) Operation.t) (input : 'input) =
    let unsigned = operation.serialize input in
    let* credentials = credentials () in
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
            match response with
            | Ok response -> IO.return (operation.parse response)
            | Error failure -> IO.return (Error (`HttpError failure, Response.make_metadata None))))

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
      If a refresh fails, the current credentials are kept until they actually expire. Concurrent
      callers may refresh at the same time; deduplicating that is up to the backend. *)
  let cached ?(refresh_before = 300.) ~(now : unit -> float) (provider : provider) : provider =
    let current = ref None in
    let expires_within margin (credentials : Auth.t) =
      Option.fold credentials.expiration ~none:false ~some:(fun t -> now () >= t -. margin)
    in
    fun () ->
      match !current with
      | Some credentials when not (expires_within refresh_before credentials) ->
          IO.return (Ok credentials)
      | stale -> (
          let* result = provider () in
          match (result, stale) with
          | Ok credentials, _ ->
              current := Some credentials;
              IO.return (Ok credentials)
          | Error _, Some credentials when not (expires_within 0. credentials) ->
              IO.return (Ok credentials)
          | (Error _ as error), _ -> IO.return error)

  let get transport ?(headers = []) ?(method_ = `GET) uri : (string, string) result IO.t =
    let request : Operation.request = { method_; uri; headers; body = `None } in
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
      | Some relative, _ -> Ok (Some (Uri.of_string ("http://169.254.170.2" ^ relative)))
      | None, Some full ->
          let uri = Uri.of_string full in
          if Credentials.allowed_container_host uri then Ok (Some uri)
          else Error (full ^ " is not an allowed container credentials host")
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
      let uri path = Uri.of_string (base ^ path) in
      let* token =
        get transport ~method_:`PUT
          ~headers:[ ("x-aws-ec2-metadata-token-ttl-seconds", "21600") ]
          (uri "/latest/api/token")
      in
      match token with
      | Error message -> IO.return (Error message)
      | Ok token -> (
          let headers = [ ("x-aws-ec2-metadata-token", String.trim token) ] in
          let roles = "/latest/meta-data/iam/security-credentials/" in
          let* role = get transport ~headers (uri roles) in
          match
            Result.map (fun body -> String.trim (List.hd (String.split_on_char '\n' body))) role
          with
          | Error message -> IO.return (Error message)
          | Ok "" -> IO.return (Error "the instance has no IAM role")
          | Ok role ->
              let* body = get transport ~headers (uri (roles ^ role)) in
              IO.return (Result.bind body Credentials.of_json)))

  (** The default chain, in the AWS SDKs' order (web identity, assume-role, SSO and
      credential_process are not supported yet), cached and renewed before expiry. *)
  let default ?(getenv = Sys.getenv_opt) ~now transport : provider =
    cached ~now
      (chain
         [
           ("environment", of_result (fun () -> Credentials.environment ~getenv ()));
           ("shared files", of_result (fun () -> Credentials.shared_files ~getenv ()));
           ("container endpoint", container ~getenv transport);
           ("instance metadata", instance_metadata ~getenv transport);
         ])
end
