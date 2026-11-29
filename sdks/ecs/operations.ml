open Types
open Service_metadata

module ContinueServiceDeployment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceDeploymentNotFoundException _ ->
        "com.amazonaws.ecs#ServiceDeploymentNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceDeploymentNotFoundException" ->
          `ServiceDeploymentNotFoundException
            (Json_deserializers.service_deployment_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : continue_service_deployment_request) -> [])
      ~input_serializer:(fun (request : continue_service_deployment_request) ->
        Json_serializers.continue_service_deployment_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ContinueServiceDeployment" ~service
      ~output_deserializer:Json_deserializers.continue_service_deployment_response_of_yojson
      ~error_deserializer

  let request context (request : continue_service_deployment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : continue_service_deployment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCapacityProvider = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecs#LimitExceededException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | `UpdateInProgressException _ -> "com.amazonaws.ecs#UpdateInProgressException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _, "UpdateInProgressException" ->
          `UpdateInProgressException
            (Json_deserializers.update_in_progress_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_capacity_provider_request) -> [])
      ~input_serializer:(fun (request : create_capacity_provider_request) ->
        Json_serializers.create_capacity_provider_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.CreateCapacityProvider" ~service
      ~output_deserializer:Json_deserializers.create_capacity_provider_response_of_yojson
      ~error_deserializer

  let request context (request : create_capacity_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_capacity_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `NamespaceNotFoundException _ -> "com.amazonaws.ecs#NamespaceNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NamespaceNotFoundException" ->
          `NamespaceNotFoundException
            (Json_deserializers.namespace_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_cluster_request) -> [])
      ~input_serializer:(fun (request : create_cluster_request) ->
        Json_serializers.create_cluster_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.CreateCluster" ~service
      ~output_deserializer:Json_deserializers.create_cluster_response_of_yojson ~error_deserializer

  let request context (request : create_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDaemon = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `PlatformUnknownException _ -> "com.amazonaws.ecs#PlatformUnknownException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "PlatformUnknownException" ->
          `PlatformUnknownException
            (Json_deserializers.platform_unknown_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_daemon_request) -> [])
      ~input_serializer:(fun (request : create_daemon_request) ->
        Json_serializers.create_daemon_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.CreateDaemon" ~service
      ~output_deserializer:Json_deserializers.create_daemon_response_of_yojson ~error_deserializer

  let request context (request : create_daemon_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_daemon_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateExpressGatewayService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `PlatformTaskDefinitionIncompatibilityException _ ->
        "com.amazonaws.ecs#PlatformTaskDefinitionIncompatibilityException"
    | `PlatformUnknownException _ -> "com.amazonaws.ecs#PlatformUnknownException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "PlatformTaskDefinitionIncompatibilityException" ->
          `PlatformTaskDefinitionIncompatibilityException
            (Json_deserializers.platform_task_definition_incompatibility_exception_of_yojson tree
               path)
      | _, "PlatformUnknownException" ->
          `PlatformUnknownException
            (Json_deserializers.platform_unknown_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_express_gateway_service_request) -> [])
      ~input_serializer:(fun (request : create_express_gateway_service_request) ->
        Json_serializers.create_express_gateway_service_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.CreateExpressGatewayService" ~service
      ~output_deserializer:Json_deserializers.create_express_gateway_service_response_of_yojson
      ~error_deserializer

  let request context (request : create_express_gateway_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_express_gateway_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `NamespaceNotFoundException _ -> "com.amazonaws.ecs#NamespaceNotFoundException"
    | `PlatformTaskDefinitionIncompatibilityException _ ->
        "com.amazonaws.ecs#PlatformTaskDefinitionIncompatibilityException"
    | `PlatformUnknownException _ -> "com.amazonaws.ecs#PlatformUnknownException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NamespaceNotFoundException" ->
          `NamespaceNotFoundException
            (Json_deserializers.namespace_not_found_exception_of_yojson tree path)
      | _, "PlatformTaskDefinitionIncompatibilityException" ->
          `PlatformTaskDefinitionIncompatibilityException
            (Json_deserializers.platform_task_definition_incompatibility_exception_of_yojson tree
               path)
      | _, "PlatformUnknownException" ->
          `PlatformUnknownException
            (Json_deserializers.platform_unknown_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_service_request) -> [])
      ~input_serializer:(fun (request : create_service_request) ->
        Json_serializers.create_service_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.CreateService" ~service
      ~output_deserializer:Json_deserializers.create_service_response_of_yojson ~error_deserializer

  let request context (request : create_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTaskSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecs#LimitExceededException"
    | `NamespaceNotFoundException _ -> "com.amazonaws.ecs#NamespaceNotFoundException"
    | `PlatformTaskDefinitionIncompatibilityException _ ->
        "com.amazonaws.ecs#PlatformTaskDefinitionIncompatibilityException"
    | `PlatformUnknownException _ -> "com.amazonaws.ecs#PlatformUnknownException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotActiveException _ -> "com.amazonaws.ecs#ServiceNotActiveException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NamespaceNotFoundException" ->
          `NamespaceNotFoundException
            (Json_deserializers.namespace_not_found_exception_of_yojson tree path)
      | _, "PlatformTaskDefinitionIncompatibilityException" ->
          `PlatformTaskDefinitionIncompatibilityException
            (Json_deserializers.platform_task_definition_incompatibility_exception_of_yojson tree
               path)
      | _, "PlatformUnknownException" ->
          `PlatformUnknownException
            (Json_deserializers.platform_unknown_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotActiveException" ->
          `ServiceNotActiveException
            (Json_deserializers.service_not_active_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_task_set_request) -> [])
      ~input_serializer:(fun (request : create_task_set_request) ->
        Json_serializers.create_task_set_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.CreateTaskSet" ~service
      ~output_deserializer:Json_deserializers.create_task_set_response_of_yojson ~error_deserializer

  let request context (request : create_task_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_task_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccountSetting = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_account_setting_request) -> [])
      ~input_serializer:(fun (request : delete_account_setting_request) ->
        Json_serializers.delete_account_setting_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeleteAccountSetting" ~service
      ~output_deserializer:Json_deserializers.delete_account_setting_response_of_yojson
      ~error_deserializer

  let request context (request : delete_account_setting_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_account_setting_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAttributes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `TargetNotFoundException _ -> "com.amazonaws.ecs#TargetNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "TargetNotFoundException" ->
          `TargetNotFoundException
            (Json_deserializers.target_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_attributes_request) -> [])
      ~input_serializer:(fun (request : delete_attributes_request) ->
        Json_serializers.delete_attributes_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeleteAttributes" ~service
      ~output_deserializer:Json_deserializers.delete_attributes_response_of_yojson
      ~error_deserializer

  let request context (request : delete_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCapacityProvider = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | `UpdateInProgressException _ -> "com.amazonaws.ecs#UpdateInProgressException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _, "UpdateInProgressException" ->
          `UpdateInProgressException
            (Json_deserializers.update_in_progress_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_capacity_provider_request) -> [])
      ~input_serializer:(fun (request : delete_capacity_provider_request) ->
        Json_serializers.delete_capacity_provider_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeleteCapacityProvider" ~service
      ~output_deserializer:Json_deserializers.delete_capacity_provider_response_of_yojson
      ~error_deserializer

  let request context (request : delete_capacity_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_capacity_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterContainsCapacityProviderException _ ->
        "com.amazonaws.ecs#ClusterContainsCapacityProviderException"
    | `ClusterContainsContainerInstancesException _ ->
        "com.amazonaws.ecs#ClusterContainsContainerInstancesException"
    | `ClusterContainsServicesException _ -> "com.amazonaws.ecs#ClusterContainsServicesException"
    | `ClusterContainsTasksException _ -> "com.amazonaws.ecs#ClusterContainsTasksException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UpdateInProgressException _ -> "com.amazonaws.ecs#UpdateInProgressException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterContainsCapacityProviderException" ->
          `ClusterContainsCapacityProviderException
            (Json_deserializers.cluster_contains_capacity_provider_exception_of_yojson tree path)
      | _, "ClusterContainsContainerInstancesException" ->
          `ClusterContainsContainerInstancesException
            (Json_deserializers.cluster_contains_container_instances_exception_of_yojson tree path)
      | _, "ClusterContainsServicesException" ->
          `ClusterContainsServicesException
            (Json_deserializers.cluster_contains_services_exception_of_yojson tree path)
      | _, "ClusterContainsTasksException" ->
          `ClusterContainsTasksException
            (Json_deserializers.cluster_contains_tasks_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UpdateInProgressException" ->
          `UpdateInProgressException
            (Json_deserializers.update_in_progress_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_cluster_request) -> [])
      ~input_serializer:(fun (request : delete_cluster_request) ->
        Json_serializers.delete_cluster_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeleteCluster" ~service
      ~output_deserializer:Json_deserializers.delete_cluster_response_of_yojson ~error_deserializer

  let request context (request : delete_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDaemon = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `DaemonNotActiveException _ -> "com.amazonaws.ecs#DaemonNotActiveException"
    | `DaemonNotFoundException _ -> "com.amazonaws.ecs#DaemonNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "DaemonNotActiveException" ->
          `DaemonNotActiveException
            (Json_deserializers.daemon_not_active_exception_of_yojson tree path)
      | _, "DaemonNotFoundException" ->
          `DaemonNotFoundException
            (Json_deserializers.daemon_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_daemon_request) -> [])
      ~input_serializer:(fun (request : delete_daemon_request) ->
        Json_serializers.delete_daemon_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeleteDaemon" ~service
      ~output_deserializer:Json_deserializers.delete_daemon_response_of_yojson ~error_deserializer

  let request context (request : delete_daemon_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_daemon_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDaemonTaskDefinition = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_daemon_task_definition_request) -> [])
      ~input_serializer:(fun (request : delete_daemon_task_definition_request) ->
        Json_serializers.delete_daemon_task_definition_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeleteDaemonTaskDefinition" ~service
      ~output_deserializer:Json_deserializers.delete_daemon_task_definition_response_of_yojson
      ~error_deserializer

  let request context (request : delete_daemon_task_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_daemon_task_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteExpressGatewayService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotActiveException _ -> "com.amazonaws.ecs#ServiceNotActiveException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotActiveException" ->
          `ServiceNotActiveException
            (Json_deserializers.service_not_active_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_express_gateway_service_request) -> [])
      ~input_serializer:(fun (request : delete_express_gateway_service_request) ->
        Json_serializers.delete_express_gateway_service_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeleteExpressGatewayService" ~service
      ~output_deserializer:Json_deserializers.delete_express_gateway_service_response_of_yojson
      ~error_deserializer

  let request context (request : delete_express_gateway_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_express_gateway_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_service_request) -> [])
      ~input_serializer:(fun (request : delete_service_request) ->
        Json_serializers.delete_service_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeleteService" ~service
      ~output_deserializer:Json_deserializers.delete_service_response_of_yojson ~error_deserializer

  let request context (request : delete_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTaskDefinitions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_task_definitions_request) -> [])
      ~input_serializer:(fun (request : delete_task_definitions_request) ->
        Json_serializers.delete_task_definitions_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeleteTaskDefinitions" ~service
      ~output_deserializer:Json_deserializers.delete_task_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : delete_task_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_task_definitions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTaskSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecs#LimitExceededException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotActiveException _ -> "com.amazonaws.ecs#ServiceNotActiveException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `TaskSetNotFoundException _ -> "com.amazonaws.ecs#TaskSetNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotActiveException" ->
          `ServiceNotActiveException
            (Json_deserializers.service_not_active_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "TaskSetNotFoundException" ->
          `TaskSetNotFoundException
            (Json_deserializers.task_set_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_task_set_request) -> [])
      ~input_serializer:(fun (request : delete_task_set_request) ->
        Json_serializers.delete_task_set_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeleteTaskSet" ~service
      ~output_deserializer:Json_deserializers.delete_task_set_response_of_yojson ~error_deserializer

  let request context (request : delete_task_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_task_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterContainerInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_container_instance_request) -> [])
      ~input_serializer:(fun (request : deregister_container_instance_request) ->
        Json_serializers.deregister_container_instance_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeregisterContainerInstance" ~service
      ~output_deserializer:Json_deserializers.deregister_container_instance_response_of_yojson
      ~error_deserializer

  let request context (request : deregister_container_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_container_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterTaskDefinition = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_task_definition_request) -> [])
      ~input_serializer:(fun (request : deregister_task_definition_request) ->
        Json_serializers.deregister_task_definition_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DeregisterTaskDefinition" ~service
      ~output_deserializer:Json_deserializers.deregister_task_definition_response_of_yojson
      ~error_deserializer

  let request context (request : deregister_task_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_task_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityProviders = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_capacity_providers_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_providers_request) ->
        Json_serializers.describe_capacity_providers_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeCapacityProviders" ~service
      ~output_deserializer:Json_deserializers.describe_capacity_providers_response_of_yojson
      ~error_deserializer

  let request context (request : describe_capacity_providers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_providers_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClusters = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_clusters_request) -> [])
      ~input_serializer:(fun (request : describe_clusters_request) ->
        Json_serializers.describe_clusters_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeClusters" ~service
      ~output_deserializer:Json_deserializers.describe_clusters_response_of_yojson
      ~error_deserializer

  let request context (request : describe_clusters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_clusters_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeContainerInstances = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_container_instances_request) -> [])
      ~input_serializer:(fun (request : describe_container_instances_request) ->
        Json_serializers.describe_container_instances_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeContainerInstances" ~service
      ~output_deserializer:Json_deserializers.describe_container_instances_response_of_yojson
      ~error_deserializer

  let request context (request : describe_container_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_container_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDaemon = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `DaemonNotFoundException _ -> "com.amazonaws.ecs#DaemonNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "DaemonNotFoundException" ->
          `DaemonNotFoundException
            (Json_deserializers.daemon_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_daemon_request) -> [])
      ~input_serializer:(fun (request : describe_daemon_request) ->
        Json_serializers.describe_daemon_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeDaemon" ~service
      ~output_deserializer:Json_deserializers.describe_daemon_response_of_yojson ~error_deserializer

  let request context (request : describe_daemon_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_daemon_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDaemonDeployments = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_daemon_deployments_request) -> [])
      ~input_serializer:(fun (request : describe_daemon_deployments_request) ->
        Json_serializers.describe_daemon_deployments_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeDaemonDeployments" ~service
      ~output_deserializer:Json_deserializers.describe_daemon_deployments_response_of_yojson
      ~error_deserializer

  let request context (request : describe_daemon_deployments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_daemon_deployments_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDaemonRevisions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_daemon_revisions_request) -> [])
      ~input_serializer:(fun (request : describe_daemon_revisions_request) ->
        Json_serializers.describe_daemon_revisions_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeDaemonRevisions" ~service
      ~output_deserializer:Json_deserializers.describe_daemon_revisions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_daemon_revisions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_daemon_revisions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDaemonTaskDefinition = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_daemon_task_definition_request) -> [])
      ~input_serializer:(fun (request : describe_daemon_task_definition_request) ->
        Json_serializers.describe_daemon_task_definition_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeDaemonTaskDefinition" ~service
      ~output_deserializer:Json_deserializers.describe_daemon_task_definition_response_of_yojson
      ~error_deserializer

  let request context (request : describe_daemon_task_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_daemon_task_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExpressGatewayService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ecs#ResourceNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_express_gateway_service_request) -> [])
      ~input_serializer:(fun (request : describe_express_gateway_service_request) ->
        Json_serializers.describe_express_gateway_service_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeExpressGatewayService" ~service
      ~output_deserializer:Json_deserializers.describe_express_gateway_service_response_of_yojson
      ~error_deserializer

  let request context (request : describe_express_gateway_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_express_gateway_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeServiceDeployments = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_service_deployments_request) -> [])
      ~input_serializer:(fun (request : describe_service_deployments_request) ->
        Json_serializers.describe_service_deployments_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeServiceDeployments" ~service
      ~output_deserializer:Json_deserializers.describe_service_deployments_response_of_yojson
      ~error_deserializer

  let request context (request : describe_service_deployments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_service_deployments_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeServiceRevisions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_service_revisions_request) -> [])
      ~input_serializer:(fun (request : describe_service_revisions_request) ->
        Json_serializers.describe_service_revisions_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeServiceRevisions" ~service
      ~output_deserializer:Json_deserializers.describe_service_revisions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_service_revisions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_service_revisions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeServices = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_services_request) -> [])
      ~input_serializer:(fun (request : describe_services_request) ->
        Json_serializers.describe_services_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeServices" ~service
      ~output_deserializer:Json_deserializers.describe_services_response_of_yojson
      ~error_deserializer

  let request context (request : describe_services_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_services_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTaskDefinition = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_task_definition_request) -> [])
      ~input_serializer:(fun (request : describe_task_definition_request) ->
        Json_serializers.describe_task_definition_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeTaskDefinition" ~service
      ~output_deserializer:Json_deserializers.describe_task_definition_response_of_yojson
      ~error_deserializer

  let request context (request : describe_task_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_task_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTaskSets = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotActiveException _ -> "com.amazonaws.ecs#ServiceNotActiveException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotActiveException" ->
          `ServiceNotActiveException
            (Json_deserializers.service_not_active_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_task_sets_request) -> [])
      ~input_serializer:(fun (request : describe_task_sets_request) ->
        Json_serializers.describe_task_sets_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeTaskSets" ~service
      ~output_deserializer:Json_deserializers.describe_task_sets_response_of_yojson
      ~error_deserializer

  let request context (request : describe_task_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_task_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTasks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_tasks_request) ->
        Json_serializers.describe_tasks_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DescribeTasks" ~service
      ~output_deserializer:Json_deserializers.describe_tasks_response_of_yojson ~error_deserializer

  let request context (request : describe_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DiscoverPollEndpoint = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : discover_poll_endpoint_request) -> [])
      ~input_serializer:(fun (request : discover_poll_endpoint_request) ->
        Json_serializers.discover_poll_endpoint_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.DiscoverPollEndpoint" ~service
      ~output_deserializer:Json_deserializers.discover_poll_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : discover_poll_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : discover_poll_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExecuteCommand = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `TargetNotConnectedException _ -> "com.amazonaws.ecs#TargetNotConnectedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "TargetNotConnectedException" ->
          `TargetNotConnectedException
            (Json_deserializers.target_not_connected_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : execute_command_request) -> [])
      ~input_serializer:(fun (request : execute_command_request) ->
        Json_serializers.execute_command_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ExecuteCommand" ~service
      ~output_deserializer:Json_deserializers.execute_command_response_of_yojson ~error_deserializer

  let request context (request : execute_command_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : execute_command_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTaskProtection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ecs#ResourceNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_task_protection_request) -> [])
      ~input_serializer:(fun (request : get_task_protection_request) ->
        Json_serializers.get_task_protection_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.GetTaskProtection" ~service
      ~output_deserializer:Json_deserializers.get_task_protection_response_of_yojson
      ~error_deserializer

  let request context (request : get_task_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_task_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAccountSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_account_settings_request) -> [])
      ~input_serializer:(fun (request : list_account_settings_request) ->
        Json_serializers.list_account_settings_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListAccountSettings" ~service
      ~output_deserializer:Json_deserializers.list_account_settings_response_of_yojson
      ~error_deserializer

  let request context (request : list_account_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_account_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAttributes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_attributes_request) -> [])
      ~input_serializer:(fun (request : list_attributes_request) ->
        Json_serializers.list_attributes_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListAttributes" ~service
      ~output_deserializer:Json_deserializers.list_attributes_response_of_yojson ~error_deserializer

  let request context (request : list_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListClusters = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_clusters_request) -> [])
      ~input_serializer:(fun (request : list_clusters_request) ->
        Json_serializers.list_clusters_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListClusters" ~service
      ~output_deserializer:Json_deserializers.list_clusters_response_of_yojson ~error_deserializer

  let request context (request : list_clusters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_clusters_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListContainerInstances = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_container_instances_request) -> [])
      ~input_serializer:(fun (request : list_container_instances_request) ->
        Json_serializers.list_container_instances_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListContainerInstances" ~service
      ~output_deserializer:Json_deserializers.list_container_instances_response_of_yojson
      ~error_deserializer

  let request context (request : list_container_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_container_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDaemonDeployments = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_daemon_deployments_request) -> [])
      ~input_serializer:(fun (request : list_daemon_deployments_request) ->
        Json_serializers.list_daemon_deployments_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListDaemonDeployments" ~service
      ~output_deserializer:Json_deserializers.list_daemon_deployments_response_of_yojson
      ~error_deserializer

  let request context (request : list_daemon_deployments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_daemon_deployments_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDaemonTaskDefinitions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_daemon_task_definitions_request) -> [])
      ~input_serializer:(fun (request : list_daemon_task_definitions_request) ->
        Json_serializers.list_daemon_task_definitions_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListDaemonTaskDefinitions" ~service
      ~output_deserializer:Json_deserializers.list_daemon_task_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : list_daemon_task_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_daemon_task_definitions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDaemons = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_daemons_request) -> [])
      ~input_serializer:(fun (request : list_daemons_request) ->
        Json_serializers.list_daemons_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListDaemons" ~service
      ~output_deserializer:Json_deserializers.list_daemons_response_of_yojson ~error_deserializer

  let request context (request : list_daemons_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_daemons_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListServiceDeployments = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_service_deployments_request) -> [])
      ~input_serializer:(fun (request : list_service_deployments_request) ->
        Json_serializers.list_service_deployments_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListServiceDeployments" ~service
      ~output_deserializer:Json_deserializers.list_service_deployments_response_of_yojson
      ~error_deserializer

  let request context (request : list_service_deployments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_service_deployments_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListServices = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_services_request) -> [])
      ~input_serializer:(fun (request : list_services_request) ->
        Json_serializers.list_services_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListServices" ~service
      ~output_deserializer:Json_deserializers.list_services_response_of_yojson ~error_deserializer

  let request context (request : list_services_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_services_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListServicesByNamespace = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `NamespaceNotFoundException _ -> "com.amazonaws.ecs#NamespaceNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NamespaceNotFoundException" ->
          `NamespaceNotFoundException
            (Json_deserializers.namespace_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_services_by_namespace_request) -> [])
      ~input_serializer:(fun (request : list_services_by_namespace_request) ->
        Json_serializers.list_services_by_namespace_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListServicesByNamespace" ~service
      ~output_deserializer:Json_deserializers.list_services_by_namespace_response_of_yojson
      ~error_deserializer

  let request context (request : list_services_by_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_services_by_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTaskDefinitionFamilies = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_task_definition_families_request) -> [])
      ~input_serializer:(fun (request : list_task_definition_families_request) ->
        Json_serializers.list_task_definition_families_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListTaskDefinitionFamilies" ~service
      ~output_deserializer:Json_deserializers.list_task_definition_families_response_of_yojson
      ~error_deserializer

  let request context (request : list_task_definition_families_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_task_definition_families_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTaskDefinitions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_task_definitions_request) -> [])
      ~input_serializer:(fun (request : list_task_definitions_request) ->
        Json_serializers.list_task_definitions_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListTaskDefinitions" ~service
      ~output_deserializer:Json_deserializers.list_task_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : list_task_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_task_definitions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTasks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tasks_request) -> [])
      ~input_serializer:(fun (request : list_tasks_request) ->
        Json_serializers.list_tasks_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.ListTasks" ~service
      ~output_deserializer:Json_deserializers.list_tasks_response_of_yojson ~error_deserializer

  let request context (request : list_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAccountSetting = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_account_setting_request) -> [])
      ~input_serializer:(fun (request : put_account_setting_request) ->
        Json_serializers.put_account_setting_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.PutAccountSetting" ~service
      ~output_deserializer:Json_deserializers.put_account_setting_response_of_yojson
      ~error_deserializer

  let request context (request : put_account_setting_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_account_setting_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAccountSettingDefault = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_account_setting_default_request) -> [])
      ~input_serializer:(fun (request : put_account_setting_default_request) ->
        Json_serializers.put_account_setting_default_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.PutAccountSettingDefault" ~service
      ~output_deserializer:Json_deserializers.put_account_setting_default_response_of_yojson
      ~error_deserializer

  let request context (request : put_account_setting_default_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_account_setting_default_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAttributes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `AttributeLimitExceededException _ -> "com.amazonaws.ecs#AttributeLimitExceededException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `TargetNotFoundException _ -> "com.amazonaws.ecs#TargetNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AttributeLimitExceededException" ->
          `AttributeLimitExceededException
            (Json_deserializers.attribute_limit_exceeded_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "TargetNotFoundException" ->
          `TargetNotFoundException
            (Json_deserializers.target_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_attributes_request) -> [])
      ~input_serializer:(fun (request : put_attributes_request) ->
        Json_serializers.put_attributes_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.PutAttributes" ~service
      ~output_deserializer:Json_deserializers.put_attributes_response_of_yojson ~error_deserializer

  let request context (request : put_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutClusterCapacityProviders = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ResourceInUseException _ -> "com.amazonaws.ecs#ResourceInUseException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UpdateInProgressException _ -> "com.amazonaws.ecs#UpdateInProgressException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UpdateInProgressException" ->
          `UpdateInProgressException
            (Json_deserializers.update_in_progress_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_cluster_capacity_providers_request) -> [])
      ~input_serializer:(fun (request : put_cluster_capacity_providers_request) ->
        Json_serializers.put_cluster_capacity_providers_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.PutClusterCapacityProviders" ~service
      ~output_deserializer:Json_deserializers.put_cluster_capacity_providers_response_of_yojson
      ~error_deserializer

  let request context (request : put_cluster_capacity_providers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_cluster_capacity_providers_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterContainerInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_container_instance_request) -> [])
      ~input_serializer:(fun (request : register_container_instance_request) ->
        Json_serializers.register_container_instance_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.RegisterContainerInstance" ~service
      ~output_deserializer:Json_deserializers.register_container_instance_response_of_yojson
      ~error_deserializer

  let request context (request : register_container_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_container_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterDaemonTaskDefinition = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecs#LimitExceededException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_daemon_task_definition_request) -> [])
      ~input_serializer:(fun (request : register_daemon_task_definition_request) ->
        Json_serializers.register_daemon_task_definition_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.RegisterDaemonTaskDefinition" ~service
      ~output_deserializer:Json_deserializers.register_daemon_task_definition_response_of_yojson
      ~error_deserializer

  let request context (request : register_daemon_task_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_daemon_task_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterTaskDefinition = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecs#LimitExceededException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_task_definition_request) -> [])
      ~input_serializer:(fun (request : register_task_definition_request) ->
        Json_serializers.register_task_definition_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.RegisterTaskDefinition" ~service
      ~output_deserializer:Json_deserializers.register_task_definition_response_of_yojson
      ~error_deserializer

  let request context (request : register_task_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_task_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module RunTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `BlockedException _ -> "com.amazonaws.ecs#BlockedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `ConflictException _ -> "com.amazonaws.ecs#ConflictException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `PlatformTaskDefinitionIncompatibilityException _ ->
        "com.amazonaws.ecs#PlatformTaskDefinitionIncompatibilityException"
    | `PlatformUnknownException _ -> "com.amazonaws.ecs#PlatformUnknownException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "BlockedException" ->
          `BlockedException (Json_deserializers.blocked_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "PlatformTaskDefinitionIncompatibilityException" ->
          `PlatformTaskDefinitionIncompatibilityException
            (Json_deserializers.platform_task_definition_incompatibility_exception_of_yojson tree
               path)
      | _, "PlatformUnknownException" ->
          `PlatformUnknownException
            (Json_deserializers.platform_unknown_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : run_task_request) -> [])
      ~input_serializer:(fun (request : run_task_request) ->
        Json_serializers.run_task_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.RunTask" ~service
      ~output_deserializer:Json_deserializers.run_task_response_of_yojson ~error_deserializer

  let request context (request : run_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : run_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `NamespaceNotFoundException _ -> "com.amazonaws.ecs#NamespaceNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NamespaceNotFoundException" ->
          `NamespaceNotFoundException
            (Json_deserializers.namespace_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_task_request) -> [])
      ~input_serializer:(fun (request : start_task_request) ->
        Json_serializers.start_task_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.StartTask" ~service
      ~output_deserializer:Json_deserializers.start_task_response_of_yojson ~error_deserializer

  let request context (request : start_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopServiceDeployment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ConflictException _ -> "com.amazonaws.ecs#ConflictException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceDeploymentNotFoundException _ ->
        "com.amazonaws.ecs#ServiceDeploymentNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceDeploymentNotFoundException" ->
          `ServiceDeploymentNotFoundException
            (Json_deserializers.service_deployment_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_service_deployment_request) -> [])
      ~input_serializer:(fun (request : stop_service_deployment_request) ->
        Json_serializers.stop_service_deployment_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.StopServiceDeployment" ~service
      ~output_deserializer:Json_deserializers.stop_service_deployment_response_of_yojson
      ~error_deserializer

  let request context (request : stop_service_deployment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_service_deployment_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_task_request) -> [])
      ~input_serializer:(fun (request : stop_task_request) ->
        Json_serializers.stop_task_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.StopTask" ~service
      ~output_deserializer:Json_deserializers.stop_task_response_of_yojson ~error_deserializer

  let request context (request : stop_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module SubmitAttachmentStateChanges = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : submit_attachment_state_changes_request) -> [])
      ~input_serializer:(fun (request : submit_attachment_state_changes_request) ->
        Json_serializers.submit_attachment_state_changes_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.SubmitAttachmentStateChanges" ~service
      ~output_deserializer:Json_deserializers.submit_attachment_state_changes_response_of_yojson
      ~error_deserializer

  let request context (request : submit_attachment_state_changes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : submit_attachment_state_changes_request) =
    Smaws_Lib.Direct.call context operation request
end

module SubmitContainerStateChange = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : submit_container_state_change_request) -> [])
      ~input_serializer:(fun (request : submit_container_state_change_request) ->
        Json_serializers.submit_container_state_change_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.SubmitContainerStateChange" ~service
      ~output_deserializer:Json_deserializers.submit_container_state_change_response_of_yojson
      ~error_deserializer

  let request context (request : submit_container_state_change_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : submit_container_state_change_request) =
    Smaws_Lib.Direct.call context operation request
end

module SubmitTaskStateChange = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : submit_task_state_change_request) -> [])
      ~input_serializer:(fun (request : submit_task_state_change_request) ->
        Json_serializers.submit_task_state_change_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.SubmitTaskStateChange" ~service
      ~output_deserializer:Json_deserializers.submit_task_state_change_response_of_yojson
      ~error_deserializer

  let request context (request : submit_task_state_change_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : submit_task_state_change_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecs#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ecs#ResourceNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ecs#ResourceNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCapacityProvider = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_capacity_provider_request) -> [])
      ~input_serializer:(fun (request : update_capacity_provider_request) ->
        Json_serializers.update_capacity_provider_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateCapacityProvider" ~service
      ~output_deserializer:Json_deserializers.update_capacity_provider_response_of_yojson
      ~error_deserializer

  let request context (request : update_capacity_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_capacity_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `NamespaceNotFoundException _ -> "com.amazonaws.ecs#NamespaceNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NamespaceNotFoundException" ->
          `NamespaceNotFoundException
            (Json_deserializers.namespace_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_cluster_request) -> [])
      ~input_serializer:(fun (request : update_cluster_request) ->
        Json_serializers.update_cluster_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateCluster" ~service
      ~output_deserializer:Json_deserializers.update_cluster_response_of_yojson ~error_deserializer

  let request context (request : update_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateClusterSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UpdateInProgressException _ -> "com.amazonaws.ecs#UpdateInProgressException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UpdateInProgressException" ->
          `UpdateInProgressException
            (Json_deserializers.update_in_progress_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_cluster_settings_request) -> [])
      ~input_serializer:(fun (request : update_cluster_settings_request) ->
        Json_serializers.update_cluster_settings_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateClusterSettings" ~service
      ~output_deserializer:Json_deserializers.update_cluster_settings_response_of_yojson
      ~error_deserializer

  let request context (request : update_cluster_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cluster_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContainerAgent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `MissingVersionException _ -> "com.amazonaws.ecs#MissingVersionException"
    | `NoUpdateAvailableException _ -> "com.amazonaws.ecs#NoUpdateAvailableException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UpdateInProgressException _ -> "com.amazonaws.ecs#UpdateInProgressException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "MissingVersionException" ->
          `MissingVersionException
            (Json_deserializers.missing_version_exception_of_yojson tree path)
      | _, "NoUpdateAvailableException" ->
          `NoUpdateAvailableException
            (Json_deserializers.no_update_available_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UpdateInProgressException" ->
          `UpdateInProgressException
            (Json_deserializers.update_in_progress_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_container_agent_request) -> [])
      ~input_serializer:(fun (request : update_container_agent_request) ->
        Json_serializers.update_container_agent_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateContainerAgent" ~service
      ~output_deserializer:Json_deserializers.update_container_agent_response_of_yojson
      ~error_deserializer

  let request context (request : update_container_agent_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_container_agent_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContainerInstancesState = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_container_instances_state_request) -> [])
      ~input_serializer:(fun (request : update_container_instances_state_request) ->
        Json_serializers.update_container_instances_state_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateContainerInstancesState" ~service
      ~output_deserializer:Json_deserializers.update_container_instances_state_response_of_yojson
      ~error_deserializer

  let request context (request : update_container_instances_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_container_instances_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDaemon = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `DaemonNotActiveException _ -> "com.amazonaws.ecs#DaemonNotActiveException"
    | `DaemonNotFoundException _ -> "com.amazonaws.ecs#DaemonNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `PlatformUnknownException _ -> "com.amazonaws.ecs#PlatformUnknownException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "DaemonNotActiveException" ->
          `DaemonNotActiveException
            (Json_deserializers.daemon_not_active_exception_of_yojson tree path)
      | _, "DaemonNotFoundException" ->
          `DaemonNotFoundException
            (Json_deserializers.daemon_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "PlatformUnknownException" ->
          `PlatformUnknownException
            (Json_deserializers.platform_unknown_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_daemon_request) -> [])
      ~input_serializer:(fun (request : update_daemon_request) ->
        Json_serializers.update_daemon_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateDaemon" ~service
      ~output_deserializer:Json_deserializers.update_daemon_response_of_yojson ~error_deserializer

  let request context (request : update_daemon_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_daemon_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateExpressGatewayService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotActiveException _ -> "com.amazonaws.ecs#ServiceNotActiveException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotActiveException" ->
          `ServiceNotActiveException
            (Json_deserializers.service_not_active_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_express_gateway_service_request) -> [])
      ~input_serializer:(fun (request : update_express_gateway_service_request) ->
        Json_serializers.update_express_gateway_service_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateExpressGatewayService" ~service
      ~output_deserializer:Json_deserializers.update_express_gateway_service_response_of_yojson
      ~error_deserializer

  let request context (request : update_express_gateway_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_express_gateway_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateService = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `NamespaceNotFoundException _ -> "com.amazonaws.ecs#NamespaceNotFoundException"
    | `PlatformTaskDefinitionIncompatibilityException _ ->
        "com.amazonaws.ecs#PlatformTaskDefinitionIncompatibilityException"
    | `PlatformUnknownException _ -> "com.amazonaws.ecs#PlatformUnknownException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotActiveException _ -> "com.amazonaws.ecs#ServiceNotActiveException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NamespaceNotFoundException" ->
          `NamespaceNotFoundException
            (Json_deserializers.namespace_not_found_exception_of_yojson tree path)
      | _, "PlatformTaskDefinitionIncompatibilityException" ->
          `PlatformTaskDefinitionIncompatibilityException
            (Json_deserializers.platform_task_definition_incompatibility_exception_of_yojson tree
               path)
      | _, "PlatformUnknownException" ->
          `PlatformUnknownException
            (Json_deserializers.platform_unknown_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotActiveException" ->
          `ServiceNotActiveException
            (Json_deserializers.service_not_active_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_service_request) -> [])
      ~input_serializer:(fun (request : update_service_request) ->
        Json_serializers.update_service_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateService" ~service
      ~output_deserializer:Json_deserializers.update_service_response_of_yojson ~error_deserializer

  let request context (request : update_service_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateServicePrimaryTaskSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotActiveException _ -> "com.amazonaws.ecs#ServiceNotActiveException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `TaskSetNotFoundException _ -> "com.amazonaws.ecs#TaskSetNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotActiveException" ->
          `ServiceNotActiveException
            (Json_deserializers.service_not_active_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "TaskSetNotFoundException" ->
          `TaskSetNotFoundException
            (Json_deserializers.task_set_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_service_primary_task_set_request) -> [])
      ~input_serializer:(fun (request : update_service_primary_task_set_request) ->
        Json_serializers.update_service_primary_task_set_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateServicePrimaryTaskSet" ~service
      ~output_deserializer:Json_deserializers.update_service_primary_task_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_service_primary_task_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_service_primary_task_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTaskProtection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ecs#ResourceNotFoundException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_task_protection_request) -> [])
      ~input_serializer:(fun (request : update_task_protection_request) ->
        Json_serializers.update_task_protection_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateTaskProtection" ~service
      ~output_deserializer:Json_deserializers.update_task_protection_response_of_yojson
      ~error_deserializer

  let request context (request : update_task_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_task_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTaskSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ecs#AccessDeniedException"
    | `ClientException _ -> "com.amazonaws.ecs#ClientException"
    | `ClusterNotFoundException _ -> "com.amazonaws.ecs#ClusterNotFoundException"
    | `InvalidParameterException _ -> "com.amazonaws.ecs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.ecs#LimitExceededException"
    | `ServerException _ -> "com.amazonaws.ecs#ServerException"
    | `ServiceNotActiveException _ -> "com.amazonaws.ecs#ServiceNotActiveException"
    | `ServiceNotFoundException _ -> "com.amazonaws.ecs#ServiceNotFoundException"
    | `TaskSetNotFoundException _ -> "com.amazonaws.ecs#TaskSetNotFoundException"
    | `UnsupportedFeatureException _ -> "com.amazonaws.ecs#UnsupportedFeatureException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ClientException" ->
          `ClientException (Json_deserializers.client_exception_of_yojson tree path)
      | _, "ClusterNotFoundException" ->
          `ClusterNotFoundException
            (Json_deserializers.cluster_not_found_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServerException" ->
          `ServerException (Json_deserializers.server_exception_of_yojson tree path)
      | _, "ServiceNotActiveException" ->
          `ServiceNotActiveException
            (Json_deserializers.service_not_active_exception_of_yojson tree path)
      | _, "ServiceNotFoundException" ->
          `ServiceNotFoundException
            (Json_deserializers.service_not_found_exception_of_yojson tree path)
      | _, "TaskSetNotFoundException" ->
          `TaskSetNotFoundException
            (Json_deserializers.task_set_not_found_exception_of_yojson tree path)
      | _, "UnsupportedFeatureException" ->
          `UnsupportedFeatureException
            (Json_deserializers.unsupported_feature_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_task_set_request) -> [])
      ~input_serializer:(fun (request : update_task_set_request) ->
        Json_serializers.update_task_set_request_to_yojson request)
      ~shape_name:"AmazonEC2ContainerServiceV20141113.UpdateTaskSet" ~service
      ~output_deserializer:Json_deserializers.update_task_set_response_of_yojson ~error_deserializer

  let request context (request : update_task_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_task_set_request) =
    Smaws_Lib.Direct.call context operation request
end
