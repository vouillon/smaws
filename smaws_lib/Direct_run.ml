(** The direct-style {!Runner} instance over an {!Http.Client}. Split from {!Direct} so that
    {!Context} can default to the standard credential chain over its own HTTP client. *)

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

(** The default credential chain over [transport] ([metadata], when given, for the container and
    instance metadata endpoints), cached and renewed before expiry, as a direct-style resolver: it
    raises {!Auth.AuthError} when no source yields credentials. *)
let default_credentials ?getenv ?mfa_token ?metadata ~config transport : unit -> Auth.t =
  let provider = Run.default ?getenv ?mfa_token ?metadata ~config ~now:Unix.time transport in
  fun () ->
    match provider () with
    | Ok credentials -> credentials
    | Error message -> raise (Auth.AuthError message)
