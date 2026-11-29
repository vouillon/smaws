open Types
open Service_metadata
open Query_deserializers
open Ec2_query_serializers

module DatetimeOffsets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"DatetimeOffsets" ~service ~output_deserializer:datetime_offsets_output_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module EmptyInputAndEmptyOutput = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : empty_input_and_empty_output_input) -> [])
      ~input_serializer:(fun (request : empty_input_and_empty_output_input) ->
        empty_input_and_empty_output_input_to_query [] request)
      ~action:"EmptyInputAndEmptyOutput" ~service
      ~output_deserializer:empty_input_and_empty_output_output_of_xml ~error_deserializer

  let request context (request : empty_input_and_empty_output_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : empty_input_and_empty_output_input) =
    Smaws_Lib.Direct.call context operation request
end

module EndpointOperation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"EndpointOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module EndpointWithHostLabelOperation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : host_label_input) -> [])
      ~input_serializer:(fun (request : host_label_input) -> host_label_input_to_query [] request)
      ~action:"EndpointWithHostLabelOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : host_label_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : host_label_input) =
    Smaws_Lib.Direct.call context operation request
end

module FractionalSeconds = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"FractionalSeconds" ~service ~output_deserializer:fractional_seconds_output_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GreetingWithErrors = struct
  let error_to_string = function
    | `ComplexError _ -> "aws.protocoltests.ec2#ComplexError"
    | `InvalidGreeting _ -> "aws.protocoltests.ec2#InvalidGreeting"
    | #Smaws_Lib.Protocols.Ec2Query.error as e -> Smaws_Lib.Protocols.Ec2Query.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body =
    match error.Smaws_Lib.Protocols.Ec2Query.Error.code with
    | "ComplexError" -> (
        match
          Smaws_Lib.Protocols.Ec2Query.Response.parse_error_struct ~body
            ~structParser:complex_error_of_xml
        with
        | Ok s -> `ComplexError s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGreeting" -> (
        match
          Smaws_Lib.Protocols.Ec2Query.Response.parse_error_struct ~body
            ~structParser:invalid_greeting_of_xml
        with
        | Ok s -> `InvalidGreeting s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"GreetingWithErrors" ~service ~output_deserializer:greeting_with_errors_output_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module HostWithPathOperation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"HostWithPathOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module IgnoresWrappingXmlName = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"IgnoresWrappingXmlName" ~service
      ~output_deserializer:ignores_wrapping_xml_name_output_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module NestedStructures = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : nested_structures_input) -> [])
      ~input_serializer:(fun (request : nested_structures_input) ->
        nested_structures_input_to_query [] request)
      ~action:"NestedStructures" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : nested_structures_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : nested_structures_input) =
    Smaws_Lib.Direct.call context operation request
end

module NoInputAndOutput = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"NoInputAndOutput" ~service ~output_deserializer:no_input_and_output_output_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module PutWithContentEncoding = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : put_with_content_encoding_input) -> [])
      ~input_serializer:(fun (request : put_with_content_encoding_input) ->
        put_with_content_encoding_input_to_query [] request)
      ~action:"PutWithContentEncoding" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : put_with_content_encoding_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_with_content_encoding_input) =
    Smaws_Lib.Direct.call context operation request
end

module QueryIdempotencyTokenAutoFill = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : query_idempotency_token_auto_fill_input) -> [])
      ~input_serializer:(fun (request : query_idempotency_token_auto_fill_input) ->
        query_idempotency_token_auto_fill_input_to_query [] request)
      ~action:"QueryIdempotencyTokenAutoFill" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : query_idempotency_token_auto_fill_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : query_idempotency_token_auto_fill_input) =
    Smaws_Lib.Direct.call context operation request
end

module QueryLists = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : query_lists_input) -> [])
      ~input_serializer:(fun (request : query_lists_input) -> query_lists_input_to_query [] request)
      ~action:"QueryLists" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : query_lists_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : query_lists_input) =
    Smaws_Lib.Direct.call context operation request
end

module QueryTimestamps = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : query_timestamps_input) -> [])
      ~input_serializer:(fun (request : query_timestamps_input) ->
        query_timestamps_input_to_query [] request)
      ~action:"QueryTimestamps" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : query_timestamps_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : query_timestamps_input) =
    Smaws_Lib.Direct.call context operation request
end

module RecursiveXmlShapes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"RecursiveXmlShapes" ~service ~output_deserializer:recursive_xml_shapes_output_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module SimpleInputParams = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : simple_input_params_input) -> [])
      ~input_serializer:(fun (request : simple_input_params_input) ->
        simple_input_params_input_to_query [] request)
      ~action:"SimpleInputParams" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : simple_input_params_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : simple_input_params_input) =
    Smaws_Lib.Direct.call context operation request
end

module SimpleScalarXmlProperties = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"SimpleScalarXmlProperties" ~service
      ~output_deserializer:simple_scalar_xml_properties_output_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module XmlBlobs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"XmlBlobs" ~service ~output_deserializer:xml_blobs_output_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module XmlEmptyBlobs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"XmlEmptyBlobs" ~service ~output_deserializer:xml_blobs_output_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module XmlEmptyLists = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"XmlEmptyLists" ~service ~output_deserializer:xml_lists_output_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module XmlEnums = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"XmlEnums" ~service ~output_deserializer:xml_enums_output_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module XmlIntEnums = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"XmlIntEnums" ~service ~output_deserializer:xml_int_enums_output_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module XmlLists = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"XmlLists" ~service ~output_deserializer:xml_lists_output_of_xml ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module XmlNamespaces = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"XmlNamespaces" ~service ~output_deserializer:xml_namespaces_output_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module XmlTimestamps = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Ec2_query_serializers.unit__to_query [] request)
      ~action:"XmlTimestamps" ~service ~output_deserializer:xml_timestamps_output_of_xml
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end
