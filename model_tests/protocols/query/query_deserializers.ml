open Types

let unit_of_xml _ = ()

let xml_timestamps_output_of_xml i =
  let r_http_date_on_target = ref None in
  let r_http_date = ref None in
  let r_epoch_seconds_on_target = ref None in
  let r_epoch_seconds = ref None in
  let r_date_time_on_target = ref None in
  let r_date_time = ref None in
  let r_normal = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "httpDateOnTarget";
      "httpDate";
      "epochSecondsOnTarget";
      "epochSeconds";
      "dateTimeOnTarget";
      "dateTime";
      "normal";
    ] (fun tag _ ->
      match tag with
      | "httpDateOnTarget" ->
          r_http_date_on_target :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "httpDateOnTarget"
                 (fun i _ -> Shared.Query_deserializers.http_date_of_xml i)
                 ())
      | "httpDate" ->
          r_http_date :=
            Some
              (Smaws_Lib.Protocols.AwsQuery.Deserialize.timestamp_httpdate_of_string
                 (Smaws_Lib.Xml.Parse.Read.element i "httpDate" ()))
      | "epochSecondsOnTarget" ->
          r_epoch_seconds_on_target :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "epochSecondsOnTarget"
                 (fun i _ -> Shared.Query_deserializers.epoch_seconds_of_xml i)
                 ())
      | "epochSeconds" ->
          r_epoch_seconds :=
            Some
              (Smaws_Lib.Protocols.AwsQuery.Deserialize.timestamp_epoch_of_string
                 (Smaws_Lib.Xml.Parse.Read.element i "epochSeconds" ()))
      | "dateTimeOnTarget" ->
          r_date_time_on_target :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "dateTimeOnTarget"
                 (fun i _ -> Shared.Query_deserializers.date_time_of_xml i)
                 ())
      | "dateTime" ->
          r_date_time :=
            Some
              (Smaws_Lib.Protocols.AwsQuery.Deserialize.timestamp_iso_of_string
                 (Smaws_Lib.Xml.Parse.Read.element i "dateTime" ()))
      | "normal" ->
          r_normal :=
            Some
              (Smaws_Lib.Protocols.AwsQuery.Deserialize.timestamp_iso_of_string
                 (Smaws_Lib.Xml.Parse.Read.element i "normal" ()))
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     http_date_on_target = ( ! ) r_http_date_on_target;
     http_date = ( ! ) r_http_date;
     epoch_seconds_on_target = ( ! ) r_epoch_seconds_on_target;
     epoch_seconds = ( ! ) r_epoch_seconds;
     date_time_on_target = ( ! ) r_date_time_on_target;
     date_time = ( ! ) r_date_time;
     normal = ( ! ) r_normal;
   }
    : xml_timestamps_output)

let xml_namespaced_list_of_xml i = Smaws_Lib.Xml.Parse.Read.elements i "member" ()

let xml_namespace_nested_of_xml i =
  let r_values = ref None in
  let r_foo = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "values"; "foo" ] (fun tag _ ->
      match tag with
      | "values" ->
          r_values :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "values"
                 (fun i _ -> Smaws_Lib.Xml.Parse.Read.elements i "member" ())
                 ())
      | "foo" -> r_foo := Some (Smaws_Lib.Xml.Parse.Read.element i "foo" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ values = ( ! ) r_values; foo = ( ! ) r_foo } : xml_namespace_nested)

let xml_namespaces_output_of_xml i =
  let r_nested = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "nested" ] (fun tag _ ->
      match tag with
      | "nested" ->
          r_nested :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "nested"
                 (fun i _ -> xml_namespace_nested_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ nested = ( ! ) r_nested } : xml_namespaces_output)

