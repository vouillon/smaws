open Alcotest
open Smaws_Test_Support_Lib
open Ec2

let ec2_query_date_time_with_negative_offset_response () =
  Eio.Switch.run ~name:"Ec2QueryDateTimeWithNegativeOffset" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<DatetimeOffsetsResponse xmlns=\"https://example.com/\">\n\
         \    <datetime>2019-12-16T22:48:18-01:00</datetime>\n\
         \    <requestId>requestid</requestId>\n\
          </DatetimeOffsetsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = DatetimeOffsets.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({ datetime = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1576540098.)) }
          : Types.datetime_offsets_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_datetime_offsets_output
           Types.equal_datetime_offsets_output)
        "expected output" expected result
  | Error error -> failwith (DatetimeOffsets.error_to_string error)

let ec2_query_date_time_with_positive_offset_response () =
  Eio.Switch.run ~name:"Ec2QueryDateTimeWithPositiveOffset" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<DatetimeOffsetsResponse xmlns=\"https://example.com/\">\n\
         \    <datetime>2019-12-17T00:48:18+01:00</datetime>\n\
         \    <requestId>requestid</requestId>\n\
          </DatetimeOffsetsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = DatetimeOffsets.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({ datetime = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1576540098.)) }
          : Types.datetime_offsets_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_datetime_offsets_output
           Types.equal_datetime_offsets_output)
        "expected output" expected result
  | Error error -> failwith (DatetimeOffsets.error_to_string error)

let datetime_offsets_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#DatetimeOffsets",
    [
      ( "Ec2QueryDateTimeWithNegativeOffset",
        `Quick,
        ec2_query_date_time_with_negative_offset_response );
      ( "Ec2QueryDateTimeWithPositiveOffset",
        `Quick,
        ec2_query_date_time_with_positive_offset_response );
    ] )

let ec2_query_empty_input_and_empty_output_request () =
  Eio.Switch.run ~name:"Ec2QueryEmptyInputAndEmptyOutput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.empty_input_and_empty_output_input = () in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = EmptyInputAndEmptyOutput.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=EmptyInputAndEmptyOutput&Version=2020-01-08")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_query_empty_input_and_empty_output_response () =
  Eio.Switch.run ~name:"Ec2QueryEmptyInputAndEmptyOutput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<EmptyInputAndEmptyOutputResponse xmlns=\"https://example.com/\">\n\
         \    <requestId>requestid</requestId>\n\
          </EmptyInputAndEmptyOutputResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = EmptyInputAndEmptyOutput.request ctx () in
  match response with
  | Ok result ->
      let expected = (() : Types.empty_input_and_empty_output_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_empty_input_and_empty_output_output
           Types.equal_empty_input_and_empty_output_output)
        "expected output" expected result
  | Error error -> failwith (EmptyInputAndEmptyOutput.error_to_string error)

let empty_input_and_empty_output_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#EmptyInputAndEmptyOutput",
    [
      ("Ec2QueryEmptyInputAndEmptyOutput", `Quick, ec2_query_empty_input_and_empty_output_request);
      ("Ec2QueryEmptyInputAndEmptyOutput", `Quick, ec2_query_empty_input_and_empty_output_response);
    ] )

let ec2_query_endpoint_trait_request () =
  Eio.Switch.run ~name:"Ec2QueryEndpointTrait" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config =
    {
      Config.dummy with
      endpoint = Some { uri = Some ("//example.com" |> Uri.of_string); headers = None };
    }
  in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Smaws_Lib.Smithy_api.Types.unit_ = () in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = EndpointOperation.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=EndpointOperation&Version=2020-01-08")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let endpoint_operation_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#EndpointOperation",
    [ ("Ec2QueryEndpointTrait", `Quick, ec2_query_endpoint_trait_request) ] )

let ec2_query_endpoint_trait_with_host_label_request () =
  Eio.Switch.run ~name:"Ec2QueryEndpointTraitWithHostLabel" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config =
    {
      Config.dummy with
      endpoint = Some { uri = Some ("//example.com" |> Uri.of_string); headers = None };
    }
  in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.host_label_input = { label = "bar" } in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = EndpointWithHostLabelOperation.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=EndpointWithHostLabelOperation&Version=2020-01-08&Label=bar")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let endpoint_with_host_label_operation_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#EndpointWithHostLabelOperation",
    [
      ( "Ec2QueryEndpointTraitWithHostLabel",
        `Quick,
        ec2_query_endpoint_trait_with_host_label_request );
    ] )

let ec2_query_date_time_with_fractional_seconds_response () =
  Eio.Switch.run ~name:"Ec2QueryDateTimeWithFractionalSeconds" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<FractionalSecondsResponse xmlns=\"https://example.com/\">\n\
         \    <datetime>2000-01-02T20:34:56.123Z</datetime>\n\
         \    <requestId>requestid</requestId>\n\
          </FractionalSecondsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = FractionalSeconds.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           datetime =
             Some
               (Smaws_Lib.CoreTypes.Timestamp.truncate ~frac_s:6
                  (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 946845296.123)));
         }
          : Types.fractional_seconds_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_fractional_seconds_output
           Types.equal_fractional_seconds_output)
        "expected output" expected result
  | Error error -> failwith (FractionalSeconds.error_to_string error)

