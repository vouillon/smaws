open Smaws_Lib

(* ---- The pure state machines ---- *)

let kind =
  Alcotest.testable
    (fun fmt k ->
      Fmt.string fmt
        (match k with
        | Retry.Not_retryable -> "not retryable"
        | Transient { timeout } -> if timeout then "transient (timeout)" else "transient"
        | Throttling -> "throttling"))
    ( = )

let classification () =
  let check name expected ?modelled ~status ~error_code () =
    Alcotest.check kind name expected (Retry.classify ?modelled ~status ~error_code ())
  in
  check "503" (Transient { timeout = false }) ~status:(Some 503) ~error_code:None ();
  check "500" (Transient { timeout = false }) ~status:(Some 500) ~error_code:None ();
  check "429" Throttling ~status:(Some 429) ~error_code:None ();
  check "throttling code" Throttling ~status:(Some 400) ~error_code:(Some "ThrottlingException") ();
  check "DynamoDB throughput" Throttling ~status:(Some 400)
    ~error_code:(Some "ProvisionedThroughputExceededException") ();
  check "request timeout code"
    (Transient { timeout = false })
    ~status:(Some 400) ~error_code:(Some "RequestTimeout") ();
  check "validation" Not_retryable ~status:(Some 400) ~error_code:(Some "ValidationException") ();
  check "not found" Not_retryable ~status:(Some 404) ~error_code:None ();
  check "modelled transient"
    (Transient { timeout = false })
    ~modelled:[ ("InternalServerException", false) ]
    ~status:(Some 400) ~error_code:(Some "InternalServerException") ();
  check "modelled throttling" Throttling
    ~modelled:[ ("SlowDownPlease", true) ]
    ~status:(Some 400) ~error_code:(Some "SlowDownPlease") ()

let backoff () =
  let retry value = Retry.create ~random:(fun () -> value) ~mode:Standard ~max_attempts:5 () in
  Alcotest.(check (float 1e-9)) "first retry, up to 1 s" 0.5 (Retry.backoff (retry 0.5) ~retry:1);
  Alcotest.(check (float 1e-9)) "third retry, up to 4 s" 2. (Retry.backoff (retry 0.5) ~retry:3);
  Alcotest.(check (float 1e-9)) "capped before jitter" 19.8 (Retry.backoff (retry 0.99) ~retry:10);
  Alcotest.(check (float 1e-9)) "uniform below cap" 10. (Retry.backoff (retry 0.5) ~retry:10);
  Alcotest.(check (float 1e-9))
    "large retry does not produce NaN" 0.
    (Retry.backoff (retry 0.) ~retry:2000)

let quota () =
  let q = Retry.Quota.create () in
  let rec drain n =
    match Retry.Quota.acquire q (Transient { timeout = false }) with
    | Some _ -> drain (n + 1)
    | None -> n
  in
  Alcotest.(check int) "100 retries exhaust the budget" 100 (drain 0);
  Retry.Quota.release q ~cost:(Some 5);
  Alcotest.(check (option int))
    "a successful retry refunds its cost" (Some 5)
    (Retry.Quota.acquire q (Transient { timeout = false }));
  Retry.Quota.release q ~cost:(Some 5);
  Alcotest.(check (option int))
    "a timeout costs 10" None
    (Retry.Quota.acquire q (Transient { timeout = true }));
  let q = Retry.Quota.create () in
  Retry.Quota.release q ~cost:None;
  Alcotest.(check int) "never above the initial budget" 500 q.available

