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
  let context = Smaws_eio.context ~sw env in
  let http = Smaws_Lib.Context.http context in
  let uri = Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/v2/credentials?x=1" port) in
  (match
     Smaws_eio.Client.request ~method_:`GET ~uri ~headers:[ ("Authorization", "token") ] http
   with
  | Ok (_, body) ->
      Alcotest.(check (option string)) "body" (Some "ok") (Smaws_eio.Client.Body.to_string body)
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

(* A failed request returns an error and leaves the client usable. *)
let failure_is_contained () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let closed_port =
    let socket = Unix.socket Unix.PF_INET Unix.SOCK_STREAM 0 in
    Unix.bind socket (Unix.ADDR_INET (Unix.inet_addr_loopback, 0));
    let port = match Unix.getsockname socket with Unix.ADDR_INET (_, p) -> p | _ -> 0 in
    Unix.close socket;
    port
  in
  let listening =
    Eio.Net.listen ~sw ~backlog:1 ~reuse_addr:true (Eio.Stdenv.net env)
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, 0))
  in
  let port =
    match Eio.Net.listening_addr listening with `Tcp (_, port) -> port | _ -> assert false
  in
  Eio.Fiber.fork ~sw (fun () ->
      Eio.Net.accept_fork ~sw listening ~on_error:raise (fun flow _ ->
          ignore (read_request flow);
          Eio.Flow.copy_string response flow));
  let http = Smaws_Lib.Context.http (Smaws_eio.context ~sw env) in
  let get port =
    Smaws_eio.Client.request ~method_:`GET
      ~uri:(Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/" port))
      http
  in
  (match get closed_port with
  | Error _ -> ()
  | Ok _ -> Alcotest.fail "expected an error from a closed port");
  match get port with
  | Ok (_, body) ->
      Alcotest.(check (option string))
        "next request still works" (Some "ok")
        (Smaws_eio.Client.Body.to_string body)
  | Error e ->
      Alcotest.failf "client broken by the earlier failure: %a" Smaws_Lib.Http.pp_http_failure e

(* A server that accepts and never answers: the client's timeout gives an error. *)
let timeout () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let listening =
    Eio.Net.listen ~sw ~backlog:1 ~reuse_addr:true (Eio.Stdenv.net env)
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, 0))
  in
  let port =
    match Eio.Net.listening_addr listening with `Tcp (_, port) -> port | _ -> assert false
  in
  Eio.Fiber.fork_daemon ~sw (fun () ->
      Eio.Net.accept_fork ~sw listening ~on_error:ignore (fun flow _ ->
          ignore (read_request flow);
          Eio.Fiber.await_cancel ());
      `Stop_daemon);
  let http = Smaws_Lib.Context.http (Smaws_eio.context ~timeout:0.5 ~sw env) in
  let started = Unix.gettimeofday () in
  (match
     Smaws_eio.Client.request ~method_:`GET
       ~uri:(Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/" port))
       http
   with
  | Error Smaws_Lib.Http.Timeout -> ()
  | Error e -> Alcotest.failf "expected a timeout, got %a" Smaws_Lib.Http.pp_http_failure e
  | Ok _ -> Alcotest.fail "expected a timeout");
  Alcotest.(check bool) "bounded by the timeout" true (Unix.gettimeofday () -. started < 2.);
  Eio.Switch.fail sw Exit

(* A switch that used the client must finish once the program's own fibers are done, even with
   pooled keep-alive connections or a request abandoned after a timeout. [answer] is false for a
   server that never answers. *)
let switch_finishes ~answer () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun outer ->
  let listening =
    Eio.Net.listen ~sw:outer ~backlog:4 ~reuse_addr:true (Eio.Stdenv.net env)
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, 0))
  in
  let port =
    match Eio.Net.listening_addr listening with `Tcp (_, port) -> port | _ -> assert false
  in
  (* Keep-alive: answers every request on the connection and never closes it. A daemon, with its
     connections on its own switch, so the server doesn't keep [outer] alive. *)
  Eio.Fiber.fork_daemon ~sw:outer (fun () ->
      Eio.Switch.run @@ fun server ->
      let rec serve () =
        Eio.Net.accept_fork ~sw:server listening ~on_error:ignore (fun flow _ ->
            let rec loop () =
              ignore (read_request flow);
              if answer then (
                Eio.Flow.copy_string "HTTP/1.1 200 OK\r\nContent-Length: 2\r\n\r\nok" flow;
                loop ())
              else Eio.Fiber.await_cancel ()
            in
            loop ());
        serve ()
      in
      serve ());
  let finished =
    Eio.Time.with_timeout (Eio.Stdenv.clock env) 5. (fun () ->
        Eio.Switch.run (fun sw ->
            let http = Smaws_Lib.Context.http (Smaws_eio.context ~timeout:0.5 ~sw env) in
            let uri = Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/" port) in
            match Smaws_eio.Client.request ~method_:`GET ~uri http with
            | Ok (_, body) ->
                Alcotest.(check (option string))
                  "body" (Some "ok")
                  (Smaws_eio.Client.Body.to_string body);
                Ok ()
            | Error Smaws_Lib.Http.Timeout when not answer -> Ok ()
            | Error e -> Alcotest.failf "request failed: %a" Smaws_Lib.Http.pp_http_failure e))
  in
  Alcotest.(check bool) "the client's switch finishes" true (Result.is_ok finished)