let fractional_seconds_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#FractionalSeconds",
    [
      ( "Ec2QueryDateTimeWithFractionalSeconds",
        `Quick,
        ec2_query_date_time_with_fractional_seconds_response );
    ] )

let ec2_greeting_with_errors_response () =
  Eio.Switch.run ~name:"Ec2GreetingWithErrors" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<GreetingWithErrorsResponse xmlns=\"https://example.com/\">\n\
         \    <greeting>Hello</greeting>\n\
         \    <requestId>requestid</requestId>\n\
          </GreetingWithErrorsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = GreetingWithErrors.request ctx () in
  match response with
  | Ok result ->
      let expected = ({ greeting = Some "Hello" } : Types.greeting_with_errors_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_greeting_with_errors_output
           Types.equal_greeting_with_errors_output)
        "expected output" expected result
  | Error error -> failwith (GreetingWithErrors.error_to_string error)

let ec2_complex_error_error_response () =
  Eio.Switch.run ~name:"Ec2ComplexError" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<Response>\n\
         \    <Errors>\n\
         \        <Error>\n\
         \            <Code>ComplexError</Code>\n\
         \            <Message>Hi</Message>\n\
         \            <TopLevel>Top level</TopLevel>\n\
         \            <Nested>\n\
         \                <Foo>bar</Foo>\n\
         \            </Nested>\n\
         \        </Error>\n\
         \    </Errors>\n\
         \    <RequestID>foo-id</RequestID>\n\
          </Response>\n")
    ~status:400
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = GreetingWithErrors.request ctx () in
  match response with
  | Error (`ComplexError e) ->
      let expected =
        ({ nested = Some { foo = Some "bar" }; top_level = Some "Top level" } : Types.complex_error)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_complex_error Types.equal_complex_error)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let ec2_invalid_greeting_error_error_response () =
  Eio.Switch.run ~name:"Ec2InvalidGreetingError" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<Response>\n\
         \    <Errors>\n\
         \        <Error>\n\
         \            <Code>InvalidGreeting</Code>\n\
         \            <Message>Hi</Message>\n\
         \        </Error>\n\
         \    </Errors>\n\
         \    <RequestID>foo-id</RequestID>\n\
          </Response>\n")
    ~status:400
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = GreetingWithErrors.request ctx () in
  match response with
  | Error (`InvalidGreeting e) ->
      let expected = ({ message = Some "Hi" } : Types.invalid_greeting) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_invalid_greeting Types.equal_invalid_greeting)
        "expected error" expected e
  | Error other -> failwith (GreetingWithErrors.error_to_string other)
  | Ok _ -> failwith "expected an error response, got Ok"

let greeting_with_errors_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#GreetingWithErrors",
    [
      ("Ec2GreetingWithErrors", `Quick, ec2_greeting_with_errors_response);
      ("Ec2ComplexError", `Quick, ec2_complex_error_error_response);
      ("Ec2InvalidGreetingError", `Quick, ec2_invalid_greeting_error_error_response);
    ] )

let ec2_query_host_with_path_request () =
  Eio.Switch.run ~name:"Ec2QueryHostWithPath" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config =
    {
      Config.dummy with
      endpoint = Some { uri = Some ("//example.com/custom" |> Uri.of_string); headers = None };
    }
  in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Smaws_Lib.Smithy_api.Types.unit_ = () in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = HostWithPathOperation.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=HostWithPathOperation&Version=2020-01-08")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/custom/") request.uri
  in
  let () = check Alcotest_http.headers_testable "expected request headers" [] request.headers in
  ()

let host_with_path_operation_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#HostWithPathOperation",
    [ ("Ec2QueryHostWithPath", `Quick, ec2_query_host_with_path_request) ] )

let ec2_ignores_wrapping_xml_name_response () =
  Eio.Switch.run ~name:"Ec2IgnoresWrappingXmlName" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<IgnoresWrappingXmlNameResponse xmlns=\"https://example.com/\">\n\
         \    <foo>bar</foo>\n\
         \    <requestId>requestid</requestId>\n\
          </IgnoresWrappingXmlNameResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = IgnoresWrappingXmlName.request ctx () in
  match response with
  | Ok result ->
      let expected = ({ foo = Some "bar" } : Types.ignores_wrapping_xml_name_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_ignores_wrapping_xml_name_output
           Types.equal_ignores_wrapping_xml_name_output)
        "expected output" expected result
  | Error error -> failwith (IgnoresWrappingXmlName.error_to_string error)

let ignores_wrapping_xml_name_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#IgnoresWrappingXmlName",
    [ ("Ec2IgnoresWrappingXmlName", `Quick, ec2_ignores_wrapping_xml_name_response) ] )

