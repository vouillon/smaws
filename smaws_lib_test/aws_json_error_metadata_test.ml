(** Regression test: AWS JSON error responses carry the request id from [x-amzn-requestid] (or
    [x-amz-request-id]) in the error tuple metadata. *)

let config : Smaws_Lib.Config.t =
  {
    resolveRegion = (fun () -> "us-east-1");
    endpoint = None;
    use_fips = false;
    use_dual_stack = false;
    account_id_endpoint_mode = Preferred;
    sts_use_global_endpoint = false;
    retry_mode = Standard;
    max_attempts = 1;
  }

let run env =
  let open Smaws_Lib in
  let open Model_tests_protocols.Json in
  Eio.Switch.run ~name:"smaws-json-error-metadata-test" @@ fun sw ->
  let module Mock = (val Smaws_Test_Support_Lib.Http_mock.create_http_mock ()) in
  let http_type = (module Mock : Http.Client with type t = Mock.t) in
  let ctx =
    Context.make ~config ~credentials:Smaws_Test_Support_Lib.Config.credentials ~http_type ()
  in
  Mock.mock_response ~status:400
    ~headers:[ ("x-amzn-requestid", "req-json-1") ]
    ~body:({|{"__type": "com.amazonaws.jsonprotocol#InvalidGreeting", "message": "boom"}|} : string)
    ();
  match GreetingWithErrors.request_with_metadata ctx () with
  | Ok _ -> Alcotest.fail "expected an error response"
  | Error (error, metadata) ->
      (Alcotest.(check (option string))
         "request_id from x-amzn-requestid header" (Some "req-json-1") metadata.Response.request_id;
       (* The exact variant depends on the generated error model; just ensure
         it is an AWS service error so the test remains focused on metadata. *)
       match error with
       | `AWSServiceError { _type = { name = "InvalidGreeting"; _ }; message } ->
           Alcotest.(check (option string)) "error message" (Some "boom") message
       | `InvalidGreeting _ -> Alcotest.(check bool) "specific error variant present" true true
       | _ -> Alcotest.fail "unexpected error variant");

      (* Non-JSON 503 proxy page must return Error (`JsonParseError (SyntaxError _)) instead of raising
     Yojson.Json_error, and Runner.call must retry it. *)
      let attempts = ref 0 in
      let module Scripted = struct
        type t = unit

        let sleep () _ = ()

        let send () _ =
          incr attempts;
          if !attempts = 1 then
            Ok
              Operation.
                { status = 503; headers = []; body = "<html>503 Service Unavailable</html>" }
          else Ok Operation.{ status = 200; headers = []; body = "{}" }
      end in
      let module Run = Runner.Make (Direct.Identity) (Scripted) in
      let retry_config = { config with max_attempts = 2 } in
      (match
         Run.call () ~config:retry_config
           ~credentials:(fun () -> Ok (Smaws_Test_Support_Lib.Config.credentials ()))
           ~now:Unix.gettimeofday GreetingWithErrors.operation ()
       with
      | Ok _ -> Alcotest.(check int) "retried after HTML 503" 2 !attempts
      | Error (e, _) ->
          Alcotest.failf "expected retry to succeed, got %s" (GreetingWithErrors.error_to_string e));

      (* Json primitive edge cases: int-as-float, 64-bit long as JSON number, BigDecimal scientific
     notation, http-date invalid input caught cleanly, bool error message. *)
      let open Json.DeserializeHelpers in
      Alcotest.(check (float 0.)) "int as float" 42. (float_of_yojson (`Int 42) [ "$" ]);
      Alcotest.(check (float 0.)) "int as double" 0. (double_of_yojson (`Int 0) [ "$" ]);
      let max_long_json = Json.SerializeHelpers.long_to_yojson Int64.max_int in
      Alcotest.(check string)
        "Int64.max_int serialized as JSON number" (Int64.to_string Int64.max_int)
        (Yojson.Safe.to_string max_long_json);
      Alcotest.(check int64)
        "Int64.max_int round-trips" Int64.max_int
        (long_of_yojson max_long_json [ "$" ]);
      Alcotest.(check string)
        "BigDecimal scientific notation" "0.00001"
        (CoreTypes.BigDecimal.to_string (CoreTypes.BigDecimal.of_string "1e-05"));
      Alcotest.(check string)
        "BigDecimal positive exponent" "-1500"
        (CoreTypes.BigDecimal.to_string (CoreTypes.BigDecimal.of_string "-1.5E+3"));
      Alcotest.(check string)
        "BigDecimal from OCaml Float.to_string" "1"
        (CoreTypes.BigDecimal.to_string (big_decimal_of_yojson (`Float 1.0) [ "$" ]));
      (match deserialize_res timestamp_http_date_of_yojson (`String "not a date") with
      | Error (CustomError _) -> ()
      | _ -> Alcotest.fail "expected CustomError for invalid http-date");
      (match deserialize_res bool_of_yojson (`String "true") with
      | Error (WrongTypeError (_, "bool")) -> ()
      | _ -> Alcotest.fail "expected WrongTypeError mentioning bool");
      (match deserialize_res big_decimal_of_yojson (`String "1e99999999") with
      | Error (WrongTypeError (_, "bigdecimal")) -> ()
      | _ -> Alcotest.fail "expected WrongTypeError for huge BigDecimal exponent");
      List.iter
        (fun bad ->
          match CoreTypes.BigDecimal.of_string bad with
          | _ -> Alcotest.failf "expected Invalid_argument for BigDecimal %S" bad
          | exception Invalid_argument _ -> ())
        [ "1e1_0"; "1e0x10"; "1e"; "1e+" ];
      (match
         GreetingWithErrors.operation.parse
           { status = 500; headers = []; body = {|{"message": "untyped server failure"}|} }
       with
      | Error (`AWSServiceError { message; _type = { name = ""; _ } }, _) ->
          Alcotest.(check (option string))
            "untyped error preserves message" (Some "untyped server failure") message
      | Error (e, _) ->
          Alcotest.failf "expected AWSServiceError for untyped JSON error, got %s"
            (GreetingWithErrors.error_to_string e)
      | Ok _ -> Alcotest.fail "expected error");
      let err =
        Protocols.AwsJson.Errors.default_deserializer
          (`Assoc [ ("Message", `String "uppercase msg") ])
          [ "$" ]
          { namespace = "ns"; name = "Err" }
      in
      Alcotest.(check (option string)) "uppercase Message" (Some "uppercase msg") err.message;
      let nested_struct tree path =
        let obj = assoc_of_yojson tree path in
        value_for_key string_of_yojson "required_inner" obj path
      in
      let outer tree path =
        let obj = assoc_of_yojson tree path in
        option_of_yojson (value_for_key nested_struct "outer") obj path
      in
      (match deserialize_res outer (`Assoc [ ("outer", `Assoc []) ]) with
      | Error (NoValueError "$.outer.required_inner") -> ()
      | Ok None -> Alcotest.fail "option_of_yojson swallowed nested NoValueError"
      | _ -> Alcotest.fail "expected NoValueError at $.outer.required_inner");
      Alcotest.(check (option string))
        "absent outer key is None" None
        (Result.get_ok (deserialize_res outer (`Assoc [])))

let () = Eio_main.run run
