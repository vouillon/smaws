open Types

let rec struct_arg_to_query path (x : struct_arg) =
  List.concat
    [
      (match x.recursive_arg with
      | None -> []
      | Some v -> struct_arg_to_query (List.append path [ "RecursiveArg" ]) v);
      (match x.other_arg with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.bool_field (List.append path [ "OtherArg" ]) v);
      (match x.string_arg with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "StringArg" ]) v);
    ]

let simple_input_params_input_to_query path (x : simple_input_params_input) =
  List.concat
    [
      (match x.distinct_xml_name with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "XmlNameOnly" ]) v);
      (match x.distinct_query_and_xml_name with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field
            (List.append path [ "queryAndXmlName" ])
            v);
      (match x.distinct_query_name with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "QueryName" ]) v);
      (match x.uses_xml_name with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "UsesXmlName" ]) v);
      (match x.has_query_and_xml_name with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field
            (List.append path [ "HasQueryAndXmlName" ])
            v);
      (match x.has_query_name with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field
            (List.append path [ "HasQueryName" ])
            v);
      (match x.foo_enum with
      | None -> []
      | Some v -> Shared.Ec2_query_serializers.foo_enum_to_query (List.append path [ "FooEnum" ]) v);
      (match x.qux with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.blob_field (List.append path [ "Qux" ]) v);
      (match x.boo with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.float_field (List.append path [ "Boo" ]) v);
      (match x.float_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.float_field (List.append path [ "FloatValue" ]) v);
      (match x.bam with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.int_field (List.append path [ "Bam" ]) v);
      (match x.baz with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.bool_field (List.append path [ "Baz" ]) v);
      (match x.bar with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Bar" ]) v);
      (match x.foo with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Foo" ]) v);
    ]

let query_timestamps_input_to_query path (x : query_timestamps_input) =
  List.concat
    [
      (match x.epoch_target with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.epoch_seconds_to_query (List.append path [ "EpochTarget" ]) v);
      (match x.epoch_member with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_epoch_field
            (List.append path [ "EpochMember" ])
            v);
      (match x.normal_format with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_iso_field
            (List.append path [ "NormalFormat" ])
            v);
    ]

let list_with_xml_name_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    path xs

let nested_struct_with_list_to_query path (x : nested_struct_with_list) =
  List.concat
    [
      (match x.list_arg with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.string_list_to_query (List.append path [ "ListArg" ]) v);
    ]

let query_lists_input_to_query path (x : query_lists_input) =
  List.concat
    [
      (match x.nested_with_list with
      | None -> []
      | Some v -> nested_struct_with_list_to_query (List.append path [ "NestedWithList" ]) v);
      (match x.list_arg_with_xml_name with
      | None -> []
      | Some v -> list_with_xml_name_to_query (List.append path [ "Hi" ]) v);
      (match x.list_arg_with_xml_name_member with
      | None -> []
      | Some v -> list_with_xml_name_to_query (List.append path [ "ListArgWithXmlNameMember" ]) v);
      (match x.complex_list_arg with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.greeting_list_to_query
            (List.append path [ "ComplexListArg" ])
            v);
      (match x.list_arg with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.string_list_to_query (List.append path [ "ListArg" ]) v);
    ]

let query_idempotency_token_auto_fill_input_to_query path
    (x : query_idempotency_token_auto_fill_input) =
  List.concat
    [
      (match x.token with
      | None ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Token" ])
            (Smaws_Lib.Uuid.generate ())
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Token" ]) v);
    ]

let put_with_content_encoding_input_to_query path (x : put_with_content_encoding_input) =
  List.concat
    [
      (match x.data with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Data" ]) v);
      (match x.encoding with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Encoding" ]) v);
    ]

let nested_structures_input_to_query path (x : nested_structures_input) =
  List.concat
    [
      (match x.nested with
      | None -> []
      | Some v -> struct_arg_to_query (List.append path [ "Nested" ]) v);
    ]

let host_label_input_to_query path (x : host_label_input) =
  List.concat
    [ Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Label" ]) x.label ]

let empty_input_and_empty_output_input_to_query path _x = []
