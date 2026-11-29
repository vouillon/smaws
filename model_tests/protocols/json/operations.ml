open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ComplexError of complex_error
    | `FooError of foo_error
    | `InvalidGreeting of invalid_greeting
    | `ErrorWithMembers of error_with_members
    | `ErrorWithoutMembers of error_without_members ]

  let error_to_string = function
    | `ComplexError _ -> "aws.protocoltests.json#ComplexError"
    | `FooError _ -> "aws.protocoltests.json#FooError"
    | `InvalidGreeting _ -> "aws.protocoltests.json#InvalidGreeting"
    | `ErrorWithMembers _ -> "aws.protocoltests.json#ErrorWithMembers"
    | `ErrorWithoutMembers _ -> "aws.protocoltests.json#ErrorWithoutMembers"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ComplexError" -> `ComplexError (Json_deserializers.complex_error_of_yojson tree path)
      | _, "FooError" -> `FooError (Json_deserializers.foo_error_of_yojson tree path)
      | _, "InvalidGreeting" ->
          `InvalidGreeting (Json_deserializers.invalid_greeting_of_yojson tree path)
      | _, "ErrorWithMembers" ->
          `ErrorWithMembers (Json_deserializers.error_with_members_of_yojson tree path)
      | _, "ErrorWithoutMembers" ->
          `ErrorWithoutMembers (Json_deserializers.error_without_members_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module ContentTypeParameters = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : content_type_parameters_input) -> [])
      ~input_serializer:(fun (request : content_type_parameters_input) ->
        Json_serializers.content_type_parameters_input_to_yojson request)
      ~shape_name:"JsonProtocol.ContentTypeParameters" ~service
      ~output_deserializer:Json_deserializers.content_type_parameters_output_of_yojson
      ~error_deserializer

  let request context (request : content_type_parameters_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : content_type_parameters_input) =
    Smaws_Lib.Direct.call context operation request
end

module DatetimeOffsets = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"JsonProtocol.DatetimeOffsets" ~service
      ~output_deserializer:Json_deserializers.datetime_offsets_output_of_yojson ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module EmptyOperation = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"JsonProtocol.EmptyOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module EndpointOperation = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"JsonProtocol.EndpointOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module EndpointWithHostLabelOperation = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : host_label_input) -> [])
      ~input_serializer:(fun (request : host_label_input) ->
        Json_serializers.host_label_input_to_yojson request)
      ~shape_name:"JsonProtocol.EndpointWithHostLabelOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : host_label_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : host_label_input) =
    Smaws_Lib.Direct.call context operation request
end

module FractionalSeconds = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"JsonProtocol.FractionalSeconds" ~service
      ~output_deserializer:Json_deserializers.fractional_seconds_output_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GreetingWithErrors = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ComplexError of complex_error
    | `FooError of foo_error
    | `InvalidGreeting of invalid_greeting ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"JsonProtocol.GreetingWithErrors" ~service
      ~output_deserializer:Json_deserializers.greeting_with_errors_output_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module HostWithPathOperation = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"JsonProtocol.HostWithPathOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module JsonEnums = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : json_enums_input_output) -> [])
      ~input_serializer:(fun (request : json_enums_input_output) ->
        Json_serializers.json_enums_input_output_to_yojson request)
      ~shape_name:"JsonProtocol.JsonEnums" ~service
      ~output_deserializer:Json_deserializers.json_enums_input_output_of_yojson ~error_deserializer

  let request context (request : json_enums_input_output) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : json_enums_input_output) =
    Smaws_Lib.Direct.call context operation request
end

module JsonIntEnums = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : json_int_enums_input_output) -> [])
      ~input_serializer:(fun (request : json_int_enums_input_output) ->
        Json_serializers.json_int_enums_input_output_to_yojson request)
      ~shape_name:"JsonProtocol.JsonIntEnums" ~service
      ~output_deserializer:Json_deserializers.json_int_enums_input_output_of_yojson
      ~error_deserializer

  let request context (request : json_int_enums_input_output) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : json_int_enums_input_output) =
    Smaws_Lib.Direct.call context operation request
end