let ec2_nested_structures_request () =
  Eio.Switch.run ~name:"Ec2NestedStructures" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.nested_structures_input =
    {
      nested =
        Some
          {
            recursive_arg = Some { recursive_arg = None; other_arg = None; string_arg = Some "baz" };
            other_arg = Some true;
            string_arg = Some "foo";
          };
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = NestedStructures.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some
         "Action=NestedStructures&Version=2020-01-08&Nested.StringArg=foo&Nested.OtherArg=true&Nested.RecursiveArg.StringArg=baz")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let nested_structures_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#NestedStructures",
    [ ("Ec2NestedStructures", `Quick, ec2_nested_structures_request) ] )

let ec2_query_no_input_and_output_request () =
  Eio.Switch.run ~name:"Ec2QueryNoInputAndOutput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Smaws_Lib.Smithy_api.Types.unit_ = () in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = NoInputAndOutput.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=NoInputAndOutput&Version=2020-01-08")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_query_no_input_and_output_response () =
  Eio.Switch.run ~name:"Ec2QueryNoInputAndOutput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<NoInputAndOutputResponse xmlns=\"https://example.com/\">\n\
         \    <requestId>requestid</requestId>\n\
          </NoInputAndOutputResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = NoInputAndOutput.request ctx () in
  match response with
  | Ok result ->
      let expected = (() : Types.no_input_and_output_output) in
      check
        (Alcotest_http.testable_nan_aware Types.pp_no_input_and_output_output
           Types.equal_no_input_and_output_output)
        "expected output" expected result
  | Error error -> failwith (NoInputAndOutput.error_to_string error)

let no_input_and_output_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#NoInputAndOutput",
    [
      ("Ec2QueryNoInputAndOutput", `Quick, ec2_query_no_input_and_output_request);
      ("Ec2QueryNoInputAndOutput", `Quick, ec2_query_no_input_and_output_response);
    ] )

let put_with_content_encoding_test_suite : unit Alcotest.test =
  ("aws.protocoltests.ec2#PutWithContentEncoding", [])

let ec2_protocol_idempotency_token_auto_fill_request () =
  Eio.Switch.run ~name:"Ec2ProtocolIdempotencyTokenAutoFill" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.query_idempotency_token_auto_fill_input = { token = None } in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response =
    Smaws_Lib.Uuid.with_generator
      (fun _ -> "00000000-0000-4000-8000-000000000000")
      (fun () -> QueryIdempotencyTokenAutoFill.request ctx input)
  in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some
         "Action=QueryIdempotencyTokenAutoFill&Version=2020-01-08&Token=00000000-0000-4000-8000-000000000000")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_protocol_idempotency_token_auto_fill_is_set_request () =
  Eio.Switch.run ~name:"Ec2ProtocolIdempotencyTokenAutoFillIsSet" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.query_idempotency_token_auto_fill_input =
    { token = Some "00000000-0000-4000-8000-000000000123" }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = QueryIdempotencyTokenAutoFill.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some
         "Action=QueryIdempotencyTokenAutoFill&Version=2020-01-08&Token=00000000-0000-4000-8000-000000000123")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let query_idempotency_token_auto_fill_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#QueryIdempotencyTokenAutoFill",
    [
      ( "Ec2ProtocolIdempotencyTokenAutoFill",
        `Quick,
        ec2_protocol_idempotency_token_auto_fill_request );
      ( "Ec2ProtocolIdempotencyTokenAutoFillIsSet",
        `Quick,
        ec2_protocol_idempotency_token_auto_fill_is_set_request );
    ] )

let ec2_lists_request () =
  Eio.Switch.run ~name:"Ec2Lists" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.query_lists_input =
    {
      nested_with_list = None;
      list_arg_with_xml_name = None;
      list_arg_with_xml_name_member = None;
      complex_list_arg = Some [ { hi = Some "hello" }; { hi = Some "hola" } ];
      list_arg = Some [ "foo"; "bar"; "baz" ];
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = QueryLists.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some
         "Action=QueryLists&Version=2020-01-08&ListArg.1=foo&ListArg.2=bar&ListArg.3=baz&ComplexListArg.1.Hi=hello&ComplexListArg.2.Hi=hola")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_empty_query_lists_request () =
  Eio.Switch.run ~name:"Ec2EmptyQueryLists" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.query_lists_input =
    {
      nested_with_list = None;
      list_arg_with_xml_name = None;
      list_arg_with_xml_name_member = None;
      complex_list_arg = None;
      list_arg = Some [];
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = QueryLists.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=QueryLists&Version=2020-01-08")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_list_arg_with_xml_name_member_request () =
  Eio.Switch.run ~name:"Ec2ListArgWithXmlNameMember" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.query_lists_input =
    {
      nested_with_list = None;
      list_arg_with_xml_name = None;
      list_arg_with_xml_name_member = Some [ "A"; "B" ];
      complex_list_arg = None;
      list_arg = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = QueryLists.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some
         "Action=QueryLists&Version=2020-01-08&ListArgWithXmlNameMember.1=A&ListArgWithXmlNameMember.2=B")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_list_member_with_xml_name_request () =
  Eio.Switch.run ~name:"Ec2ListMemberWithXmlName" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.query_lists_input =
    {
      nested_with_list = None;
      list_arg_with_xml_name = Some [ "A"; "B" ];
      list_arg_with_xml_name_member = None;
      complex_list_arg = None;
      list_arg = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = QueryLists.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=QueryLists&Version=2020-01-08&Hi.1=A&Hi.2=B")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_list_nested_struct_with_list_request () =
  Eio.Switch.run ~name:"Ec2ListNestedStructWithList" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.query_lists_input =
    {
      nested_with_list = Some { list_arg = Some [ "A"; "B" ] };
      list_arg_with_xml_name = None;
      list_arg_with_xml_name_member = None;
      complex_list_arg = None;
      list_arg = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = QueryLists.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some
         "Action=QueryLists&Version=2020-01-08&NestedWithList.ListArg.1=A&NestedWithList.ListArg.2=B")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let query_lists_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#QueryLists",
    [
      ("Ec2Lists", `Quick, ec2_lists_request);
      ("Ec2EmptyQueryLists", `Quick, ec2_empty_query_lists_request);
      ("Ec2ListArgWithXmlNameMember", `Quick, ec2_list_arg_with_xml_name_member_request);
      ("Ec2ListMemberWithXmlName", `Quick, ec2_list_member_with_xml_name_request);
      ("Ec2ListNestedStructWithList", `Quick, ec2_list_nested_struct_with_list_request);
    ] )

let ec2_timestamps_input_request () =
  Eio.Switch.run ~name:"Ec2TimestampsInput" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.query_timestamps_input =
    {
      epoch_target = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1422172800.));
      epoch_member = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1422172800.));
      normal_format = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1422172800.));
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = QueryTimestamps.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some
         "Action=QueryTimestamps&Version=2020-01-08&NormalFormat=2015-01-25T08%3A00%3A00Z&EpochMember=1422172800&EpochTarget=1422172800")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let query_timestamps_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#QueryTimestamps",
    [ ("Ec2TimestampsInput", `Quick, ec2_timestamps_input_request) ] )

let ec2_recursive_shapes_response () =
  Eio.Switch.run ~name:"Ec2RecursiveShapes" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<RecursiveXmlShapesResponse xmlns=\"https://example.com/\">\n\
         \    <nested>\n\
         \        <foo>Foo1</foo>\n\
         \        <nested>\n\
         \            <bar>Bar1</bar>\n\
         \            <recursiveMember>\n\
         \                <foo>Foo2</foo>\n\
         \                <nested>\n\
         \                    <bar>Bar2</bar>\n\
         \                </nested>\n\
         \            </recursiveMember>\n\
         \        </nested>\n\
         \    </nested>\n\
         \    <requestId>requestid</requestId>\n\
          </RecursiveXmlShapesResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = RecursiveXmlShapes.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           nested =
             Some
               {
                 nested =
                   Some
                     {
                       recursive_member =
                         Some
                           {
                             nested = Some { recursive_member = None; bar = Some "Bar2" };
                             foo = Some "Foo2";
                           };
                       bar = Some "Bar1";
                     };
                 foo = Some "Foo1";
               };
         }
          : Types.recursive_xml_shapes_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_recursive_xml_shapes_output
           Types.equal_recursive_xml_shapes_output)
        "expected output" expected result
  | Error error -> failwith (RecursiveXmlShapes.error_to_string error)

let recursive_xml_shapes_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#RecursiveXmlShapes",
    [ ("Ec2RecursiveShapes", `Quick, ec2_recursive_shapes_response) ] )

