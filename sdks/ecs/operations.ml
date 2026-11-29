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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_account_settings_request) (output : list_account_settings_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_account_settings_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_account_settings_response) =
    match output.settings with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_attributes_request) (output : list_attributes_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_attributes_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_attributes_response) =
    match output.attributes with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_clusters_request) (output : list_clusters_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_clusters_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_clusters_response) =
    match output.cluster_arns with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_container_instances_request)
          (output : list_container_instances_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_container_instances_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_container_instances_response) =
    match output.container_instance_arns with Some items -> items | None -> []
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

  let items (output : list_services_response) =
    match output.service_arns with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_services_by_namespace_request)
          (output : list_services_by_namespace_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_services_by_namespace_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_services_by_namespace_response) =
    match output.service_arns with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_task_definition_families_request)
          (output : list_task_definition_families_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_task_definition_families_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_task_definition_families_response) =
    match output.families with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_task_definitions_request) (output : list_task_definitions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_task_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_task_definitions_response) =
    match output.task_definition_arns with Some items -> items | None -> []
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tasks_request) (output : list_tasks_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tasks_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tasks_response) =
    match output.task_arns with Some items -> items | None -> []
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

module Waiters = struct
  let rec jmespath_of_describe_daemon_response (x : describe_daemon_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "daemon",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_daemon_detail v) x.daemon );
      ]

  and jmespath_of_daemon_detail (x : daemon_detail) =
    Smaws_Lib.Jmespath.Object
      [
        ( "updatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.updated_at );
        ( "createdAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "deploymentArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.deployment_arn
        );
        ( "currentRevisions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_revision_detail_list v)
            x.current_revisions );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_daemon_status v) x.status );
        ( "clusterArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cluster_arn );
        ( "daemonArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.daemon_arn );
      ]

  and jmespath_of_daemon_revision_detail_list (x : daemon_revision_detail_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_daemon_revision_detail v) x)

  and jmespath_of_daemon_revision_detail (x : daemon_revision_detail) =
    Smaws_Lib.Jmespath.Object
      [
        ( "totalRunningCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.total_running_count );
        ( "capacityProviders",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_capacity_provider_list v)
            x.capacity_providers );
        ("arn", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.arn);
      ]

  and jmespath_of_daemon_capacity_provider_list (x : daemon_capacity_provider_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_daemon_capacity_provider v) x)

  and jmespath_of_daemon_capacity_provider (x : daemon_capacity_provider) =
    Smaws_Lib.Jmespath.Object
      [
        ( "runningCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.running_count );
        ("arn", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.arn);
      ]

  and jmespath_of_daemon_status (x : daemon_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DELETE_IN_PROGRESS -> "DELETE_IN_PROGRESS"
      | ACTIVE -> "ACTIVE"
      | Unknown_value v -> v)

  and jmespath_of_describe_daemon_deployments_response (x : describe_daemon_deployments_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "daemonDeployments",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_deployment_list v)
            x.daemon_deployments );
        ("failures", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_failures v) x.failures);
      ]

  and jmespath_of_daemon_deployment_list (x : daemon_deployment_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_daemon_deployment v) x)

  and jmespath_of_daemon_deployment (x : daemon_deployment) =
    Smaws_Lib.Jmespath.Object
      [
        ( "finishedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.finished_at );
        ( "stoppedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.stopped_at );
        ( "startedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.started_at );
        ( "createdAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "deploymentConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_deployment_configuration v)
            x.deployment_configuration );
        ( "rollback",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_daemon_rollback v) x.rollback );
        ( "alarms",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_deployment_alarms v)
            x.alarms );
        ( "circuitBreaker",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_circuit_breaker v)
            x.circuit_breaker );
        ( "sourceDaemonRevisions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_deployment_revision_detail_list v)
            x.source_daemon_revisions );
        ( "targetDaemonRevision",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_deployment_revision_detail v)
            x.target_daemon_revision );
        ( "statusReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_reason
        );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_deployment_status v)
            x.status );
        ( "clusterArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cluster_arn );
        ( "daemonDeploymentArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.daemon_deployment_arn );
      ]

  and jmespath_of_daemon_deployment_configuration (x : daemon_deployment_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "bakeTimeInMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.bake_time_in_minutes );
        ( "alarms",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_alarm_configuration v)
            x.alarms );
        ( "drainPercent",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.drain_percent
        );
      ]

  and jmespath_of_daemon_alarm_configuration (x : daemon_alarm_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("enable", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.enable);
        ( "alarmNames",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.alarm_names );
      ]

  and jmespath_of_string_list (x : string_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_daemon_rollback (x : daemon_rollback) =
    Smaws_Lib.Jmespath.Object
      [
        ( "rollbackCapacityProviders",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_string_list v)
            x.rollback_capacity_providers );
        ( "rollbackTargetDaemonRevisionArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.rollback_target_daemon_revision_arn );
        ( "startedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.started_at );
        ( "reason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.reason );
      ]

  and jmespath_of_daemon_deployment_alarms (x : daemon_deployment_alarms) =
    Smaws_Lib.Jmespath.Object
      [
        ( "triggeredAlarmNames",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_string_list v)
            x.triggered_alarm_names );
        ( "alarmNames",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.alarm_names );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_deployment_rollback_monitors_status v)
            x.status );
      ]

  and jmespath_of_daemon_deployment_rollback_monitors_status
      (x : daemon_deployment_rollback_monitors_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DISABLED -> "DISABLED"
      | MONITORING_COMPLETE -> "MONITORING_COMPLETE"
      | MONITORING -> "MONITORING"
      | TRIGGERED -> "TRIGGERED"
      | Unknown_value v -> v)

  and jmespath_of_daemon_circuit_breaker (x : daemon_circuit_breaker) =
    Smaws_Lib.Jmespath.Object
      [
        ( "threshold",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.threshold );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_deployment_rollback_monitors_status v)
            x.status );
        ( "failureCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.failure_count );
      ]

  and jmespath_of_daemon_deployment_revision_detail_list
      (x : daemon_deployment_revision_detail_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_daemon_deployment_revision_detail v) x)

  and jmespath_of_daemon_deployment_revision_detail (x : daemon_deployment_revision_detail) =
    Smaws_Lib.Jmespath.Object
      [
        ( "totalDrainingInstanceCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.total_draining_instance_count );
        ( "totalRunningInstanceCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.total_running_instance_count );
        ( "capacityProviders",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_deployment_capacity_provider_list v)
            x.capacity_providers );
        ("arn", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.arn);
      ]

  and jmespath_of_daemon_deployment_capacity_provider_list
      (x : daemon_deployment_capacity_provider_list) =
    Smaws_Lib.Jmespath.List
      (List.map (fun v -> jmespath_of_daemon_deployment_capacity_provider v) x)

  and jmespath_of_daemon_deployment_capacity_provider (x : daemon_deployment_capacity_provider) =
    Smaws_Lib.Jmespath.Object
      [
        ( "drainingInstanceCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.draining_instance_count );
        ( "runningInstanceCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.running_instance_count );
        ("arn", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.arn);
      ]

  and jmespath_of_daemon_deployment_status (x : daemon_deployment_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ROLLBACK_FAILED -> "ROLLBACK_FAILED"
      | ROLLBACK_SUCCESSFUL -> "ROLLBACK_SUCCESSFUL"
      | ROLLBACK_IN_PROGRESS -> "ROLLBACK_IN_PROGRESS"
      | IN_PROGRESS -> "IN_PROGRESS"
      | STOP_REQUESTED -> "STOP_REQUESTED"
      | STOPPED -> "STOPPED"
      | SUCCESSFUL -> "SUCCESSFUL"
      | PENDING -> "PENDING"
      | Unknown_value v -> v)

  and jmespath_of_failures (x : failures) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_failure v) x)

  and jmespath_of_failure (x : failure) =
    Smaws_Lib.Jmespath.Object
      [
        ( "detail",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.detail );
        ( "reason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.reason );
        ("arn", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.arn);
      ]

  and jmespath_of_describe_daemon_task_definition_response
      (x : describe_daemon_task_definition_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "daemonTaskDefinition",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_task_definition v)
            x.daemon_task_definition );
      ]

  and jmespath_of_daemon_task_definition (x : daemon_task_definition) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ipcMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_daemon_ipc_mode v) x.ipc_mode );
        ( "pidMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_daemon_pid_mode v) x.pid_mode );
        ( "registeredBy",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.registered_by
        );
        ( "deleteRequestedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.delete_requested_at );
        ( "registeredAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.registered_at );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_task_definition_status v)
            x.status );
        ( "memory",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.memory );
        ("cpu", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cpu);
        ( "volumes",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_daemon_volume_list v) x.volumes
        );
        ( "containerDefinitions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_container_definition_list v)
            x.container_definitions );
        ( "executionRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.execution_role_arn );
        ( "taskRoleArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.task_role_arn
        );
        ( "revision",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.revision
        );
        ( "family",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.family );
        ( "daemonTaskDefinitionArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.daemon_task_definition_arn );
      ]

  and jmespath_of_daemon_ipc_mode (x : daemon_ipc_mode) =
    Smaws_Lib.Jmespath.String
      (match x with SHARED -> "shared" | NONE -> "none" | Unknown_value v -> v)

  and jmespath_of_daemon_pid_mode (x : daemon_pid_mode) =
    Smaws_Lib.Jmespath.String
      (match x with SHARED -> "shared" | NONE -> "none" | Unknown_value v -> v)

  and jmespath_of_daemon_task_definition_status (x : daemon_task_definition_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DELETED -> "DELETED"
      | DELETE_IN_PROGRESS -> "DELETE_IN_PROGRESS"
      | ACTIVE -> "ACTIVE"
      | Unknown_value v -> v)

  and jmespath_of_daemon_volume_list (x : daemon_volume_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_daemon_volume v) x)

  and jmespath_of_daemon_volume (x : daemon_volume) =
    Smaws_Lib.Jmespath.Object
      [
        ( "host",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_host_volume_properties v) x.host
        );
        ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
      ]

  and jmespath_of_host_volume_properties (x : host_volume_properties) =
    Smaws_Lib.Jmespath.Object
      [
        ( "sourcePath",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.source_path );
      ]

  and jmespath_of_daemon_container_definition_list (x : daemon_container_definition_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_daemon_container_definition v) x)

  and jmespath_of_daemon_container_definition (x : daemon_container_definition) =
    Smaws_Lib.Jmespath.Object
      [
        ( "restartPolicy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_container_restart_policy v)
            x.restart_policy );
        ( "pseudoTerminal",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.pseudo_terminal
        );
        ( "interactive",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.interactive );
        ( "systemControls",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_system_controls v)
            x.system_controls );
        ( "stopTimeout",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.stop_timeout );
        ( "startTimeout",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.start_timeout );
        ( "dependsOn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_container_dependencies v)
            x.depends_on );
        ( "linuxParameters",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_daemon_linux_parameters v)
            x.linux_parameters );
        ( "ulimits",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_ulimit_list v) x.ulimits );
        ("user", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.user);
        ( "privileged",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.privileged );
        ( "firelensConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_firelens_configuration v)
            x.firelens_configuration );
        ( "logConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_configuration v)
            x.log_configuration );
        ( "mountPoints",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_mount_point_list v)
            x.mount_points );
        ( "readonlyRootFilesystem",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.readonly_root_filesystem );
        ( "secrets",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_secret_list v) x.secrets );
        ( "environment",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_environment_variables v)
            x.environment );
        ( "environmentFiles",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_environment_files v)
            x.environment_files );
        ( "workingDirectory",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.working_directory );
        ( "command",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.command );
        ( "entryPoint",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.entry_point );
        ( "essential",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.essential );
        ( "cpu",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.cpu );
        ( "healthCheck",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_health_check v) x.health_check );
        ( "repositoryCredentials",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_repository_credentials v)
            x.repository_credentials );
        ( "memoryReservation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.memory_reservation );
        ( "memory",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.memory
        );
        ("image", Smaws_Lib.Jmespath.String x.image);
        ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
      ]

  and jmespath_of_container_restart_policy (x : container_restart_policy) =
    Smaws_Lib.Jmespath.Object
      [
        ( "restartAttemptPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.restart_attempt_period );
        ( "ignoredExitCodes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_integer_list v)
            x.ignored_exit_codes );
        ("enabled", Smaws_Lib.Jmespath.Bool x.enabled);
      ]

  and jmespath_of_integer_list (x : integer_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x)

  and jmespath_of_system_controls (x : system_controls) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_system_control v) x)

  and jmespath_of_system_control (x : system_control) =
    Smaws_Lib.Jmespath.Object
      [
        ("value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ( "namespace",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.namespace );
      ]

  and jmespath_of_container_dependencies (x : container_dependencies) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_container_dependency v) x)

  and jmespath_of_container_dependency (x : container_dependency) =
    Smaws_Lib.Jmespath.Object
      [
        ("condition", jmespath_of_container_condition x.condition);
        ("containerName", Smaws_Lib.Jmespath.String x.container_name);
      ]

  and jmespath_of_container_condition (x : container_condition) =
    Smaws_Lib.Jmespath.String
      (match x with
      | HEALTHY -> "HEALTHY"
      | SUCCESS -> "SUCCESS"
      | COMPLETE -> "COMPLETE"
      | START -> "START"
      | Unknown_value v -> v)

  and jmespath_of_daemon_linux_parameters (x : daemon_linux_parameters) =
    Smaws_Lib.Jmespath.Object
      [
        ("tmpfs", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tmpfs_list v) x.tmpfs);
        ( "initProcessEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.init_process_enabled );
        ( "devices",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_devices_list v) x.devices );
        ( "capabilities",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kernel_capabilities v)
            x.capabilities );
      ]

  and jmespath_of_tmpfs_list (x : tmpfs_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tmpfs v) x)

  and jmespath_of_tmpfs (x : tmpfs) =
    Smaws_Lib.Jmespath.Object
      [
        ( "mountOptions",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.mount_options );
        ("size", Smaws_Lib.Waiter.Convert.of_int x.size);
        ("containerPath", Smaws_Lib.Jmespath.String x.container_path);
      ]

  and jmespath_of_devices_list (x : devices_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_device v) x)

  and jmespath_of_device (x : device) =
    Smaws_Lib.Jmespath.Object
      [
        ( "permissions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_device_cgroup_permissions v)
            x.permissions );
        ( "containerPath",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.container_path
        );
        ("hostPath", Smaws_Lib.Jmespath.String x.host_path);
      ]

  and jmespath_of_device_cgroup_permissions (x : device_cgroup_permissions) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_device_cgroup_permission v) x)

  and jmespath_of_device_cgroup_permission (x : device_cgroup_permission) =
    Smaws_Lib.Jmespath.String
      (match x with MKNOD -> "mknod" | WRITE -> "write" | READ -> "read" | Unknown_value v -> v)

  and jmespath_of_kernel_capabilities (x : kernel_capabilities) =
    Smaws_Lib.Jmespath.Object
      [
        ("drop", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.drop);
        ("add", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.add);
      ]

  and jmespath_of_ulimit_list (x : ulimit_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_ulimit v) x)

  and jmespath_of_ulimit (x : ulimit) =
    Smaws_Lib.Jmespath.Object
      [
        ("hardLimit", Smaws_Lib.Waiter.Convert.of_int x.hard_limit);
        ("softLimit", Smaws_Lib.Waiter.Convert.of_int x.soft_limit);
        ("name", jmespath_of_ulimit_name x.name);
      ]

  and jmespath_of_ulimit_name (x : ulimit_name) =
    Smaws_Lib.Jmespath.String
      (match x with
      | STACK -> "stack"
      | SIGPENDING -> "sigpending"
      | RTTIME -> "rttime"
      | RTPRIO -> "rtprio"
      | RSS -> "rss"
      | NPROC -> "nproc"
      | NOFILE -> "nofile"
      | NICE -> "nice"
      | MSGQUEUE -> "msgqueue"
      | MEMLOCK -> "memlock"
      | LOCKS -> "locks"
      | FSIZE -> "fsize"
      | DATA -> "data"
      | CPU -> "cpu"
      | CORE -> "core"
      | Unknown_value v -> v)

  and jmespath_of_firelens_configuration (x : firelens_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "options",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_firelens_configuration_options_map v)
            x.options );
        ("type", jmespath_of_firelens_configuration_type x.type_);
      ]

  and jmespath_of_firelens_configuration_options_map (x : firelens_configuration_options_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_firelens_configuration_type (x : firelens_configuration_type) =
    Smaws_Lib.Jmespath.String
      (match x with FLUENTBIT -> "fluentbit" | FLUENTD -> "fluentd" | Unknown_value v -> v)

  and jmespath_of_log_configuration (x : log_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "secretOptions",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_secret_list v) x.secret_options
        );
        ( "options",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_configuration_options_map v)
            x.options );
        ("logDriver", jmespath_of_log_driver x.log_driver);
      ]

  and jmespath_of_secret_list (x : secret_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_secret v) x)

  and jmespath_of_secret (x : secret) =
    Smaws_Lib.Jmespath.Object
      [
        ("valueFrom", Smaws_Lib.Jmespath.String x.value_from);
        ("name", Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_log_configuration_options_map (x : log_configuration_options_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_log_driver (x : log_driver) =
    Smaws_Lib.Jmespath.String
      (match x with
      | AWSFIRELENS -> "awsfirelens"
      | SPLUNK -> "splunk"
      | AWSLOGS -> "awslogs"
      | FLUENTD -> "fluentd"
      | GELF -> "gelf"
      | JOURNALD -> "journald"
      | SYSLOG -> "syslog"
      | JSON_FILE -> "json-file"
      | Unknown_value v -> v)

  and jmespath_of_mount_point_list (x : mount_point_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_mount_point v) x)

  and jmespath_of_mount_point (x : mount_point) =
    Smaws_Lib.Jmespath.Object
      [
        ( "readOnly",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.read_only );
        ( "containerPath",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.container_path
        );
        ( "sourceVolume",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.source_volume
        );
      ]

  and jmespath_of_environment_variables (x : environment_variables) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_key_value_pair v) x)

  and jmespath_of_key_value_pair (x : key_value_pair) =
    Smaws_Lib.Jmespath.Object
      [
        ("value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
      ]

  and jmespath_of_environment_files (x : environment_files) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_environment_file v) x)

  and jmespath_of_environment_file (x : environment_file) =
    Smaws_Lib.Jmespath.Object
      [
        ("type", jmespath_of_environment_file_type x.type_);
        ("value", Smaws_Lib.Jmespath.String x.value);
      ]

  and jmespath_of_environment_file_type (x : environment_file_type) =
    Smaws_Lib.Jmespath.String (match x with S3 -> "s3" | Unknown_value v -> v)

  and jmespath_of_health_check (x : health_check) =
    Smaws_Lib.Jmespath.Object
      [
        ( "startPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.start_period );
        ( "retries",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.retries
        );
        ( "timeout",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.timeout
        );
        ( "interval",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.interval
        );
        ("command", jmespath_of_string_list x.command);
      ]

  and jmespath_of_repository_credentials (x : repository_credentials) =
    Smaws_Lib.Jmespath.Object
      [ ("credentialsParameter", Smaws_Lib.Jmespath.String x.credentials_parameter) ]

  and jmespath_of_describe_services_response (x : describe_services_response) =
    Smaws_Lib.Jmespath.Object
      [
        ("failures", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_failures v) x.failures);
        ("services", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_services v) x.services);
      ]

  and jmespath_of_services (x : services) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_service v) x)

  and jmespath_of_service (x : service) =
    Smaws_Lib.Jmespath.Object
      [
        ( "resourceManagementType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_management_type v)
            x.resource_management_type );
        ( "availabilityZoneRebalancing",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_availability_zone_rebalancing v)
            x.availability_zone_rebalancing );
        ( "enableExecuteCommand",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.enable_execute_command );
        ( "propagateTags",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_propagate_tags v)
            x.propagate_tags );
        ( "enableECSManagedTags",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.enable_ecs_managed_tags );
        ( "createdBy",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.created_by );
        ("tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tags v) x.tags);
        ( "deploymentController",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_controller v)
            x.deployment_controller );
        ( "schedulingStrategy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_scheduling_strategy v)
            x.scheduling_strategy );
        ( "healthCheckGracePeriodSeconds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.health_check_grace_period_seconds );
        ( "networkConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_network_configuration v)
            x.network_configuration );
        ( "placementStrategy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_placement_strategies v)
            x.placement_strategy );
        ( "placementConstraints",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_placement_constraints v)
            x.placement_constraints );
        ( "currentServiceRevisions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_current_revision_summary_list v)
            x.current_service_revisions );
        ( "currentServiceDeployment",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.current_service_deployment );
        ( "createdAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "events",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_service_events v) x.events );
        ( "roleArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.role_arn );
        ( "deployments",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_deployments v) x.deployments );
        ( "taskSets",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_task_sets v) x.task_sets );
        ( "deploymentConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_configuration v)
            x.deployment_configuration );
        ( "taskDefinition",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.task_definition );
        ( "platformFamily",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.platform_family );
        ( "platformVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.platform_version );
        ( "capacityProviderStrategy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_capacity_provider_strategy v)
            x.capacity_provider_strategy );
        ( "launchType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_launch_type v) x.launch_type );
        ( "pendingCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.pending_count );
        ( "runningCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.running_count );
        ( "desiredCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.desired_count );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "serviceRegistries",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_registries v)
            x.service_registries );
        ( "loadBalancers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancers v)
            x.load_balancers );
        ( "clusterArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cluster_arn );
        ( "serviceName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.service_name
        );
        ( "serviceArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.service_arn );
      ]

  and jmespath_of_resource_management_type (x : resource_management_type) =
    Smaws_Lib.Jmespath.String
      (match x with ECS -> "ECS" | CUSTOMER -> "CUSTOMER" | Unknown_value v -> v)

  and jmespath_of_availability_zone_rebalancing (x : availability_zone_rebalancing) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "DISABLED" | ENABLED -> "ENABLED" | Unknown_value v -> v)

  and jmespath_of_propagate_tags (x : propagate_tags) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NONE -> "NONE"
      | SERVICE -> "SERVICE"
      | TASK_DEFINITION -> "TASK_DEFINITION"
      | Unknown_value v -> v)

  and jmespath_of_tags (x : tags) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tag v) x)

  and jmespath_of_tag (x : tag) =
    Smaws_Lib.Jmespath.Object
      [
        ("value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ("key", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.key);
      ]

  and jmespath_of_deployment_controller (x : deployment_controller) =
    Smaws_Lib.Jmespath.Object [ ("type", jmespath_of_deployment_controller_type x.type_) ]

  and jmespath_of_deployment_controller_type (x : deployment_controller_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | EXTERNAL -> "EXTERNAL"
      | CODE_DEPLOY -> "CODE_DEPLOY"
      | ECS -> "ECS"
      | Unknown_value v -> v)

  and jmespath_of_scheduling_strategy (x : scheduling_strategy) =
    Smaws_Lib.Jmespath.String
      (match x with DAEMON -> "DAEMON" | REPLICA -> "REPLICA" | Unknown_value v -> v)

  and jmespath_of_network_configuration (x : network_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "awsvpcConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_aws_vpc_configuration v)
            x.awsvpc_configuration );
      ]

  and jmespath_of_aws_vpc_configuration (x : aws_vpc_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "assignPublicIp",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_assign_public_ip v)
            x.assign_public_ip );
        ( "securityGroups",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.security_groups
        );
        ("subnets", jmespath_of_string_list x.subnets);
      ]

  and jmespath_of_assign_public_ip (x : assign_public_ip) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "DISABLED" | ENABLED -> "ENABLED" | Unknown_value v -> v)

  and jmespath_of_placement_strategies (x : placement_strategies) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_placement_strategy v) x)

  and jmespath_of_placement_strategy (x : placement_strategy) =
    Smaws_Lib.Jmespath.Object
      [
        ("field", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.field);
        ( "type",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_placement_strategy_type v)
            x.type_ );
      ]

  and jmespath_of_placement_strategy_type (x : placement_strategy_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | BINPACK -> "binpack"
      | SPREAD -> "spread"
      | RANDOM -> "random"
      | Unknown_value v -> v)

  and jmespath_of_placement_constraints (x : placement_constraints) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_placement_constraint v) x)

  and jmespath_of_placement_constraint (x : placement_constraint) =
    Smaws_Lib.Jmespath.Object
      [
        ( "expression",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.expression );
        ( "type",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_placement_constraint_type v)
            x.type_ );
      ]

  and jmespath_of_placement_constraint_type (x : placement_constraint_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | MEMBER_OF -> "memberOf"
      | DISTINCT_INSTANCE -> "distinctInstance"
      | Unknown_value v -> v)

  and jmespath_of_service_current_revision_summary_list (x : service_current_revision_summary_list)
      =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_service_current_revision_summary v) x)

  and jmespath_of_service_current_revision_summary (x : service_current_revision_summary) =
    Smaws_Lib.Jmespath.Object
      [
        ( "pendingTaskCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.pending_task_count );
        ( "runningTaskCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.running_task_count );
        ( "requestedTaskCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.requested_task_count );
        ("arn", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.arn);
      ]

  and jmespath_of_service_events (x : service_events) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_service_event v) x)

  and jmespath_of_service_event (x : service_event) =
    Smaws_Lib.Jmespath.Object
      [
        ( "message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "createdAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ("id", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.id);
      ]

  and jmespath_of_deployments (x : deployments) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_deployment v) x)

  and jmespath_of_deployment (x : deployment) =
    Smaws_Lib.Jmespath.Object
      [
        ( "vpcLatticeConfigurations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vpc_lattice_configurations v)
            x.vpc_lattice_configurations );
        ( "fargateEphemeralStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_ephemeral_storage v)
            x.fargate_ephemeral_storage );
        ( "volumeConfigurations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_volume_configurations v)
            x.volume_configurations );
        ( "serviceConnectResources",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_connect_service_resource_list v)
            x.service_connect_resources );
        ( "serviceConnectConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_connect_configuration v)
            x.service_connect_configuration );
        ( "rolloutStateReason",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.rollout_state_reason );
        ( "rolloutState",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_rollout_state v)
            x.rollout_state );
        ( "networkConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_network_configuration v)
            x.network_configuration );
        ( "platformFamily",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.platform_family );
        ( "platformVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.platform_version );
        ( "launchType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_launch_type v) x.launch_type );
        ( "capacityProviderStrategy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_capacity_provider_strategy v)
            x.capacity_provider_strategy );
        ( "updatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.updated_at );
        ( "createdAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "failedTasks",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.failed_tasks );
        ( "runningCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.running_count );
        ( "pendingCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.pending_count );
        ( "desiredCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.desired_count );
        ( "taskDefinition",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.task_definition );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ("id", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.id);
      ]

  and jmespath_of_vpc_lattice_configurations (x : vpc_lattice_configurations) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_vpc_lattice_configuration v) x)

  and jmespath_of_vpc_lattice_configuration (x : vpc_lattice_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("portName", Smaws_Lib.Jmespath.String x.port_name);
        ("targetGroupArn", Smaws_Lib.Jmespath.String x.target_group_arn);
        ("roleArn", Smaws_Lib.Jmespath.String x.role_arn);
      ]

  and jmespath_of_deployment_ephemeral_storage (x : deployment_ephemeral_storage) =
    Smaws_Lib.Jmespath.Object
      [
        ( "kmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
      ]

  and jmespath_of_service_volume_configurations (x : service_volume_configurations) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_service_volume_configuration v) x)

  and jmespath_of_service_volume_configuration (x : service_volume_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "managedEBSVolume",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_managed_ebs_volume_configuration v)
            x.managed_ebs_volume );
        ("name", Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_service_managed_ebs_volume_configuration
      (x : service_managed_ebs_volume_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "filesystemType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_task_filesystem_type v)
            x.filesystem_type );
        ("roleArn", Smaws_Lib.Jmespath.String x.role_arn);
        ( "tagSpecifications",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ebs_tag_specifications v)
            x.tag_specifications );
        ( "throughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.throughput );
        ( "iops",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.iops );
        ( "volumeInitializationRate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.volume_initialization_rate );
        ( "snapshotId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.snapshot_id );
        ( "sizeInGiB",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.size_in_gi_b );
        ( "volumeType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.volume_type );
        ( "kmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "encrypted",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.encrypted );
      ]

  and jmespath_of_task_filesystem_type (x : task_filesystem_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NTFS -> "ntfs"
      | XFS -> "xfs"
      | EXT4 -> "ext4"
      | EXT3 -> "ext3"
      | Unknown_value v -> v)

  and jmespath_of_ebs_tag_specifications (x : ebs_tag_specifications) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_ebs_tag_specification v) x)

  and jmespath_of_ebs_tag_specification (x : ebs_tag_specification) =
    Smaws_Lib.Jmespath.Object
      [
        ( "propagateTags",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_propagate_tags v)
            x.propagate_tags );
        ("tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tags v) x.tags);
        ("resourceType", jmespath_of_ebs_resource_type x.resource_type);
      ]

  and jmespath_of_ebs_resource_type (x : ebs_resource_type) =
    Smaws_Lib.Jmespath.String (match x with VOLUME -> "volume" | Unknown_value v -> v)

  and jmespath_of_service_connect_service_resource_list (x : service_connect_service_resource_list)
      =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_service_connect_service_resource v) x)

  and jmespath_of_service_connect_service_resource (x : service_connect_service_resource) =
    Smaws_Lib.Jmespath.Object
      [
        ( "discoveryArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.discovery_arn
        );
        ( "discoveryName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.discovery_name
        );
      ]

  and jmespath_of_service_connect_configuration (x : service_connect_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "accessLogConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_connect_access_log_configuration v)
            x.access_log_configuration );
        ( "logConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_configuration v)
            x.log_configuration );
        ( "services",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_connect_service_list v)
            x.services );
        ( "namespace",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.namespace );
        ("enabled", Smaws_Lib.Jmespath.Bool x.enabled);
      ]

  and jmespath_of_service_connect_access_log_configuration
      (x : service_connect_access_log_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "includeQueryParameters",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_connect_include_query_parameters v)
            x.include_query_parameters );
        ("format", jmespath_of_service_connect_access_logging_format x.format);
      ]

  and jmespath_of_service_connect_include_query_parameters
      (x : service_connect_include_query_parameters) =
    Smaws_Lib.Jmespath.String
      (match x with ENABLED -> "ENABLED" | DISABLED -> "DISABLED" | Unknown_value v -> v)

  and jmespath_of_service_connect_access_logging_format (x : service_connect_access_logging_format)
      =
    Smaws_Lib.Jmespath.String
      (match x with JSON -> "JSON" | TEXT -> "TEXT" | Unknown_value v -> v)

  and jmespath_of_service_connect_service_list (x : service_connect_service_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_service_connect_service v) x)

  and jmespath_of_service_connect_service (x : service_connect_service) =
    Smaws_Lib.Jmespath.Object
      [
        ( "tls",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_connect_tls_configuration v)
            x.tls );
        ( "timeout",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_timeout_configuration v)
            x.timeout );
        ( "ingressPortOverride",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.ingress_port_override );
        ( "clientAliases",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_connect_client_alias_list v)
            x.client_aliases );
        ( "discoveryName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.discovery_name
        );
        ("portName", Smaws_Lib.Jmespath.String x.port_name);
      ]

  and jmespath_of_service_connect_tls_configuration (x : service_connect_tls_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "roleArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.role_arn );
        ( "kmsKey",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key );
        ( "issuerCertificateAuthority",
          jmespath_of_service_connect_tls_certificate_authority x.issuer_certificate_authority );
      ]

  and jmespath_of_service_connect_tls_certificate_authority
      (x : service_connect_tls_certificate_authority) =
    Smaws_Lib.Jmespath.Object
      [
        ( "awsPcaAuthorityArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.aws_pca_authority_arn );
      ]

  and jmespath_of_timeout_configuration (x : timeout_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "perRequestTimeoutSeconds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.per_request_timeout_seconds );
        ( "idleTimeoutSeconds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.idle_timeout_seconds );
      ]

  and jmespath_of_service_connect_client_alias_list (x : service_connect_client_alias_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_service_connect_client_alias v) x)

  and jmespath_of_service_connect_client_alias (x : service_connect_client_alias) =
    Smaws_Lib.Jmespath.Object
      [
        ( "testTrafficRules",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_connect_test_traffic_rules v)
            x.test_traffic_rules );
        ( "dnsName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.dns_name );
        ("port", Smaws_Lib.Waiter.Convert.of_int x.port);
      ]

  and jmespath_of_service_connect_test_traffic_rules (x : service_connect_test_traffic_rules) =
    Smaws_Lib.Jmespath.Object
      [ ("header", jmespath_of_service_connect_test_traffic_header_rules x.header) ]

  and jmespath_of_service_connect_test_traffic_header_rules
      (x : service_connect_test_traffic_header_rules) =
    Smaws_Lib.Jmespath.Object
      [
        ( "value",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_connect_test_traffic_header_match_rules v)
            x.value );
        ("name", Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_service_connect_test_traffic_header_match_rules
      (x : service_connect_test_traffic_header_match_rules) =
    Smaws_Lib.Jmespath.Object [ ("exact", Smaws_Lib.Jmespath.String x.exact) ]

  and jmespath_of_deployment_rollout_state (x : deployment_rollout_state) =
    Smaws_Lib.Jmespath.String
      (match x with
      | IN_PROGRESS -> "IN_PROGRESS"
      | FAILED -> "FAILED"
      | COMPLETED -> "COMPLETED"
      | Unknown_value v -> v)

  and jmespath_of_launch_type (x : launch_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | MANAGED_INSTANCES -> "MANAGED_INSTANCES"
      | EXTERNAL -> "EXTERNAL"
      | FARGATE -> "FARGATE"
      | EC2 -> "EC2"
      | Unknown_value v -> v)

  and jmespath_of_capacity_provider_strategy (x : capacity_provider_strategy) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_capacity_provider_strategy_item v) x)

  and jmespath_of_capacity_provider_strategy_item (x : capacity_provider_strategy_item) =
    Smaws_Lib.Jmespath.Object
      [
        ( "base",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.base );
        ( "weight",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.weight
        );
        ("capacityProvider", Smaws_Lib.Jmespath.String x.capacity_provider);
      ]

  and jmespath_of_task_sets (x : task_sets) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_task_set v) x)

  and jmespath_of_task_set (x : task_set) =
    Smaws_Lib.Jmespath.Object
      [
        ( "fargateEphemeralStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_ephemeral_storage v)
            x.fargate_ephemeral_storage );
        ("tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tags v) x.tags);
        ( "stabilityStatusAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.stability_status_at );
        ( "stabilityStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_stability_status v)
            x.stability_status );
        ("scale", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_scale v) x.scale);
        ( "serviceRegistries",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_service_registries v)
            x.service_registries );
        ( "loadBalancers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_load_balancers v)
            x.load_balancers );
        ( "networkConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_network_configuration v)
            x.network_configuration );
        ( "platformFamily",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.platform_family );
        ( "platformVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.platform_version );
        ( "capacityProviderStrategy",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_capacity_provider_strategy v)
            x.capacity_provider_strategy );
        ( "launchType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_launch_type v) x.launch_type );
        ( "updatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.updated_at );
        ( "createdAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "runningCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.running_count );
        ( "pendingCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.pending_count );
        ( "computedDesiredCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.computed_desired_count );
        ( "taskDefinition",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.task_definition );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "externalId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.external_id );
        ( "startedBy",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.started_by );
        ( "clusterArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cluster_arn );
        ( "serviceArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.service_arn );
        ( "taskSetArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.task_set_arn
        );
        ("id", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.id);
      ]

  and jmespath_of_stability_status (x : stability_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | STABILIZING -> "STABILIZING"
      | STEADY_STATE -> "STEADY_STATE"
      | Unknown_value v -> v)

  and jmespath_of_scale (x : scale) =
    Smaws_Lib.Jmespath.Object
      [
        ("unit", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_scale_unit v) x.unit_);
        ("value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.value);
      ]

  and jmespath_of_scale_unit (x : scale_unit) =
    Smaws_Lib.Jmespath.String (match x with PERCENT -> "PERCENT" | Unknown_value v -> v)

  and jmespath_of_service_registries (x : service_registries) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_service_registry v) x)

  and jmespath_of_service_registry (x : service_registry) =
    Smaws_Lib.Jmespath.Object
      [
        ( "containerPort",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.container_port );
        ( "containerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.container_name
        );
        ( "port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "registryArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.registry_arn
        );
      ]

  and jmespath_of_load_balancers (x : load_balancers) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_load_balancer v) x)

  and jmespath_of_load_balancer (x : load_balancer) =
    Smaws_Lib.Jmespath.Object
      [
        ( "advancedConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_advanced_configuration v)
            x.advanced_configuration );
        ( "containerPort",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.container_port );
        ( "containerName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.container_name
        );
        ( "loadBalancerName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.load_balancer_name );
        ( "targetGroupArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.target_group_arn );
      ]

  and jmespath_of_advanced_configuration (x : advanced_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "roleArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.role_arn );
        ( "testListenerRule",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.test_listener_rule );
        ( "productionListenerRule",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.production_listener_rule );
        ( "alternateTargetGroupArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.alternate_target_group_arn );
      ]

  and jmespath_of_deployment_configuration (x : deployment_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "canaryConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_canary_configuration v)
            x.canary_configuration );
        ( "linearConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_linear_configuration v)
            x.linear_configuration );
        ( "lifecycleHooks",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_lifecycle_hook_list v)
            x.lifecycle_hooks );
        ( "bakeTimeInMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.bake_time_in_minutes );
        ( "strategy",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_deployment_strategy v) x.strategy
        );
        ( "alarms",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_deployment_alarms v) x.alarms );
        ( "minimumHealthyPercent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.minimum_healthy_percent );
        ( "maximumPercent",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.maximum_percent );
        ( "deploymentCircuitBreaker",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_circuit_breaker v)
            x.deployment_circuit_breaker );
      ]

  and jmespath_of_canary_configuration (x : canary_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "canaryBakeTimeInMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.canary_bake_time_in_minutes );
        ( "canaryPercent",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.canary_percent
        );
      ]

  and jmespath_of_linear_configuration (x : linear_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "stepBakeTimeInMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.step_bake_time_in_minutes );
        ( "stepPercent",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.step_percent
        );
      ]

  and jmespath_of_deployment_lifecycle_hook_list (x : deployment_lifecycle_hook_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_deployment_lifecycle_hook v) x)

  and jmespath_of_deployment_lifecycle_hook (x : deployment_lifecycle_hook) =
    Smaws_Lib.Jmespath.Object
      [
        ( "timeoutConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_lifecycle_hook_timeout_configuration v)
            x.timeout_configuration );
        ( "hookDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_document v)
            x.hook_details );
        ( "lifecycleStages",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_lifecycle_hook_stage_list v)
            x.lifecycle_stages );
        ( "roleArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.role_arn );
        ( "hookTargetArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.hook_target_arn );
        ( "targetType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_lifecycle_hook_target_type v)
            x.target_type );
      ]

  and jmespath_of_deployment_lifecycle_hook_timeout_configuration
      (x : deployment_lifecycle_hook_timeout_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "action",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_deployment_lifecycle_hook_action v)
            x.action );
        ( "timeoutInMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.timeout_in_minutes );
      ]

  and jmespath_of_deployment_lifecycle_hook_action (x : deployment_lifecycle_hook_action) =
    Smaws_Lib.Jmespath.String
      (match x with CONTINUE -> "CONTINUE" | ROLLBACK -> "ROLLBACK" | Unknown_value v -> v)

  and jmespath_of_deployment_lifecycle_hook_stage_list (x : deployment_lifecycle_hook_stage_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_deployment_lifecycle_hook_stage v) x)

  and jmespath_of_deployment_lifecycle_hook_stage (x : deployment_lifecycle_hook_stage) =
    Smaws_Lib.Jmespath.String
      (match x with
      | POST_PRODUCTION_TRAFFIC_SHIFT -> "POST_PRODUCTION_TRAFFIC_SHIFT"
      | PRODUCTION_TRAFFIC_SHIFT -> "PRODUCTION_TRAFFIC_SHIFT"
      | PRE_PRODUCTION_TRAFFIC_SHIFT -> "PRE_PRODUCTION_TRAFFIC_SHIFT"
      | POST_TEST_TRAFFIC_SHIFT -> "POST_TEST_TRAFFIC_SHIFT"
      | TEST_TRAFFIC_SHIFT -> "TEST_TRAFFIC_SHIFT"
      | POST_SCALE_UP -> "POST_SCALE_UP"
      | PRE_SCALE_UP -> "PRE_SCALE_UP"
      | RECONCILE_SERVICE -> "RECONCILE_SERVICE"
      | Unknown_value v -> v)

  and jmespath_of_deployment_lifecycle_hook_target_type (x : deployment_lifecycle_hook_target_type)
      =
    Smaws_Lib.Jmespath.String
      (match x with PAUSE -> "PAUSE" | AWS_LAMBDA -> "AWS_LAMBDA" | Unknown_value v -> v)

  and jmespath_of_deployment_strategy (x : deployment_strategy) =
    Smaws_Lib.Jmespath.String
      (match x with
      | CANARY -> "CANARY"
      | LINEAR -> "LINEAR"
      | BLUE_GREEN -> "BLUE_GREEN"
      | ROLLING -> "ROLLING"
      | Unknown_value v -> v)

  and jmespath_of_deployment_alarms (x : deployment_alarms) =
    Smaws_Lib.Jmespath.Object
      [
        ("enable", Smaws_Lib.Jmespath.Bool x.enable);
        ("rollback", Smaws_Lib.Jmespath.Bool x.rollback);
        ("alarmNames", jmespath_of_string_list x.alarm_names);
      ]

  and jmespath_of_deployment_circuit_breaker (x : deployment_circuit_breaker) =
    Smaws_Lib.Jmespath.Object
      [
        ( "thresholdConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_threshold_configuration v)
            x.threshold_configuration );
        ( "resetOnHealthyTask",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.reset_on_healthy_task );
        ("rollback", Smaws_Lib.Jmespath.Bool x.rollback);
        ("enable", Smaws_Lib.Jmespath.Bool x.enable);
      ]

  and jmespath_of_threshold_configuration (x : threshold_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ("value", Smaws_Lib.Waiter.Convert.of_int x.value);
        ("type", jmespath_of_threshold_type x.type_);
      ]

  and jmespath_of_threshold_type (x : threshold_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UNBOUNDED_PERCENT -> "UNBOUNDED_PERCENT"
      | BOUNDED_PERCENT -> "BOUNDED_PERCENT"
      | COUNT -> "COUNT"
      | Unknown_value v -> v)

  and jmespath_of_describe_tasks_response (x : describe_tasks_response) =
    Smaws_Lib.Jmespath.Object
      [
        ("failures", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_failures v) x.failures);
        ("tasks", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tasks v) x.tasks);
      ]

  and jmespath_of_tasks (x : tasks) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_task v) x)

  and jmespath_of_task (x : task) =
    Smaws_Lib.Jmespath.Object
      [
        ( "fargateEphemeralStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_task_ephemeral_storage v)
            x.fargate_ephemeral_storage );
        ( "ephemeralStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ephemeral_storage v)
            x.ephemeral_storage );
        ( "version",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.version );
        ( "taskDefinitionArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.task_definition_arn );
        ( "taskArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.task_arn );
        ("tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tags v) x.tags);
        ( "stoppingAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.stopping_at );
        ( "stoppedReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.stopped_reason
        );
        ( "stoppedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.stopped_at );
        ( "stopCode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_task_stop_code v) x.stop_code );
        ( "startedBy",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.started_by );
        ( "startedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.started_at );
        ( "pullStoppedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.pull_stopped_at );
        ( "pullStartedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.pull_started_at );
        ( "platformFamily",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.platform_family );
        ( "platformVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.platform_version );
        ( "overrides",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_task_override v) x.overrides );
        ( "memory",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.memory );
        ( "launchType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_launch_type v) x.launch_type );
        ( "lastStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.last_status );
        ( "inferenceAccelerators",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_inference_accelerators v)
            x.inference_accelerators );
        ( "healthStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_health_status v) x.health_status
        );
        ("group", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.group);
        ( "executionStoppedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.execution_stopped_at );
        ( "enableExecuteCommand",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.enable_execute_command );
        ( "desiredStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.desired_status
        );
        ( "createdAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ("cpu", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cpu);
        ( "containers",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_containers v) x.containers );
        ( "containerInstanceArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.container_instance_arn );
        ( "connectivityAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.connectivity_at );
        ( "connectivity",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_connectivity v) x.connectivity );
        ( "clusterArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cluster_arn );
        ( "capacityProviderName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.capacity_provider_name );
        ( "availabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.availability_zone );
        ( "attributes",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_attributes v) x.attributes );
        ( "attachments",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_attachments v) x.attachments );
      ]

  and jmespath_of_task_ephemeral_storage (x : task_ephemeral_storage) =
    Smaws_Lib.Jmespath.Object
      [
        ( "kmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "sizeInGiB",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.size_in_gi_b );
      ]

  and jmespath_of_ephemeral_storage (x : ephemeral_storage) =
    Smaws_Lib.Jmespath.Object [ ("sizeInGiB", Smaws_Lib.Waiter.Convert.of_int x.size_in_gi_b) ]

  and jmespath_of_task_stop_code (x : task_stop_code) =
    Smaws_Lib.Jmespath.String
      (match x with
      | TERMINATION_NOTICE -> "TerminationNotice"
      | SPOT_INTERRUPTION -> "SpotInterruption"
      | SERVICE_SCHEDULER_INITIATED -> "ServiceSchedulerInitiated"
      | USER_INITIATED -> "UserInitiated"
      | ESSENTIAL_CONTAINER_EXITED -> "EssentialContainerExited"
      | TASK_FAILED_TO_START -> "TaskFailedToStart"
      | Unknown_value v -> v)

  and jmespath_of_task_override (x : task_override) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ephemeralStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_ephemeral_storage v)
            x.ephemeral_storage );
        ( "taskRoleArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.task_role_arn
        );
        ( "memory",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.memory );
        ( "executionRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.execution_role_arn );
        ( "inferenceAcceleratorOverrides",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_inference_accelerator_overrides v)
            x.inference_accelerator_overrides );
        ("cpu", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cpu);
        ( "containerOverrides",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_container_overrides v)
            x.container_overrides );
      ]

  and jmespath_of_inference_accelerator_overrides (x : inference_accelerator_overrides) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_inference_accelerator_override v) x)

  and jmespath_of_inference_accelerator_override (x : inference_accelerator_override) =
    Smaws_Lib.Jmespath.Object
      [
        ( "deviceType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.device_type );
        ( "deviceName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.device_name );
      ]

  and jmespath_of_container_overrides (x : container_overrides) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_container_override v) x)

  and jmespath_of_container_override (x : container_override) =
    Smaws_Lib.Jmespath.Object
      [
        ( "resourceRequirements",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_resource_requirements v)
            x.resource_requirements );
        ( "memoryReservation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.memory_reservation );
        ( "memory",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.memory
        );
        ( "cpu",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.cpu );
        ( "environmentFiles",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_environment_files v)
            x.environment_files );
        ( "environment",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_environment_variables v)
            x.environment );
        ( "command",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.command );
        ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
      ]

  and jmespath_of_resource_requirements (x : resource_requirements) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_resource_requirement v) x)

  and jmespath_of_resource_requirement (x : resource_requirement) =
    Smaws_Lib.Jmespath.Object
      [ ("type", jmespath_of_resource_type x.type_); ("value", Smaws_Lib.Jmespath.String x.value) ]

  and jmespath_of_resource_type (x : resource_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | NEURON_DEVICE -> "NeuronDevice"
      | INFERENCE_ACCELERATOR -> "InferenceAccelerator"
      | GPU -> "GPU"
      | Unknown_value v -> v)

  and jmespath_of_inference_accelerators (x : inference_accelerators) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_inference_accelerator v) x)

  and jmespath_of_inference_accelerator (x : inference_accelerator) =
    Smaws_Lib.Jmespath.Object
      [
        ("deviceType", Smaws_Lib.Jmespath.String x.device_type);
        ("deviceName", Smaws_Lib.Jmespath.String x.device_name);
      ]

  and jmespath_of_health_status (x : health_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UNKNOWN -> "UNKNOWN"
      | UNHEALTHY -> "UNHEALTHY"
      | HEALTHY -> "HEALTHY"
      | Unknown_value v -> v)

  and jmespath_of_containers (x : containers) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_container v) x)

  and jmespath_of_container (x : container) =
    Smaws_Lib.Jmespath.Object
      [
        ( "neuronDeviceIds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_neuron_device_ids v)
            x.neuron_device_ids );
        ("gpuIds", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_gpu_ids v) x.gpu_ids);
        ( "memoryReservation",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.memory_reservation );
        ( "memory",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.memory );
        ("cpu", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cpu);
        ( "managedAgents",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_managed_agents v)
            x.managed_agents );
        ( "healthStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_health_status v) x.health_status
        );
        ( "networkInterfaces",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_network_interfaces v)
            x.network_interfaces );
        ( "networkBindings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_network_bindings v)
            x.network_bindings );
        ( "reason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.reason );
        ( "exitCode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.exit_code );
        ( "lastStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.last_status );
        ( "runtimeId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.runtime_id );
        ( "imageDigest",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.image_digest
        );
        ("image", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.image);
        ("name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ( "taskArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.task_arn );
        ( "containerArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.container_arn
        );
      ]

  and jmespath_of_neuron_device_ids (x : neuron_device_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_gpu_ids (x : gpu_ids) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_managed_agents (x : managed_agents) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_managed_agent v) x)

  and jmespath_of_managed_agent (x : managed_agent) =
    Smaws_Lib.Jmespath.Object
      [
        ( "lastStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.last_status );
        ( "reason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.reason );
        ( "name",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_managed_agent_name v) x.name );
        ( "lastStartedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_started_at );
      ]

  and jmespath_of_managed_agent_name (x : managed_agent_name) =
    Smaws_Lib.Jmespath.String
      (match x with ExecuteCommandAgent -> "ExecuteCommandAgent" | Unknown_value v -> v)

  and jmespath_of_network_interfaces (x : network_interfaces) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_network_interface v) x)

  and jmespath_of_network_interface (x : network_interface) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ipv6Address",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.ipv6_address
        );
        ( "privateIpv4Address",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.private_ipv4_address );
        ( "attachmentId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.attachment_id
        );
      ]

  and jmespath_of_network_bindings (x : network_bindings) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_network_binding v) x)

  and jmespath_of_network_binding (x : network_binding) =
    Smaws_Lib.Jmespath.Object
      [
        ( "hostPortRange",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.host_port_range );
        ( "containerPortRange",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.container_port_range );
        ( "protocol",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_transport_protocol v) x.protocol
        );
        ( "hostPort",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.host_port );
        ( "containerPort",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.container_port );
        ( "bindIP",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bind_i_p );
      ]

  and jmespath_of_transport_protocol (x : transport_protocol) =
    Smaws_Lib.Jmespath.String (match x with UDP -> "udp" | TCP -> "tcp" | Unknown_value v -> v)

  and jmespath_of_connectivity (x : connectivity) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DISCONNECTED -> "DISCONNECTED"
      | CONNECTED -> "CONNECTED"
      | Unknown_value v -> v)

  and jmespath_of_attributes (x : attributes) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_attribute v) x)

  and jmespath_of_attribute (x : attribute) =
    Smaws_Lib.Jmespath.Object
      [
        ( "targetId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.target_id );
        ( "targetType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_target_type v) x.target_type );
        ("value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ("name", Smaws_Lib.Jmespath.String x.name);
      ]

  and jmespath_of_target_type (x : target_type) =
    Smaws_Lib.Jmespath.String
      (match x with CONTAINER_INSTANCE -> "container-instance" | Unknown_value v -> v)

  and jmespath_of_attachments (x : attachments) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_attachment v) x)

  and jmespath_of_attachment (x : attachment) =
    Smaws_Lib.Jmespath.Object
      [
        ( "details",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_attachment_details v) x.details
        );
        ( "status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ("type", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.type_);
        ("id", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.id);
      ]

  and jmespath_of_attachment_details (x : attachment_details) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_key_value_pair v) x)

  let daemon_active =
    {
      Smaws_Lib.Waiter.name = "DaemonActive";
      operation = DescribeDaemon.operation;
      to_jmespath = jmespath_of_describe_daemon_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemon.status";
                  expected = "ACTIVE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemon.status";
                  expected = "DELETE_IN_PROGRESS";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_daemon_active context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait daemon_active input

  let daemon_deployment_successful =
    {
      Smaws_Lib.Waiter.name = "DaemonDeploymentSuccessful";
      operation = DescribeDaemonDeployments.operation;
      to_jmespath = jmespath_of_describe_daemon_deployments_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemonDeployments[].status";
                  expected = "SUCCESSFUL";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemonDeployments[].status";
                  expected = "STOPPED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemonDeployments[].status";
                  expected = "ROLLBACK_FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemonDeployments[].status";
                  expected = "ROLLBACK_SUCCESSFUL";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "failures[].reason";
                  expected = "MISSING";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_daemon_deployment_successful context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait daemon_deployment_successful input

  let daemon_deployment_stopped =
    {
      Smaws_Lib.Waiter.name = "DaemonDeploymentStopped";
      operation = DescribeDaemonDeployments.operation;
      to_jmespath = jmespath_of_describe_daemon_deployments_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemonDeployments[].status";
                  expected = "STOPPED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "failures[].reason";
                  expected = "MISSING";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_daemon_deployment_stopped context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait daemon_deployment_stopped input

  let daemon_task_definition_active =
    {
      Smaws_Lib.Waiter.name = "DaemonTaskDefinitionActive";
      operation = DescribeDaemonTaskDefinition.operation;
      to_jmespath = jmespath_of_describe_daemon_task_definition_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemonTaskDefinition.status";
                  expected = "ACTIVE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemonTaskDefinition.status";
                  expected = "DELETE_IN_PROGRESS";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemonTaskDefinition.status";
                  expected = "DELETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_daemon_task_definition_active context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait daemon_task_definition_active input

  let daemon_task_definition_deleted =
    {
      Smaws_Lib.Waiter.name = "DaemonTaskDefinitionDeleted";
      operation = DescribeDaemonTaskDefinition.operation;
      to_jmespath = jmespath_of_describe_daemon_task_definition_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "daemonTaskDefinition.status";
                  expected = "DELETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_daemon_task_definition_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait daemon_task_definition_deleted input

  let services_inactive =
    {
      Smaws_Lib.Waiter.name = "ServicesInactive";
      operation = DescribeServices.operation;
      to_jmespath = jmespath_of_describe_services_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "failures[].reason";
                  expected = "MISSING";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "services[].status";
                  expected = "INACTIVE";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 600.;
    }

  let wait_until_services_inactive context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait services_inactive input

  let services_stable =
    {
      Smaws_Lib.Waiter.name = "ServicesStable";
      operation = DescribeServices.operation;
      to_jmespath = jmespath_of_describe_services_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "failures[].reason";
                  expected = "MISSING";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "services[].status";
                  expected = "DRAINING";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "services[].status";
                  expected = "INACTIVE";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path =
                    "length(services[?!(length(deployments) == `1` && runningCount == \
                     desiredCount)]) == `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 600.;
    }

  let wait_until_services_stable context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait services_stable input

  let tasks_running =
    {
      Smaws_Lib.Waiter.name = "TasksRunning";
      operation = DescribeTasks.operation;
      to_jmespath = jmespath_of_describe_tasks_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "tasks[].lastStatus";
                  expected = "STOPPED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "failures[].reason";
                  expected = "MISSING";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "tasks[].lastStatus";
                  expected = "RUNNING";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
        ];
      min_delay = 6.;
      max_delay = 600.;
    }

  let wait_until_tasks_running context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait tasks_running input

  let tasks_stopped =
    {
      Smaws_Lib.Waiter.name = "TasksStopped";
      operation = DescribeTasks.operation;
      to_jmespath = jmespath_of_describe_tasks_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "tasks[].lastStatus";
                  expected = "STOPPED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
        ];
      min_delay = 6.;
      max_delay = 600.;
    }

  let wait_until_tasks_stopped context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait tasks_stopped input
end
