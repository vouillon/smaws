(** The direct-style {!Runner} instance, over {!Context}'s HTTP client: what the generated [request]
    functions use today. With Eio, direct style is the native one; this module moves to the Eio
    backend when the packages are split. *)

module Identity = struct
  type 'a t = 'a

  let return x = x
  let bind x f = f x
end

type transport =
  | Client : (module Http.Client with type t = 'http) * 'http * (float -> unit) -> transport

module Http_transport = struct
  type t = transport

  let sleep (Client (_, _, sleep)) seconds = sleep seconds

  let send (Client ((module Http), http, _)) (request : Operation.request) =
    Http.request ~method_:request.method_ ~uri:request.uri ~headers:request.headers
      ~body:request.body http
    |> Result.map (fun (response, body) ->
        Operation.
          {
            status = Http.Response.status response;
            headers = Http.Response.headers response;
            body = Option.value (Http.Body.to_string body) ~default:"";
          })
end

module Run = Runner.Make (Identity) (Http_transport)

let transport context =
  Client (Context.http_type context, Context.http context, Context.sleep context)

let call context operation input =
  let config = Context.config context in
  Run.call ~retry:(Context.retry context) (transport context) ~config
    ~credentials:(fun () ->
      try Ok (config.resolveAuth ()) with Auth.AuthError message -> Error message)
    ~now:Unix.time operation input

(** {!call} without the response metadata: what the generated [request] functions return. *)
let request context operation input =
  call context operation input
  |> Result.map (fun (response : _ Response.t) -> response.response)
  |> Result.map_error fst

(** The default credential chain (environment, web identity, the [AWS_PROFILE] profile with
    assume-role, SSO or credential_process, container endpoint, EC2 instance metadata), cached and
    renewed before expiry, in the shape of {!Config.t.resolveAuth}: it raises {!Auth.AuthError} when
    no source yields credentials. [mfa_token] supplies MFA codes for assume-role profiles. *)
let default_credentials ?getenv ?mfa_token context : unit -> Auth.t =
  let provider =
    Run.default ?getenv ?mfa_token ~config:(Context.config context) ~now:Unix.time
      (transport context)
  in
  fun () ->
    match provider () with
    | Ok credentials -> credentials
    | Error message -> raise (Auth.AuthError message)

(** [context] with its configuration's credentials taken from {!default_credentials}. *)
let use_default_credentials ?getenv ?mfa_token context =
  let config = Context.config context in
  Context.with_config context
    { config with resolveAuth = default_credentials ?getenv ?mfa_token context }