let rate_limiter () =
  let limiter = Retry.Rate_limiter.create ~now:0. in
  Alcotest.(check (float 0.)) "off until throttled" 0. (Retry.Rate_limiter.acquire limiter ~now:0.1);
  (* Ten successful requests a second for a while, then a throttle. *)
  for i = 1 to 40 do
    Retry.Rate_limiter.update limiter ~now:(Float.of_int i /. 10.) ~throttled:false
  done;
  let measured = limiter.measured_tx_rate in
  Retry.Rate_limiter.update limiter ~now:4.05 ~throttled:true;
  Alcotest.(check bool) "enabled" true limiter.enabled;
  Alcotest.(check bool)
    "fill rate cut by beta" true
    (limiter.fill_rate <= Float.max (measured *. 0.7) 0.5 +. 1e-9);
  let waits = List.init 20 (fun _ -> Retry.Rate_limiter.acquire limiter ~now:4.1) in
  Alcotest.(check bool)
    "callers wait once the bucket is empty" true
    (List.exists (fun d -> d > 0.) waits);
  (* Backward wall-clock jump (NTP) must not make capacity wildly negative. *)
  let before = limiter.current_capacity in
  ignore (Retry.Rate_limiter.acquire limiter ~now:1.0);
  Alcotest.(check bool)
    "no huge negative jump on backward clock" true
    (limiter.current_capacity >= before -. 1. -. 1e-9)