let invalid_uri () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let http = Smaws_Lib.Context.http (Smaws_eio.context ~sw env) in
  match Smaws_eio.Client.request ~method_:`GET ~uri:(Uri.of_string "/relative-only") http with
  | Error (Smaws_Lib.Http.InvalidUri _) -> ()
  | Error e -> Alcotest.failf "expected InvalidUri, got %a" Smaws_Lib.Http.pp_http_failure e
  | Ok _ -> Alcotest.fail "expected InvalidUri"

(* A server that sends response headers immediately and then stalls before sending the body:
   reading the body must time out instead of hanging forever, and the client stays usable. *)
let body_timeout () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let listening =
    Eio.Net.listen ~sw ~backlog:4 ~reuse_addr:true (Eio.Stdenv.net env)
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, 0))
  in
  let port =
    match Eio.Net.listening_addr listening with `Tcp (_, port) -> port | _ -> assert false
  in
  let count = ref 0 in
  Eio.Fiber.fork_daemon ~sw (fun () ->
      Eio.Switch.run @@ fun server ->
      let rec serve () =
        Eio.Net.accept_fork ~sw:server listening ~on_error:ignore (fun flow _ ->
            ignore (read_request flow);
            incr count;
            if !count = 1 then (
              Eio.Flow.copy_string "HTTP/1.1 200 OK\r\nContent-Length: 100\r\n\r\nhi" flow;
              Eio.Fiber.await_cancel ())
            else Eio.Flow.copy_string "HTTP/1.1 200 OK\r\nContent-Length: 2\r\n\r\nok" flow);
        serve ()
      in
      serve ());
  let ctx = Smaws_eio.context ~timeout:0.3 ~sw env in
  let uri = Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/" port) in
  let started = Unix.gettimeofday () in
  let req : Smaws_Lib.Operation.request = { method_ = `GET; uri; headers = []; body = `None } in
  (match Smaws_Lib.Direct_run.Http_transport.send (Smaws_Lib.Direct.transport ctx) req with
  | Error Smaws_Lib.Http.Timeout -> ()
  | Error e -> Alcotest.failf "expected Timeout, got %a" Smaws_Lib.Http.pp_http_failure e
  | Ok _ -> Alcotest.fail "expected Timeout");
  Alcotest.(check bool) "body timeout bounded" true (Unix.gettimeofday () -. started < 2.);
  match Smaws_Lib.Direct_run.Http_transport.send (Smaws_Lib.Direct.transport ctx) req with
  | Ok { body; _ } -> Alcotest.(check string) "next request works" "ok" body
  | Error e -> Alcotest.failf "subsequent request failed: %a" Smaws_Lib.Http.pp_http_failure e