let ec2_simple_input_params_strings_request () =
  Eio.Switch.run ~name:"Ec2SimpleInputParamsStrings" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = None;
      float_value = None;
      bam = None;
      baz = None;
      bar = Some "val2";
      foo = Some "val1";
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&Foo=val1&Bar=val2")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_simple_input_params_string_and_boolean_true_request () =
  Eio.Switch.run ~name:"Ec2SimpleInputParamsStringAndBooleanTrue" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = None;
      float_value = None;
      bam = None;
      baz = Some true;
      bar = None;
      foo = Some "val1";
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&Foo=val1&Baz=true")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_simple_input_params_strings_and_boolean_false_request () =
  Eio.Switch.run ~name:"Ec2SimpleInputParamsStringsAndBooleanFalse" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = None;
      float_value = None;
      bam = None;
      baz = Some false;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&Baz=false")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_simple_input_params_integer_request () =
  Eio.Switch.run ~name:"Ec2SimpleInputParamsInteger" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = None;
      float_value = None;
      bam = Some 10;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&Bam=10")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_simple_input_params_float_request () =
  Eio.Switch.run ~name:"Ec2SimpleInputParamsFloat" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = Some 10.8;
      float_value = None;
      bam = None;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&Boo=10.8")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_simple_input_params_blob_request () =
  Eio.Switch.run ~name:"Ec2SimpleInputParamsBlob" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = Some (Smaws_Lib.CoreTypes.Blob.of_string "value");
      boo = None;
      float_value = None;
      bam = None;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&Qux=dmFsdWU%3D")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_enums_request () =
  Eio.Switch.run ~name:"Ec2Enums" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = Some FOO;
      qux = None;
      boo = None;
      float_value = None;
      bam = None;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&FooEnum=Foo")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_query_request () =
  Eio.Switch.run ~name:"Ec2Query" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = Some "Hi";
      foo_enum = None;
      qux = None;
      boo = None;
      float_value = None;
      bam = None;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&HasQueryName=Hi")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_query_is_preferred_request () =
  Eio.Switch.run ~name:"Ec2QueryIsPreferred" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = Some "Hi";
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = None;
      float_value = None;
      bam = None;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&HasQueryAndXmlName=Hi")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_xml_name_is_uppercased_request () =
  Eio.Switch.run ~name:"Ec2XmlNameIsUppercased" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = Some "Hi";
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = None;
      float_value = None;
      bam = None;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&UsesXmlName=Hi")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_query_name_distinct_from_xml_name_and_member_name_request () =
  Eio.Switch.run ~name:"Ec2QueryNameDistinctFromXmlNameAndMemberName" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = Some "value3";
      distinct_query_and_xml_name = Some "value2";
      distinct_query_name = Some "value1";
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = None;
      float_value = None;
      bam = None;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some
         "Action=SimpleInputParams&Version=2020-01-08&QueryName=value1&queryAndXmlName=value2&XmlNameOnly=value3")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_query_supports_na_n_float_inputs_request () =
  Eio.Switch.run ~name:"Ec2QuerySupportsNaNFloatInputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = Some Float.nan;
      float_value = Some Float.nan;
      bam = None;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&FloatValue=NaN&Boo=NaN")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_query_supports_infinity_float_inputs_request () =
  Eio.Switch.run ~name:"Ec2QuerySupportsInfinityFloatInputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = Some Float.infinity;
      float_value = Some Float.infinity;
      bam = None;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&FloatValue=Infinity&Boo=Infinity")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let ec2_query_supports_negative_infinity_float_inputs_request () =
  Eio.Switch.run ~name:"Ec2QuerySupportsNegativeInfinityFloatInputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  let input : Types.simple_input_params_input =
    {
      distinct_xml_name = None;
      distinct_query_and_xml_name = None;
      distinct_query_name = None;
      uses_xml_name = None;
      has_query_and_xml_name = None;
      has_query_name = None;
      foo_enum = None;
      qux = None;
      boo = Some Float.neg_infinity;
      float_value = Some Float.neg_infinity;
      bam = None;
      baz = None;
      bar = None;
      foo = None;
    }
  in
  Mock.mock_response ~status:200 ~headers:[] ();
  let _response = SimpleInputParams.request ctx input in
  let request = Mock.last_request () in
  let () =
    check Alcotest_http.input_body_form_testable "expected request body value"
      (Some "Action=SimpleInputParams&Version=2020-01-08&FloatValue=-Infinity&Boo=-Infinity")
      (request.body
      |> Option.map (function
        | `Form x -> Uri.encoded_of_query x
        | `String x -> x
        | `Compressed (x, _) -> x
        | `None -> ""))
  in
  let () = check Alcotest_http.method_testable "expected request method" `POST request.method_ in
  let () =
    check Alcotest_http.uri_testable "expected request uri" (Uri.of_string "/") request.uri
  in
  let () =
    check Alcotest_http.headers_testable "expected request headers"
      [ ("Content-Type", "application/x-www-form-urlencoded") ]
      request.headers
  in
  ()

let simple_input_params_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#SimpleInputParams",
    [
      ("Ec2SimpleInputParamsStrings", `Quick, ec2_simple_input_params_strings_request);
      ( "Ec2SimpleInputParamsStringAndBooleanTrue",
        `Quick,
        ec2_simple_input_params_string_and_boolean_true_request );
      ( "Ec2SimpleInputParamsStringsAndBooleanFalse",
        `Quick,
        ec2_simple_input_params_strings_and_boolean_false_request );
      ("Ec2SimpleInputParamsInteger", `Quick, ec2_simple_input_params_integer_request);
      ("Ec2SimpleInputParamsFloat", `Quick, ec2_simple_input_params_float_request);
      ("Ec2SimpleInputParamsBlob", `Quick, ec2_simple_input_params_blob_request);
      ("Ec2Enums", `Quick, ec2_enums_request);
      ("Ec2Query", `Quick, ec2_query_request);
      ("Ec2QueryIsPreferred", `Quick, ec2_query_is_preferred_request);
      ("Ec2XmlNameIsUppercased", `Quick, ec2_xml_name_is_uppercased_request);
      ( "Ec2QueryNameDistinctFromXmlNameAndMemberName",
        `Quick,
        ec2_query_name_distinct_from_xml_name_and_member_name_request );
      ("Ec2QuerySupportsNaNFloatInputs", `Quick, ec2_query_supports_na_n_float_inputs_request);
      ( "Ec2QuerySupportsInfinityFloatInputs",
        `Quick,
        ec2_query_supports_infinity_float_inputs_request );
      ( "Ec2QuerySupportsNegativeInfinityFloatInputs",
        `Quick,
        ec2_query_supports_negative_infinity_float_inputs_request );
    ] )

let ec2_simple_scalar_properties_response () =
  Eio.Switch.run ~name:"Ec2SimpleScalarProperties" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<SimpleScalarXmlPropertiesResponse xmlns=\"https://example.com/\">\n\
         \    <stringValue>string</stringValue>\n\
         \    <emptyStringValue/>\n\
         \    <trueBooleanValue>true</trueBooleanValue>\n\
         \    <falseBooleanValue>false</falseBooleanValue>\n\
         \    <byteValue>1</byteValue>\n\
         \    <shortValue>2</shortValue>\n\
         \    <integerValue>3</integerValue>\n\
         \    <longValue>4</longValue>\n\
         \    <floatValue>5.5</floatValue>\n\
         \    <DoubleDribble>6.5</DoubleDribble>\n\
         \    <requestId>requestid</requestId>\n\
          </SimpleScalarXmlPropertiesResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = SimpleScalarXmlProperties.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           double_value = Some 6.5;
           float_value = Some 5.5;
           long_value = Some (Smaws_Lib.CoreTypes.Int64.of_int 4);
           integer_value = Some 3;
           short_value = Some 2;
           byte_value = Some 1;
           false_boolean_value = Some false;
           true_boolean_value = Some true;
           empty_string_value = Some "";
           string_value = Some "string";
         }
          : Types.simple_scalar_xml_properties_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_simple_scalar_xml_properties_output
           Types.equal_simple_scalar_xml_properties_output)
        "expected output" expected result
  | Error error -> failwith (SimpleScalarXmlProperties.error_to_string error)

let ec2_query_supports_na_n_float_outputs_response () =
  Eio.Switch.run ~name:"Ec2QuerySupportsNaNFloatOutputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<SimpleScalarXmlPropertiesResponse xmlns=\"https://example.com/\">\n\
         \    <floatValue>NaN</floatValue>\n\
         \    <DoubleDribble>NaN</DoubleDribble>\n\
          </SimpleScalarXmlPropertiesResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = SimpleScalarXmlProperties.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           double_value = Some Float.nan;
           float_value = Some Float.nan;
           long_value = None;
           integer_value = None;
           short_value = None;
           byte_value = None;
           false_boolean_value = None;
           true_boolean_value = None;
           empty_string_value = None;
           string_value = None;
         }
          : Types.simple_scalar_xml_properties_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_simple_scalar_xml_properties_output
           Types.equal_simple_scalar_xml_properties_output)
        "expected output" expected result
  | Error error -> failwith (SimpleScalarXmlProperties.error_to_string error)

let ec2_query_supports_infinity_float_outputs_response () =
  Eio.Switch.run ~name:"Ec2QuerySupportsInfinityFloatOutputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<SimpleScalarXmlPropertiesResponse xmlns=\"https://example.com/\">\n\
         \    <floatValue>Infinity</floatValue>\n\
         \    <DoubleDribble>Infinity</DoubleDribble>\n\
          </SimpleScalarXmlPropertiesResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = SimpleScalarXmlProperties.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           double_value = Some Float.infinity;
           float_value = Some Float.infinity;
           long_value = None;
           integer_value = None;
           short_value = None;
           byte_value = None;
           false_boolean_value = None;
           true_boolean_value = None;
           empty_string_value = None;
           string_value = None;
         }
          : Types.simple_scalar_xml_properties_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_simple_scalar_xml_properties_output
           Types.equal_simple_scalar_xml_properties_output)
        "expected output" expected result
  | Error error -> failwith (SimpleScalarXmlProperties.error_to_string error)

let ec2_query_supports_negative_infinity_float_outputs_response () =
  Eio.Switch.run ~name:"Ec2QuerySupportsNegativeInfinityFloatOutputs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<SimpleScalarXmlPropertiesResponse xmlns=\"https://example.com/\">\n\
         \    <floatValue>-Infinity</floatValue>\n\
         \    <DoubleDribble>-Infinity</DoubleDribble>\n\
          </SimpleScalarXmlPropertiesResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = SimpleScalarXmlProperties.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           double_value = Some Float.neg_infinity;
           float_value = Some Float.neg_infinity;
           long_value = None;
           integer_value = None;
           short_value = None;
           byte_value = None;
           false_boolean_value = None;
           true_boolean_value = None;
           empty_string_value = None;
           string_value = None;
         }
          : Types.simple_scalar_xml_properties_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_simple_scalar_xml_properties_output
           Types.equal_simple_scalar_xml_properties_output)
        "expected output" expected result
  | Error error -> failwith (SimpleScalarXmlProperties.error_to_string error)

let simple_scalar_xml_properties_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#SimpleScalarXmlProperties",
    [
      ("Ec2SimpleScalarProperties", `Quick, ec2_simple_scalar_properties_response);
      ("Ec2QuerySupportsNaNFloatOutputs", `Quick, ec2_query_supports_na_n_float_outputs_response);
      ( "Ec2QuerySupportsInfinityFloatOutputs",
        `Quick,
        ec2_query_supports_infinity_float_outputs_response );
      ( "Ec2QuerySupportsNegativeInfinityFloatOutputs",
        `Quick,
        ec2_query_supports_negative_infinity_float_outputs_response );
    ] )

let ec2_xml_blobs_response () =
  Eio.Switch.run ~name:"Ec2XmlBlobs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlBlobsResponse xmlns=\"https://example.com/\">\n\
         \    <data>dmFsdWU=</data>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlBlobsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlBlobs.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({ data = Some (Smaws_Lib.CoreTypes.Blob.of_string "value") } : Types.xml_blobs_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_blobs_output Types.equal_xml_blobs_output)
        "expected output" expected result
  | Error error -> failwith (XmlBlobs.error_to_string error)

let xml_blobs_test_suite : unit Alcotest.test =
  ("aws.protocoltests.ec2#XmlBlobs", [ ("Ec2XmlBlobs", `Quick, ec2_xml_blobs_response) ])

