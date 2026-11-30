open Import

module Log =
  (val Logs.src_log (Logs.Src.create "Smaws_Lib.http.http_eio" ~doc:"Smaws_Lib HTTP EIO")
      : Logs.LOG)

module type S = sig
  include Http_client_intf.S

  val make_eio_client :
    ?timeout:float ->
    sw:Eio.Switch.t ->
    < mono_clock : [> `Clock of Mtime.t ] Eio.Resource.t
    ; net : [> `Network | `Platform of [> `Generic | `Unix ] ] Eio.Resource.t
    ; .. > ->
    t
end

module Make (Connection : Http_eio_connection.S) : S = struct
  module Connection_pool = Connection_pool.Make (Connection)
  module Response = Response
  module Body = Body

  type input_body = Http_types.input_body
  type headers = Http_types.headers

  type http_failure = Http_types.http_failure =
    | NameLookupFailure
        (** DNS resolution failure - an IP address could not be resolved for the specified host **)
    | NoSupportedProtocol
        (** The server has no supported HTTP protocol support (HTTP 1.1 or 2.0) *)
    | InvalidUri of Uri.t  (** The specified URI was invalid for a HTTP request *)
    | MalformedResponse of string
    | InvalidResponseBodyLength
    | ProtocolError of string
    | Timeout
    | HttpException of exn

  let make_connection_error_handler error_promise err =
    let _ =
      match err with `Exn exn -> Log.warn (fun m -> m "Exception: %s" (Printexc.to_string exn))
    in
    Eio.Promise.resolve error_promise (Error err)

  type env_type =
    < net : [ `Generic | `Unix ] Eio.Net.ty Eio.Resource.t
    ; mono_clock : [ `Clock of Mtime.t ] Eio.Resource.t >

  type t = { sw : Eio.Switch.t; pool : Connection_pool.t; env : env_type; timeout : float }

  (* Connections, their reader fibers and the request fibers live on a switch of their own, held
     open by a daemon fiber of [sw]. Eio cancels daemon fibers once [sw]'s other fibers are done,
     so idle keep-alive connections and requests abandoned after a timeout don't keep the
     program's switch (and the program) from finishing, while requests in progress hold it open
     through their callers. *)
  let make_eio_client ?(timeout = 30.) ~sw env =
    let env = (env :> env_type) in
    let connections, set_connections = Eio.Promise.create () in
    Eio.Fiber.fork_daemon ~sw (fun () ->
        Eio.Switch.run ~name:"smaws connections" (fun connections ->
            Eio.Promise.resolve set_connections connections;
            Eio.Fiber.await_cancel ()));
    let sw = Eio.Promise.await connections in
    { pool = Connection_pool.make ~timeout ~sw; sw; env; timeout }

  let format_host host = if String.contains host ':' then "[" ^ host ^ "]" else host

  let request ~method_ ~uri ?(headers : headers option) ?(body : input_body option) http =
    let { pool; sw; env; timeout } = http in
    let mono_clock = Eio.Stdenv.mono_clock env in
    let headers = headers |> Option.value ~default:[] in
    let body = body |> Option.value ~default:`None in
    match Connection.make_connection_info uri with
    | exception Connection.ConnectionFailure failure -> Error failure
    | info -> (
        let host = Connection.connection_info_host info in
        let path = Uri.path_and_query uri in
        (* Signed requests already carry Host; unsigned ones (metadata endpoints) need it too. *)
        let headers =
          if List.exists (fun (name, _) -> String.lowercase_ascii name = "host") headers then
            headers
          else (
            let port = Connection.connection_info_port info in
            let default_port =
              if String.equal (Connection.connection_info_scheme info) "http" then 80 else 443
            in
            let host_fmt = format_host host in
            ("Host", if port = default_port then host_fmt else host_fmt ^ ":" ^ Int.to_string port)
            :: headers)
        in
        let started = Eio.Time.Mono.now mono_clock in
        let remaining_timeout () =
          let elapsed =
            Mtime.Span.to_float_ns (Mtime.span started (Eio.Time.Mono.now mono_clock)) /. 1e9
          in
          Eio.Time.Timeout.seconds mono_clock (Float.max 0. (timeout -. elapsed))
        in
        let response_promise, response_resolver = Eio.Promise.create ~label:"HTTP Response" () in
        Eio.Fiber.fork ~sw (fun () ->
            try
              if not (Eio.Promise.is_resolved response_promise) then
                Connection_pool.run_in_connection ~pool ~info env (fun connection ->
                    if not (Eio.Promise.is_resolved response_promise) then (
                      let ready_promise, ready_resolver =
                        Eio.Promise.create ~label:"Connection finished" ()
                      in
                      let on_ready () = ignore (Eio.Promise.try_resolve ready_resolver ()) in
                      let result =
                        Connection.request ~sw
                          ~connection:(Connection_pool.client connection)
                          ~method_ ~headers ~body ~timeout:remaining_timeout ~on_ready host path
                      in
                      if not (Eio.Promise.try_resolve response_resolver result) then (
                        (* Caller already timed out or was cancelled: abort and release the slot. *)
                        match result with
                        | Ok (_, body) -> Body.drain body
                        | Error _ -> on_ready ());
                      Eio.Promise.await ready_promise))
            with
            | Eio.Cancel.Cancelled _ as cancelled -> raise cancelled
            | failure ->
                (* Hand any failure (TLS, DNS, connect) to the waiting request as an error. Letting it
                   escape would cancel [sw] and break every later request on this client. *)
                let error =
                  match failure with
                  | Connection.ConnectionFailure http_failure -> http_failure
                  | failure -> HttpException failure
                in
                ignore (Eio.Promise.try_resolve response_resolver (Error error)));
        (* Bounds waiting for response headers; [Body.to_string] enforces the remaining budget. *)
        match
          Eio.Time.Timeout.run_exn (remaining_timeout ()) (fun () ->
              Eio.Promise.await response_promise)
        with
        | result -> result
        | exception Eio.Time.Timeout ->
            ignore (Eio.Promise.try_resolve response_resolver (Error Timeout));
            Error Timeout
        | exception (Eio.Cancel.Cancelled _ as cancelled) ->
            ignore (Eio.Promise.try_resolve response_resolver (Error (HttpException cancelled)));
            raise cancelled)
end