let xml_maps_xml_name_output_map_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "entry"
    (fun i _ ->
      let r_k = ref None and r_v = ref None in
      Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Attribute"; "Setting" ] (fun tag _ ->
          if String.equal tag "Attribute" then
            r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "Attribute" ())
          else if String.equal tag "Setting" then
            r_v :=
              Some
                (Smaws_Lib.Xml.Parse.Read.sequence i "Setting"
                   (fun i _ -> Shared.Query_deserializers.greeting_struct_of_xml i)
                   ())
          else Smaws_Lib.Xml.Parse.Read.skip_element i);
      ( Smaws_Lib.Xml.Parse.required "Attribute" !r_k i,
        Smaws_Lib.Xml.Parse.required "Setting" !r_v i ))
    ()

let xml_maps_xml_name_output_of_xml i =
  let r_my_map = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "myMap" ] (fun tag _ ->
      match tag with
      | "myMap" ->
          r_my_map :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "myMap"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "entry"
                     (fun i _ ->
                       let r_k = ref None and r_v = ref None in
                       Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Attribute"; "Setting" ]
                         (fun tag _ ->
                           if String.equal tag "Attribute" then
                             r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "Attribute" ())
                           else if String.equal tag "Setting" then
                             r_v :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "Setting"
                                    (fun i _ -> Shared.Query_deserializers.greeting_struct_of_xml i)
                                    ())
                           else Smaws_Lib.Xml.Parse.Read.skip_element i);
                       ( Smaws_Lib.Xml.Parse.required "Attribute" !r_k i,
                         Smaws_Lib.Xml.Parse.required "Setting" !r_v i ))
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ my_map = ( ! ) r_my_map } : xml_maps_xml_name_output)

let xml_maps_output_map_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "entry"
    (fun i _ ->
      let r_k = ref None and r_v = ref None in
      Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
          if String.equal tag "key" then r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "key" ())
          else if String.equal tag "value" then
            r_v :=
              Some
                (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                   (fun i _ -> Shared.Query_deserializers.greeting_struct_of_xml i)
                   ())
          else Smaws_Lib.Xml.Parse.Read.skip_element i);
      (Smaws_Lib.Xml.Parse.required "key" !r_k i, Smaws_Lib.Xml.Parse.required "value" !r_v i))
    ()

let xml_maps_output_of_xml i =
  let r_my_map = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "myMap" ] (fun tag _ ->
      match tag with
      | "myMap" ->
          r_my_map :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "myMap"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "entry"
                     (fun i _ ->
                       let r_k = ref None and r_v = ref None in
                       Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
                           if String.equal tag "key" then
                             r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "key" ())
                           else if String.equal tag "value" then
                             r_v :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                                    (fun i _ -> Shared.Query_deserializers.greeting_struct_of_xml i)
                                    ())
                           else Smaws_Lib.Xml.Parse.Read.skip_element i);
                       ( Smaws_Lib.Xml.Parse.required "key" !r_k i,
                         Smaws_Lib.Xml.Parse.required "value" !r_v i ))
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ my_map = ( ! ) r_my_map } : xml_maps_output)

let renamed_list_members_of_xml i = Smaws_Lib.Xml.Parse.Read.elements i "item" ()
let list_with_member_namespace_of_xml i = Smaws_Lib.Xml.Parse.Read.elements i "member" ()
let list_with_namespace_of_xml i = Smaws_Lib.Xml.Parse.Read.elements i "member" ()

let structure_list_member_of_xml i =
  let r_b = ref None in
  let r_a = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "other"; "value" ] (fun tag _ ->
      match tag with
      | "other" -> r_b := Some (Smaws_Lib.Xml.Parse.Read.element i "other" ())
      | "value" -> r_a := Some (Smaws_Lib.Xml.Parse.Read.element i "value" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ b = ( ! ) r_b; a = ( ! ) r_a } : structure_list_member)

let structure_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "item" (fun i _ -> structure_list_member_of_xml i) ()