(* More than 50 (the pool size) failed HTTP responses must not leak pool slots or deadlock. *)
let pool_survives_many_errors () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let listening =
    Eio.Net.listen ~sw ~backlog:64 ~reuse_addr:true (Eio.Stdenv.net env)
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, 0))
  in
  let port =
    match Eio.Net.listening_addr listening with `Tcp (_, port) -> port | _ -> assert false
  in
  let count = ref 0 in
  Eio.Fiber.fork_daemon ~sw (fun () ->
      Eio.Switch.run @@ fun server ->
      let rec serve () =
        Eio.Net.accept_fork ~sw:server listening ~on_error:ignore (fun flow _ ->
            ignore (read_request flow);
            incr count;
            if !count <= 55 then Eio.Flow.copy_string "NOT-HTTP\r\n\r\n" flow
            else Eio.Flow.copy_string "HTTP/1.1 200 OK\r\nContent-Length: 2\r\n\r\nok" flow);
        serve ()
      in
      serve ());
  let ctx = Smaws_eio.context ~timeout:2. ~sw env in
  let uri = Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/" port) in
  let req : Smaws_Lib.Operation.request = { method_ = `GET; uri; headers = []; body = `None } in
  for _ = 1 to 55 do
    match Smaws_Lib.Direct_run.Http_transport.send (Smaws_Lib.Direct.transport ctx) req with
    | Error _ -> ()
    | Ok _ -> Alcotest.fail "expected malformed response error"
  done;
  match Smaws_Lib.Direct_run.Http_transport.send (Smaws_Lib.Direct.transport ctx) req with
  | Ok { body; _ } -> Alcotest.(check string) "pool still healthy after 55 errors" "ok" body
  | Error e -> Alcotest.failf "pool deadlocked or broken: %a" Smaws_Lib.Http.pp_http_failure e

(* More than 50 stalled header timeouts must also release pool slots and never deadlock. *)
let pool_survives_stalled_headers () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let listening =
    Eio.Net.listen ~sw ~backlog:64 ~reuse_addr:true (Eio.Stdenv.net env)
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, 0))
  in
  let port =
    match Eio.Net.listening_addr listening with `Tcp (_, port) -> port | _ -> assert false
  in
  let count = ref 0 in
  Eio.Fiber.fork_daemon ~sw (fun () ->
      Eio.Switch.run @@ fun server ->
      let rec serve () =
        Eio.Net.accept_fork ~sw:server listening ~on_error:ignore (fun flow _ ->
            ignore (read_request flow);
            incr count;
            if !count <= 55 then Eio.Fiber.await_cancel ()
            else Eio.Flow.copy_string "HTTP/1.1 200 OK\r\nContent-Length: 2\r\n\r\nok" flow);
        serve ()
      in
      serve ());
  let ctx = Smaws_eio.context ~timeout:0.05 ~sw env in
  let uri = Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/" port) in
  let req : Smaws_Lib.Operation.request = { method_ = `GET; uri; headers = []; body = `None } in
  (* Run stalled requests in small parallel batches so the test completes quickly. *)
  for _ = 1 to 11 do
    Eio.Fiber.all
      (List.init 5 (fun _ () ->
           match Smaws_Lib.Direct_run.Http_transport.send (Smaws_Lib.Direct.transport ctx) req with
           | Error Smaws_Lib.Http.Timeout -> ()
           | Error e -> Alcotest.failf "expected Timeout, got %a" Smaws_Lib.Http.pp_http_failure e
           | Ok _ -> Alcotest.fail "expected Timeout"))
  done;
  match Smaws_Lib.Direct_run.Http_transport.send (Smaws_Lib.Direct.transport ctx) req with
  | Ok { body; _ } -> Alcotest.(check string) "pool healthy after 55 header timeouts" "ok" body
  | Error e ->
      Alcotest.failf "pool deadlocked after header timeouts: %a" Smaws_Lib.Http.pp_http_failure e

(* A server sending Connection: close and closing the socket: pool must detect is_closed and open
   a fresh connection for the next request. *)
