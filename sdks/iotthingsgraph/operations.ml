open Types
open Service_metadata

module AssociateEntityToThing = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_entity_to_thing_request) -> [])
      ~input_serializer:(fun (request : associate_entity_to_thing_request) ->
        Json_serializers.associate_entity_to_thing_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.AssociateEntityToThing" ~service
      ~output_deserializer:Json_deserializers.associate_entity_to_thing_response_of_yojson
      ~error_deserializer

  let request context (request : associate_entity_to_thing_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_entity_to_thing_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFlowTemplate = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.iotthingsgraph#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.iotthingsgraph#ResourceAlreadyExistsException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_flow_template_request) -> [])
      ~input_serializer:(fun (request : create_flow_template_request) ->
        Json_serializers.create_flow_template_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.CreateFlowTemplate" ~service
      ~output_deserializer:Json_deserializers.create_flow_template_response_of_yojson
      ~error_deserializer

  let request context (request : create_flow_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_flow_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSystemInstance = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.iotthingsgraph#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.iotthingsgraph#ResourceAlreadyExistsException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_system_instance_request) -> [])
      ~input_serializer:(fun (request : create_system_instance_request) ->
        Json_serializers.create_system_instance_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.CreateSystemInstance" ~service
      ~output_deserializer:Json_deserializers.create_system_instance_response_of_yojson
      ~error_deserializer

  let request context (request : create_system_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_system_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSystemTemplate = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.iotthingsgraph#ResourceAlreadyExistsException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_system_template_request) -> [])
      ~input_serializer:(fun (request : create_system_template_request) ->
        Json_serializers.create_system_template_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.CreateSystemTemplate" ~service
      ~output_deserializer:Json_deserializers.create_system_template_response_of_yojson
      ~error_deserializer

  let request context (request : create_system_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_system_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFlowTemplate = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.iotthingsgraph#ResourceInUseException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_flow_template_request) -> [])
      ~input_serializer:(fun (request : delete_flow_template_request) ->
        Json_serializers.delete_flow_template_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.DeleteFlowTemplate" ~service
      ~output_deserializer:Json_deserializers.delete_flow_template_response_of_yojson
      ~error_deserializer

  let request context (request : delete_flow_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_flow_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNamespace = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_namespace_request) -> [])
      ~input_serializer:(fun (request : delete_namespace_request) ->
        Json_serializers.delete_namespace_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.DeleteNamespace" ~service
      ~output_deserializer:Json_deserializers.delete_namespace_response_of_yojson
      ~error_deserializer

  let request context (request : delete_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSystemInstance = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.iotthingsgraph#ResourceInUseException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_system_instance_request) -> [])
      ~input_serializer:(fun (request : delete_system_instance_request) ->
        Json_serializers.delete_system_instance_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.DeleteSystemInstance" ~service
      ~output_deserializer:Json_deserializers.delete_system_instance_response_of_yojson
      ~error_deserializer

  let request context (request : delete_system_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_system_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSystemTemplate = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.iotthingsgraph#ResourceInUseException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_system_template_request) -> [])
      ~input_serializer:(fun (request : delete_system_template_request) ->
        Json_serializers.delete_system_template_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.DeleteSystemTemplate" ~service
      ~output_deserializer:Json_deserializers.delete_system_template_response_of_yojson
      ~error_deserializer

  let request context (request : delete_system_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_system_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeploySystemInstance = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.iotthingsgraph#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deploy_system_instance_request) -> [])
      ~input_serializer:(fun (request : deploy_system_instance_request) ->
        Json_serializers.deploy_system_instance_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.DeploySystemInstance" ~service
      ~output_deserializer:Json_deserializers.deploy_system_instance_response_of_yojson
      ~error_deserializer

  let request context (request : deploy_system_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deploy_system_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeprecateFlowTemplate = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deprecate_flow_template_request) -> [])
      ~input_serializer:(fun (request : deprecate_flow_template_request) ->
        Json_serializers.deprecate_flow_template_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.DeprecateFlowTemplate" ~service
      ~output_deserializer:Json_deserializers.deprecate_flow_template_response_of_yojson
      ~error_deserializer

  let request context (request : deprecate_flow_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deprecate_flow_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeprecateSystemTemplate = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deprecate_system_template_request) -> [])
      ~input_serializer:(fun (request : deprecate_system_template_request) ->
        Json_serializers.deprecate_system_template_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.DeprecateSystemTemplate" ~service
      ~output_deserializer:Json_deserializers.deprecate_system_template_response_of_yojson
      ~error_deserializer

  let request context (request : deprecate_system_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deprecate_system_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNamespace = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_namespace_request) -> [])
      ~input_serializer:(fun (request : describe_namespace_request) ->
        Json_serializers.describe_namespace_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.DescribeNamespace" ~service
      ~output_deserializer:Json_deserializers.describe_namespace_response_of_yojson
      ~error_deserializer

  let request context (request : describe_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module DissociateEntityFromThing = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : dissociate_entity_from_thing_request) -> [])
      ~input_serializer:(fun (request : dissociate_entity_from_thing_request) ->
        Json_serializers.dissociate_entity_from_thing_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.DissociateEntityFromThing" ~service
      ~output_deserializer:Json_deserializers.dissociate_entity_from_thing_response_of_yojson
      ~error_deserializer

  let request context (request : dissociate_entity_from_thing_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : dissociate_entity_from_thing_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEntities = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_entities_request) -> [])
      ~input_serializer:(fun (request : get_entities_request) ->
        Json_serializers.get_entities_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.GetEntities" ~service
      ~output_deserializer:Json_deserializers.get_entities_response_of_yojson ~error_deserializer

  let request context (request : get_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_entities_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFlowTemplate = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_flow_template_request) -> [])
      ~input_serializer:(fun (request : get_flow_template_request) ->
        Json_serializers.get_flow_template_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.GetFlowTemplate" ~service
      ~output_deserializer:Json_deserializers.get_flow_template_response_of_yojson
      ~error_deserializer

  let request context (request : get_flow_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_flow_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFlowTemplateRevisions = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_flow_template_revisions_request) -> [])
      ~input_serializer:(fun (request : get_flow_template_revisions_request) ->
        Json_serializers.get_flow_template_revisions_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.GetFlowTemplateRevisions" ~service
      ~output_deserializer:Json_deserializers.get_flow_template_revisions_response_of_yojson
      ~error_deserializer

  let request context (request : get_flow_template_revisions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_flow_template_revisions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_flow_template_revisions_request)
          (output : get_flow_template_revisions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_flow_template_revisions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_flow_template_revisions_response) =
    match output.summaries with Some items -> items | None -> []
end

module GetNamespaceDeletionStatus = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_namespace_deletion_status_request) -> [])
      ~input_serializer:(fun (request : get_namespace_deletion_status_request) ->
        Json_serializers.get_namespace_deletion_status_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.GetNamespaceDeletionStatus" ~service
      ~output_deserializer:Json_deserializers.get_namespace_deletion_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_namespace_deletion_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_namespace_deletion_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSystemInstance = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_system_instance_request) -> [])
      ~input_serializer:(fun (request : get_system_instance_request) ->
        Json_serializers.get_system_instance_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.GetSystemInstance" ~service
      ~output_deserializer:Json_deserializers.get_system_instance_response_of_yojson
      ~error_deserializer

  let request context (request : get_system_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_system_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSystemTemplate = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_system_template_request) -> [])
      ~input_serializer:(fun (request : get_system_template_request) ->
        Json_serializers.get_system_template_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.GetSystemTemplate" ~service
      ~output_deserializer:Json_deserializers.get_system_template_response_of_yojson
      ~error_deserializer

  let request context (request : get_system_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_system_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSystemTemplateRevisions = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_system_template_revisions_request) -> [])
      ~input_serializer:(fun (request : get_system_template_revisions_request) ->
        Json_serializers.get_system_template_revisions_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.GetSystemTemplateRevisions" ~service
      ~output_deserializer:Json_deserializers.get_system_template_revisions_response_of_yojson
      ~error_deserializer

  let request context (request : get_system_template_revisions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_system_template_revisions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_system_template_revisions_request)
          (output : get_system_template_revisions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_system_template_revisions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_system_template_revisions_response) =
    match output.summaries with Some items -> items | None -> []
end

module GetUploadStatus = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_upload_status_request) -> [])
      ~input_serializer:(fun (request : get_upload_status_request) ->
        Json_serializers.get_upload_status_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.GetUploadStatus" ~service
      ~output_deserializer:Json_deserializers.get_upload_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_upload_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_upload_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListFlowExecutionMessages = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_flow_execution_messages_request) -> [])
      ~input_serializer:(fun (request : list_flow_execution_messages_request) ->
        Json_serializers.list_flow_execution_messages_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.ListFlowExecutionMessages" ~service
      ~output_deserializer:Json_deserializers.list_flow_execution_messages_response_of_yojson
      ~error_deserializer

  let request context (request : list_flow_execution_messages_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_flow_execution_messages_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_flow_execution_messages_request)
          (output : list_flow_execution_messages_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_flow_execution_messages_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_flow_execution_messages_response) =
    match output.messages with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.iotthingsgraph#ResourceAlreadyExistsException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_request) (output : list_tags_for_resource_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_response) =
    match output.tags with Some items -> items | None -> []
end

module SearchEntities = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_entities_request) -> [])
      ~input_serializer:(fun (request : search_entities_request) ->
        Json_serializers.search_entities_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.SearchEntities" ~service
      ~output_deserializer:Json_deserializers.search_entities_response_of_yojson ~error_deserializer

  let request context (request : search_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_entities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_entities_request) (output : search_entities_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_entities_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : search_entities_response) =
    match output.descriptions with Some items -> items | None -> []
end

module SearchFlowExecutions = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_flow_executions_request) -> [])
      ~input_serializer:(fun (request : search_flow_executions_request) ->
        Json_serializers.search_flow_executions_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.SearchFlowExecutions" ~service
      ~output_deserializer:Json_deserializers.search_flow_executions_response_of_yojson
      ~error_deserializer

  let request context (request : search_flow_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_flow_executions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_flow_executions_request) (output : search_flow_executions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_flow_executions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : search_flow_executions_response) =
    match output.summaries with Some items -> items | None -> []
end

module SearchFlowTemplates = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_flow_templates_request) -> [])
      ~input_serializer:(fun (request : search_flow_templates_request) ->
        Json_serializers.search_flow_templates_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.SearchFlowTemplates" ~service
      ~output_deserializer:Json_deserializers.search_flow_templates_response_of_yojson
      ~error_deserializer

  let request context (request : search_flow_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_flow_templates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_flow_templates_request) (output : search_flow_templates_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_flow_templates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : search_flow_templates_response) =
    match output.summaries with Some items -> items | None -> []
end

module SearchSystemInstances = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_system_instances_request) -> [])
      ~input_serializer:(fun (request : search_system_instances_request) ->
        Json_serializers.search_system_instances_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.SearchSystemInstances" ~service
      ~output_deserializer:Json_deserializers.search_system_instances_response_of_yojson
      ~error_deserializer

  let request context (request : search_system_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_system_instances_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_system_instances_request)
          (output : search_system_instances_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_system_instances_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : search_system_instances_response) =
    match output.summaries with Some items -> items | None -> []
end

module SearchSystemTemplates = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_system_templates_request) -> [])
      ~input_serializer:(fun (request : search_system_templates_request) ->
        Json_serializers.search_system_templates_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.SearchSystemTemplates" ~service
      ~output_deserializer:Json_deserializers.search_system_templates_response_of_yojson
      ~error_deserializer

  let request context (request : search_system_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_system_templates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_system_templates_request)
          (output : search_system_templates_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_system_templates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : search_system_templates_response) =
    match output.summaries with Some items -> items | None -> []
end

module SearchThings = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_things_request) -> [])
      ~input_serializer:(fun (request : search_things_request) ->
        Json_serializers.search_things_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.SearchThings" ~service
      ~output_deserializer:Json_deserializers.search_things_response_of_yojson ~error_deserializer

  let request context (request : search_things_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_things_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_things_request) (output : search_things_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_things_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : search_things_response) =
    match output.things with Some items -> items | None -> []
end

module TagResource = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.iotthingsgraph#ResourceAlreadyExistsException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UndeploySystemInstance = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.iotthingsgraph#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : undeploy_system_instance_request) -> [])
      ~input_serializer:(fun (request : undeploy_system_instance_request) ->
        Json_serializers.undeploy_system_instance_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.UndeploySystemInstance" ~service
      ~output_deserializer:Json_deserializers.undeploy_system_instance_response_of_yojson
      ~error_deserializer

  let request context (request : undeploy_system_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : undeploy_system_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.iotthingsgraph#ResourceAlreadyExistsException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFlowTemplate = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_flow_template_request) -> [])
      ~input_serializer:(fun (request : update_flow_template_request) ->
        Json_serializers.update_flow_template_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.UpdateFlowTemplate" ~service
      ~output_deserializer:Json_deserializers.update_flow_template_response_of_yojson
      ~error_deserializer

  let request context (request : update_flow_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_flow_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSystemTemplate = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.iotthingsgraph#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_system_template_request) -> [])
      ~input_serializer:(fun (request : update_system_template_request) ->
        Json_serializers.update_system_template_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.UpdateSystemTemplate" ~service
      ~output_deserializer:Json_deserializers.update_system_template_response_of_yojson
      ~error_deserializer

  let request context (request : update_system_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_system_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module UploadEntityDefinitions = struct
  let error_to_string = function
    | `InternalFailureException _ -> "com.amazonaws.iotthingsgraph#InternalFailureException"
    | `InvalidRequestException _ -> "com.amazonaws.iotthingsgraph#InvalidRequestException"
    | `ThrottlingException _ -> "com.amazonaws.iotthingsgraph#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : upload_entity_definitions_request) -> [])
      ~input_serializer:(fun (request : upload_entity_definitions_request) ->
        Json_serializers.upload_entity_definitions_request_to_yojson request)
      ~shape_name:"IotThingsGraphFrontEndService.UploadEntityDefinitions" ~service
      ~output_deserializer:Json_deserializers.upload_entity_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : upload_entity_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : upload_entity_definitions_request) =
    Smaws_Lib.Direct.call context operation request
end
