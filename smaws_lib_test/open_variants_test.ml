(* Generated enums, intEnums and unions are open: values this version of the SDK doesn't know
   deserialise to [Unknown_value], and [Unknown_value] can be sent, with each protocol. *)

module DynamoDB = Smaws_Client_DynamoDB
module IAM = Smaws_Client_IAM
module CloudWatch = Smaws_Client_CloudWatch
module EC2 = Smaws_Client_EC2
module Query = Model_tests_protocols.Query
module Json = Model_tests_protocols.Json
module Operation = Smaws_Lib.Operation

let response body : Operation.response = { status = 200; headers = []; body }
let payload (request : Operation.unsigned_request) = Operation.payload request.body

let contains ~sub s =
  let n = String.length sub in
  let rec at i = i + n <= String.length s && (String.equal (String.sub s i n) sub || at (i + 1)) in
  at 0

let check_contains what ~sub s =
  if not (contains ~sub s) then Alcotest.failf "%s: expected %S in %S" what sub s

let parse ~error_to_string (operation : _ Operation.t) body =
  match operation.parse (response body) with
  | Ok { response; _ } -> response
  | Error (error, _) -> Alcotest.fail (error_to_string error)

let raises_invalid_argument ~mentioning f =
  match f () with
  | exception Invalid_argument message -> check_contains "message" ~sub:mentioning message
  | _ -> Alcotest.fail "expected Invalid_argument"

(* awsJson *)

let describe_table body =
  parse ~error_to_string:DynamoDB.DescribeTable.error_to_string DynamoDB.DescribeTable.operation
    body

let json_unknown_enum () =
  let output = describe_table {|{"Table": {"TableStatus": "HIBERNATING"}}|} in
  match output.table with
  | Some { table_status = Some (Unknown_value "HIBERNATING"); _ } -> ()
  | _ -> Alcotest.fail "expected Unknown_value \"HIBERNATING\""

let json_corrects_missing_required_enum () =
  let output = describe_table {|{"Table": {"AttributeDefinitions": [{"AttributeName": "id"}]}}|} in
  match output.table with
  | Some { attribute_definitions = Some [ { attribute_name = "id"; attribute_type } ]; _ } ->
      Alcotest.(check bool)
        "attribute type" true
        (attribute_type = (Unknown_value "" : DynamoDB.Types.scalar_attribute_type))
  | _ -> Alcotest.fail "expected one attribute definition"

let json_unknown_union_member () =
  let output =
    parse ~error_to_string:DynamoDB.GetItem.error_to_string DynamoDB.GetItem.operation
      {|{"Item": {"a": {"NEW": {"x": 1}}, "b": {"__type": "t", "NULL": null, "S": "v"}}}|}
  in
  match output.item with
  | Some [ ("a", Unknown_value "NEW"); ("b", S "v") ] -> ()
  | _ -> Alcotest.fail "expected a = Unknown_value \"NEW\" and b = S \"v\""

let json_sends_unknown_enum () =
  let input = DynamoDB.make_scan_input ~select:(Unknown_value "NEW") ~table_name:"t" () in
  check_contains "body" ~sub:{|"Select":"NEW"|} (payload (DynamoDB.Scan.operation.serialize input))

let json_unknown_union_member_not_serialisable () =
  let input =
    DynamoDB.make_put_item_input ~item:[ ("a", Unknown_value "NEW") ] ~table_name:"t" ()
  in
  raises_invalid_argument ~mentioning:"attribute_value" (fun () ->
      DynamoDB.PutItem.operation.serialize input)

let json_int_enum () =
  let output =
    parse ~error_to_string:Json.JsonIntEnums.error_to_string Json.JsonIntEnums.operation
      {|{"intEnum1": 1, "intEnum2": 99}|}
  in
  (match (output.int_enum1, output.int_enum2) with
  | Some A, Some (Unknown_value 99) -> ()
  | _ -> Alcotest.fail "expected A and Unknown_value 99");
  let input = { output with int_enum1 = Some (Unknown_value 7); int_enum2 = None } in
  check_contains "body" ~sub:{|"intEnum1":7|}
    (payload (Json.JsonIntEnums.operation.serialize input))

(* awsQuery *)

let query_unknown_enum () =
  let output =
    parse ~error_to_string:IAM.ListAccessKeys.error_to_string IAM.ListAccessKeys.operation
      {|<ListAccessKeysResponse xmlns="https://iam.amazonaws.com/doc/2010-05-08/">
  <ListAccessKeysResult>
    <AccessKeyMetadata>
      <member><AccessKeyId>AKID</AccessKeyId><Status>Suspended</Status></member>
    </AccessKeyMetadata>
    <IsTruncated>false</IsTruncated>
  </ListAccessKeysResult>
  <ResponseMetadata><RequestId>r</RequestId></ResponseMetadata>
</ListAccessKeysResponse>|}
  in
  match output.access_key_metadata with
  | [ { status = Some (Unknown_value "Suspended"); _ } ] -> ()
  | _ -> Alcotest.fail "expected Unknown_value \"Suspended\""

