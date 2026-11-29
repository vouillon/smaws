open Types
open Service_metadata

module AssociateCustomDomain = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_custom_domain_request) -> [])
      ~input_serializer:(fun (request : associate_custom_domain_request) ->
        Json_serializers.associate_custom_domain_request_to_yojson request)
      ~shape_name:"AppRunner.AssociateCustomDomain" ~service
      ~output_deserializer:Json_deserializers.associate_custom_domain_response_of_yojson
      ~error_deserializer

  let request context (request : associate_custom_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_custom_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAutoScalingConfiguration = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.apprunner#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_auto_scaling_configuration_request) -> [])
      ~input_serializer:(fun (request : create_auto_scaling_configuration_request) ->
        Json_serializers.create_auto_scaling_configuration_request_to_yojson request)
      ~shape_name:"AppRunner.CreateAutoScalingConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_auto_scaling_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : create_auto_scaling_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_auto_scaling_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConnection = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.apprunner#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_connection_request) -> [])
      ~input_serializer:(fun (request : create_connection_request) ->
        Json_serializers.create_connection_request_to_yojson request)
      ~shape_name:"AppRunner.CreateConnection" ~service
      ~output_deserializer:Json_deserializers.create_connection_response_of_yojson
      ~error_deserializer

  let request context (request : create_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateObservabilityConfiguration = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.apprunner#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_observability_configuration_request) -> [])
      ~input_serializer:(fun (request : create_observability_configuration_request) ->
        Json_serializers.create_observability_configuration_request_to_yojson request)
      ~shape_name:"AppRunner.CreateObservabilityConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_observability_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : create_observability_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_observability_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateService = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.apprunner#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_service_request) -> [])
      ~input_serializer:(fun (request : create_service_request) ->
        Json_serializers.create_service_request_to_yojson request)
      ~shape_name:"AppRunner.CreateService" ~service
      ~output_deserializer:Json_deserializers.create_service_response_of_yojson ~error_deserializer

  let request context (request : create_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcConnector = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.apprunner#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_vpc_connector_request) -> [])
      ~input_serializer:(fun (request : create_vpc_connector_request) ->
        Json_serializers.create_vpc_connector_request_to_yojson request)
      ~shape_name:"AppRunner.CreateVpcConnector" ~service
      ~output_deserializer:Json_deserializers.create_vpc_connector_response_of_yojson
      ~error_deserializer

  let request context (request : create_vpc_connector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_connector_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcIngressConnection = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.apprunner#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_vpc_ingress_connection_request) -> [])
      ~input_serializer:(fun (request : create_vpc_ingress_connection_request) ->
        Json_serializers.create_vpc_ingress_connection_request_to_yojson request)
      ~shape_name:"AppRunner.CreateVpcIngressConnection" ~service
      ~output_deserializer:Json_deserializers.create_vpc_ingress_connection_response_of_yojson
      ~error_deserializer

  let request context (request : create_vpc_ingress_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_ingress_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAutoScalingConfiguration = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_auto_scaling_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_auto_scaling_configuration_request) ->
        Json_serializers.delete_auto_scaling_configuration_request_to_yojson request)
      ~shape_name:"AppRunner.DeleteAutoScalingConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_auto_scaling_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_auto_scaling_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_auto_scaling_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConnection = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_connection_request) -> [])
      ~input_serializer:(fun (request : delete_connection_request) ->
        Json_serializers.delete_connection_request_to_yojson request)
      ~shape_name:"AppRunner.DeleteConnection" ~service
      ~output_deserializer:Json_deserializers.delete_connection_response_of_yojson
      ~error_deserializer

  let request context (request : delete_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteObservabilityConfiguration = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_observability_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_observability_configuration_request) ->
        Json_serializers.delete_observability_configuration_request_to_yojson request)
      ~shape_name:"AppRunner.DeleteObservabilityConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_observability_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_observability_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_observability_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteService = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_service_request) -> [])
      ~input_serializer:(fun (request : delete_service_request) ->
        Json_serializers.delete_service_request_to_yojson request)
      ~shape_name:"AppRunner.DeleteService" ~service
      ~output_deserializer:Json_deserializers.delete_service_response_of_yojson ~error_deserializer

  let request context (request : delete_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcConnector = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_vpc_connector_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_connector_request) ->
        Json_serializers.delete_vpc_connector_request_to_yojson request)
      ~shape_name:"AppRunner.DeleteVpcConnector" ~service
      ~output_deserializer:Json_deserializers.delete_vpc_connector_response_of_yojson
      ~error_deserializer

  let request context (request : delete_vpc_connector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_connector_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcIngressConnection = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_vpc_ingress_connection_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_ingress_connection_request) ->
        Json_serializers.delete_vpc_ingress_connection_request_to_yojson request)
      ~shape_name:"AppRunner.DeleteVpcIngressConnection" ~service
      ~output_deserializer:Json_deserializers.delete_vpc_ingress_connection_response_of_yojson
      ~error_deserializer

  let request context (request : delete_vpc_ingress_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_ingress_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAutoScalingConfiguration = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_auto_scaling_configuration_request) -> [])
      ~input_serializer:(fun (request : describe_auto_scaling_configuration_request) ->
        Json_serializers.describe_auto_scaling_configuration_request_to_yojson request)
      ~shape_name:"AppRunner.DescribeAutoScalingConfiguration" ~service
      ~output_deserializer:Json_deserializers.describe_auto_scaling_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_auto_scaling_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_auto_scaling_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCustomDomains = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_custom_domains_request) -> [])
      ~input_serializer:(fun (request : describe_custom_domains_request) ->
        Json_serializers.describe_custom_domains_request_to_yojson request)
      ~shape_name:"AppRunner.DescribeCustomDomains" ~service
      ~output_deserializer:Json_deserializers.describe_custom_domains_response_of_yojson
      ~error_deserializer

  let request context (request : describe_custom_domains_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_custom_domains_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_custom_domains_request)
          (output : describe_custom_domains_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_custom_domains_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeObservabilityConfiguration = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_observability_configuration_request) -> [])
      ~input_serializer:(fun (request : describe_observability_configuration_request) ->
        Json_serializers.describe_observability_configuration_request_to_yojson request)
      ~shape_name:"AppRunner.DescribeObservabilityConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.describe_observability_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_observability_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_observability_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeService = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_service_request) -> [])
      ~input_serializer:(fun (request : describe_service_request) ->
        Json_serializers.describe_service_request_to_yojson request)
      ~shape_name:"AppRunner.DescribeService" ~service
      ~output_deserializer:Json_deserializers.describe_service_response_of_yojson
      ~error_deserializer

  let request context (request : describe_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcConnector = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_vpc_connector_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_connector_request) ->
        Json_serializers.describe_vpc_connector_request_to_yojson request)
      ~shape_name:"AppRunner.DescribeVpcConnector" ~service
      ~output_deserializer:Json_deserializers.describe_vpc_connector_response_of_yojson
      ~error_deserializer

  let request context (request : describe_vpc_connector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_connector_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcIngressConnection = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_vpc_ingress_connection_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_ingress_connection_request) ->
        Json_serializers.describe_vpc_ingress_connection_request_to_yojson request)
      ~shape_name:"AppRunner.DescribeVpcIngressConnection" ~service
      ~output_deserializer:Json_deserializers.describe_vpc_ingress_connection_response_of_yojson
      ~error_deserializer

  let request context (request : describe_vpc_ingress_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_ingress_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateCustomDomain = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_custom_domain_request) -> [])
      ~input_serializer:(fun (request : disassociate_custom_domain_request) ->
        Json_serializers.disassociate_custom_domain_request_to_yojson request)
      ~shape_name:"AppRunner.DisassociateCustomDomain" ~service
      ~output_deserializer:Json_deserializers.disassociate_custom_domain_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_custom_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_custom_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAutoScalingConfigurations = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_auto_scaling_configurations_request) -> [])
      ~input_serializer:(fun (request : list_auto_scaling_configurations_request) ->
        Json_serializers.list_auto_scaling_configurations_request_to_yojson request)
      ~shape_name:"AppRunner.ListAutoScalingConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_auto_scaling_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_auto_scaling_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_auto_scaling_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_auto_scaling_configurations_request)
          (output : list_auto_scaling_configurations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_auto_scaling_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListConnections = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_connections_request) -> [])
      ~input_serializer:(fun (request : list_connections_request) ->
        Json_serializers.list_connections_request_to_yojson request)
      ~shape_name:"AppRunner.ListConnections" ~service
      ~output_deserializer:Json_deserializers.list_connections_response_of_yojson
      ~error_deserializer

  let request context (request : list_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_connections_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_connections_request) (output : list_connections_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_connections_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListObservabilityConfigurations = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_observability_configurations_request) -> [])
      ~input_serializer:(fun (request : list_observability_configurations_request) ->
        Json_serializers.list_observability_configurations_request_to_yojson request)
      ~shape_name:"AppRunner.ListObservabilityConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_observability_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_observability_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_observability_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_observability_configurations_request)
          (output : list_observability_configurations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_observability_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListOperations = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_operations_request) -> [])
      ~input_serializer:(fun (request : list_operations_request) ->
        Json_serializers.list_operations_request_to_yojson request)
      ~shape_name:"AppRunner.ListOperations" ~service
      ~output_deserializer:Json_deserializers.list_operations_response_of_yojson ~error_deserializer

  let request context (request : list_operations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_operations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_operations_request) (output : list_operations_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_operations_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListServices = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_services_request) -> [])
      ~input_serializer:(fun (request : list_services_request) ->
        Json_serializers.list_services_request_to_yojson request)
      ~shape_name:"AppRunner.ListServices" ~service
      ~output_deserializer:Json_deserializers.list_services_response_of_yojson ~error_deserializer

  let request context (request : list_services_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_services_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_services_request) (output : list_services_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_services_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListServicesForAutoScalingConfiguration = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_services_for_auto_scaling_configuration_request) -> [])
      ~input_serializer:(fun (request : list_services_for_auto_scaling_configuration_request) ->
        Json_serializers.list_services_for_auto_scaling_configuration_request_to_yojson request)
      ~shape_name:"AppRunner.ListServicesForAutoScalingConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.list_services_for_auto_scaling_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : list_services_for_auto_scaling_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_services_for_auto_scaling_configuration_request)
      =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_services_for_auto_scaling_configuration_request)
          (output : list_services_for_auto_scaling_configuration_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_services_for_auto_scaling_configuration_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AppRunner.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListVpcConnectors = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_vpc_connectors_request) -> [])
      ~input_serializer:(fun (request : list_vpc_connectors_request) ->
        Json_serializers.list_vpc_connectors_request_to_yojson request)
      ~shape_name:"AppRunner.ListVpcConnectors" ~service
      ~output_deserializer:Json_deserializers.list_vpc_connectors_response_of_yojson
      ~error_deserializer

  let request context (request : list_vpc_connectors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_vpc_connectors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_vpc_connectors_request) (output : list_vpc_connectors_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_vpc_connectors_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListVpcIngressConnections = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_vpc_ingress_connections_request) -> [])
      ~input_serializer:(fun (request : list_vpc_ingress_connections_request) ->
        Json_serializers.list_vpc_ingress_connections_request_to_yojson request)
      ~shape_name:"AppRunner.ListVpcIngressConnections" ~service
      ~output_deserializer:Json_deserializers.list_vpc_ingress_connections_response_of_yojson
      ~error_deserializer

  let request context (request : list_vpc_ingress_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_vpc_ingress_connections_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_vpc_ingress_connections_request)
          (output : list_vpc_ingress_connections_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_vpc_ingress_connections_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module PauseService = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : pause_service_request) -> [])
      ~input_serializer:(fun (request : pause_service_request) ->
        Json_serializers.pause_service_request_to_yojson request)
      ~shape_name:"AppRunner.PauseService" ~service
      ~output_deserializer:Json_deserializers.pause_service_response_of_yojson ~error_deserializer

  let request context (request : pause_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : pause_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResumeService = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : resume_service_request) -> [])
      ~input_serializer:(fun (request : resume_service_request) ->
        Json_serializers.resume_service_request_to_yojson request)
      ~shape_name:"AppRunner.ResumeService" ~service
      ~output_deserializer:Json_deserializers.resume_service_response_of_yojson ~error_deserializer

  let request context (request : resume_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resume_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDeployment = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_deployment_request) -> [])
      ~input_serializer:(fun (request : start_deployment_request) ->
        Json_serializers.start_deployment_request_to_yojson request)
      ~shape_name:"AppRunner.StartDeployment" ~service
      ~output_deserializer:Json_deserializers.start_deployment_response_of_yojson
      ~error_deserializer

  let request context (request : start_deployment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_deployment_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AppRunner.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AppRunner.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDefaultAutoScalingConfiguration = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_default_auto_scaling_configuration_request) -> [])
      ~input_serializer:(fun (request : update_default_auto_scaling_configuration_request) ->
        Json_serializers.update_default_auto_scaling_configuration_request_to_yojson request)
      ~shape_name:"AppRunner.UpdateDefaultAutoScalingConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.update_default_auto_scaling_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_default_auto_scaling_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_default_auto_scaling_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateService = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_service_request) -> [])
      ~input_serializer:(fun (request : update_service_request) ->
        Json_serializers.update_service_request_to_yojson request)
      ~shape_name:"AppRunner.UpdateService" ~service
      ~output_deserializer:Json_deserializers.update_service_response_of_yojson ~error_deserializer

  let request context (request : update_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateVpcIngressConnection = struct
  let error_to_string = function
    | `InternalServiceErrorException _ -> "com.amazonaws.apprunner#InternalServiceErrorException"
    | `InvalidRequestException _ -> "com.amazonaws.apprunner#InvalidRequestException"
    | `InvalidStateException _ -> "com.amazonaws.apprunner#InvalidStateException"
    | `ResourceNotFoundException _ -> "com.amazonaws.apprunner#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceErrorException" ->
          `InternalServiceErrorException
            (Json_deserializers.internal_service_error_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_vpc_ingress_connection_request) -> [])
      ~input_serializer:(fun (request : update_vpc_ingress_connection_request) ->
        Json_serializers.update_vpc_ingress_connection_request_to_yojson request)
      ~shape_name:"AppRunner.UpdateVpcIngressConnection" ~service
      ~output_deserializer:Json_deserializers.update_vpc_ingress_connection_response_of_yojson
      ~error_deserializer

  let request context (request : update_vpc_ingress_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_vpc_ingress_connection_request) =
    Smaws_Lib.Direct.call context operation request
end
