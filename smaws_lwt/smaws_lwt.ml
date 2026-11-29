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
        | Lwt_unix.Timeout -> Lwt.return (Error Http.Timeout)
        | exn -> Lwt.return (Error (Http.HttpException exn)))

  let sleep _ seconds = Lwt_unix.sleep seconds
end

module Runner_lwt = Runner.Make (IO) (Transport)

module Run = struct
  type provider = Runner_lwt.provider

  let default ?getenv ?mfa_token ?(config = Config.defaultConfig ()) ?(timeout = 30.) () =
    let mfa_token =
      Option.map
        (fun token serial ->
          Lwt.catch
            (fun () -> token serial)
            (fun exn -> Lwt.return (Error ("MFA token error: " ^ Printexc.to_string exn))))
        mfa_token
    in
    Runner_lwt.default ?getenv ?mfa_token ~config ~now:Unix.gettimeofday
      ~metadata:{ Transport.timeout = 1.0 } { Transport.timeout }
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
