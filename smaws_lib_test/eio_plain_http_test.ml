(* The Eio client against a local plain-HTTP server, as used for the container credentials and
   EC2 instance metadata endpoints: no TLS, a non-default port, the query string and a Host
   header must all reach the server. *)

let response = "HTTP/1.1 200 OK\r\nContent-Length: 2\r\nConnection: close\r\n\r\nok"

let read_request flow =
  let buffer = Buffer.create 512 in
  let chunk = Cstruct.create 512 in
  let rec loop () =
    let n = Eio.Flow.single_read flow chunk in
    Buffer.add_string buffer (Cstruct.to_string ~len:n chunk);
    let contents = Buffer.contents buffer in
    let rec has_end i =
      i + 4 <= String.length contents && (String.sub contents i 4 = "\r\n\r\n" || has_end (i + 1))
    in
    if has_end 0 then contents else loop ()
  in
  loop ()

let plain_http () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let socket =
    Eio.Net.listen ~sw ~backlog:1 ~reuse_addr:true (Eio.Stdenv.net env)
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, 0))
  in
  let port =
    match Eio.Net.listening_addr socket with `Tcp (_, port) -> port | _ -> assert false
  in
  let received, resolve_received = Eio.Promise.create () in
  Eio.Fiber.fork ~sw (fun () ->
      Eio.Net.accept_fork ~sw socket ~on_error:raise (fun flow _ ->
          Eio.Promise.resolve resolve_received (read_request flow);
          Eio.Flow.copy_string response flow));
  let context = Smaws_Lib.Context.make_with_eio_http ~sw env in
  let http = Smaws_Lib.Context.http context in
  let uri = Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/v2/credentials?x=1" port) in
  (match
     Smaws_Lib.Http.Http_Client_Eio.request ~method_:`GET ~uri
       ~headers:[ ("Authorization", "token") ]
       http
   with
  | Ok (_, body) ->
      Alcotest.(check (option string))
        "body" (Some "ok")
        (Smaws_Lib.Http.Http_Client_Eio.Body.to_string body)
  | Error e -> Alcotest.failf "request failed: %a" Smaws_Lib.Http.pp_http_failure e);
  let request = Eio.Promise.await received in
  let request_line = List.hd (String.split_on_char '\r' request) in
  Alcotest.(check string) "path and query" "GET /v2/credentials?x=1 HTTP/1.1" request_line;
  let lower = String.lowercase_ascii request in
  let mentions sub =
    let n = String.length sub in
    let rec loop i = i + n <= String.length lower && (String.sub lower i n = sub || loop (i + 1)) in
    loop 0
  in
  Alcotest.(check bool)
    "host header with port" true
    (mentions (Printf.sprintf "host: 127.0.0.1:%d" port));
  Alcotest.(check bool) "caller's headers kept" true (mentions "authorization: token")

let () =
  Alcotest.run "Eio HTTP client"
    [ ("plain HTTP", [ Alcotest.test_case "local endpoint" `Quick plain_http ]) ]
