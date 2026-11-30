open Smaws_Lib
open Lwt.Syntax

(* A raw TCP server on a random local port: it records the bytes of one request, then answers
   with [response] (or never answers, when [response] is [None]). *)
let serve ?response () =
  let socket = Lwt_unix.socket Unix.PF_INET Unix.SOCK_STREAM 0 in
  Lwt_unix.setsockopt socket Unix.SO_REUSEADDR true;
  let* () = Lwt_unix.bind socket (Unix.ADDR_INET (Unix.inet_addr_loopback, 0)) in
  Lwt_unix.listen socket 1;
  let port = match Lwt_unix.getsockname socket with Unix.ADDR_INET (_, p) -> p | _ -> 0 in
  let received, resolve = Lwt.wait () in
  Lwt.async (fun () ->
      let* client, _ = Lwt_unix.accept socket in
      let buffer = Buffer.create 1024 and chunk = Bytes.create 1024 in
      let complete () =
        let s = Buffer.contents buffer in
        match Str.search_forward (Str.regexp_string "\r\n\r\n") s 0 with
        | header_end ->
            let length =
              match
                Str.search_forward (Str.regexp_case_fold "content-length: *\\([0-9]+\\)") s 0
              with
              | _ -> int_of_string (Str.matched_group 1 s)
              | exception Not_found -> 0
            in
            String.length s >= header_end + 4 + length
        | exception Not_found -> false
      in
      let rec read () =
        let* n = Lwt_unix.read client chunk 0 (Bytes.length chunk) in
        Buffer.add_subbytes buffer chunk 0 n;
        if n = 0 || complete () then Lwt.return_unit else read ()
      in
      let* () = read () in
      Lwt.wakeup resolve (Buffer.contents buffer);
      match response with
      | None -> fst (Lwt.wait ())
      | Some response ->
          let* _ = Lwt_unix.write_string client response 0 (String.length response) in
          Lwt_unix.close client);
  Lwt.return (port, received)

let reply body =
  Printf.sprintf
    "HTTP/1.1 200 OK\r\n\
     Content-Length: %d\r\n\
     x-amzn-requestid: req-7\r\n\
     Connection: close\r\n\
     \r\n\
     %s"
    (String.length body) body

let config port =
  Config.make
    ~endpoint:
      { uri = Some (Uri.of_string (Printf.sprintf "http://127.0.0.1:%d" port)); headers = None }
    ~resolveRegion:(fun () -> "eu-west-1")
    ~max_attempts:1 ()

let credentials () =
  Lwt.return (Ok (Auth.make ~access_key_id:"AKID" ~secret_access_key:"secret" ()))

let lines request = String.split_on_char '\n' request |> List.map String.trim

let header_values name request =
  let prefix = String.lowercase_ascii name ^ ":" in
  lines request
  |> List.filter_map (fun line ->
      let lower = String.lowercase_ascii line in
      if String.starts_with ~prefix lower then
        Some
          (String.trim
             (String.sub line (String.length prefix) (String.length line - String.length prefix)))
      else None)

let body_of request =
  let i = Str.search_forward (Str.regexp_string "\r\n\r\n") request 0 in
  String.sub request (i + 4) (String.length request - i - 4)

let generated_operation_wire_form () =
  let* port, received = serve ~response:(reply {|{"Item":{"id":{"S":"42"}}}|}) () in
  let ctx = Smaws_lwt.make ~config:(config port) ~credentials ~timeout:5. () in
  let module DynamoDB = Smaws_Client_DynamoDB in
  let input = DynamoDB.make_get_item_input ~table_name:"Things" ~key:[ ("id", S "42") ] () in
  let* result = Smaws_lwt.call ctx DynamoDB.GetItem.operation input in
  (match result with
  | Ok { response; metadata } ->
      Alcotest.(check bool)
        "item parsed" true
        (match response.item with Some [ ("id", S "42") ] -> true | _ -> false);
      Alcotest.(check (option string)) "request id" (Some "req-7") metadata.request_id
  | Error (e, _) -> Alcotest.failf "call failed: %s" (DynamoDB.GetItem.error_to_string e));
  let* request = received in
  Alcotest.(check string) "request line" "POST / HTTP/1.1" (List.hd (lines request));
  Alcotest.(check (list string))
    "one Host header, with the port"
    [ Printf.sprintf "127.0.0.1:%d" port ]
    (header_values "host" request);
  Alcotest.(check (list string))
    "no chunked encoding" []
    (header_values "transfer-encoding" request);
  let body = body_of request in
  Alcotest.(check (list string))
    "content-length"
    [ string_of_int (String.length body) ]
    (header_values "content-length" request);
  Alcotest.(check bool) "body" true (String.length body > 0 && body.[0] = '{');
  List.iter
    (fun name ->
      Alcotest.(check int) (name ^ " sent once") 1 (List.length (header_values name request)))
    [ "authorization"; "x-amz-date"; "x-amz-target"; "content-type" ];
  Alcotest.(check (list string))
    "target" [ "DynamoDB_20120810.GetItem" ]
    (header_values "x-amz-target" request);
  Lwt.return_unit