let keep_alive_closed_by_server () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let listening =
    Eio.Net.listen ~sw ~backlog:4 ~reuse_addr:true (Eio.Stdenv.net env)
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, 0))
  in
  let port =
    match Eio.Net.listening_addr listening with `Tcp (_, port) -> port | _ -> assert false
  in
  Eio.Fiber.fork_daemon ~sw (fun () ->
      Eio.Switch.run @@ fun server ->
      let rec serve () =
        Eio.Net.accept_fork ~sw:server listening ~on_error:ignore (fun flow _ ->
            ignore (read_request flow);
            Eio.Flow.copy_string
              "HTTP/1.1 200 OK\r\nConnection: close\r\nContent-Length: 2\r\n\r\nok" flow;
            Eio.Flow.close flow);
        serve ()
      in
      serve ());
  let ctx = Smaws_eio.context ~timeout:2. ~sw env in
  let uri = Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/" port) in
  let req : Smaws_Lib.Operation.request = { method_ = `GET; uri; headers = []; body = `None } in
  for i = 1 to 3 do
    match Smaws_Lib.Direct_run.Http_transport.send (Smaws_Lib.Direct.transport ctx) req with
    | Ok { body; _ } -> Alcotest.(check string) (Printf.sprintf "request %d" i) "ok" body
    | Error e -> Alcotest.failf "request %d failed: %a" i Smaws_Lib.Http.pp_http_failure e
  done

let rejects_non_http_scheme () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let http = Smaws_Lib.Context.http (Smaws_eio.context ~sw env) in
  match Smaws_eio.Client.request ~method_:`GET ~uri:(Uri.of_string "ftp://127.0.0.1/x") http with
  | Error (Smaws_Lib.Http.InvalidUri _) -> ()
  | Error e -> Alcotest.failf "expected InvalidUri, got %a" Smaws_Lib.Http.pp_http_failure e
  | Ok _ -> Alcotest.fail "expected InvalidUri for ftp scheme"

