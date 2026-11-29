open Types

let xml_timestamps_output_to_query path (x : xml_timestamps_output) =
  List.concat
    [
      (match x.http_date_on_target with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.http_date_to_query
            (List.append path [ "HttpDateOnTarget" ])
            v);
      (match x.http_date with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_httpdate_field
            (List.append path [ "HttpDate" ]) v);
      (match x.epoch_seconds_on_target with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.epoch_seconds_to_query
            (List.append path [ "EpochSecondsOnTarget" ])
            v);
      (match x.epoch_seconds with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_epoch_field
            (List.append path [ "EpochSeconds" ])
            v);
      (match x.date_time_on_target with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.date_time_to_query
            (List.append path [ "DateTimeOnTarget" ])
            v);
      (match x.date_time with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_iso_field
            (List.append path [ "DateTime" ]) v);
      (match x.normal with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_iso_field (List.append path [ "Normal" ])
            v);
    ]

let xml_namespaced_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    path xs

let xml_namespace_nested_to_query path (x : xml_namespace_nested) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> xml_namespaced_list_to_query (List.append path [ "Values" ]) v);
      (match x.foo with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Foo" ]) v);
    ]

let xml_namespaces_output_to_query path (x : xml_namespaces_output) =
  List.concat
    [
      (match x.nested with
      | None -> []
      | Some v -> xml_namespace_nested_to_query (List.append path [ "Nested" ]) v);
    ]

let renamed_list_members_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    path xs

let list_with_member_namespace_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    path xs

let list_with_namespace_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    path xs