(* ---- The runner's retry loop, over a scripted transport ---- *)

let responses : (Operation.response, Http.http_failure) result list ref = ref []
let sent : Operation.request list ref = ref []
let slept : float list ref = ref []
let clock = ref 1_700_000_000.

module Scripted = struct
  type t = unit

  let send () request =
    sent := request :: !sent;
    clock := !clock +. 1.;
    match !responses with
    | next :: rest ->
        responses := rest;
        next
    | [] -> Ok { Operation.status = 200; headers = []; body = "{}" }

  let sleep () seconds =
    slept := seconds :: !slept;
    clock := !clock +. seconds
end

module Run = Runner.Make (Direct.Identity) (Scripted)

let reply ?(headers = []) status body = Ok { Operation.status; headers; body }

let service : Service.descriptor =
  {
    namespace = "example";
    endpointPrefix = "example";
    version = "2024-01-01";
    protocol = AwsJson_1_0;
    endpoint_resolver = None;
    query_compatible = false;
  }

let operation =
  Protocols.AwsJson.operation
    ~endpoint_params:(fun _ -> [])
    ~input_serializer:Fun.id ~shape_name:"Example.Do" ~service
    ~output_deserializer:(fun _ _ -> "done")
    ~error_deserializer:(fun json _ ->
      match json with
      | `Assoc fields -> (
          match List.assoc_opt "__type" fields with
          | Some (`String name) -> `Modelled name
          | _ -> `Unknown)
      | _ -> `Unknown)

let config ?(mode = Retry.Standard) ?(max_attempts = 3) () =
  Config.make ~retry_mode:mode ~max_attempts ~resolveRegion:(fun () -> "eu-west-1") ()

let credentials () = Ok (Auth.make ~access_key_id:"AKID" ~secret_access_key:"s" ())

let run ?retry ?(operation = operation) ?(config = config ()) script =
  responses := script;
  sent := [];
  slept := [];
  let retry =
    match retry with
    | Some r -> r
    | None ->
        Retry.create
          ~random:(fun () -> 0.5)
          ~mode:config.retry_mode ~max_attempts:config.max_attempts ()
  in
  Run.call ~retry () ~config ~credentials
    ~now:(fun () -> !clock)
    operation
    (`Assoc [ ("x", `Int 1) ])

let error name = reply 400 (Printf.sprintf {|{"__type":"%s"}|} name)
let attempts () = List.length !sent

let transient_then_success () =
  (match run [ reply 503 ""; reply 503 ""; reply 200 "{}" ] with
  | Ok _ -> ()
  | Error _ -> Alcotest.fail "expected success after retries");
  Alcotest.(check int) "three attempts" 3 (attempts ());
  Alcotest.(check (list (float 1e-9))) "full-jitter backoffs" [ 0.5; 1.0 ] (List.rev !slept);
  let bodies = List.map (fun (r : Operation.request) -> Operation.payload r.body) !sent in
  Alcotest.(check int) "same body every time" 1 (List.length (List.sort_uniq compare bodies));
  let dates = List.map (fun (r : Operation.request) -> List.assoc "X-Amz-Date" r.headers) !sent in
  Alcotest.(check int) "re-signed every time" 3 (List.length (List.sort_uniq compare dates))

let not_retried () =
  ignore (run [ error "ValidationException" ]);
  Alcotest.(check int) "client errors are not retried" 1 (attempts ())

let throttling_retried () =
  ignore (run [ error "ThrottlingException"; reply 200 "{}" ]);
  Alcotest.(check int) "throttling is retried" 2 (attempts ())

let modelled_retryable () =
  let operation = Operation.with_retryable_errors [ ("ShardBusy", false) ] operation in
  ignore (run ~operation [ error "ShardBusy"; reply 200 "{}" ]);
  Alcotest.(check int) "@retryable errors are retried" 2 (attempts ())

let max_attempts () =
  (match run ~config:(config ~max_attempts:2 ()) [ reply 503 ""; reply 503 ""; reply 503 "" ] with
  | Error _ -> ()
  | Ok _ -> Alcotest.fail "expected the last error");
  Alcotest.(check int) "stops at max_attempts" 2 (attempts ());
  ignore (run ~config:(config ~max_attempts:1 ()) [ reply 503 "" ]);
  Alcotest.(check int) "max_attempts 1 disables retries" 1 (attempts ())

let timeouts () =
  let retry = Retry.create ~random:(fun () -> 0.5) ~mode:Standard ~max_attempts:3 () in
  (match run ~retry [ Error Http.Timeout; reply 200 "{}" ] with
  | Ok _ -> ()
  | Error _ -> Alcotest.fail "expected success");
  Alcotest.(check int) "a timeout is retried" 2 (attempts ());
  Alcotest.(check int) "a successful retry refunds its 10 tokens" 500 retry.quota.available

let quota_exhausted () =
  let retry = Retry.create ~random:(fun () -> 0.5) ~mode:Standard ~max_attempts:3 () in
  retry.quota.available <- 0;
  ignore (run ~retry [ reply 503 ""; reply 200 "{}" ]);
  Alcotest.(check int) "no retry without quota" 1 (attempts ())

let adaptive () =
  let config = config ~mode:Adaptive () in
  let retry =
    Retry.create ~random:(fun () -> 0.) ~now:(fun () -> !clock) ~mode:Adaptive ~max_attempts:3 ()
  in
  ignore (run ~retry ~config [ error "ThrottlingException"; reply 200 "{}" ]);
  Alcotest.(check int) "retried" 2 (attempts ());
  Alcotest.(check bool) "rate limiter enabled" true (Option.get retry.limiter).enabled;
  Alcotest.(check bool)
    "the retry waited for the rate limiter" true
    (List.exists (fun d -> d > 0.) !slept)

let permanent_transport_not_retried () =
  ignore (run [ Error (Http.InvalidUri (Uri.of_string "/bad")); reply 200 "{}" ]);
  Alcotest.(check int) "InvalidUri is not retried" 1 (attempts ());
  ignore (run [ Error Http.NoSupportedProtocol; reply 200 "{}" ]);
  Alcotest.(check int) "NoSupportedProtocol is not retried" 1 (attempts ())

let () =
  Alcotest.run "Retries"
    [
      ( "policy",
        [
          Alcotest.test_case "classification" `Quick classification;
          Alcotest.test_case "backoff" `Quick backoff;
          Alcotest.test_case "quota" `Quick quota;
          Alcotest.test_case "adaptive rate limiter" `Quick rate_limiter;
        ] );
      ( "runner",
        [
          Alcotest.test_case "transient then success" `Quick transient_then_success;
          Alcotest.test_case "client errors" `Quick not_retried;
          Alcotest.test_case "permanent transport errors" `Quick permanent_transport_not_retried;
          Alcotest.test_case "throttling" `Quick throttling_retried;
          Alcotest.test_case "@retryable" `Quick modelled_retryable;
          Alcotest.test_case "max attempts" `Quick max_attempts;
          Alcotest.test_case "timeouts" `Quick timeouts;
          Alcotest.test_case "quota exhausted" `Quick quota_exhausted;
          Alcotest.test_case "adaptive mode" `Quick adaptive;
        ] );
    ]
