open Types

let foo_union_to_query path (x : foo_union) =
  match x with
  | Integer v -> Smaws_Lib.Protocols.Ec2Query.Serialize.int_field (List.append path [ "Integer" ]) v
  | String v ->
      Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "String" ]) v
  | Unknown_value _ -> Stdlib.invalid_arg "foo_union: Unknown_value has no value to serialise"

let union_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query foo_union_to_query path xs

let timestamp_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_iso_field p v)
    path xs

let timestamp_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_iso_field p v)
    path xs

let text_plain_blob_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.blob_field path v

let greeting_struct_to_query path (x : greeting_struct) =
  List.concat
    [
      (match x.hi with
      | None -> []
      | Some v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field (List.append path [ "Hi" ]) v);
    ]

let structure_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query greeting_struct_to_query path xs

let string_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    path xs

let string_map_to_query path pairs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.map_to_query "key" "value"
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    path pairs

let string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    path xs

let string_list_map_to_query path pairs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.map_to_query "key" "value"
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    string_list_to_query path pairs

let sparse_string_map_to_query path pairs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.map_to_query "key" "value"
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    path pairs

let sparse_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    path xs

let sparse_short_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.int_field p v)
    path xs

let short_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.int_field p v)
    path xs

let short_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.int_field p v)
    path xs

let nested_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string_list_to_query path xs

let long_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.long_field p v)
    path xs

let long_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.long_field p v)
    path xs

let list_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string_list_to_query path xs

let jpeg_blob_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.blob_field path v

let integer_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.int_field p v)
    path xs

let integer_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.int_field p v)
    path xs

let integer_enum_to_query path (x : integer_enum) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | C -> string_of_int 3
    | B -> string_of_int 2
    | A -> string_of_int 1
    | Unknown_value v -> string_of_int v)

let integer_enum_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query integer_enum_to_query path xs

let integer_enum_map_to_query path pairs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.map_to_query "key" "value"
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    integer_enum_to_query path pairs

let integer_enum_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query integer_enum_to_query path xs

let http_date_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_httpdate_field path v

let http_date_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query http_date_to_query path xs

let greeting_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query greeting_struct_to_query path xs

let foo_enum_to_query path (x : foo_enum) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | ZERO -> "0"
    | ONE -> "1"
    | BAR -> "Bar"
    | BAZ -> "Baz"
    | FOO -> "Foo"
    | Unknown_value v -> v)

let foo_enum_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query foo_enum_to_query path xs

let foo_enum_map_to_query path pairs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.map_to_query "key" "value"
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.string_field p v)
    foo_enum_to_query path pairs

let foo_enum_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query foo_enum_to_query path xs

let float_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.float_field p v)
    path xs

let epoch_seconds_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_epoch_field path v

let double_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.float_field p v)
    path xs

let date_time_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_iso_field path v

let date_time_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query date_time_to_query path xs

let date_time_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query date_time_to_query path xs

let byte_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.int_field p v)
    path xs

let byte_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.int_field p v)
    path xs

let boolean_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.bool_field p v)
    path xs

let boolean_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.bool_field p v)
    path xs

let blob_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.blob_field p v)
    path xs

let blob_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    (fun p v -> Smaws_Lib.Protocols.Ec2Query.Serialize.blob_field p v)
    path xs