let query_sends_unknown_enum () =
  let input =
    IAM.make_update_access_key_request ~status:(Unknown_value "NEW") ~access_key_id:"AKID" ()
  in
  check_contains "body" ~sub:"Status=NEW" (payload (IAM.UpdateAccessKey.operation.serialize input))

let query_unknown_union_member () =
  let output =
    parse ~error_to_string:CloudWatch.DescribeAlarms.error_to_string
      CloudWatch.DescribeAlarms.operation
      {|<DescribeAlarmsResponse xmlns="http://monitoring.amazonaws.com/doc/2010-08-01/">
  <DescribeAlarmsResult>
    <MetricAlarms>
      <member>
        <AlarmName>a</AlarmName>
        <EvaluationCriteria><FutureCriteria><Query>q</Query></FutureCriteria></EvaluationCriteria>
      </member>
    </MetricAlarms>
  </DescribeAlarmsResult>
  <ResponseMetadata><RequestId>r</RequestId></ResponseMetadata>
</DescribeAlarmsResponse>|}
  in
  match output.metric_alarms with
  | Some
      [ { alarm_name = Some "a"; evaluation_criteria = Some (Unknown_value "FutureCriteria"); _ } ]
    ->
      ()
  | _ -> Alcotest.fail "expected Unknown_value \"FutureCriteria\""

let query_unknown_union_member_not_serialisable () =
  let input =
    CloudWatch.make_put_metric_alarm_input ~evaluation_criteria:(Unknown_value "FutureCriteria")
      ~evaluation_periods:1 ~alarm_name:"a" ()
  in
  raises_invalid_argument ~mentioning:"evaluation_criteria" (fun () ->
      CloudWatch.PutMetricAlarm.operation.serialize input)

let query_int_enum () =
  let output =
    parse ~error_to_string:Query.XmlIntEnums.error_to_string Query.XmlIntEnums.operation
      {|<XmlIntEnumsResponse xmlns="https://example.com/">
  <XmlIntEnumsResult><intEnum1>1</intEnum1><intEnum2>99</intEnum2></XmlIntEnumsResult>
</XmlIntEnumsResponse>|}
  in
  match (output.int_enum1, output.int_enum2) with
  | Some A, Some (Unknown_value 99) -> ()
  | _ -> Alcotest.fail "expected A and Unknown_value 99"

(* ec2Query *)

let ec2_unknown_enum () =
  let output =
    parse ~error_to_string:EC2.DescribeVpcs.error_to_string EC2.DescribeVpcs.operation
      {|<DescribeVpcsResponse xmlns="http://ec2.amazonaws.com/doc/2016-11-15/">
  <requestId>r</requestId>
  <vpcSet>
    <item><vpcId>vpc-1</vpcId><state>hibernating</state><instanceTenancy>default</instanceTenancy></item>
  </vpcSet>
</DescribeVpcsResponse>|}
  in
  match output.vpcs with
  | Some
      [ { vpc_id = Some "vpc-1"; state = Some (Unknown_value "hibernating"); instance_tenancy; _ } ]
    ->
      Alcotest.(check bool) "tenancy" true (instance_tenancy = Some EC2.Types.Default)
  | _ -> Alcotest.fail "expected Unknown_value \"hibernating\""

let ec2_sends_unknown_enum () =
  let input = EC2.make_create_vpc_request ~instance_tenancy:(Unknown_value "NEW") () in
  check_contains "body" ~sub:"InstanceTenancy=NEW"
    (payload (EC2.CreateVpc.operation.serialize input))

let () =
  let case name f = Alcotest.test_case name `Quick f in
  Alcotest.run "Open enums and unions"
    [
      ( "awsJson",
        [
          case "unknown enum value" json_unknown_enum;
          case "missing required enum corrected" json_corrects_missing_required_enum;
          case "unknown union member" json_unknown_union_member;
          case "sends an unknown enum value" json_sends_unknown_enum;
          case "unknown union member not serialisable" json_unknown_union_member_not_serialisable;
          case "intEnum" json_int_enum;
        ] );
      ( "awsQuery",
        [
          case "unknown enum value" query_unknown_enum;
          case "sends an unknown enum value" query_sends_unknown_enum;
          case "unknown union member" query_unknown_union_member;
          case "unknown union member not serialisable" query_unknown_union_member_not_serialisable;
          case "intEnum" query_int_enum;
        ] );
      ( "ec2Query",
        [
          case "unknown enum value" ec2_unknown_enum;
          case "sends an unknown enum value" ec2_sends_unknown_enum;
        ] );
    ]