let timeout () =
  let* port, _ = serve () in
  let ctx = Smaws_lwt.make ~config:(config port) ~credentials ~timeout:0.5 () in
  let started = Unix.gettimeofday () in
  let* result =
    Smaws_lwt.request ctx Smaws_Client_DynamoDB.ListTables.operation
      (Smaws_Client_DynamoDB.make_list_tables_input ())
  in
  let elapsed = Unix.gettimeofday () -. started in
  (match result with
  | Error (`HttpError Http.Timeout) -> ()
  | Error _ -> Alcotest.fail "expected a timeout error"
  | Ok _ -> Alcotest.fail "expected an error");
  Alcotest.(check bool) "bounded by the timeout" true (elapsed < 2.);
  Lwt.return_unit

let refused () =
  (* Bind then close a socket, so nothing listens on its port. *)
  let socket = Unix.socket Unix.PF_INET Unix.SOCK_STREAM 0 in
  Unix.bind socket (Unix.ADDR_INET (Unix.inet_addr_loopback, 0));
  let port = match Unix.getsockname socket with Unix.ADDR_INET (_, p) -> p | _ -> 0 in
  Unix.close socket;
  let ctx = Smaws_lwt.make ~config:(config port) ~credentials ~timeout:5. () in
  let* result =
    Smaws_lwt.request ctx Smaws_Client_DynamoDB.ListTables.operation
      (Smaws_Client_DynamoDB.make_list_tables_input ())
  in
  (match result with
  | Error (`HttpError (Http.HttpException _)) -> ()
  | _ -> Alcotest.fail "expected an HttpError");
  Lwt.return_unit

module Lwt_io_instance = struct
  type 'a t = 'a Lwt.t

  let return = Lwt.return
  let bind = Lwt.bind
end

module Unused_transport = struct
  type t = unit

  let send () _ = Lwt.return (Error (Http.ProtocolError "unused"))
  let sleep () _ = Lwt.return_unit
end

module R = Runner.Make (Lwt_io_instance) (Unused_transport)

(* Two callers racing on an expiring credential share one refresh. *)
let shared_refresh () =
  let fetches = ref 0 and release, wake = Lwt.wait () in
  let clock = ref 0. in
  let provider () =
    incr fetches;
    let* () = release in
    Lwt.return
      (Ok
         (Auth.make ~expiration:(!clock +. 1000.) ~access_key_id:(string_of_int !fetches)
            ~secret_access_key:"s" ()))
  in
  let cached = R.cached ~now:(fun () -> !clock) provider in
  let first = cached () and second = cached () in
  Lwt.wakeup wake ();
  let* first = first and* second = second in
  Alcotest.(check int) "one fetch for two callers" 1 !fetches;
  (match (first, second) with
  | Ok a, Ok b -> Alcotest.(check string) "same credentials" a.access_key_id b.access_key_id
  | _ -> Alcotest.fail "expected credentials");
  clock := 900.;
  let* third = cached () in
  Alcotest.(check int) "refreshed again once expiring" 2 !fetches;
  (match third with
  | Ok c -> Alcotest.(check string) "new credentials" "2" c.access_key_id
  | Error m -> Alcotest.fail m);
  Lwt.return_unit

(* A server answering each connection with the next of [replies], counting requests. *)
let serve_replies replies =
  let socket = Lwt_unix.socket Unix.PF_INET Unix.SOCK_STREAM 0 in
  Lwt_unix.setsockopt socket Unix.SO_REUSEADDR true;
  let* () = Lwt_unix.bind socket (Unix.ADDR_INET (Unix.inet_addr_loopback, 0)) in
  Lwt_unix.listen socket 4;
  let port = match Lwt_unix.getsockname socket with Unix.ADDR_INET (_, p) -> p | _ -> 0 in
  let count = ref 0 in
  let rec loop = function
    | [] -> Lwt.return_unit
    | reply :: rest ->
        let* client, _ = Lwt_unix.accept socket in
        let buffer = Bytes.create 4096 in
        let* _ = Lwt_unix.read client buffer 0 4096 in
        incr count;
        let* _ = Lwt_unix.write_string client reply 0 (String.length reply) in
        let* () = Lwt_unix.close client in
        loop rest
  in
  Lwt.async (fun () -> loop replies);
  Lwt.return (port, count)

let unavailable =
  "HTTP/1.1 503 Service Unavailable\r\nContent-Length: 0\r\nConnection: close\r\n\r\n"

