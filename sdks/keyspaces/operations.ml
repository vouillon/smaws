open Types
open Service_metadata

module CreateKeyspace = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_keyspace_request) -> [])
      ~input_serializer:(fun (request : create_keyspace_request) ->
        Json_serializers.create_keyspace_request_to_yojson request)
      ~shape_name:"KeyspacesService.CreateKeyspace" ~service
      ~output_deserializer:Json_deserializers.create_keyspace_response_of_yojson ~error_deserializer

  let request context (request : create_keyspace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_keyspace_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_table_request) -> [])
      ~input_serializer:(fun (request : create_table_request) ->
        Json_serializers.create_table_request_to_yojson request)
      ~shape_name:"KeyspacesService.CreateTable" ~service
      ~output_deserializer:Json_deserializers.create_table_response_of_yojson ~error_deserializer

  let request context (request : create_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_type_request) -> [])
      ~input_serializer:(fun (request : create_type_request) ->
        Json_serializers.create_type_request_to_yojson request)
      ~shape_name:"KeyspacesService.CreateType" ~service
      ~output_deserializer:Json_deserializers.create_type_response_of_yojson ~error_deserializer

  let request context (request : create_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteKeyspace = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_keyspace_request) -> [])
      ~input_serializer:(fun (request : delete_keyspace_request) ->
        Json_serializers.delete_keyspace_request_to_yojson request)
      ~shape_name:"KeyspacesService.DeleteKeyspace" ~service
      ~output_deserializer:Json_deserializers.delete_keyspace_response_of_yojson ~error_deserializer

  let request context (request : delete_keyspace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_keyspace_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_table_request) -> [])
      ~input_serializer:(fun (request : delete_table_request) ->
        Json_serializers.delete_table_request_to_yojson request)
      ~shape_name:"KeyspacesService.DeleteTable" ~service
      ~output_deserializer:Json_deserializers.delete_table_response_of_yojson ~error_deserializer

  let request context (request : delete_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_type_request) -> [])
      ~input_serializer:(fun (request : delete_type_request) ->
        Json_serializers.delete_type_request_to_yojson request)
      ~shape_name:"KeyspacesService.DeleteType" ~service
      ~output_deserializer:Json_deserializers.delete_type_response_of_yojson ~error_deserializer

  let request context (request : delete_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetKeyspace = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_keyspace_request) -> [])
      ~input_serializer:(fun (request : get_keyspace_request) ->
        Json_serializers.get_keyspace_request_to_yojson request)
      ~shape_name:"KeyspacesService.GetKeyspace" ~service
      ~output_deserializer:Json_deserializers.get_keyspace_response_of_yojson ~error_deserializer

  let request context (request : get_keyspace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_keyspace_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_table_request) -> [])
      ~input_serializer:(fun (request : get_table_request) ->
        Json_serializers.get_table_request_to_yojson request)
      ~shape_name:"KeyspacesService.GetTable" ~service
      ~output_deserializer:Json_deserializers.get_table_response_of_yojson ~error_deserializer

  let request context (request : get_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTableAutoScalingSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_table_auto_scaling_settings_request) -> [])
      ~input_serializer:(fun (request : get_table_auto_scaling_settings_request) ->
        Json_serializers.get_table_auto_scaling_settings_request_to_yojson request)
      ~shape_name:"KeyspacesService.GetTableAutoScalingSettings" ~service
      ~output_deserializer:Json_deserializers.get_table_auto_scaling_settings_response_of_yojson
      ~error_deserializer

  let request context (request : get_table_auto_scaling_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_table_auto_scaling_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_type_request) -> [])
      ~input_serializer:(fun (request : get_type_request) ->
        Json_serializers.get_type_request_to_yojson request)
      ~shape_name:"KeyspacesService.GetType" ~service
      ~output_deserializer:Json_deserializers.get_type_response_of_yojson ~error_deserializer

  let request context (request : get_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListKeyspaces = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_keyspaces_request) -> [])
      ~input_serializer:(fun (request : list_keyspaces_request) ->
        Json_serializers.list_keyspaces_request_to_yojson request)
      ~shape_name:"KeyspacesService.ListKeyspaces" ~service
      ~output_deserializer:Json_deserializers.list_keyspaces_response_of_yojson ~error_deserializer

  let request context (request : list_keyspaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_keyspaces_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_keyspaces_request) (output : list_keyspaces_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_keyspaces_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_keyspaces_response) =
    match Some output.keyspaces with Some items -> items | None -> []
end

module ListTables = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tables_request) -> [])
      ~input_serializer:(fun (request : list_tables_request) ->
        Json_serializers.list_tables_request_to_yojson request)
      ~shape_name:"KeyspacesService.ListTables" ~service
      ~output_deserializer:Json_deserializers.list_tables_response_of_yojson ~error_deserializer

  let request context (request : list_tables_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tables_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tables_request) (output : list_tables_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tables_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tables_response) =
    match output.tables with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"KeyspacesService.ListTagsForResource" ~service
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

module ListTypes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_types_request) -> [])
      ~input_serializer:(fun (request : list_types_request) ->
        Json_serializers.list_types_request_to_yojson request)
      ~shape_name:"KeyspacesService.ListTypes" ~service
      ~output_deserializer:Json_deserializers.list_types_response_of_yojson ~error_deserializer

  let request context (request : list_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_types_request) (output : list_types_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_types_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_types_response) =
    match Some output.types with Some items -> items | None -> []
end

module RestoreTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : restore_table_request) -> [])
      ~input_serializer:(fun (request : restore_table_request) ->
        Json_serializers.restore_table_request_to_yojson request)
      ~shape_name:"KeyspacesService.RestoreTable" ~service
      ~output_deserializer:Json_deserializers.restore_table_response_of_yojson ~error_deserializer

  let request context (request : restore_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"KeyspacesService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"KeyspacesService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateKeyspace = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_keyspace_request) -> [])
      ~input_serializer:(fun (request : update_keyspace_request) ->
        Json_serializers.update_keyspace_request_to_yojson request)
      ~shape_name:"KeyspacesService.UpdateKeyspace" ~service
      ~output_deserializer:Json_deserializers.update_keyspace_response_of_yojson ~error_deserializer

  let request context (request : update_keyspace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_keyspace_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.keyspaces#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.keyspaces#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.keyspaces#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.keyspaces#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.keyspaces#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.keyspaces#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_table_request) -> [])
      ~input_serializer:(fun (request : update_table_request) ->
        Json_serializers.update_table_request_to_yojson request)
      ~shape_name:"KeyspacesService.UpdateTable" ~service
      ~output_deserializer:Json_deserializers.update_table_response_of_yojson ~error_deserializer

  let request context (request : update_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_table_request) =
    Smaws_Lib.Direct.call context operation request
end