let xml_lists_output_of_xml i =
  let r_structure_list = ref None in
  let r_flattened_list_with_namespace = ref None in
  let r_flattened_list_with_member_namespace = ref None in
  let r_flattened_list2 = ref None in
  let r_flattened_list = ref None in
  let r_renamed_list_members = ref None in
  let r_nested_string_list = ref None in
  let r_int_enum_list = ref None in
  let r_enum_list = ref None in
  let r_timestamp_list = ref None in
  let r_boolean_list = ref None in
  let r_integer_list = ref None in
  let r_string_set = ref None in
  let r_string_list = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "myStructureList";
      "flattenedListWithNamespace";
      "flattenedListWithMemberNamespace";
      "customName";
      "flattenedList";
      "renamed";
      "nestedStringList";
      "intEnumList";
      "enumList";
      "timestampList";
      "booleanList";
      "integerList";
      "stringSet";
      "stringList";
    ] (fun tag _ ->
      match tag with
      | "myStructureList" ->
          r_structure_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "myStructureList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "item"
                     (fun i _ -> structure_list_member_of_xml i)
                     ())
                 ())
      | "flattenedListWithNamespace" ->
          r_flattened_list_with_namespace :=
            Some (Smaws_Lib.Xml.Parse.Read.elements i "flattenedListWithNamespace" ())
      | "flattenedListWithMemberNamespace" ->
          r_flattened_list_with_member_namespace :=
            Some (Smaws_Lib.Xml.Parse.Read.elements i "flattenedListWithMemberNamespace" ())
      | "customName" ->
          r_flattened_list2 := Some (Smaws_Lib.Xml.Parse.Read.elements i "customName" ())
      | "flattenedList" ->
          r_flattened_list := Some (Smaws_Lib.Xml.Parse.Read.elements i "flattenedList" ())
      | "renamed" ->
          r_renamed_list_members :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "renamed"
                 (fun i _ -> Smaws_Lib.Xml.Parse.Read.elements i "item" ())
                 ())
      | "nestedStringList" ->
          r_nested_string_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "nestedStringList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> Shared.Query_deserializers.string_list_of_xml i)
                     ())
                 ())
      | "intEnumList" ->
          r_int_enum_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "intEnumList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> Shared.Query_deserializers.integer_enum_of_xml i)
                     ())
                 ())
      | "enumList" ->
          r_enum_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "enumList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> Shared.Query_deserializers.foo_enum_of_xml i)
                     ())
                 ())
      | "timestampList" ->
          r_timestamp_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "timestampList"
                 (fun i _ ->
                   List.map
                     (fun s ->
                       let ts, _, _ = Result.get_ok (Ptime.of_rfc3339 s) in
                       ts)
                     (Smaws_Lib.Xml.Parse.Read.elements i "member" ()))
                 ())
      | "booleanList" ->
          r_boolean_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "booleanList"
                 (fun i _ ->
                   List.map
                     (fun s -> bool_of_string s)
                     (Smaws_Lib.Xml.Parse.Read.elements i "member" ()))
                 ())
      | "integerList" ->
          r_integer_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "integerList"
                 (fun i _ ->
                   List.map
                     (fun s -> int_of_string s)
                     (Smaws_Lib.Xml.Parse.Read.elements i "member" ()))
                 ())
      | "stringSet" ->
          r_string_set :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "stringSet"
                 (fun i _ -> Smaws_Lib.Xml.Parse.Read.elements i "member" ())
                 ())
      | "stringList" ->
          r_string_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "stringList"
                 (fun i _ -> Smaws_Lib.Xml.Parse.Read.elements i "member" ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     structure_list = ( ! ) r_structure_list;
     flattened_list_with_namespace = ( ! ) r_flattened_list_with_namespace;
     flattened_list_with_member_namespace = ( ! ) r_flattened_list_with_member_namespace;
     flattened_list2 = ( ! ) r_flattened_list2;
     flattened_list = ( ! ) r_flattened_list;
     renamed_list_members = ( ! ) r_renamed_list_members;
     nested_string_list = ( ! ) r_nested_string_list;
     int_enum_list = ( ! ) r_int_enum_list;
     enum_list = ( ! ) r_enum_list;
     timestamp_list = ( ! ) r_timestamp_list;
     boolean_list = ( ! ) r_boolean_list;
     integer_list = ( ! ) r_integer_list;
     string_set = ( ! ) r_string_set;
     string_list = ( ! ) r_string_list;
   }
    : xml_lists_output)