(* A 503 then a success, over the wire: the generated operation is retried after a real wait. *)
let retried_over_the_wire () =
  let* port, count = serve_replies [ unavailable; reply {|{"TableNames":["t"]}|} ] in
  let config =
    Config.make
      ~endpoint:
        { uri = Some (Uri.of_string (Printf.sprintf "http://127.0.0.1:%d" port)); headers = None }
      ~resolveRegion:(fun () -> "eu-west-1")
      ~max_attempts:3 ()
  in
  let ctx = Smaws_lwt.make ~config ~credentials ~timeout:5. () in
  let* result =
    Smaws_lwt.request ctx Smaws_Client_DynamoDB.ListTables.operation
      (Smaws_Client_DynamoDB.make_list_tables_input ())
  in
  (match result with
  | Ok output -> Alcotest.(check (option (list string))) "tables" (Some [ "t" ]) output.table_names
  | Error e ->
      Alcotest.failf "expected success: %s" (Smaws_Client_DynamoDB.ListTables.error_to_string e));
  Alcotest.(check int) "two requests" 2 !count;
  Lwt.return_unit

(* Two pages over the wire, as an Lwt_seq.t. *)
let pages_over_the_wire () =
  let* port, count =
    serve_replies
      [
        reply {|{"TableNames":["a"],"LastEvaluatedTableName":"a"}|}; reply {|{"TableNames":["b"]}|};
      ]
  in
  let config =
    Config.make
      ~endpoint:
        { uri = Some (Uri.of_string (Printf.sprintf "http://127.0.0.1:%d" port)); headers = None }
      ~resolveRegion:(fun () -> "eu-west-1")
      ~max_attempts:1 ()
  in
  let ctx = Smaws_lwt.make ~config ~credentials ~timeout:5. () in
  let* pages =
    Smaws_lwt.pages ctx Smaws_Client_DynamoDB.ListTables.paginator
      (Smaws_Client_DynamoDB.make_list_tables_input ())
    |> Lwt_seq.to_list
  in
  Alcotest.(check (list string))
    "tables" [ "a"; "b" ]
    (List.concat_map
       (function
         | Ok output -> Smaws_Client_DynamoDB.ListTables.items output | Error _ -> [ "<error>" ])
       pages);
  Alcotest.(check int) "two requests" 2 !count;
  Lwt.return_unit

(* Cancelling an in-flight Lwt request must propagate Lwt.Canceled rather than swallowing it into
   Error (HttpException Lwt.Canceled). *)
let cancel_propagates () =
  let* port, _ = serve () in
  let ctx = Smaws_lwt.make ~credentials ~timeout:10. () in
  let req : Operation.request =
    {
      method_ = `GET;
      uri = Uri.of_string (Printf.sprintf "http://127.0.0.1:%d/" port);
      headers = [];
      body = `None;
    }
  in
  let p = Smaws_lwt.send ctx req in
  let* () = Lwt_unix.sleep 0.05 in
  Lwt.cancel p;
  Lwt.catch
    (fun () ->
      let* _ = p in
      Alcotest.fail "expected Lwt.Canceled")
    (function Lwt.Canceled -> Lwt.return_unit | exn -> Lwt.fail exn)

(* Smaws_lwt.Run.cached must recover after an async rejection instead of getting stuck forever. *)
let cached_recovers_from_async_rejection () =
  let attempts = ref 0 in
  let provider () =
    incr attempts;
    let* () = Lwt.pause () in
    if !attempts = 1 then Lwt.fail_with "transient async crash"
    else
      Lwt.return
        (Ok (Auth.make ~expiration:1_000_000. ~access_key_id:"RECOVERED" ~secret_access_key:"s" ()))
  in
  let cached = Smaws_lwt.Run.cached ~now:(fun () -> 0.) provider in
  let* failed =
    Lwt.catch
      (fun () ->
        let* _ = cached () in
        Lwt.return false)
      (function Failure _ -> Lwt.return true | exn -> Lwt.fail exn)
  in
  Alcotest.(check bool) "first call rejected" true failed;
  let* second = cached () in
  (match second with
  | Ok c -> Alcotest.(check string) "recovered on next call" "RECOVERED" c.access_key_id
  | Error m -> Alcotest.fail m);
  Lwt.return_unit

let () =
  let lwt f () = Lwt_main.run (f ()) in
  Alcotest.run "smaws-lwt"
    [
      ( "transport",
        [
          Alcotest.test_case "generated operation, wire form" `Quick
            (lwt generated_operation_wire_form);
          Alcotest.test_case "timeout" `Quick (lwt timeout);
          Alcotest.test_case "connection refused" `Quick (lwt refused);
          Alcotest.test_case "concurrent refreshes are shared" `Quick (lwt shared_refresh);
          Alcotest.test_case "retried over the wire" `Quick (lwt retried_over_the_wire);
          Alcotest.test_case "pages over the wire" `Quick (lwt pages_over_the_wire);
          Alcotest.test_case "cancel propagates Lwt.Canceled" `Quick (lwt cancel_propagates);
          Alcotest.test_case "cached recovers after async rejection" `Quick
            (lwt cached_recovers_from_async_rejection);
        ] );
    ]
