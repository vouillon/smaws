open Smaws_Lib

module IO = struct
  type 'a t = 'a Lwt.t

  let return = Lwt.return
  let bind = Lwt.bind
end

module Transport = struct
  type t = { timeout : float }

  let meth : Http.method_ -> Cohttp.Code.meth = function
    | `GET -> `GET
    | `POST -> `POST
    | `PUT -> `PUT
    | `DELETE -> `DELETE
    | `HEAD -> `HEAD
    | `OPTIONS -> `OPTIONS
    | `CONNECT -> `CONNECT
    | `TRACE -> `TRACE
    | `Other m -> `Other m

  let send { timeout } (request : Operation.request) =
    let headers = Cohttp.Header.of_list request.headers in
    let body = Operation.payload request.body in
    let call () =
      let open Lwt.Syntax in
      (* An explicit length rather than chunked transfer encoding: AWS signs the payload, and
         some endpoints reject chunked bodies. *)
      let* response, body =
        Cohttp_lwt_unix.Client.call ~headers ~body:(Cohttp_lwt.Body.of_string body) ~chunked:false
          (meth request.method_) request.uri
      in
      let* body = Cohttp_lwt.Body.to_string body in
      Lwt.return
        (Ok
           Operation.
             {
               status = Cohttp.Code.code_of_status (Cohttp.Response.status response);
               headers = Cohttp.Header.to_list (Cohttp.Response.headers response);
               body;
             })
    in
    Lwt.catch
      (fun () -> Lwt_unix.with_timeout timeout call)
      (function
        | Lwt.Canceled -> Lwt.fail Lwt.Canceled
        | Lwt_unix.Timeout -> Lwt.return (Error Http.Timeout)
        | exn -> Lwt.return (Error (Http.HttpException exn)))

  let sleep _ seconds = Lwt_unix.sleep seconds
end

module Runner_lwt = Runner.Make (IO) (Transport)

module Run = struct
  type provider = Runner_lwt.provider

  (* Lwt-safe caching: clears [pending] even if a refresh rejects asynchronously or is cancelled,
     and shields shared refreshes from an individual caller's cancellation via [Lwt.protected]. *)
  let cached ?(refresh_before = 300.) ?(retry_cooldown = 15.) ?(now = Unix.gettimeofday)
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
          Lwt.return (Ok credentials)
      | _, Some refresh -> Lwt.protected refresh
      | stale, None ->
          let refresh =
            Lwt.finalize
              (fun () ->
                Lwt.bind (provider ()) (fun result ->
                    match (result, stale) with
                    | Ok credentials, _ ->
                        retry_after := None;
                        current := Some credentials;
                        Lwt.return (Ok credentials)
                    | Error _, Some credentials when not (expires_within 0. credentials) ->
                        retry_after := Some (now () +. retry_cooldown);
                        Lwt.return (Ok credentials)
                    | (Error _ as error), _ -> Lwt.return error))
              (fun () ->
                pending := None;
                Lwt.return_unit)
          in
          if Lwt.state refresh = Lwt.Sleep then pending := Some refresh;
          Lwt.protected refresh

  let default ?getenv ?mfa_token ?(config = Config.defaultConfig ()) ?(timeout = 30.) () =
    let mfa_token =
      Option.map
        (fun token serial ->
          Lwt.catch
            (fun () -> token serial)
            (function
              | Lwt.Canceled -> Lwt.fail Lwt.Canceled
              | exn -> Lwt.return (Error ("MFA token error: " ^ Printexc.to_string exn))))
        mfa_token
    in
    let transport = { Transport.timeout } in
    let metadata = { Transport.timeout = 1.0 } in
    let sts_config = { config with Config.endpoint = None } in
    cached
      (Runner_lwt.chain
         [
           ("environment", Runner_lwt.of_result (fun () -> Credentials.environment ?getenv ()));
           ( "web identity",
             Runner_lwt.web_identity ?getenv ~config:sts_config ~now:Unix.gettimeofday transport );
           ( "profile",
             Runner_lwt.profile ?getenv ?mfa_token ~metadata ~config:sts_config
               ~now:Unix.gettimeofday
               ~name:(Credentials.profile_name ?getenv ())
               transport );
           ("container endpoint", Runner_lwt.container ?getenv metadata);
           ("instance metadata", Runner_lwt.instance_metadata ?getenv metadata);
         ])
end

type t = {
  config : Config.t;
  transport : Transport.t;
  credentials : Run.provider;
  retry : Retry.t;  (** per client: the retry quota and the adaptive rate limiter *)
}

let make ?(config = Config.defaultConfig ()) ?credentials ?(timeout = 30.) () =
  let credentials =
    match credentials with Some c -> c | None -> Run.default ~config ~timeout ()
  in
  {
    config;
    transport = { timeout };
    credentials;
    retry = Retry.create ~mode:config.retry_mode ~max_attempts:config.max_attempts ();
  }

let call t operation input =
  Runner_lwt.call ~retry:t.retry t.transport ~config:t.config ~credentials:t.credentials
    ~now:Unix.gettimeofday operation input

let request t operation input =
  Lwt.map
    (fun result ->
      result
      |> Result.map (fun (response : _ Response.t) -> response.response)
      |> Result.map_error fst)
    (call t operation input)

let without_metadata result =
  result |> Result.map (fun (response : _ Response.t) -> response.response) |> Result.map_error fst

let pages_with_metadata t paginator input =
  let next =
    Runner_lwt.pages ~retry:t.retry t.transport ~config:t.config ~credentials:t.credentials
      ~now:Unix.gettimeofday paginator input
  in
  Lwt_seq.unfold_lwt (fun () -> Lwt.map (Option.map (fun page -> (page, ()))) (next ())) ()

let pages t paginator input = Lwt_seq.map without_metadata (pages_with_metadata t paginator input)

let wait t ~max_wait waiter input =
  Runner_lwt.wait ~retry:t.retry t.transport ~config:t.config ~credentials:t.credentials
    ~now:Unix.gettimeofday ~max_wait waiter input

let send t request = Transport.send t.transport request