let xml_int_enums_output_of_xml i =
  let r_int_enum_map = ref None in
  let r_int_enum_set = ref None in
  let r_int_enum_list = ref None in
  let r_int_enum3 = ref None in
  let r_int_enum2 = ref None in
  let r_int_enum1 = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "intEnumMap"; "intEnumSet"; "intEnumList"; "intEnum3"; "intEnum2"; "intEnum1" ] (fun tag _ ->
      match tag with
      | "intEnumMap" ->
          r_int_enum_map :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "intEnumMap"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "entry"
                     (fun i _ ->
                       let r_k = ref None and r_v = ref None in
                       Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
                           if String.equal tag "key" then
                             r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "key" ())
                           else if String.equal tag "value" then
                             r_v :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                                    (fun i _ -> Shared.Query_deserializers.integer_enum_of_xml i)
                                    ())
                           else Smaws_Lib.Xml.Parse.Read.skip_element i);
                       ( Smaws_Lib.Xml.Parse.required "key" !r_k i,
                         Smaws_Lib.Xml.Parse.required "value" !r_v i ))
                     ())
                 ())
      | "intEnumSet" ->
          r_int_enum_set :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "intEnumSet"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> Shared.Query_deserializers.integer_enum_of_xml i)
                     ())
                 ())
      | "intEnumList" ->
          r_int_enum_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "intEnumList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> Shared.Query_deserializers.integer_enum_of_xml i)
                     ())
                 ())
      | "intEnum3" ->
          r_int_enum3 :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "intEnum3"
                 (fun i _ -> Shared.Query_deserializers.integer_enum_of_xml i)
                 ())
      | "intEnum2" ->
          r_int_enum2 :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "intEnum2"
                 (fun i _ -> Shared.Query_deserializers.integer_enum_of_xml i)
                 ())
      | "intEnum1" ->
          r_int_enum1 :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "intEnum1"
                 (fun i _ -> Shared.Query_deserializers.integer_enum_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     int_enum_map = ( ! ) r_int_enum_map;
     int_enum_set = ( ! ) r_int_enum_set;
     int_enum_list = ( ! ) r_int_enum_list;
     int_enum3 = ( ! ) r_int_enum3;
     int_enum2 = ( ! ) r_int_enum2;
     int_enum1 = ( ! ) r_int_enum1;
   }
    : xml_int_enums_output)

let xml_enums_output_of_xml i =
  let r_foo_enum_map = ref None in
  let r_foo_enum_set = ref None in
  let r_foo_enum_list = ref None in
  let r_foo_enum3 = ref None in
  let r_foo_enum2 = ref None in
  let r_foo_enum1 = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "fooEnumMap"; "fooEnumSet"; "fooEnumList"; "fooEnum3"; "fooEnum2"; "fooEnum1" ] (fun tag _ ->
      match tag with
      | "fooEnumMap" ->
          r_foo_enum_map :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "fooEnumMap"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "entry"
                     (fun i _ ->
                       let r_k = ref None and r_v = ref None in
                       Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
                           if String.equal tag "key" then
                             r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "key" ())
                           else if String.equal tag "value" then
                             r_v :=
                               Some
                                 (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                                    (fun i _ -> Shared.Query_deserializers.foo_enum_of_xml i)
                                    ())
                           else Smaws_Lib.Xml.Parse.Read.skip_element i);
                       ( Smaws_Lib.Xml.Parse.required "key" !r_k i,
                         Smaws_Lib.Xml.Parse.required "value" !r_v i ))
                     ())
                 ())
      | "fooEnumSet" ->
          r_foo_enum_set :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "fooEnumSet"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> Shared.Query_deserializers.foo_enum_of_xml i)
                     ())
                 ())
      | "fooEnumList" ->
          r_foo_enum_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "fooEnumList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member"
                     (fun i _ -> Shared.Query_deserializers.foo_enum_of_xml i)
                     ())
                 ())
      | "fooEnum3" ->
          r_foo_enum3 :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "fooEnum3"
                 (fun i _ -> Shared.Query_deserializers.foo_enum_of_xml i)
                 ())
      | "fooEnum2" ->
          r_foo_enum2 :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "fooEnum2"
                 (fun i _ -> Shared.Query_deserializers.foo_enum_of_xml i)
                 ())
      | "fooEnum1" ->
          r_foo_enum1 :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "fooEnum1"
                 (fun i _ -> Shared.Query_deserializers.foo_enum_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     foo_enum_map = ( ! ) r_foo_enum_map;
     foo_enum_set = ( ! ) r_foo_enum_set;
     foo_enum_list = ( ! ) r_foo_enum_list;
     foo_enum3 = ( ! ) r_foo_enum3;
     foo_enum2 = ( ! ) r_foo_enum2;
     foo_enum1 = ( ! ) r_foo_enum1;
   }
    : xml_enums_output)