module JsonUnions = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : union_input_output) -> [])
      ~input_serializer:(fun (request : union_input_output) ->
        Json_serializers.union_input_output_to_yojson request)
      ~shape_name:"JsonProtocol.JsonUnions" ~service
      ~output_deserializer:Json_deserializers.union_input_output_of_yojson ~error_deserializer

  let request context (request : union_input_output) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : union_input_output) =
    Smaws_Lib.Direct.call context operation request
end

module KitchenSinkOperation = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ErrorWithMembers of error_with_members
    | `ErrorWithoutMembers of error_without_members ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : kitchen_sink) -> [])
      ~input_serializer:(fun (request : kitchen_sink) ->
        Json_serializers.kitchen_sink_to_yojson request)
      ~shape_name:"JsonProtocol.KitchenSinkOperation" ~service
      ~output_deserializer:Json_deserializers.kitchen_sink_of_yojson ~error_deserializer

  let request context (request : kitchen_sink) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : kitchen_sink) =
    Smaws_Lib.Direct.call context operation request
end

module NullOperation = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : null_operation_input_output) -> [])
      ~input_serializer:(fun (request : null_operation_input_output) ->
        Json_serializers.null_operation_input_output_to_yojson request)
      ~shape_name:"JsonProtocol.NullOperation" ~service
      ~output_deserializer:Json_deserializers.null_operation_input_output_of_yojson
      ~error_deserializer

  let request context (request : null_operation_input_output) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : null_operation_input_output) =
    Smaws_Lib.Direct.call context operation request
end

module OperationWithOptionalInputOutput = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : operation_with_optional_input_output_input) -> [])
      ~input_serializer:(fun (request : operation_with_optional_input_output_input) ->
        Json_serializers.operation_with_optional_input_output_input_to_yojson request)
      ~shape_name:"JsonProtocol.OperationWithOptionalInputOutput" ~service
      ~output_deserializer:Json_deserializers.operation_with_optional_input_output_output_of_yojson
      ~error_deserializer

  let request context (request : operation_with_optional_input_output_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : operation_with_optional_input_output_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutAndGetInlineDocuments = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_and_get_inline_documents_input_output) -> [])
      ~input_serializer:(fun (request : put_and_get_inline_documents_input_output) ->
        Json_serializers.put_and_get_inline_documents_input_output_to_yojson request)
      ~shape_name:"JsonProtocol.PutAndGetInlineDocuments" ~service
      ~output_deserializer:Json_deserializers.put_and_get_inline_documents_input_output_of_yojson
      ~error_deserializer

  let request context (request : put_and_get_inline_documents_input_output) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_and_get_inline_documents_input_output) =
    Smaws_Lib.Direct.call context operation request
end

module PutWithContentEncoding = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_with_content_encoding_input) -> [])
      ~input_serializer:(fun (request : put_with_content_encoding_input) ->
        Json_serializers.put_with_content_encoding_input_to_yojson request)
      ~shape_name:"JsonProtocol.PutWithContentEncoding" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_with_content_encoding_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_with_content_encoding_input) =
    Smaws_Lib.Direct.call context operation request
end

module SimpleScalarProperties = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : simple_scalar_properties_input_output) -> [])
      ~input_serializer:(fun (request : simple_scalar_properties_input_output) ->
        Json_serializers.simple_scalar_properties_input_output_to_yojson request)
      ~shape_name:"JsonProtocol.SimpleScalarProperties" ~service
      ~output_deserializer:Json_deserializers.simple_scalar_properties_input_output_of_yojson
      ~error_deserializer

  let request context (request : simple_scalar_properties_input_output) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : simple_scalar_properties_input_output) =
    Smaws_Lib.Direct.call context operation request
end

module SparseNullsOperation = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : sparse_nulls_operation_input_output) -> [])
      ~input_serializer:(fun (request : sparse_nulls_operation_input_output) ->
        Json_serializers.sparse_nulls_operation_input_output_to_yojson request)
      ~shape_name:"JsonProtocol.SparseNullsOperation" ~service
      ~output_deserializer:Json_deserializers.sparse_nulls_operation_input_output_of_yojson
      ~error_deserializer

  let request context (request : sparse_nulls_operation_input_output) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : sparse_nulls_operation_input_output) =
    Smaws_Lib.Direct.call context operation request
end