let ec2_xml_empty_blobs_response () =
  Eio.Switch.run ~name:"Ec2XmlEmptyBlobs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlEmptyBlobsResponse xmlns=\"https://example.com/\">\n\
         \    <data></data>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlEmptyBlobsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlEmptyBlobs.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({ data = Some (Smaws_Lib.CoreTypes.Blob.of_string "") } : Types.xml_blobs_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_blobs_output Types.equal_xml_blobs_output)
        "expected output" expected result
  | Error error -> failwith (XmlEmptyBlobs.error_to_string error)

let ec2_xml_empty_self_closed_blobs_response () =
  Eio.Switch.run ~name:"Ec2XmlEmptySelfClosedBlobs" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlEmptyBlobsResponse xmlns=\"https://example.com/\">\n\
         \    <data/>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlEmptyBlobsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlEmptyBlobs.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({ data = Some (Smaws_Lib.CoreTypes.Blob.of_string "") } : Types.xml_blobs_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_blobs_output Types.equal_xml_blobs_output)
        "expected output" expected result
  | Error error -> failwith (XmlEmptyBlobs.error_to_string error)

let xml_empty_blobs_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#XmlEmptyBlobs",
    [
      ("Ec2XmlEmptyBlobs", `Quick, ec2_xml_empty_blobs_response);
      ("Ec2XmlEmptySelfClosedBlobs", `Quick, ec2_xml_empty_self_closed_blobs_response);
    ] )