let xml_blobs_output_of_xml i =
  let r_data = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "data" ] (fun tag _ ->
      match tag with
      | "data" ->
          r_data :=
            Some
              (Bytes.of_string (Base64.decode_exn (Smaws_Lib.Xml.Parse.Read.element i "data" ())))
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ data = ( ! ) r_data } : xml_blobs_output)

let simple_scalar_xml_properties_output_of_xml i =
  let r_double_value = ref None in
  let r_float_value = ref None in
  let r_long_value = ref None in
  let r_integer_value = ref None in
  let r_short_value = ref None in
  let r_byte_value = ref None in
  let r_false_boolean_value = ref None in
  let r_true_boolean_value = ref None in
  let r_empty_string_value = ref None in
  let r_string_value = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "DoubleDribble";
      "floatValue";
      "longValue";
      "integerValue";
      "shortValue";
      "byteValue";
      "falseBooleanValue";
      "trueBooleanValue";
      "emptyStringValue";
      "stringValue";
    ] (fun tag _ ->
      match tag with
      | "DoubleDribble" ->
          r_double_value :=
            Some (float_of_string (Smaws_Lib.Xml.Parse.Read.element i "DoubleDribble" ()))
      | "floatValue" ->
          r_float_value :=
            Some (float_of_string (Smaws_Lib.Xml.Parse.Read.element i "floatValue" ()))
      | "longValue" ->
          r_long_value :=
            Some
              (Smaws_Lib.CoreTypes.Int64.of_string
                 (Smaws_Lib.Xml.Parse.Read.element i "longValue" ()))
      | "integerValue" ->
          r_integer_value :=
            Some (int_of_string (Smaws_Lib.Xml.Parse.Read.element i "integerValue" ()))
      | "shortValue" ->
          r_short_value := Some (int_of_string (Smaws_Lib.Xml.Parse.Read.element i "shortValue" ()))
      | "byteValue" ->
          r_byte_value := Some (int_of_string (Smaws_Lib.Xml.Parse.Read.element i "byteValue" ()))
      | "falseBooleanValue" ->
          r_false_boolean_value :=
            Some (bool_of_string (Smaws_Lib.Xml.Parse.Read.element i "falseBooleanValue" ()))
      | "trueBooleanValue" ->
          r_true_boolean_value :=
            Some (bool_of_string (Smaws_Lib.Xml.Parse.Read.element i "trueBooleanValue" ()))
      | "emptyStringValue" ->
          r_empty_string_value := Some (Smaws_Lib.Xml.Parse.Read.element i "emptyStringValue" ())
      | "stringValue" ->
          r_string_value := Some (Smaws_Lib.Xml.Parse.Read.element i "stringValue" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     double_value = ( ! ) r_double_value;
     float_value = ( ! ) r_float_value;
     long_value = ( ! ) r_long_value;
     integer_value = ( ! ) r_integer_value;
     short_value = ( ! ) r_short_value;
     byte_value = ( ! ) r_byte_value;
     false_boolean_value = ( ! ) r_false_boolean_value;
     true_boolean_value = ( ! ) r_true_boolean_value;
     empty_string_value = ( ! ) r_empty_string_value;
     string_value = ( ! ) r_string_value;
   }
    : simple_scalar_xml_properties_output)