(* H1: a transient AuthError inside the Eio credential mutex must not poison the mutex. *)
let credential_mutex_recovers_after_error () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let listening =
    Eio.Net.listen ~sw ~backlog:4 ~reuse_addr:true (Eio.Stdenv.net env)
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, 0))
  in
  let port =
    match Eio.Net.listening_addr listening with `Tcp (_, port) -> port | _ -> assert false
  in
  let calls = ref 0 in
  let creds_json =
    {|{"AccessKeyId":"AKIAOK","SecretAccessKey":"secret","Token":"tok","Expiration":"2035-01-01T00:00:00Z"}|}
  in
  Eio.Fiber.fork_daemon ~sw (fun () ->
      Eio.Switch.run @@ fun server ->
      let rec serve () =
        Eio.Net.accept_fork ~sw:server listening ~on_error:ignore (fun flow _ ->
            ignore (read_request flow);
            incr calls;
            if !calls = 1 then
              Eio.Flow.copy_string
                "HTTP/1.1 500 Internal Server Error\r\n\
                 Content-Length: 4\r\n\
                 Connection: close\r\n\
                 \r\n\
                 fail"
                flow
            else
              Eio.Flow.copy_string
                (Printf.sprintf
                   "HTTP/1.1 200 OK\r\nContent-Length: %d\r\nConnection: close\r\n\r\n%s"
                   (String.length creds_json) creds_json)
                flow);
        serve ()
      in
      serve ());
  let overrides =
    [
      ("AWS_ACCESS_KEY_ID", "");
      ("AWS_SECRET_ACCESS_KEY", "");
      ("AWS_CONFIG_FILE", "/nonexistent/config");
      ("AWS_SHARED_CREDENTIALS_FILE", "/nonexistent/credentials");
      ("HOME", "/nonexistent");
      ("AWS_EC2_METADATA_DISABLED", "true");
      ("AWS_CONTAINER_CREDENTIALS_FULL_URI", Printf.sprintf "http://127.0.0.1:%d/creds" port);
    ]
  in
  let saved = List.map (fun (k, _) -> (k, Sys.getenv_opt k)) overrides in
  List.iter (fun (k, v) -> Unix.putenv k v) overrides;
  Fun.protect
    ~finally:(fun () ->
      List.iter (fun (k, prev) -> Unix.putenv k (Option.value prev ~default:"")) saved)
    (fun () ->
      let ctx = Smaws_eio.context ~sw env in
      (match Smaws_Lib.Context.credentials ctx () with
      | _ -> Alcotest.fail "expected AuthError on first credential fetch"
      | exception Smaws_Lib.Auth.AuthError _ -> ());
      let auth = Smaws_Lib.Context.credentials ctx () in
      Alcotest.(check string) "recovered after AuthError" "AKIAOK" auth.access_key_id)

(* H3: a caller cancelled while waiting for a pool slot must not send a zombie request once a
   slot frees up. *)
let no_zombie_request_after_cancel () =
  Eio_main.run @@ fun env ->
  Eio.Switch.run @@ fun sw ->
  let listening =
    Eio.Net.listen ~sw ~backlog:64 ~reuse_addr:true (Eio.Stdenv.net env)
      (`Tcp (Eio.Net.Ipaddr.V4.loopback, 0))
  in
  let port =
    match Eio.Net.listening_addr listening with `Tcp (_, port) -> port | _ -> assert false
  in
  let received = ref 0 in
  let release, resolve_release = Eio.Promise.create () in
  let all_busy, resolve_all_busy = Eio.Promise.create () in
  Eio.Fiber.fork_daemon ~sw (fun () ->
      Eio.Switch.run @@ fun server ->
      let rec serve () =
        Eio.Net.accept_fork ~sw:server listening ~on_error:ignore (fun flow _ ->
            let rec loop () =
              ignore (read_request flow);
              incr received;
              if !received = 50 then ignore (Eio.Promise.try_resolve resolve_all_busy ());
              Eio.Promise.await release;
              Eio.Flow.copy_string "HTTP/1.1 200 OK\r\nContent-Length: 2\r\n\r\nok" flow;
              loop ()
            in
            loop ());
        serve ()
      in
      serve ());
  let http = Smaws_Lib.Context.http (Smaws_eio.context ~timeout:5. ~sw env) in
  let uri = Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/" port) in
  Eio.Fiber.all
    (List.init 50 (fun _ () ->
         match Smaws_eio.Client.request ~method_:`GET ~uri http with
         | Ok (_, body) -> ignore (Smaws_eio.Client.Body.to_string body)
         | Error e -> Alcotest.failf "occupant failed: %a" Smaws_Lib.Http.pp_http_failure e)
    @ [
        (fun () ->
          Eio.Promise.await all_busy;
          (* 51st request waits for a pool slot, then is cancelled before the slot opens. *)
          (match
             Eio.Time.with_timeout (Eio.Stdenv.clock env) 0.05 (fun () ->
                 ignore (Smaws_eio.Client.request ~method_:`GET ~uri http);
                 Ok ())
           with
          | Error `Timeout -> ()
          | Ok () -> Alcotest.fail "expected 51st request to time out waiting for pool");
          Eio.Promise.resolve resolve_release ());
      ]);
  Eio.Time.sleep (Eio.Stdenv.clock env) 0.05;
  Alcotest.(check int) "no zombie 51st request sent" 50 !received

let () =
  Alcotest.run "Eio HTTP client"
    [
      ( "plain HTTP",
        [
          Alcotest.test_case "local endpoint" `Quick plain_http;
          Alcotest.test_case "invalid uri" `Quick invalid_uri;
          Alcotest.test_case "rejects non-http scheme" `Quick rejects_non_http_scheme;
          Alcotest.test_case "failure is contained" `Quick failure_is_contained;
          Alcotest.test_case "timeout" `Quick (fun () -> try timeout () with Exit -> ());
          Alcotest.test_case "body timeout" `Quick body_timeout;
          Alcotest.test_case "pool survives many errors" `Quick pool_survives_many_errors;
          Alcotest.test_case "pool survives stalled headers" `Quick pool_survives_stalled_headers;
          Alcotest.test_case "keep-alive closed by server" `Quick keep_alive_closed_by_server;
          Alcotest.test_case "credential mutex recovers after error" `Quick
            credential_mutex_recovers_after_error;
          Alcotest.test_case "no zombie request after cancel" `Quick no_zombie_request_after_cancel;
          Alcotest.test_case "exit with keep-alive connections" `Quick
            (switch_finishes ~answer:true);
          Alcotest.test_case "exit after a timed-out request" `Quick (switch_finishes ~answer:false);
        ] );
    ]