let ec2_xml_empty_lists_response () =
  Eio.Switch.run ~name:"Ec2XmlEmptyLists" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlEmptyListsResponse xmlns=\"https://example.com/\">\n\
         \  <stringList/>\n\
         \  <stringSet></stringSet>\n\
          </XmlEmptyListsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml") ]
    ();
  let response = XmlEmptyLists.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           structure_list = None;
           flattened_list_with_namespace = None;
           flattened_list_with_member_namespace = None;
           flattened_list2 = None;
           flattened_list = None;
           renamed_list_members = None;
           nested_string_list = None;
           int_enum_list = None;
           enum_list = None;
           timestamp_list = None;
           boolean_list = None;
           integer_list = None;
           string_set = Some [];
           string_list = Some [];
         }
          : Types.xml_lists_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_lists_output Types.equal_xml_lists_output)
        "expected output" expected result
  | Error error -> failwith (XmlEmptyLists.error_to_string error)

let xml_empty_lists_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#XmlEmptyLists",
    [ ("Ec2XmlEmptyLists", `Quick, ec2_xml_empty_lists_response) ] )

let ec2_xml_enums_response () =
  Eio.Switch.run ~name:"Ec2XmlEnums" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlEnumsResponse xmlns=\"https://example.com/\">\n\
         \    <fooEnum1>Foo</fooEnum1>\n\
         \    <fooEnum2>0</fooEnum2>\n\
         \    <fooEnum3>1</fooEnum3>\n\
         \    <fooEnumList>\n\
         \        <member>Foo</member>\n\
         \        <member>0</member>\n\
         \    </fooEnumList>\n\
         \    <fooEnumSet>\n\
         \        <member>Foo</member>\n\
         \        <member>0</member>\n\
         \    </fooEnumSet>\n\
         \    <fooEnumMap>\n\
         \        <entry>\n\
         \            <key>hi</key>\n\
         \            <value>Foo</value>\n\
         \        </entry>\n\
         \        <entry>\n\
         \            <key>zero</key>\n\
         \            <value>0</value>\n\
         \        </entry>\n\
         \    </fooEnumMap>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlEnumsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlEnums.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           foo_enum_map = Some [ ("hi", FOO); ("zero", ZERO) ];
           foo_enum_set = Some [ FOO; ZERO ];
           foo_enum_list = Some [ FOO; ZERO ];
           foo_enum3 = Some ONE;
           foo_enum2 = Some ZERO;
           foo_enum1 = Some FOO;
         }
          : Types.xml_enums_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_enums_output Types.equal_xml_enums_output)
        "expected output" expected result
  | Error error -> failwith (XmlEnums.error_to_string error)

let xml_enums_test_suite : unit Alcotest.test =
  ("aws.protocoltests.ec2#XmlEnums", [ ("Ec2XmlEnums", `Quick, ec2_xml_enums_response) ])

let ec2_xml_int_enums_response () =
  Eio.Switch.run ~name:"Ec2XmlIntEnums" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlIntEnumsResponse xmlns=\"https://example.com/\">\n\
         \    <intEnum1>1</intEnum1>\n\
         \    <intEnum2>2</intEnum2>\n\
         \    <intEnum3>3</intEnum3>\n\
         \    <intEnumList>\n\
         \        <member>1</member>\n\
         \        <member>2</member>\n\
         \    </intEnumList>\n\
         \    <intEnumSet>\n\
         \        <member>1</member>\n\
         \        <member>2</member>\n\
         \    </intEnumSet>\n\
         \    <intEnumMap>\n\
         \        <entry>\n\
         \            <key>a</key>\n\
         \            <value>1</value>\n\
         \        </entry>\n\
         \        <entry>\n\
         \            <key>b</key>\n\
         \            <value>2</value>\n\
         \        </entry>\n\
         \    </intEnumMap>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlIntEnumsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlIntEnums.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           int_enum_map = Some [ ("a", A); ("b", B) ];
           int_enum_set = Some [ A; B ];
           int_enum_list = Some [ A; B ];
           int_enum3 = Some C;
           int_enum2 = Some B;
           int_enum1 = Some A;
         }
          : Types.xml_int_enums_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_int_enums_output
           Types.equal_xml_int_enums_output)
        "expected output" expected result
  | Error error -> failwith (XmlIntEnums.error_to_string error)

