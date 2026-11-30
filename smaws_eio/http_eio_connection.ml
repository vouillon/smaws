open Import

module Log =
  (val Logs.src_log
         (Logs.Src.create "Smaws_Lib.http.http_connection" ~doc:"Smaws_Lib Http Connection wrapper")
      : Logs.LOG)

module type S = sig
  include Connection_pool.ConnectionType

  val make_connection_info : Uri.t -> connection_info
  val connection_info_host : connection_info -> string
  val connection_info_port : connection_info -> int
  val connection_info_scheme : connection_info -> string

  exception ConnectionFailure of Http_types.http_failure

  val request :
    connection:connection ->
    body:Http_types.input_body ->
    method_:Http_types.method_ ->
    headers:Http_types.headers ->
    sw:Eio.Switch.t ->
    timeout:(unit -> Eio.Time.Timeout.t) ->
    on_ready:(unit -> unit) ->
    string ->
    string ->
    (Response.t * Body.t, Http_types.http_failure) result
end

module M : S = struct
  let ( let* ) = Result.bind

  type connection_info = { host : string; port : int; scheme : string }

  let default_timeout = 5.0

  exception ConnectionFailure of Http_types.http_failure

  type connection = {
    http_client : (module Protocol_intf.HttpClientImpl);
    last_error : Http_types.http_failure option ref;
  }

  let make_connection_info uri =
    let host = Uri.host uri |> Option.map String.lowercase_ascii in
    let scheme =
      Uri.scheme uri |> Option.map String.lowercase_ascii |> Option.value ~default:"https"
    in
    match (scheme, host) with
    | (("http" | "https") as scheme), Some host ->
        let port =
          Uri.port uri |> Option.value ~default:(if String.equal scheme "http" then 80 else 443)
        in
        { host; port; scheme }
    | _ -> raise (ConnectionFailure (Http_types.InvalidUri uri))

  let connection_info_to_string { host; port; scheme } =
    Printf.sprintf "%s://%s:%d" (String.lowercase_ascii scheme) (String.lowercase_ascii host) port

  let connection_info_host ci = ci.host
  let connection_info_port ci = ci.port
  let connection_info_scheme ci = ci.scheme

  let shutdown connection =
    let module ProtocolImpl = (val connection.http_client : Protocol_intf.HttpClientImpl) in
    ProtocolImpl.shutdown ()

  let is_valid connection =
    let module ProtocolImpl = (val connection.http_client : Protocol_intf.HttpClientImpl) in
    Option.is_none !(connection.last_error) && not (ProtocolImpl.is_closed ())

  let remaining_timeout ~mono_clock ~started ~budget () =
    let elapsed =
      Mtime.Span.to_float_ns (Mtime.span started (Eio.Time.Mono.now mono_clock)) /. 1e9
    in
    Eio.Time.Timeout.seconds mono_clock (Float.max 0. (budget -. elapsed))

  let connect_within_timeout ~remaining ~host ~service sw t =
    let open Eio in
    match
      let rec aux = function
        | [] -> raise @@ Net.err Net.(Connection_failure No_matching_addresses)
        | addr :: addrs -> (
            try Time.Timeout.run_exn (remaining ()) (fun () -> Net.connect ~sw t addr) with
            | Eio.Exn.Io _ when addrs <> [] -> aux addrs
            | Time.Timeout -> raise (ConnectionFailure Http_types.Timeout))
      in
      let addrs =
        try Time.Timeout.run_exn (remaining ()) (fun () -> Net.getaddrinfo_stream ~service t host)
        with Time.Timeout -> raise (ConnectionFailure Http_types.Timeout)
      in
      addrs |> List.filter_map (function `Tcp _ as x -> Some x | `Unix _ -> None) |> aux
    with
    | conn -> conn
    | exception (Eio.Exn.Io _ as ex) ->
        let bt = Printexc.get_raw_backtrace () in
        Eio.Exn.reraise_with_context ex bt "connecting to %S:%s" host service

  let is_ip_literal host =
    if String.contains host ':' then true
    else (
      match String.split_on_char '.' host with
      | [ _; _; _; _ ] as octets ->
          List.for_all
            (fun octet ->
              octet <> ""
              && String.for_all (function '0' .. '9' -> true | _ -> false) octet
              && match int_of_string_opt octet with Some n -> n <= 255 | None -> false)
            octets
      | _ -> false)

  let connect ?(timeout = default_timeout) ~info:{ host; port; scheme } ~sw env =
    let network = Eio.Stdenv.net env in
    let mono_clock = Eio.Stdenv.mono_clock env in
    let started = Eio.Time.Mono.now mono_clock in
    let budget = Float.min default_timeout timeout in
    let remaining = remaining_timeout ~mono_clock ~started ~budget in
    let hostname = (host |> String.lowercase_ascii) ^ ":" ^ (port |> Int.to_string) in
    Log.debug (fun m -> m "Creating new connection to hostname %s" hostname);
    let socket = connect_within_timeout ~remaining ~host ~service:(Int.to_string port) sw network in
    (* Plain HTTP is only used for local metadata endpoints (container credentials, EC2 IMDS). *)
    if String.equal scheme "http" then (
      Log.debug (fun m -> m "Established plain HTTP connection to %s:%d" host port);
      {
        http_client = Http_eio_http1_1_protocol_impl.make_http_1_1_client ~sw ~scheme socket;
        last_error = ref None;
      })
    else (
      try
        let ctx = Ssl_helpers.default_ssl_context () in
        Log.debug (fun m -> m "Establishing SSL Connection to %s:%d" host port);
        let ssl_context = Eio_ssl.Context.create ~ctx socket in
        let ssl_socket = Eio_ssl.Context.ssl_socket ssl_context in
        if is_ip_literal host then
          (* RFC 6066 forbids IP literals in SNI; verify against IP SANs instead. *)
          Ssl.set_ip ssl_socket host
        else (
          Ssl.set_client_SNI_hostname ssl_socket host;
          Ssl.set_hostflags ssl_socket [ Ssl.No_partial_wildcards ];
          Ssl.set_host ssl_socket host);
        let ssl_socket =
          try Eio.Time.Timeout.run_exn (remaining ()) (fun () -> Eio_ssl.connect ssl_context)
          with Eio.Time.Timeout -> raise (ConnectionFailure Http_types.Timeout)
        in
        let alpn = ssl_context |> Eio_ssl.Context.ssl_socket |> Ssl.get_negotiated_alpn_protocol in
        Log.debug (fun m ->
            m "Established SSL Connection with protocol %s" (alpn |> Option.value ~default:"<none>"));
        let client =
          match alpn with
          | Some "http/1.1" | None ->
              Http_eio_http1_1_protocol_impl.make_http_1_1_client ~sw ~scheme ssl_socket
          | _ -> raise (ConnectionFailure NoSupportedProtocol)
        in
        { http_client = client; last_error = ref None }
      with exn ->
        (try Eio.Flow.close socket with _ -> ());
        raise exn)

  let request ~connection ~body ~method_ ~headers ~sw:_ ~timeout ~on_ready host path =
    let module ProtocolImpl = (val connection.http_client : Protocol_intf.HttpClientImpl) in
    match
      try ProtocolImpl.request ~timeout ~body ~method_ ~headers host path
      with exn ->
        let bt = Printexc.get_raw_backtrace () in
        connection.last_error := Some (HttpException exn);
        on_ready ();
        Printexc.raise_with_backtrace exn bt
    with
    | Ok (response, body_reader) ->
        let body =
          Body.
            {
              reader = body_reader;
              on_finish =
                (fun () ->
                  Log.debug (fun m -> m "[%d] Response body finished" response.status);
                  on_ready ());
              on_error = (fun err -> connection.last_error := Some err);
              timeout;
            }
        in
        Ok (response, body)
    | Error http_failure ->
        connection.last_error := Some http_failure;
        on_ready ();
        Error http_failure
end
