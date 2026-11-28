open Smaws_Lib

(* A non-identity IO: computations are thunks, so nothing may run before the result is forced.
   If Runner relied on direct style, the request would be sent while building the computation. *)
module Thunk = struct
  type 'a t = unit -> 'a

  let return x () = x
  let bind m f () = f (m ()) ()
end

let sent : Operation.request list ref = ref []

let reply status body : Operation.response =
  { status; headers = [ ("x-amzn-requestid", "req-1") ]; body }

let next_response = ref (reply 200 {|{"greeting":"hi"}|})

module Recording_transport = struct
  type t = unit

  let send () request () =
    sent := request :: !sent;
    Ok !next_response
end

module Deferred = Runner.Make (Thunk) (Recording_transport)

let service : Service.descriptor =
  {
    namespace = "example";
    endpointPrefix = "example";
    version = "2024-01-01";
    protocol = AwsJson_1_0;
    endpoint_resolver = None;
    query_compatible = false;
  }

let config =
  Config.make
    ~resolveRegion:(fun () -> "eu-west-1")
    ~resolveAuth:(fun () -> Auth.make ~access_key_id:"AKID" ~secret_access_key:"secret" ())
    ()

let operation =
  Protocols.AwsJson.operation ~endpoint_params:[] ~shape_name:"Example.Greet" ~service
    ~output_deserializer:(fun json _ ->
      match json with
      | `Assoc fields -> (
          match List.assoc_opt "greeting" fields with Some (`String s) -> s | _ -> "")
      | _ -> "")
    ~error_deserializer:(fun _ _ -> `Unexpected)

let credentials_resolved = ref 0

let call input =
  Deferred.call () ~config
    ~credentials:(fun () () ->
      incr credentials_resolved;
      config.resolveAuth ())
    ~now:(fun () -> 1440938160.)
    operation input

let header name (request : Operation.request) = List.assoc_opt name request.headers

let deferred_until_forced () =
  sent := [];
  credentials_resolved := 0;
  next_response := reply 200 {|{"greeting":"hi"}|};
  let computation = call (`Assoc [ ("name", `String "ocaml") ]) in
  Alcotest.(check int) "nothing sent before forcing" 0 (List.length !sent);
  Alcotest.(check int) "no credentials resolved before forcing" 0 !credentials_resolved;
  match computation () with
  | Ok { response; metadata } ->
      Alcotest.(check string) "parsed output" "hi" response;
      Alcotest.(check (option string)) "request id" (Some "req-1") metadata.request_id;
      let request = List.hd !sent in
      Alcotest.(check string)
        "endpoint" "https://example.eu-west-1.amazonaws.com/" (Uri.to_string request.uri);
      Alcotest.(check (option string))
        "target" (Some "Example.Greet") (header "X-Amz-Target" request);
      Alcotest.(check bool) "signed" true (Option.is_some (header "Authorization" request))
  | Error _ -> Alcotest.fail "expected a successful response"

let errors_go_through_parse () =
  sent := [];
  next_response := reply 400 {|{"__type":"SomeError","message":"no"}|};
  match call (`Assoc []) () with
  | Error (`Unexpected, metadata) ->
      Alcotest.(check (option string)) "error code" (Some "SomeError") metadata.error_code
  | _ -> Alcotest.fail "expected the error deserializer's result"

let () =
  Alcotest.run "Runner"
    [
      ( "non-identity IO",
        [
          Alcotest.test_case "deferred until forced" `Quick deferred_until_forced;
          Alcotest.test_case "errors go through parse" `Quick errors_go_through_parse;
        ] );
    ]