let xml_int_enums_test_suite : unit Alcotest.test =
  ("aws.protocoltests.ec2#XmlIntEnums", [ ("Ec2XmlIntEnums", `Quick, ec2_xml_int_enums_response) ])

let ec2_xml_lists_response () =
  Eio.Switch.run ~name:"Ec2XmlLists" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlListsResponse xmlns=\"https://example.com/\">\n\
         \    <stringList>\n\
         \        <member>foo</member>\n\
         \        <member>bar</member>\n\
         \    </stringList>\n\
         \    <stringSet>\n\
         \        <member>foo</member>\n\
         \        <member>bar</member>\n\
         \    </stringSet>\n\
         \    <integerList>\n\
         \        <member>1</member>\n\
         \        <member>2</member>\n\
         \    </integerList>\n\
         \    <booleanList>\n\
         \        <member>true</member>\n\
         \        <member>false</member>\n\
         \    </booleanList>\n\
         \    <timestampList>\n\
         \        <member>2014-04-29T18:30:38Z</member>\n\
         \        <member>2014-04-29T18:30:38Z</member>\n\
         \    </timestampList>\n\
         \    <enumList>\n\
         \        <member>Foo</member>\n\
         \        <member>0</member>\n\
         \    </enumList>\n\
         \    <intEnumList>\n\
         \        <member>1</member>\n\
         \        <member>2</member>\n\
         \    </intEnumList>\n\
         \    <nestedStringList>\n\
         \        <member>\n\
         \            <member>foo</member>\n\
         \            <member>bar</member>\n\
         \        </member>\n\
         \        <member>\n\
         \            <member>baz</member>\n\
         \            <member>qux</member>\n\
         \        </member>\n\
         \    </nestedStringList>\n\
         \    <renamed>\n\
         \        <item>foo</item>\n\
         \        <item>bar</item>\n\
         \    </renamed>\n\
         \    <flattenedList>hi</flattenedList>\n\
         \    <flattenedList>bye</flattenedList>\n\
         \    <customName>yep</customName>\n\
         \    <customName>nope</customName>\n\
         \    <flattenedListWithMemberNamespace \
          xmlns=\"https://xml-member.example.com\">a</flattenedListWithMemberNamespace>\n\
         \    <flattenedListWithMemberNamespace \
          xmlns=\"https://xml-member.example.com\">b</flattenedListWithMemberNamespace>\n\
         \    <flattenedListWithNamespace>a</flattenedListWithNamespace>\n\
         \    <flattenedListWithNamespace>b</flattenedListWithNamespace>\n\
         \    <myStructureList>\n\
         \        <item>\n\
         \            <value>1</value>\n\
         \            <other>2</other>\n\
         \        </item>\n\
         \        <item>\n\
         \            <value>3</value>\n\
         \            <other>4</other>\n\
         \        </item>\n\
         \    </myStructureList>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlListsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlLists.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           structure_list = Some [ { b = Some "2"; a = Some "1" }; { b = Some "4"; a = Some "3" } ];
           flattened_list_with_namespace = Some [ "a"; "b" ];
           flattened_list_with_member_namespace = Some [ "a"; "b" ];
           flattened_list2 = Some [ "yep"; "nope" ];
           flattened_list = Some [ "hi"; "bye" ];
           renamed_list_members = Some [ "foo"; "bar" ];
           nested_string_list = Some [ [ "foo"; "bar" ]; [ "baz"; "qux" ] ];
           int_enum_list = Some [ A; B ];
           enum_list = Some [ FOO; ZERO ];
           timestamp_list =
             Some
               [
                 Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.);
                 Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.);
               ];
           boolean_list = Some [ true; false ];
           integer_list = Some [ 1; 2 ];
           string_set = Some [ "foo"; "bar" ];
           string_list = Some [ "foo"; "bar" ];
         }
          : Types.xml_lists_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_lists_output Types.equal_xml_lists_output)
        "expected output" expected result
  | Error error -> failwith (XmlLists.error_to_string error)

let xml_lists_test_suite : unit Alcotest.test =
  ("aws.protocoltests.ec2#XmlLists", [ ("Ec2XmlLists", `Quick, ec2_xml_lists_response) ])

let ec2_xml_namespaces_response () =
  Eio.Switch.run ~name:"Ec2XmlNamespaces" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlNamespacesResponse xmlns=\"https://example.com/\">\n\
         \    <nested>\n\
         \        <foo xmlns:baz=\"http://baz.com\">Foo</foo>\n\
         \        <values xmlns=\"http://qux.com\">\n\
         \            <member xmlns=\"http://bux.com\">Bar</member>\n\
         \            <member xmlns=\"http://bux.com\">Baz</member>\n\
         \        </values>\n\
         \    </nested>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlNamespacesResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlNamespaces.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({ nested = Some { values = Some [ "Bar"; "Baz" ]; foo = Some "Foo" } }
          : Types.xml_namespaces_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_namespaces_output
           Types.equal_xml_namespaces_output)
        "expected output" expected result
  | Error error -> failwith (XmlNamespaces.error_to_string error)