let structure_list_member_to_query path (x : structure_list_member) =
  List.concat
    [
      (match x.b with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Other" ]) v);
      (match x.a with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Value" ]) v);
    ]

let structure_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query structure_list_member_to_query path
    xs

let xml_lists_output_to_query path (x : xml_lists_output) =
  List.concat
    [
      (match x.structure_list with
      | None -> []
      | Some v -> structure_list_to_query (List.append path [ "MyStructureList" ]) v);
      (match x.flattened_list_with_namespace with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
            (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
            (List.append path [ "FlattenedListWithNamespace" ])
            v);
      (match x.flattened_list_with_member_namespace with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
            (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
            (List.append path [ "FlattenedListWithMemberNamespace" ])
            v);
      (match x.flattened_list2 with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
            (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
            (List.append path [ "CustomName" ])
            v);
      (match x.flattened_list with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
            (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
            (List.append path [ "FlattenedList" ])
            v);
      (match x.renamed_list_members with
      | None -> []
      | Some v -> renamed_list_members_to_query (List.append path [ "Renamed" ]) v);
      (match x.nested_string_list with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.nested_string_list_to_query
            (List.append path [ "NestedStringList" ])
            v);
      (match x.int_enum_list with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.integer_enum_list_to_query
            (List.append path [ "IntEnumList" ])
            v);
      (match x.enum_list with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.foo_enum_list_to_query (List.append path [ "EnumList" ]) v);
      (match x.timestamp_list with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.timestamp_list_to_query
            (List.append path [ "TimestampList" ])
            v);
      (match x.boolean_list with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.boolean_list_to_query (List.append path [ "BooleanList" ]) v);
      (match x.integer_list with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.integer_list_to_query (List.append path [ "IntegerList" ]) v);
      (match x.string_set with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.string_set_to_query (List.append path [ "StringSet" ]) v);
      (match x.string_list with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.string_list_to_query (List.append path [ "StringList" ]) v);
    ]

let xml_int_enums_output_to_query path (x : xml_int_enums_output) =
  List.concat
    [
      (match x.int_enum_map with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.integer_enum_map_to_query
            (List.append path [ "IntEnumMap" ])
            v);
      (match x.int_enum_set with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.integer_enum_set_to_query
            (List.append path [ "IntEnumSet" ])
            v);
      (match x.int_enum_list with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.integer_enum_list_to_query
            (List.append path [ "IntEnumList" ])
            v);
      (match x.int_enum3 with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.integer_enum_to_query (List.append path [ "IntEnum3" ]) v);
      (match x.int_enum2 with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.integer_enum_to_query (List.append path [ "IntEnum2" ]) v);
      (match x.int_enum1 with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.integer_enum_to_query (List.append path [ "IntEnum1" ]) v);
    ]

let xml_enums_output_to_query path (x : xml_enums_output) =
  List.concat
    [
      (match x.foo_enum_map with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.foo_enum_map_to_query (List.append path [ "FooEnumMap" ]) v);
      (match x.foo_enum_set with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.foo_enum_set_to_query (List.append path [ "FooEnumSet" ]) v);
      (match x.foo_enum_list with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.foo_enum_list_to_query (List.append path [ "FooEnumList" ]) v);
      (match x.foo_enum3 with
      | None -> []
      | Some v -> Shared.Ec2_query_serializers.foo_enum_to_query (List.append path [ "FooEnum3" ]) v);
      (match x.foo_enum2 with
      | None -> []
      | Some v -> Shared.Ec2_query_serializers.foo_enum_to_query (List.append path [ "FooEnum2" ]) v);
      (match x.foo_enum1 with
      | None -> []
      | Some v -> Shared.Ec2_query_serializers.foo_enum_to_query (List.append path [ "FooEnum1" ]) v);
    ]

let xml_blobs_output_to_query path (x : xml_blobs_output) =
  List.concat
    [
      (match x.data with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.blob_field (List.append path [ "Data" ]) v);
    ]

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

let simple_scalar_xml_properties_output_to_query path (x : simple_scalar_xml_properties_output) =
  List.concat
    [
      (match x.double_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.float_field
            (List.append path [ "DoubleDribble" ])
            v);
      (match x.float_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.float_field (List.append path [ "FloatValue" ]) v);
      (match x.long_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.long_field (List.append path [ "LongValue" ]) v);
      (match x.integer_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.int_field (List.append path [ "IntegerValue" ]) v);
      (match x.short_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.int_field (List.append path [ "ShortValue" ]) v);
      (match x.byte_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.int_field (List.append path [ "ByteValue" ]) v);
      (match x.false_boolean_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.bool_field
            (List.append path [ "FalseBooleanValue" ])
            v);
      (match x.true_boolean_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.bool_field
            (List.append path [ "TrueBooleanValue" ])
            v);
      (match x.empty_string_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field
            (List.append path [ "EmptyStringValue" ])
            v);
      (match x.string_value with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "IgnoreMe" ]) v);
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

let rec recursive_xml_shapes_output_nested1_to_query path (x : recursive_xml_shapes_output_nested1)
    =
  List.concat
    [
      (match x.nested with
      | None -> []
      | Some v -> recursive_xml_shapes_output_nested2_to_query (List.append path [ "Nested" ]) v);
      (match x.foo with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Foo" ]) v);
    ]

and recursive_xml_shapes_output_nested2_to_query path (x : recursive_xml_shapes_output_nested2) =
  List.concat
    [
      (match x.recursive_member with
      | None -> []
      | Some v ->
          recursive_xml_shapes_output_nested1_to_query (List.append path [ "RecursiveMember" ]) v);
      (match x.bar with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Bar" ]) v);
    ]

let recursive_xml_shapes_output_to_query path (x : recursive_xml_shapes_output) =
  List.concat
    [
      (match x.nested with
      | None -> []
      | Some v -> recursive_xml_shapes_output_nested1_to_query (List.append path [ "Nested" ]) v);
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

let no_input_and_output_output_to_query path _x = []

let nested_structures_input_to_query path (x : nested_structures_input) =
  List.concat
    [
      (match x.nested with
      | None -> []
      | Some v -> struct_arg_to_query (List.append path [ "Nested" ]) v);
    ]

let invalid_greeting_to_query path (x : invalid_greeting) =
  List.concat
    [
      (match x.message with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Message" ]) v);
    ]

let ignores_wrapping_xml_name_output_to_query path (x : ignores_wrapping_xml_name_output) =
  List.concat
    [
      (match x.foo with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Foo" ]) v);
    ]

let host_label_input_to_query path (x : host_label_input) =
  List.concat
    [ Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Label" ]) x.label ]

let greeting_with_errors_output_to_query path (x : greeting_with_errors_output) =
  List.concat
    [
      (match x.greeting with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Greeting" ]) v);
    ]

let complex_nested_error_data_to_query path (x : complex_nested_error_data) =
  List.concat
    [
      (match x.foo with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Foo" ]) v);
    ]

let complex_error_to_query path (x : complex_error) =
  List.concat
    [
      (match x.nested with
      | None -> []
      | Some v -> complex_nested_error_data_to_query (List.append path [ "Nested" ]) v);
      (match x.top_level with
      | None -> []
      | Some v ->
          Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "TopLevel" ]) v);
    ]

let fractional_seconds_output_to_query path (x : fractional_seconds_output) =
  List.concat
    [
      (match x.datetime with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.date_time_to_query (List.append path [ "Datetime" ]) v);
    ]

let empty_input_and_empty_output_output_to_query path _x = []
let empty_input_and_empty_output_input_to_query path _x = []

let datetime_offsets_output_to_query path (x : datetime_offsets_output) =
  List.concat
    [
      (match x.datetime with
      | None -> []
      | Some v ->
          Shared.Ec2_query_serializers.date_time_to_query (List.append path [ "Datetime" ]) v);
    ]