let rec recursive_xml_shapes_output_nested1_of_xml i =
  let r_nested = ref None in
  let r_foo = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "nested"; "foo" ] (fun tag _ ->
      match tag with
      | "nested" ->
          r_nested :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "nested"
                 (fun i _ -> recursive_xml_shapes_output_nested2_of_xml i)
                 ())
      | "foo" -> r_foo := Some (Smaws_Lib.Xml.Parse.Read.element i "foo" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ nested = ( ! ) r_nested; foo = ( ! ) r_foo } : recursive_xml_shapes_output_nested1)

and recursive_xml_shapes_output_nested2_of_xml i =
  let r_recursive_member = ref None in
  let r_bar = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "recursiveMember"; "bar" ] (fun tag _ ->
      match tag with
      | "recursiveMember" ->
          r_recursive_member :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "recursiveMember"
                 (fun i _ -> recursive_xml_shapes_output_nested1_of_xml i)
                 ())
      | "bar" -> r_bar := Some (Smaws_Lib.Xml.Parse.Read.element i "bar" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ recursive_member = ( ! ) r_recursive_member; bar = ( ! ) r_bar }
    : recursive_xml_shapes_output_nested2)

let recursive_xml_shapes_output_of_xml i =
  let r_nested = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "nested" ] (fun tag _ ->
      match tag with
      | "nested" ->
          r_nested :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "nested"
                 (fun i _ -> recursive_xml_shapes_output_nested1_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ nested = ( ! ) r_nested } : recursive_xml_shapes_output)

let no_input_and_output_output_of_xml i = ()

let invalid_greeting_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Message" ] (fun tag _ ->
      match tag with
      | "Message" -> r_message := Some (Smaws_Lib.Xml.Parse.Read.element i "Message" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_greeting)

let ignores_wrapping_xml_name_output_of_xml i =
  let r_foo = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "foo" ] (fun tag _ ->
      match tag with
      | "foo" -> r_foo := Some (Smaws_Lib.Xml.Parse.Read.element i "foo" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ foo = ( ! ) r_foo } : ignores_wrapping_xml_name_output)

let greeting_with_errors_output_of_xml i =
  let r_greeting = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "greeting" ] (fun tag _ ->
      match tag with
      | "greeting" -> r_greeting := Some (Smaws_Lib.Xml.Parse.Read.element i "greeting" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ greeting = ( ! ) r_greeting } : greeting_with_errors_output)

let custom_code_error_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Message" ] (fun tag _ ->
      match tag with
      | "Message" -> r_message := Some (Smaws_Lib.Xml.Parse.Read.element i "Message" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : custom_code_error)

let complex_nested_error_data_of_xml i =
  let r_foo = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Foo" ] (fun tag _ ->
      match tag with
      | "Foo" -> r_foo := Some (Smaws_Lib.Xml.Parse.Read.element i "Foo" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ foo = ( ! ) r_foo } : complex_nested_error_data)

let complex_error_of_xml i =
  let r_nested = ref None in
  let r_top_level = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Nested"; "TopLevel" ] (fun tag _ ->
      match tag with
      | "Nested" ->
          r_nested :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Nested"
                 (fun i _ -> complex_nested_error_data_of_xml i)
                 ())
      | "TopLevel" -> r_top_level := Some (Smaws_Lib.Xml.Parse.Read.element i "TopLevel" ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ nested = ( ! ) r_nested; top_level = ( ! ) r_top_level } : complex_error)

let fractional_seconds_output_of_xml i =
  let r_datetime = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "datetime" ] (fun tag _ ->
      match tag with
      | "datetime" ->
          r_datetime :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "datetime"
                 (fun i _ -> Shared.Query_deserializers.date_time_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ datetime = ( ! ) r_datetime } : fractional_seconds_output)

