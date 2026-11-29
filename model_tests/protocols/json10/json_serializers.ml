open Smaws_Lib.Json.SerializeHelpers
open Types

let farewell_to_yojson (x : farewell) =
  assoc_to_yojson
    [
      ("phrase", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.phrase);
    ]

let dialog_to_yojson (x : dialog) =
  assoc_to_yojson
    [
      ("farewell", option_to_yojson farewell_to_yojson x.farewell);
      ( "greeting",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.greeting );
      ( "language",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.language );
    ]

let dialog_list_to_yojson tree = list_to_yojson dialog_to_yojson tree

let dialog_map_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson dialog_to_yojson tree

let top_level_to_yojson (x : top_level) =
  assoc_to_yojson
    [
      ("dialogMap", option_to_yojson dialog_map_to_yojson x.dialog_map);
      ("dialogList", option_to_yojson dialog_list_to_yojson x.dialog_list);
      ("dialog", Some (dialog_to_yojson x.dialog));
    ]

let test_string_map_to_yojson tree =
  map_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
    Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let test_string_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let test_int_enum_to_yojson (x : test_int_enum) =
  match x with TWO -> `Int 2 | ONE -> `Int 1 | Unknown_value v -> `Int v

let test_enum_to_yojson (x : test_enum) =
  match x with
  | BAZ -> `String "BAZ"
  | BAR -> `String "BAR"
  | FOO -> `String "FOO"
  | Unknown_value v -> `String v

let simple_scalar_properties_input_to_yojson (x : simple_scalar_properties_input) =
  assoc_to_yojson
    [
      ( "doubleValue",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.double_value );
      ( "floatValue",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.float_value );
    ]

let put_with_content_encoding_input_to_yojson (x : put_with_content_encoding_input) =
  assoc_to_yojson
    [
      ("data", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.data);
      ( "encoding",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.encoding );
    ]

let operation_with_nested_structure_input_to_yojson (x : operation_with_nested_structure_input) =
  assoc_to_yojson [ ("topLevel", Some (top_level_to_yojson x.top_level)) ]

let defaults_to_yojson (x : defaults) =
  assoc_to_yojson
    [
      ( "zeroDouble",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.zero_double );
      ( "zeroFloat",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.zero_float );
      ("zeroLong", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.zero_long);
      ( "zeroInteger",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.zero_integer );
      ( "zeroShort",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.short_to_yojson x.zero_short );
      ("zeroByte", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.byte_to_yojson x.zero_byte);
      ( "emptyBlob",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson x.empty_blob );
      ( "falseBoolean",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.false_boolean );
      ( "emptyString",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.empty_string );
      ("defaultIntEnum", option_to_yojson test_int_enum_to_yojson x.default_int_enum);
      ("defaultEnum", option_to_yojson test_enum_to_yojson x.default_enum);
      ("defaultMap", option_to_yojson test_string_map_to_yojson x.default_map);
      ( "defaultDouble",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.default_double );
      ( "defaultFloat",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.float__to_yojson x.default_float );
      ( "defaultLong",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.default_long );
      ( "defaultInteger",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.default_integer
      );
      ( "defaultShort",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.short_to_yojson x.default_short );
      ( "defaultByte",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.byte_to_yojson x.default_byte );
      ( "defaultBlob",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson x.default_blob );
      ( "defaultTimestamp",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.default_timestamp );
      ( "defaultNullDocument",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_null_document );
      ( "defaultDocumentList",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_list );
      ( "defaultDocumentBoolean",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_boolean );
      ( "defaultDocumentString",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_string );
      ( "defaultDocumentMap",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.document_to_yojson
          x.default_document_map );
      ("defaultList", option_to_yojson test_string_list_to_yojson x.default_list);
      ( "defaultBoolean",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.default_boolean
      );
      ( "defaultString",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.default_string );
    ]

let client_optional_defaults_to_yojson (x : client_optional_defaults) =
  assoc_to_yojson
    [
      ("member", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.member);
    ]

let operation_with_defaults_input_to_yojson (x : operation_with_defaults_input) =
  assoc_to_yojson
    [
      ( "otherTopLevelDefault",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.other_top_level_default );
      ( "topLevelDefault",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.top_level_default
      );
      ( "clientOptionalDefaults",
        option_to_yojson client_optional_defaults_to_yojson x.client_optional_defaults );
      ("defaults", option_to_yojson defaults_to_yojson x.defaults);
    ]

let my_union_to_yojson (x : my_union) =
  match x with
  | StructureValue arg ->
      assoc_to_yojson
        [ ("structureValue", Some (Shared.Json_serializers.greeting_struct_to_yojson arg)) ]
  | MapValue arg ->
      assoc_to_yojson [ ("mapValue", Some (Shared.Json_serializers.string_map_to_yojson arg)) ]
  | ListValue arg ->
      assoc_to_yojson [ ("listValue", Some (Shared.Json_serializers.string_list_to_yojson arg)) ]
  | IntEnumValue arg ->
      assoc_to_yojson
        [ ("intEnumValue", Some (Shared.Json_serializers.integer_enum_to_yojson arg)) ]
  | EnumValue arg ->
      assoc_to_yojson [ ("enumValue", Some (Shared.Json_serializers.foo_enum_to_yojson arg)) ]
  | TimestampValue arg ->
      assoc_to_yojson
        [
          ( "timestampValue",
            Some (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson arg) );
        ]
  | BlobValue arg ->
      assoc_to_yojson
        [ ("blobValue", Some (Smaws_Lib.Smithy_api.Json_serializers.blob_to_yojson arg)) ]
  | NumberValue arg ->
      assoc_to_yojson
        [ ("numberValue", Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson arg)) ]
  | BooleanValue arg ->
      assoc_to_yojson
        [ ("booleanValue", Some (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson arg)) ]
  | StringValue arg ->
      assoc_to_yojson
        [ ("stringValue", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "my_union: Unknown_value has no value to serialise"

let json_unions_input_to_yojson (x : json_unions_input) =
  assoc_to_yojson [ ("contents", option_to_yojson my_union_to_yojson x.contents) ]

let greeting_with_errors_input_to_yojson (x : greeting_with_errors_input) =
  assoc_to_yojson
    [
      ( "greeting",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.greeting );
    ]

let endpoint_with_host_label_operation_input_to_yojson
    (x : endpoint_with_host_label_operation_input) =
  assoc_to_yojson
    [ ("label", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.label)) ]

let empty_input_and_empty_output_input_to_yojson = unit_to_yojson

let content_type_parameters_input_to_yojson (x : content_type_parameters_input) =
  assoc_to_yojson
    [ ("value", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.value) ]