let xml_namespaces_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#XmlNamespaces",
    [ ("Ec2XmlNamespaces", `Quick, ec2_xml_namespaces_response) ] )

let ec2_xml_timestamps_response () =
  Eio.Switch.run ~name:"Ec2XmlTimestamps" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlTimestampsResponse xmlns=\"https://example.com/\">\n\
         \    <normal>2014-04-29T18:30:38Z</normal>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlTimestampsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlTimestamps.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           http_date_on_target = None;
           http_date = None;
           epoch_seconds_on_target = None;
           epoch_seconds = None;
           date_time_on_target = None;
           date_time = None;
           normal = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.));
         }
          : Types.xml_timestamps_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_timestamps_output
           Types.equal_xml_timestamps_output)
        "expected output" expected result
  | Error error -> failwith (XmlTimestamps.error_to_string error)

let ec2_xml_timestamps_with_date_time_format_response () =
  Eio.Switch.run ~name:"Ec2XmlTimestampsWithDateTimeFormat" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlTimestampsResponse xmlns=\"https://example.com/\">\n\
         \    <dateTime>2014-04-29T18:30:38Z</dateTime>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlTimestampsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlTimestamps.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           http_date_on_target = None;
           http_date = None;
           epoch_seconds_on_target = None;
           epoch_seconds = None;
           date_time_on_target = None;
           date_time = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.));
           normal = None;
         }
          : Types.xml_timestamps_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_timestamps_output
           Types.equal_xml_timestamps_output)
        "expected output" expected result
  | Error error -> failwith (XmlTimestamps.error_to_string error)

let ec2_xml_timestamps_with_date_time_on_target_format_response () =
  Eio.Switch.run ~name:"Ec2XmlTimestampsWithDateTimeOnTargetFormat" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlTimestampsResponse xmlns=\"https://example.com/\">\n\
         \    <dateTimeOnTarget>2014-04-29T18:30:38Z</dateTimeOnTarget>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlTimestampsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlTimestamps.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           http_date_on_target = None;
           http_date = None;
           epoch_seconds_on_target = None;
           epoch_seconds = None;
           date_time_on_target =
             Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.));
           date_time = None;
           normal = None;
         }
          : Types.xml_timestamps_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_timestamps_output
           Types.equal_xml_timestamps_output)
        "expected output" expected result
  | Error error -> failwith (XmlTimestamps.error_to_string error)

let ec2_xml_timestamps_with_epoch_seconds_format_response () =
  Eio.Switch.run ~name:"Ec2XmlTimestampsWithEpochSecondsFormat" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlTimestampsResponse xmlns=\"https://example.com/\">\n\
         \    <epochSeconds>1398796238</epochSeconds>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlTimestampsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlTimestamps.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           http_date_on_target = None;
           http_date = None;
           epoch_seconds_on_target = None;
           epoch_seconds = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.));
           date_time_on_target = None;
           date_time = None;
           normal = None;
         }
          : Types.xml_timestamps_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_timestamps_output
           Types.equal_xml_timestamps_output)
        "expected output" expected result
  | Error error -> failwith (XmlTimestamps.error_to_string error)

let ec2_xml_timestamps_with_epoch_seconds_on_target_format_response () =
  Eio.Switch.run ~name:"Ec2XmlTimestampsWithEpochSecondsOnTargetFormat" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlTimestampsResponse xmlns=\"https://example.com/\">\n\
         \    <epochSecondsOnTarget>1398796238</epochSecondsOnTarget>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlTimestampsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlTimestamps.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           http_date_on_target = None;
           http_date = None;
           epoch_seconds_on_target =
             Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.));
           epoch_seconds = None;
           date_time_on_target = None;
           date_time = None;
           normal = None;
         }
          : Types.xml_timestamps_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_timestamps_output
           Types.equal_xml_timestamps_output)
        "expected output" expected result
  | Error error -> failwith (XmlTimestamps.error_to_string error)

let ec2_xml_timestamps_with_http_date_format_response () =
  Eio.Switch.run ~name:"Ec2XmlTimestampsWithHttpDateFormat" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlTimestampsResponse xmlns=\"https://example.com/\">\n\
         \    <httpDate>Tue, 29 Apr 2014 18:30:38 GMT</httpDate>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlTimestampsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlTimestamps.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           http_date_on_target = None;
           http_date = Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.));
           epoch_seconds_on_target = None;
           epoch_seconds = None;
           date_time_on_target = None;
           date_time = None;
           normal = None;
         }
          : Types.xml_timestamps_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_timestamps_output
           Types.equal_xml_timestamps_output)
        "expected output" expected result
  | Error error -> failwith (XmlTimestamps.error_to_string error)

let ec2_xml_timestamps_with_http_date_on_target_format_response () =
  Eio.Switch.run ~name:"Ec2XmlTimestampsWithHttpDateOnTargetFormat" @@ fun sw ->
  let module Mock = (val Http_mock.create_http_mock ()) in
  let http_type = ((module Mock) : (module Smaws_Lib.Http.Client with type t = Mock.t)) in
  let config = Config.dummy in
  let ctx = Smaws_Lib.Context.make ~config ~credentials:Config.credentials ~http_type () in
  Mock.mock_response
    ?body:
      (Some
         "<XmlTimestampsResponse xmlns=\"https://example.com/\">\n\
         \    <httpDateOnTarget>Tue, 29 Apr 2014 18:30:38 GMT</httpDateOnTarget>\n\
         \    <requestId>requestid</requestId>\n\
          </XmlTimestampsResponse>\n")
    ~status:200
    ~headers:[ ("Content-Type", "text/xml;charset=UTF-8") ]
    ();
  let response = XmlTimestamps.request ctx () in
  match response with
  | Ok result ->
      let expected =
        ({
           http_date_on_target =
             Some (Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 1398796238.));
           http_date = None;
           epoch_seconds_on_target = None;
           epoch_seconds = None;
           date_time_on_target = None;
           date_time = None;
           normal = None;
         }
          : Types.xml_timestamps_output)
      in
      check
        (Alcotest_http.testable_nan_aware Types.pp_xml_timestamps_output
           Types.equal_xml_timestamps_output)
        "expected output" expected result
  | Error error -> failwith (XmlTimestamps.error_to_string error)

let xml_timestamps_test_suite : unit Alcotest.test =
  ( "aws.protocoltests.ec2#XmlTimestamps",
    [
      ("Ec2XmlTimestamps", `Quick, ec2_xml_timestamps_response);
      ( "Ec2XmlTimestampsWithDateTimeFormat",
        `Quick,
        ec2_xml_timestamps_with_date_time_format_response );
      ( "Ec2XmlTimestampsWithDateTimeOnTargetFormat",
        `Quick,
        ec2_xml_timestamps_with_date_time_on_target_format_response );
      ( "Ec2XmlTimestampsWithEpochSecondsFormat",
        `Quick,
        ec2_xml_timestamps_with_epoch_seconds_format_response );
      ( "Ec2XmlTimestampsWithEpochSecondsOnTargetFormat",
        `Quick,
        ec2_xml_timestamps_with_epoch_seconds_on_target_format_response );
      ( "Ec2XmlTimestampsWithHttpDateFormat",
        `Quick,
        ec2_xml_timestamps_with_http_date_format_response );
      ( "Ec2XmlTimestampsWithHttpDateOnTargetFormat",
        `Quick,
        ec2_xml_timestamps_with_http_date_on_target_format_response );
    ] )

let () =
  Eio_main.run @@ fun env ->
  Alcotest.run "aws.protocoltests.ec2"
    [
      datetime_offsets_test_suite;
      empty_input_and_empty_output_test_suite;
      endpoint_operation_test_suite;
      endpoint_with_host_label_operation_test_suite;
      fractional_seconds_test_suite;
      greeting_with_errors_test_suite;
      host_with_path_operation_test_suite;
      ignores_wrapping_xml_name_test_suite;
      nested_structures_test_suite;
      no_input_and_output_test_suite;
      put_with_content_encoding_test_suite;
      query_idempotency_token_auto_fill_test_suite;
      query_lists_test_suite;
      query_timestamps_test_suite;
      recursive_xml_shapes_test_suite;
      simple_input_params_test_suite;
      simple_scalar_xml_properties_test_suite;
      xml_blobs_test_suite;
      xml_empty_blobs_test_suite;
      xml_empty_lists_test_suite;
      xml_enums_test_suite;
      xml_int_enums_test_suite;
      xml_lists_test_suite;
      xml_namespaces_test_suite;
      xml_timestamps_test_suite;
    ]