let flattened_xml_map_with_xml_namespace_output_map_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "entry"
    (fun i _ ->
      let r_k = ref None and r_v = ref None in
      Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "K"; "V" ] (fun tag _ ->
          if String.equal tag "K" then r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "K" ())
          else if String.equal tag "V" then r_v := Some (Smaws_Lib.Xml.Parse.Read.element i "V" ())
          else Smaws_Lib.Xml.Parse.Read.skip_element i);
      (Smaws_Lib.Xml.Parse.required "K" !r_k i, Smaws_Lib.Xml.Parse.required "V" !r_v i))
    ()

let flattened_xml_map_with_xml_namespace_output_of_xml i =
  let r_my_map = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "KVP" ] (fun tag _ ->
      match tag with
      | "KVP" ->
          r_my_map :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequences i "KVP"
                 (fun i _ ->
                   let r_k = ref None and r_v = ref None in
                   Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "K"; "V" ] (fun tag _ ->
                       if String.equal tag "K" then
                         r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "K" ())
                       else if String.equal tag "V" then
                         r_v := Some (Smaws_Lib.Xml.Parse.Read.element i "V" ())
                       else Smaws_Lib.Xml.Parse.Read.skip_element i);
                   (Smaws_Lib.Xml.Parse.required "K" !r_k i, Smaws_Lib.Xml.Parse.required "V" !r_v i))
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ my_map = ( ! ) r_my_map } : flattened_xml_map_with_xml_namespace_output)

let flattened_xml_map_with_xml_name_output_map_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "entry"
    (fun i _ ->
      let r_k = ref None and r_v = ref None in
      Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "K"; "V" ] (fun tag _ ->
          if String.equal tag "K" then r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "K" ())
          else if String.equal tag "V" then r_v := Some (Smaws_Lib.Xml.Parse.Read.element i "V" ())
          else Smaws_Lib.Xml.Parse.Read.skip_element i);
      (Smaws_Lib.Xml.Parse.required "K" !r_k i, Smaws_Lib.Xml.Parse.required "V" !r_v i))
    ()

let flattened_xml_map_with_xml_name_output_of_xml i =
  let r_my_map = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "KVP" ] (fun tag _ ->
      match tag with
      | "KVP" ->
          r_my_map :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequences i "KVP"
                 (fun i _ ->
                   let r_k = ref None and r_v = ref None in
                   Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "K"; "V" ] (fun tag _ ->
                       if String.equal tag "K" then
                         r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "K" ())
                       else if String.equal tag "V" then
                         r_v := Some (Smaws_Lib.Xml.Parse.Read.element i "V" ())
                       else Smaws_Lib.Xml.Parse.Read.skip_element i);
                   (Smaws_Lib.Xml.Parse.required "K" !r_k i, Smaws_Lib.Xml.Parse.required "V" !r_v i))
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ my_map = ( ! ) r_my_map } : flattened_xml_map_with_xml_name_output)

let flattened_xml_map_output_of_xml i =
  let r_my_map = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "myMap" ] (fun tag _ ->
      match tag with
      | "myMap" ->
          r_my_map :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequences i "myMap"
                 (fun i _ ->
                   let r_k = ref None and r_v = ref None in
                   Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "key"; "value" ] (fun tag _ ->
                       if String.equal tag "key" then
                         r_k := Some (Smaws_Lib.Xml.Parse.Read.element i "key" ())
                       else if String.equal tag "value" then
                         r_v :=
                           Some
                             (Smaws_Lib.Xml.Parse.Read.sequence i "value"
                                (fun i _ -> Shared.Query_deserializers.foo_enum_of_xml i)
                                ())
                       else Smaws_Lib.Xml.Parse.Read.skip_element i);
                   ( Smaws_Lib.Xml.Parse.required "key" !r_k i,
                     Smaws_Lib.Xml.Parse.required "value" !r_v i ))
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ my_map = ( ! ) r_my_map } : flattened_xml_map_output)

let empty_input_and_empty_output_output_of_xml i = ()

let datetime_offsets_output_of_xml i =
  let r_datetime = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "datetime" ] (fun tag _ ->
      match tag with
      | "datetime" ->
          r_datetime :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "datetime"
                 (fun i _ -> Shared.Query_deserializers.date_time_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ datetime = ( ! ) r_datetime } : datetime_offsets_output)
