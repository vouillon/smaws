open Protocol_intf

module Log =
  (val Logs.src_log
         (Logs.Src.create "Smaws_Lib.http.http_1_1_impl" ~doc:"Smaws_Lib Http implementation")
      : Logs.LOG)

let make_http_1_1_body_reader ~error reader =
  let module Http11Reader = struct
    let schedule_read = Httpun.Body.Reader.schedule_read reader
    let close () = Httpun.Body.Reader.close reader
    let error = error
  end in
  (module Http11Reader : BodyImpl)

let http_failure_of_error : Httpun.Client_connection.error -> Http_types.http_failure = function
  | `Malformed_response x -> Http_types.MalformedResponse x
  | `Invalid_response_body_length _ -> Http_types.InvalidResponseBodyLength
  | `Exn e -> Http_types.HttpException e

let make_http_1_1_response_handler ~body_error resolver response body_reader =
  Log.debug (fun m -> m "HTTP 1.1 response started");
  let new_status = Httpun.Status.to_code Httpun.Response.(response.status) in
  let new_headers = Httpun.(Headers.to_list Response.(response.headers)) in
  ignore
    (Eio.Promise.try_resolve resolver
       (Ok
          ( Response.{ status = new_status; headers = new_headers },
            make_http_1_1_body_reader ~error:body_error body_reader )))

let make_http_1_1_error_handler ~body_error_resolver resolver
    (connection_error : Httpun.Client_connection.error) =
  let failure = http_failure_of_error connection_error in
  if not (Eio.Promise.try_resolve resolver (Error failure)) then
    ignore (Eio.Promise.try_resolve body_error_resolver failure)

let make_http_1_1_client ~sw ~scheme:_ ssl_socket =
  let config = Httpun.Config.default in
  let client = Httpun_eio.Client.create_connection ~config ~sw ssl_socket in
  let module Http1_1_Client = struct
    let is_closed () = Httpun_eio.Client.is_closed client
    let shutdown () = Httpun_eio.Client.shutdown client

    let request ~timeout ~body ~method_ ~headers _host path =
      let response_promise, response_resolver = Eio.Promise.create () in
      let body_error, body_error_resolver = Eio.Promise.create () in
      let response_handler = make_http_1_1_response_handler ~body_error response_resolver in
      let error_handler = make_http_1_1_error_handler ~body_error_resolver response_resolver in
      let body_string, content_encoding =
        match body with
        | `None -> (None, None)
        | `String body -> (Some body, None)
        | `Compressed (body, Http_types.Deflate) -> (Some body, Some "deflate")
        | `Form assoc_list -> (Some (Uri.encoded_of_query assoc_list), None)
      in
      let path = match path with "" -> "/" | _ -> path in
      let body_length = body_string |> Option.value ~default:"" |> String.length in
      Log.debug (fun m ->
          m "URI: %s %s (body %d bytes)" (Httpun.Method.to_string method_) path body_length);
      let has_header name =
        List.exists (fun (k, _) -> String.equal (String.lowercase_ascii k) name) headers
      in
      let content_length_header =
        if has_header "content-length" then []
        else (
          match (body_string, method_) with
          | Some _, _ | None, (`POST | `PUT) -> [ ("Content-Length", Int.to_string body_length) ]
          | None, _ -> [])
      in
      let base_headers =
        (if has_header "connection" then [] else [ ("connection", "keep-alive") ])
        @ (if has_header "user-agent" then [] else [ ("user-agent", "ocaml/1.0.0-experimental") ])
        @ content_length_header
      in
      let compression_headers =
        match content_encoding with
        | Some encoding when not (has_header "content-encoding") ->
            [ ("Content-Encoding", encoding) ]
        | _ -> []
      in
      let headers = List.concat [ base_headers; compression_headers; headers ] in
      let request =
        Httpun.Request.create ~headers:(Httpun.Headers.of_list headers)
          ~version:(Httpun.Version.of_string "HTTP/1.1")
          method_ path
      in
      let body_writer =
        Httpun_eio.Client.request ~flush_headers_immediately:true client request ~error_handler
          ~response_handler
      in

      body_string |> Option.iter (fun str -> Httpun.Body.Writer.write_string body_writer str);
      Httpun.Body.Writer.close body_writer;
      Log.debug (fun m -> m "Written HTTP body@.");

      match
        Eio.Time.Timeout.run_exn (timeout ()) (fun () -> Eio.Promise.await response_promise)
      with
      | Ok (response, body) ->
          Log.debug (fun m ->
              m "Response status=%d headers=%d" (Response.status response)
                (List.length (Response.headers response)));
          Ok (response, body)
      | Error failure -> Error failure
      | exception Eio.Time.Timeout ->
          ignore (Eio.Promise.try_resolve response_resolver (Error Http_types.Timeout));
          Error Http_types.Timeout

    let max_concurrency = 1
  end in
  (module Http1_1_Client : HttpClientImpl)
