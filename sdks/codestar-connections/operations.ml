open Types
open Service_metadata

module CreateConnection = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.codestarconnections#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ResourceUnavailableException _ ->
        "com.amazonaws.codestarconnections#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_connection_input) -> [])
      ~input_serializer:(fun (request : create_connection_input) ->
        Json_serializers.create_connection_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.CreateConnection" ~service
      ~output_deserializer:Json_deserializers.create_connection_output_of_yojson ~error_deserializer

  let request context (request : create_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateHost = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.codestarconnections#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_host_input) -> [])
      ~input_serializer:(fun (request : create_host_input) ->
        Json_serializers.create_host_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.CreateHost" ~service
      ~output_deserializer:Json_deserializers.create_host_output_of_yojson ~error_deserializer

  let request context (request : create_host_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_host_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRepositoryLink = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codestarconnections#ConcurrentModificationException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.codestarconnections#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.codestarconnections#ResourceAlreadyExistsException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_repository_link_input) -> [])
      ~input_serializer:(fun (request : create_repository_link_input) ->
        Json_serializers.create_repository_link_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.CreateRepositoryLink" ~service
      ~output_deserializer:Json_deserializers.create_repository_link_output_of_yojson
      ~error_deserializer

  let request context (request : create_repository_link_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_repository_link_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSyncConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codestarconnections#ConcurrentModificationException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.codestarconnections#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.codestarconnections#ResourceAlreadyExistsException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_sync_configuration_input) -> [])
      ~input_serializer:(fun (request : create_sync_configuration_input) ->
        Json_serializers.create_sync_configuration_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.CreateSyncConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_sync_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : create_sync_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_sync_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConnection = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_connection_input) -> [])
      ~input_serializer:(fun (request : delete_connection_input) ->
        Json_serializers.delete_connection_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.DeleteConnection" ~service
      ~output_deserializer:Json_deserializers.delete_connection_output_of_yojson ~error_deserializer

  let request context (request : delete_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteHost = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ResourceUnavailableException _ ->
        "com.amazonaws.codestarconnections#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_host_input) -> [])
      ~input_serializer:(fun (request : delete_host_input) ->
        Json_serializers.delete_host_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.DeleteHost" ~service
      ~output_deserializer:Json_deserializers.delete_host_output_of_yojson ~error_deserializer

  let request context (request : delete_host_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_host_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRepositoryLink = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codestarconnections#ConcurrentModificationException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `SyncConfigurationStillExistsException _ ->
        "com.amazonaws.codestarconnections#SyncConfigurationStillExistsException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | `UnsupportedProviderTypeException _ ->
        "com.amazonaws.codestarconnections#UnsupportedProviderTypeException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "SyncConfigurationStillExistsException" ->
          `SyncConfigurationStillExistsException
            (Json_deserializers.sync_configuration_still_exists_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "UnsupportedProviderTypeException" ->
          `UnsupportedProviderTypeException
            (Json_deserializers.unsupported_provider_type_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_repository_link_input) -> [])
      ~input_serializer:(fun (request : delete_repository_link_input) ->
        Json_serializers.delete_repository_link_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.DeleteRepositoryLink" ~service
      ~output_deserializer:Json_deserializers.delete_repository_link_output_of_yojson
      ~error_deserializer

  let request context (request : delete_repository_link_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_repository_link_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSyncConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codestarconnections#ConcurrentModificationException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.codestarconnections#LimitExceededException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_sync_configuration_input) -> [])
      ~input_serializer:(fun (request : delete_sync_configuration_input) ->
        Json_serializers.delete_sync_configuration_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.DeleteSyncConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_sync_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : delete_sync_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_sync_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetConnection = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ResourceUnavailableException _ ->
        "com.amazonaws.codestarconnections#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_connection_input) -> [])
      ~input_serializer:(fun (request : get_connection_input) ->
        Json_serializers.get_connection_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.GetConnection" ~service
      ~output_deserializer:Json_deserializers.get_connection_output_of_yojson ~error_deserializer

  let request context (request : get_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetHost = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ResourceUnavailableException _ ->
        "com.amazonaws.codestarconnections#ResourceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_host_input) -> [])
      ~input_serializer:(fun (request : get_host_input) ->
        Json_serializers.get_host_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.GetHost" ~service
      ~output_deserializer:Json_deserializers.get_host_output_of_yojson ~error_deserializer

  let request context (request : get_host_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_host_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetRepositoryLink = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codestarconnections#ConcurrentModificationException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_repository_link_input) -> [])
      ~input_serializer:(fun (request : get_repository_link_input) ->
        Json_serializers.get_repository_link_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.GetRepositoryLink" ~service
      ~output_deserializer:Json_deserializers.get_repository_link_output_of_yojson
      ~error_deserializer

  let request context (request : get_repository_link_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_repository_link_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetRepositorySyncStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_repository_sync_status_input) -> [])
      ~input_serializer:(fun (request : get_repository_sync_status_input) ->
        Json_serializers.get_repository_sync_status_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.GetRepositorySyncStatus" ~service
      ~output_deserializer:Json_deserializers.get_repository_sync_status_output_of_yojson
      ~error_deserializer

  let request context (request : get_repository_sync_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_repository_sync_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourceSyncStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_resource_sync_status_input) -> [])
      ~input_serializer:(fun (request : get_resource_sync_status_input) ->
        Json_serializers.get_resource_sync_status_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.GetResourceSyncStatus" ~service
      ~output_deserializer:Json_deserializers.get_resource_sync_status_output_of_yojson
      ~error_deserializer

  let request context (request : get_resource_sync_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_sync_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSyncBlockerSummary = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_sync_blocker_summary_input) -> [])
      ~input_serializer:(fun (request : get_sync_blocker_summary_input) ->
        Json_serializers.get_sync_blocker_summary_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.GetSyncBlockerSummary" ~service
      ~output_deserializer:Json_deserializers.get_sync_blocker_summary_output_of_yojson
      ~error_deserializer

  let request context (request : get_sync_blocker_summary_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_sync_blocker_summary_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSyncConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_sync_configuration_input) -> [])
      ~input_serializer:(fun (request : get_sync_configuration_input) ->
        Json_serializers.get_sync_configuration_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.GetSyncConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_sync_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : get_sync_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_sync_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListConnections = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_connections_input) -> [])
      ~input_serializer:(fun (request : list_connections_input) ->
        Json_serializers.list_connections_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.ListConnections" ~service
      ~output_deserializer:Json_deserializers.list_connections_output_of_yojson ~error_deserializer

  let request context (request : list_connections_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_connections_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_connections_input) (output : list_connections_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_connections_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListHosts = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_hosts_input) -> [])
      ~input_serializer:(fun (request : list_hosts_input) ->
        Json_serializers.list_hosts_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.ListHosts" ~service
      ~output_deserializer:Json_deserializers.list_hosts_output_of_yojson ~error_deserializer

  let request context (request : list_hosts_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_hosts_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_hosts_input) (output : list_hosts_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_hosts_input) = Smaws_Lib.Direct.pages context paginator input
end

module ListRepositoryLinks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codestarconnections#ConcurrentModificationException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_repository_links_input) -> [])
      ~input_serializer:(fun (request : list_repository_links_input) ->
        Json_serializers.list_repository_links_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.ListRepositoryLinks" ~service
      ~output_deserializer:Json_deserializers.list_repository_links_output_of_yojson
      ~error_deserializer

  let request context (request : list_repository_links_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_repository_links_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_repository_links_input) (output : list_repository_links_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_repository_links_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListRepositorySyncDefinitions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_repository_sync_definitions_input) -> [])
      ~input_serializer:(fun (request : list_repository_sync_definitions_input) ->
        Json_serializers.list_repository_sync_definitions_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.ListRepositorySyncDefinitions" ~service
      ~output_deserializer:Json_deserializers.list_repository_sync_definitions_output_of_yojson
      ~error_deserializer

  let request context (request : list_repository_sync_definitions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_repository_sync_definitions_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListSyncConfigurations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_sync_configurations_input) -> [])
      ~input_serializer:(fun (request : list_sync_configurations_input) ->
        Json_serializers.list_sync_configurations_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.ListSyncConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_sync_configurations_output_of_yojson
      ~error_deserializer

  let request context (request : list_sync_configurations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sync_configurations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_sync_configurations_input) (output : list_sync_configurations_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_sync_configurations_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.codestarconnections#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_input) -> [])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_input) -> [])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateHost = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.codestarconnections#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ResourceUnavailableException _ ->
        "com.amazonaws.codestarconnections#ResourceUnavailableException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.codestarconnections#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_host_input) -> [])
      ~input_serializer:(fun (request : update_host_input) ->
        Json_serializers.update_host_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.UpdateHost" ~service
      ~output_deserializer:Json_deserializers.update_host_output_of_yojson ~error_deserializer

  let request context (request : update_host_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_host_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRepositoryLink = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `ConditionalCheckFailedException _ ->
        "com.amazonaws.codestarconnections#ConditionalCheckFailedException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | `UpdateOutOfSyncException _ -> "com.amazonaws.codestarconnections#UpdateOutOfSyncException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConditionalCheckFailedException" ->
          `ConditionalCheckFailedException
            (Json_deserializers.conditional_check_failed_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "UpdateOutOfSyncException" ->
          `UpdateOutOfSyncException
            (Json_deserializers.update_out_of_sync_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_repository_link_input) -> [])
      ~input_serializer:(fun (request : update_repository_link_input) ->
        Json_serializers.update_repository_link_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.UpdateRepositoryLink" ~service
      ~output_deserializer:Json_deserializers.update_repository_link_output_of_yojson
      ~error_deserializer

  let request context (request : update_repository_link_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_repository_link_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSyncBlocker = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `RetryLatestCommitFailedException _ ->
        "com.amazonaws.codestarconnections#RetryLatestCommitFailedException"
    | `SyncBlockerDoesNotExistException _ ->
        "com.amazonaws.codestarconnections#SyncBlockerDoesNotExistException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "RetryLatestCommitFailedException" ->
          `RetryLatestCommitFailedException
            (Json_deserializers.retry_latest_commit_failed_exception_of_yojson tree path)
      | _, "SyncBlockerDoesNotExistException" ->
          `SyncBlockerDoesNotExistException
            (Json_deserializers.sync_blocker_does_not_exist_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_sync_blocker_input) -> [])
      ~input_serializer:(fun (request : update_sync_blocker_input) ->
        Json_serializers.update_sync_blocker_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.UpdateSyncBlocker" ~service
      ~output_deserializer:Json_deserializers.update_sync_blocker_output_of_yojson
      ~error_deserializer

  let request context (request : update_sync_blocker_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_sync_blocker_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSyncConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.codestarconnections#AccessDeniedException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.codestarconnections#ConcurrentModificationException"
    | `InternalServerException _ -> "com.amazonaws.codestarconnections#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.codestarconnections#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.codestarconnections#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.codestarconnections#ThrottlingException"
    | `UpdateOutOfSyncException _ -> "com.amazonaws.codestarconnections#UpdateOutOfSyncException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "UpdateOutOfSyncException" ->
          `UpdateOutOfSyncException
            (Json_deserializers.update_out_of_sync_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_sync_configuration_input) -> [])
      ~input_serializer:(fun (request : update_sync_configuration_input) ->
        Json_serializers.update_sync_configuration_input_to_yojson request)
      ~shape_name:"CodeStar_connections_20191201.UpdateSyncConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_sync_configuration_output_of_yojson
      ~error_deserializer

  let request context (request : update_sync_configuration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_sync_configuration_input) =
    Smaws_Lib.Direct.call context operation request
end
