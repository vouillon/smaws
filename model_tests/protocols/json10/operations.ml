open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ComplexError of complex_error
    | `FooError of foo_error
    | `InvalidGreeting of invalid_greeting ]

  let error_to_string = function
    | `ComplexError _ -> "aws.protocoltests.json10#ComplexError"
    | `FooError _ -> "aws.protocoltests.json10#FooError"
    | `InvalidGreeting _ -> "aws.protocoltests.json10#InvalidGreeting"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ComplexError" -> `ComplexError (Json_deserializers.complex_error_of_yojson tree path)
      | _, "FooError" -> `FooError (Json_deserializers.foo_error_of_yojson tree path)
      | _, "InvalidGreeting" ->
          `InvalidGreeting (Json_deserializers.invalid_greeting_of_yojson tree path)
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
      ~shape_name:"JsonRpc10.ContentTypeParameters" ~service
      ~output_deserializer:Json_deserializers.content_type_parameters_output_of_yojson
      ~error_deserializer

  let request context (request : content_type_parameters_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : content_type_parameters_input) =
    Smaws_Lib.Direct.call context operation request
end

module EmptyInputAndEmptyOutput = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : empty_input_and_empty_output_input) -> [])
      ~input_serializer:(fun (request : empty_input_and_empty_output_input) ->
        Json_serializers.empty_input_and_empty_output_input_to_yojson request)
      ~shape_name:"JsonRpc10.EmptyInputAndEmptyOutput" ~service
      ~output_deserializer:Json_deserializers.empty_input_and_empty_output_output_of_yojson
      ~error_deserializer

  let request context (request : empty_input_and_empty_output_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : empty_input_and_empty_output_input) =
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
      ~shape_name:"JsonRpc10.EndpointOperation" ~service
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
      ~endpoint_params:(fun (_ : endpoint_with_host_label_operation_input) -> [])
      ~input_serializer:(fun (request : endpoint_with_host_label_operation_input) ->
        Json_serializers.endpoint_with_host_label_operation_input_to_yojson request)
      ~shape_name:"JsonRpc10.EndpointWithHostLabelOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : endpoint_with_host_label_operation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : endpoint_with_host_label_operation_input) =
    Smaws_Lib.Direct.call context operation request
end

module GreetingWithErrors = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ComplexError of complex_error
    | `FooError of foo_error
    | `InvalidGreeting of invalid_greeting ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : greeting_with_errors_input) -> [])
      ~input_serializer:(fun (request : greeting_with_errors_input) ->
        Json_serializers.greeting_with_errors_input_to_yojson request)
      ~shape_name:"JsonRpc10.GreetingWithErrors" ~service
      ~output_deserializer:Json_deserializers.greeting_with_errors_output_of_yojson
      ~error_deserializer

  let request context (request : greeting_with_errors_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : greeting_with_errors_input) =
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
      ~shape_name:"JsonRpc10.HostWithPathOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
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
      ~endpoint_params:(fun (_ : json_unions_input) -> [])
      ~input_serializer:(fun (request : json_unions_input) ->
        Json_serializers.json_unions_input_to_yojson request)
      ~shape_name:"JsonRpc10.JsonUnions" ~service
      ~output_deserializer:Json_deserializers.json_unions_output_of_yojson ~error_deserializer

  let request context (request : json_unions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : json_unions_input) =
    Smaws_Lib.Direct.call context operation request
end

module NoInputAndNoOutput = struct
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
      ~shape_name:"JsonRpc10.NoInputAndNoOutput" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module NoInputAndOutput = struct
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
      ~shape_name:"JsonRpc10.NoInputAndOutput" ~service
      ~output_deserializer:Json_deserializers.no_input_and_output_output_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module OperationWithDefaults = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : operation_with_defaults_input) -> [])
      ~input_serializer:(fun (request : operation_with_defaults_input) ->
        Json_serializers.operation_with_defaults_input_to_yojson request)
      ~shape_name:"JsonRpc10.OperationWithDefaults" ~service
      ~output_deserializer:Json_deserializers.operation_with_defaults_output_of_yojson
      ~error_deserializer

  let request context (request : operation_with_defaults_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : operation_with_defaults_input) =
    Smaws_Lib.Direct.call context operation request
end

module OperationWithNestedStructure = struct
  type errors = [ | Smaws_Lib.Protocols.AwsJson.error ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    let open Smaws_Lib.Protocols.AwsJson in
    error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : operation_with_nested_structure_input) -> [])
      ~input_serializer:(fun (request : operation_with_nested_structure_input) ->
        Json_serializers.operation_with_nested_structure_input_to_yojson request)
      ~shape_name:"JsonRpc10.OperationWithNestedStructure" ~service
      ~output_deserializer:Json_deserializers.operation_with_nested_structure_output_of_yojson
      ~error_deserializer

  let request context (request : operation_with_nested_structure_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : operation_with_nested_structure_input) =
    Smaws_Lib.Direct.call context operation request
end

module OperationWithRequiredMembers = struct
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
      ~shape_name:"JsonRpc10.OperationWithRequiredMembers" ~service
      ~output_deserializer:Json_deserializers.operation_with_required_members_output_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module OperationWithRequiredMembersWithDefaults = struct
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
      ~shape_name:"JsonRpc10.OperationWithRequiredMembersWithDefaults" ~service
      ~output_deserializer:
        Json_deserializers.operation_with_required_members_with_defaults_output_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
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
      ~shape_name:"JsonRpc10.PutWithContentEncoding" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_with_content_encoding_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_with_content_encoding_input) =
    Smaws_Lib.Direct.call context operation request
end

module QueryIncompatibleOperation = struct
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
      ~shape_name:"JsonRpc10.QueryIncompatibleOperation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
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
      ~endpoint_params:(fun (_ : simple_scalar_properties_input) -> [])
      ~input_serializer:(fun (request : simple_scalar_properties_input) ->
        Json_serializers.simple_scalar_properties_input_to_yojson request)
      ~shape_name:"JsonRpc10.SimpleScalarProperties" ~service
      ~output_deserializer:Json_deserializers.simple_scalar_properties_output_of_yojson
      ~error_deserializer

  let request context (request : simple_scalar_properties_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : simple_scalar_properties_input) =
    Smaws_Lib.Direct.call context operation request
end
