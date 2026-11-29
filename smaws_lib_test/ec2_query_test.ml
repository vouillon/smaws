(* The generated EC2 client against requests and responses shaped like EC2's real ones, which the
   conformance suite doesn't cover: the root's namespace (with a trailing slash the model lacks),
   <requestId> before the output members, <item> lists, and EC2 error codes. *)

module EC2 = Smaws_Client_EC2
module Operation = Smaws_Lib.Operation

let body (request : Operation.unsigned_request) =
  match request.body with `String body -> body | _ -> Alcotest.fail "expected a string body"

let describe_instances_request () =
  let request =
    EC2.make_describe_instances_request
      ~filters:[ EC2.make_filter ~name:"instance-state-name" ~values:[ "running"; "stopped" ] () ]
      ~instance_ids:[ "i-1"; "i-2" ] ()
  in
  Alcotest.(check string)
    "body"
    "Action=DescribeInstances&Version=2016-11-15&Filter.1.Value.1=running&Filter.1.Value.2=stopped&Filter.1.Name=instance-state-name&InstanceId.1=i-1&InstanceId.2=i-2"
    (body (EC2.DescribeInstances.operation.serialize request))

let describe_regions_body =
  {|<?xml version="1.0" encoding="UTF-8"?>
<DescribeRegionsResponse xmlns="http://ec2.amazonaws.com/doc/2016-11-15/">
   <requestId>59dbff89-35bd-4eac-99ed-be587EXAMPLE</requestId>
   <regionInfo>
      <item>
         <regionName>us-east-1</regionName>
         <regionEndpoint>ec2.us-east-1.amazonaws.com</regionEndpoint>
         <optInStatus>opt-in-not-required</optInStatus>
      </item>
      <item>
         <regionName>eu-west-1</regionName>
         <regionEndpoint>ec2.eu-west-1.amazonaws.com</regionEndpoint>
         <optInStatus>opt-in-not-required</optInStatus>
      </item>
   </regionInfo>
</DescribeRegionsResponse>|}

let describe_regions_response () =
  match
    EC2.DescribeRegions.operation.parse { status = 200; headers = []; body = describe_regions_body }
  with
  | Ok { response; metadata } ->
      Alcotest.(check (list (option string)))
        "region names"
        [ Some "us-east-1"; Some "eu-west-1" ]
        (List.map
           (fun (region : EC2.Types.region) -> region.region_name)
           (Option.value response.regions ~default:[]));
      Alcotest.(check (option string))
        "request id" (Some "59dbff89-35bd-4eac-99ed-be587EXAMPLE") metadata.request_id
  | Error (error, _) -> Alcotest.fail (EC2.DescribeRegions.error_to_string error)

let request_id_from_header () =
  let body =
    {|<DescribeRegionsResponse xmlns="http://ec2.amazonaws.com/doc/2016-11-15/"><regionInfo/><requestId>in-body</requestId></DescribeRegionsResponse>|}
  in
  match
    EC2.DescribeRegions.operation.parse
      { status = 200; headers = [ ("x-amzn-RequestId", "from-header") ]; body }
  with
  | Ok { metadata; _ } ->
      Alcotest.(check (option string)) "request id" (Some "from-header") metadata.request_id
  | Error (error, _) -> Alcotest.fail (EC2.DescribeRegions.error_to_string error)

let error_body =
  {|<?xml version="1.0" encoding="UTF-8"?>
<Response><Errors><Error><Code>InvalidInstanceID.NotFound</Code><Message>The instance ID 'i-1' does not exist</Message></Error></Errors><RequestID>ea966190-f9aa-478e-9ede-example</RequestID></Response>|}

let error_response () =
  match EC2.DescribeInstances.operation.parse { status = 400; headers = []; body = error_body } with
  | Error (`AWSServiceError { _type; message }, metadata) ->
      Alcotest.(check string) "code" "InvalidInstanceID.NotFound" _type.name;
      Alcotest.(check (option string))
        "message" (Some "The instance ID 'i-1' does not exist") message;
      Alcotest.(check (option string))
        "error code" (Some "InvalidInstanceID.NotFound") metadata.error_code;
      Alcotest.(check (option string))
        "request id" (Some "ea966190-f9aa-478e-9ede-example") metadata.request_id
  | Error (error, _) -> Alcotest.fail (EC2.DescribeInstances.error_to_string error)
  | Ok _ -> Alcotest.fail "expected an error"

let () =
  Alcotest.run "ec2Query"
    [
      ("request", [ ("DescribeInstances filters and ids", `Quick, describe_instances_request) ]);
      ( "response",
        [
          ("DescribeRegions", `Quick, describe_regions_response);
          ("request id from x-amzn-requestid", `Quick, request_id_from_header);
          ("error envelope", `Quick, error_response);
        ] );
    ]
