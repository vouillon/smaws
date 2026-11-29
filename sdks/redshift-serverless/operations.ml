open Types
open Service_metadata

module ConvertRecoveryPointToSnapshot = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.redshiftserverless#ServiceQuotaExceededException"
    | `TooManyTagsException _ -> "com.amazonaws.redshiftserverless#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : convert_recovery_point_to_snapshot_request) -> [])
         ~input_serializer:(fun (request : convert_recovery_point_to_snapshot_request) ->
           Json_serializers.convert_recovery_point_to_snapshot_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ConvertRecoveryPointToSnapshot" ~service
         ~output_deserializer:
           Json_deserializers.convert_recovery_point_to_snapshot_response_of_yojson
         ~error_deserializer)

  let request context (request : convert_recovery_point_to_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : convert_recovery_point_to_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEndpointAccess = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.redshiftserverless#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_endpoint_access_request) -> [])
         ~input_serializer:(fun (request : create_endpoint_access_request) ->
           Json_serializers.create_endpoint_access_request_to_yojson request)
         ~shape_name:"RedshiftServerless.CreateEndpointAccess" ~service
         ~output_deserializer:Json_deserializers.create_endpoint_access_response_of_yojson
         ~error_deserializer)

  let request context (request : create_endpoint_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_endpoint_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNamespace = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `TooManyTagsException _ -> "com.amazonaws.redshiftserverless#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_namespace_request) -> [])
         ~input_serializer:(fun (request : create_namespace_request) ->
           Json_serializers.create_namespace_request_to_yojson request)
         ~shape_name:"RedshiftServerless.CreateNamespace" ~service
         ~output_deserializer:Json_deserializers.create_namespace_response_of_yojson
         ~error_deserializer)

  let request context (request : create_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReservation = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.redshiftserverless#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `TooManyTagsException _ -> "com.amazonaws.redshiftserverless#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_reservation_request) -> [])
         ~input_serializer:(fun (request : create_reservation_request) ->
           Json_serializers.create_reservation_request_to_yojson request)
         ~shape_name:"RedshiftServerless.CreateReservation" ~service
         ~output_deserializer:Json_deserializers.create_reservation_response_of_yojson
         ~error_deserializer)

  let request context (request : create_reservation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_reservation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateScheduledAction = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_scheduled_action_request) -> [])
         ~input_serializer:(fun (request : create_scheduled_action_request) ->
           Json_serializers.create_scheduled_action_request_to_yojson request)
         ~shape_name:"RedshiftServerless.CreateScheduledAction" ~service
         ~output_deserializer:Json_deserializers.create_scheduled_action_response_of_yojson
         ~error_deserializer)

  let request context (request : create_scheduled_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_scheduled_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSnapshot = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.redshiftserverless#ServiceQuotaExceededException"
    | `TooManyTagsException _ -> "com.amazonaws.redshiftserverless#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_snapshot_request) -> [])
         ~input_serializer:(fun (request : create_snapshot_request) ->
           Json_serializers.create_snapshot_request_to_yojson request)
         ~shape_name:"RedshiftServerless.CreateSnapshot" ~service
         ~output_deserializer:Json_deserializers.create_snapshot_response_of_yojson
         ~error_deserializer)

  let request context (request : create_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSnapshotCopyConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.redshiftserverless#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_snapshot_copy_configuration_request) -> [])
         ~input_serializer:(fun (request : create_snapshot_copy_configuration_request) ->
           Json_serializers.create_snapshot_copy_configuration_request_to_yojson request)
         ~shape_name:"RedshiftServerless.CreateSnapshotCopyConfiguration" ~service
         ~output_deserializer:
           Json_deserializers.create_snapshot_copy_configuration_response_of_yojson
         ~error_deserializer)

  let request context (request : create_snapshot_copy_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_snapshot_copy_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUsageLimit = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.redshiftserverless#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_usage_limit_request) -> [])
         ~input_serializer:(fun (request : create_usage_limit_request) ->
           Json_serializers.create_usage_limit_request_to_yojson request)
         ~shape_name:"RedshiftServerless.CreateUsageLimit" ~service
         ~output_deserializer:Json_deserializers.create_usage_limit_response_of_yojson
         ~error_deserializer)

  let request context (request : create_usage_limit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_usage_limit_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkgroup = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InsufficientCapacityException _ ->
        "com.amazonaws.redshiftserverless#InsufficientCapacityException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `Ipv6CidrBlockNotFoundException _ ->
        "com.amazonaws.redshiftserverless#Ipv6CidrBlockNotFoundException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.redshiftserverless#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InsufficientCapacityException" ->
          `InsufficientCapacityException
            (Json_deserializers.insufficient_capacity_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "Ipv6CidrBlockNotFoundException" ->
          `Ipv6CidrBlockNotFoundException
            (Json_deserializers.ipv6_cidr_block_not_found_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InsufficientCapacityException", false); ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_workgroup_request) -> [])
         ~input_serializer:(fun (request : create_workgroup_request) ->
           Json_serializers.create_workgroup_request_to_yojson request)
         ~shape_name:"RedshiftServerless.CreateWorkgroup" ~service
         ~output_deserializer:Json_deserializers.create_workgroup_response_of_yojson
         ~error_deserializer)

  let request context (request : create_workgroup_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workgroup_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEndpointAccess = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_endpoint_access_request) -> [])
         ~input_serializer:(fun (request : delete_endpoint_access_request) ->
           Json_serializers.delete_endpoint_access_request_to_yojson request)
         ~shape_name:"RedshiftServerless.DeleteEndpointAccess" ~service
         ~output_deserializer:Json_deserializers.delete_endpoint_access_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_endpoint_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_endpoint_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNamespace = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_namespace_request) -> [])
         ~input_serializer:(fun (request : delete_namespace_request) ->
           Json_serializers.delete_namespace_request_to_yojson request)
         ~shape_name:"RedshiftServerless.DeleteNamespace" ~service
         ~output_deserializer:Json_deserializers.delete_namespace_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteScheduledAction = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_scheduled_action_request) -> [])
         ~input_serializer:(fun (request : delete_scheduled_action_request) ->
           Json_serializers.delete_scheduled_action_request_to_yojson request)
         ~shape_name:"RedshiftServerless.DeleteScheduledAction" ~service
         ~output_deserializer:Json_deserializers.delete_scheduled_action_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_scheduled_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_scheduled_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSnapshot = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_snapshot_request) -> [])
         ~input_serializer:(fun (request : delete_snapshot_request) ->
           Json_serializers.delete_snapshot_request_to_yojson request)
         ~shape_name:"RedshiftServerless.DeleteSnapshot" ~service
         ~output_deserializer:Json_deserializers.delete_snapshot_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSnapshotCopyConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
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
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_snapshot_copy_configuration_request) -> [])
         ~input_serializer:(fun (request : delete_snapshot_copy_configuration_request) ->
           Json_serializers.delete_snapshot_copy_configuration_request_to_yojson request)
         ~shape_name:"RedshiftServerless.DeleteSnapshotCopyConfiguration" ~service
         ~output_deserializer:
           Json_deserializers.delete_snapshot_copy_configuration_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_snapshot_copy_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_snapshot_copy_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUsageLimit = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_usage_limit_request) -> [])
         ~input_serializer:(fun (request : delete_usage_limit_request) ->
           Json_serializers.delete_usage_limit_request_to_yojson request)
         ~shape_name:"RedshiftServerless.DeleteUsageLimit" ~service
         ~output_deserializer:Json_deserializers.delete_usage_limit_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_usage_limit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_usage_limit_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkgroup = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_workgroup_request) -> [])
         ~input_serializer:(fun (request : delete_workgroup_request) ->
           Json_serializers.delete_workgroup_request_to_yojson request)
         ~shape_name:"RedshiftServerless.DeleteWorkgroup" ~service
         ~output_deserializer:Json_deserializers.delete_workgroup_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_workgroup_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_workgroup_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEndpointAccess = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_endpoint_access_request) -> [])
         ~input_serializer:(fun (request : get_endpoint_access_request) ->
           Json_serializers.get_endpoint_access_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetEndpointAccess" ~service
         ~output_deserializer:Json_deserializers.get_endpoint_access_response_of_yojson
         ~error_deserializer)

  let request context (request : get_endpoint_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_endpoint_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetNamespace = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_namespace_request) -> [])
         ~input_serializer:(fun (request : get_namespace_request) ->
           Json_serializers.get_namespace_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetNamespace" ~service
         ~output_deserializer:Json_deserializers.get_namespace_response_of_yojson
         ~error_deserializer)

  let request context (request : get_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRecoveryPoint = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_recovery_point_request) -> [])
         ~input_serializer:(fun (request : get_recovery_point_request) ->
           Json_serializers.get_recovery_point_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetRecoveryPoint" ~service
         ~output_deserializer:Json_deserializers.get_recovery_point_response_of_yojson
         ~error_deserializer)

  let request context (request : get_recovery_point_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_recovery_point_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetReservation = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_reservation_request) -> [])
         ~input_serializer:(fun (request : get_reservation_request) ->
           Json_serializers.get_reservation_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetReservation" ~service
         ~output_deserializer:Json_deserializers.get_reservation_response_of_yojson
         ~error_deserializer)

  let request context (request : get_reservation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_reservation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetReservationOffering = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_reservation_offering_request) -> [])
         ~input_serializer:(fun (request : get_reservation_offering_request) ->
           Json_serializers.get_reservation_offering_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetReservationOffering" ~service
         ~output_deserializer:Json_deserializers.get_reservation_offering_response_of_yojson
         ~error_deserializer)

  let request context (request : get_reservation_offering_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_reservation_offering_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetScheduledAction = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_scheduled_action_request) -> [])
         ~input_serializer:(fun (request : get_scheduled_action_request) ->
           Json_serializers.get_scheduled_action_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetScheduledAction" ~service
         ~output_deserializer:Json_deserializers.get_scheduled_action_response_of_yojson
         ~error_deserializer)

  let request context (request : get_scheduled_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_scheduled_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSnapshot = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_snapshot_request) -> [])
         ~input_serializer:(fun (request : get_snapshot_request) ->
           Json_serializers.get_snapshot_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetSnapshot" ~service
         ~output_deserializer:Json_deserializers.get_snapshot_response_of_yojson ~error_deserializer)

  let request context (request : get_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTableRestoreStatus = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_table_restore_status_request) -> [])
      ~input_serializer:(fun (request : get_table_restore_status_request) ->
        Json_serializers.get_table_restore_status_request_to_yojson request)
      ~shape_name:"RedshiftServerless.GetTableRestoreStatus" ~service
      ~output_deserializer:Json_deserializers.get_table_restore_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_table_restore_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_table_restore_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUsageLimit = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_usage_limit_request) -> [])
         ~input_serializer:(fun (request : get_usage_limit_request) ->
           Json_serializers.get_usage_limit_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetUsageLimit" ~service
         ~output_deserializer:Json_deserializers.get_usage_limit_response_of_yojson
         ~error_deserializer)

  let request context (request : get_usage_limit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_usage_limit_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetWorkgroup = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_workgroup_request) -> [])
         ~input_serializer:(fun (request : get_workgroup_request) ->
           Json_serializers.get_workgroup_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetWorkgroup" ~service
         ~output_deserializer:Json_deserializers.get_workgroup_response_of_yojson
         ~error_deserializer)

  let request context (request : get_workgroup_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_workgroup_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEndpointAccess = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_endpoint_access_request) -> [])
         ~input_serializer:(fun (request : list_endpoint_access_request) ->
           Json_serializers.list_endpoint_access_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListEndpointAccess" ~service
         ~output_deserializer:Json_deserializers.list_endpoint_access_response_of_yojson
         ~error_deserializer)

  let request context (request : list_endpoint_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_endpoint_access_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_endpoint_access_request) (output : list_endpoint_access_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_endpoint_access_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_endpoint_access_response) =
    match Some output.endpoints with Some items -> items | None -> []
end

module ListManagedWorkgroups = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_managed_workgroups_request) -> [])
         ~input_serializer:(fun (request : list_managed_workgroups_request) ->
           Json_serializers.list_managed_workgroups_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListManagedWorkgroups" ~service
         ~output_deserializer:Json_deserializers.list_managed_workgroups_response_of_yojson
         ~error_deserializer)

  let request context (request : list_managed_workgroups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_managed_workgroups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_managed_workgroups_request)
          (output : list_managed_workgroups_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_managed_workgroups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_managed_workgroups_response) =
    match output.managed_workgroups with Some items -> items | None -> []
end

module ListNamespaces = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_namespaces_request) -> [])
         ~input_serializer:(fun (request : list_namespaces_request) ->
           Json_serializers.list_namespaces_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListNamespaces" ~service
         ~output_deserializer:Json_deserializers.list_namespaces_response_of_yojson
         ~error_deserializer)

  let request context (request : list_namespaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_namespaces_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_namespaces_request) (output : list_namespaces_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_namespaces_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_namespaces_response) =
    match Some output.namespaces with Some items -> items | None -> []
end

module ListRecoveryPoints = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_recovery_points_request) -> [])
         ~input_serializer:(fun (request : list_recovery_points_request) ->
           Json_serializers.list_recovery_points_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListRecoveryPoints" ~service
         ~output_deserializer:Json_deserializers.list_recovery_points_response_of_yojson
         ~error_deserializer)

  let request context (request : list_recovery_points_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_recovery_points_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_recovery_points_request) (output : list_recovery_points_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_recovery_points_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_recovery_points_response) =
    match output.recovery_points with Some items -> items | None -> []
end

module ListReservationOfferings = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_reservation_offerings_request) -> [])
         ~input_serializer:(fun (request : list_reservation_offerings_request) ->
           Json_serializers.list_reservation_offerings_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListReservationOfferings" ~service
         ~output_deserializer:Json_deserializers.list_reservation_offerings_response_of_yojson
         ~error_deserializer)

  let request context (request : list_reservation_offerings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_reservation_offerings_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_reservation_offerings_request)
          (output : list_reservation_offerings_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_reservation_offerings_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_reservation_offerings_response) =
    match Some output.reservation_offerings_list with Some items -> items | None -> []
end

module ListReservations = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_reservations_request) -> [])
         ~input_serializer:(fun (request : list_reservations_request) ->
           Json_serializers.list_reservations_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListReservations" ~service
         ~output_deserializer:Json_deserializers.list_reservations_response_of_yojson
         ~error_deserializer)

  let request context (request : list_reservations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_reservations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_reservations_request) (output : list_reservations_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_reservations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_reservations_response) =
    match Some output.reservations_list with Some items -> items | None -> []
end

module ListScheduledActions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `InvalidPaginationException _ -> "com.amazonaws.redshiftserverless#InvalidPaginationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidPaginationException" ->
          `InvalidPaginationException
            (Json_deserializers.invalid_pagination_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_scheduled_actions_request) -> [])
         ~input_serializer:(fun (request : list_scheduled_actions_request) ->
           Json_serializers.list_scheduled_actions_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListScheduledActions" ~service
         ~output_deserializer:Json_deserializers.list_scheduled_actions_response_of_yojson
         ~error_deserializer)

  let request context (request : list_scheduled_actions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_scheduled_actions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_scheduled_actions_request) (output : list_scheduled_actions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_scheduled_actions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_scheduled_actions_response) =
    match output.scheduled_actions with Some items -> items | None -> []
end

module ListSnapshotCopyConfigurations = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `InvalidPaginationException _ -> "com.amazonaws.redshiftserverless#InvalidPaginationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidPaginationException" ->
          `InvalidPaginationException
            (Json_deserializers.invalid_pagination_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_snapshot_copy_configurations_request) -> [])
         ~input_serializer:(fun (request : list_snapshot_copy_configurations_request) ->
           Json_serializers.list_snapshot_copy_configurations_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListSnapshotCopyConfigurations" ~service
         ~output_deserializer:
           Json_deserializers.list_snapshot_copy_configurations_response_of_yojson
         ~error_deserializer)

  let request context (request : list_snapshot_copy_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_snapshot_copy_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_snapshot_copy_configurations_request)
          (output : list_snapshot_copy_configurations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_snapshot_copy_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_snapshot_copy_configurations_response) =
    match Some output.snapshot_copy_configurations with Some items -> items | None -> []
end

module ListSnapshots = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_snapshots_request) -> [])
         ~input_serializer:(fun (request : list_snapshots_request) ->
           Json_serializers.list_snapshots_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListSnapshots" ~service
         ~output_deserializer:Json_deserializers.list_snapshots_response_of_yojson
         ~error_deserializer)

  let request context (request : list_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_snapshots_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_snapshots_request) (output : list_snapshots_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_snapshots_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_snapshots_response) =
    match output.snapshots with Some items -> items | None -> []
end

module ListTableRestoreStatus = struct
  let error_to_string = function
    | `InvalidPaginationException _ -> "com.amazonaws.redshiftserverless#InvalidPaginationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidPaginationException" ->
          `InvalidPaginationException
            (Json_deserializers.invalid_pagination_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_table_restore_status_request) -> [])
      ~input_serializer:(fun (request : list_table_restore_status_request) ->
        Json_serializers.list_table_restore_status_request_to_yojson request)
      ~shape_name:"RedshiftServerless.ListTableRestoreStatus" ~service
      ~output_deserializer:Json_deserializers.list_table_restore_status_response_of_yojson
      ~error_deserializer

  let request context (request : list_table_restore_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_table_restore_status_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_table_restore_status_request)
          (output : list_table_restore_status_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_table_restore_status_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_table_restore_status_response) =
    match output.table_restore_statuses with Some items -> items | None -> []
end

module ListUsageLimits = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `InvalidPaginationException _ -> "com.amazonaws.redshiftserverless#InvalidPaginationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidPaginationException" ->
          `InvalidPaginationException
            (Json_deserializers.invalid_pagination_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_usage_limits_request) -> [])
         ~input_serializer:(fun (request : list_usage_limits_request) ->
           Json_serializers.list_usage_limits_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListUsageLimits" ~service
         ~output_deserializer:Json_deserializers.list_usage_limits_response_of_yojson
         ~error_deserializer)

  let request context (request : list_usage_limits_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_usage_limits_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_usage_limits_request) (output : list_usage_limits_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_usage_limits_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_usage_limits_response) =
    match output.usage_limits with Some items -> items | None -> []
end

module ListWorkgroups = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_workgroups_request) -> [])
         ~input_serializer:(fun (request : list_workgroups_request) ->
           Json_serializers.list_workgroups_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListWorkgroups" ~service
         ~output_deserializer:Json_deserializers.list_workgroups_response_of_yojson
         ~error_deserializer)

  let request context (request : list_workgroups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workgroups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workgroups_request) (output : list_workgroups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_workgroups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_workgroups_response) =
    match Some output.workgroups with Some items -> items | None -> []
end

module CreateCustomDomainAssociation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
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
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_custom_domain_association_request) -> [])
         ~input_serializer:(fun (request : create_custom_domain_association_request) ->
           Json_serializers.create_custom_domain_association_request_to_yojson request)
         ~shape_name:"RedshiftServerless.CreateCustomDomainAssociation" ~service
         ~output_deserializer:Json_deserializers.create_custom_domain_association_response_of_yojson
         ~error_deserializer)

  let request context (request : create_custom_domain_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_custom_domain_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCustomDomainAssociation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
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
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_custom_domain_association_request) -> [])
         ~input_serializer:(fun (request : delete_custom_domain_association_request) ->
           Json_serializers.delete_custom_domain_association_request_to_yojson request)
         ~shape_name:"RedshiftServerless.DeleteCustomDomainAssociation" ~service
         ~output_deserializer:Json_deserializers.delete_custom_domain_association_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_custom_domain_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_custom_domain_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_resource_policy_request) -> [])
         ~input_serializer:(fun (request : delete_resource_policy_request) ->
           Json_serializers.delete_resource_policy_request_to_yojson request)
         ~shape_name:"RedshiftServerless.DeleteResourcePolicy" ~service
         ~output_deserializer:Json_deserializers.delete_resource_policy_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCredentials = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_credentials_request) -> [])
         ~input_serializer:(fun (request : get_credentials_request) ->
           Json_serializers.get_credentials_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetCredentials" ~service
         ~output_deserializer:Json_deserializers.get_credentials_response_of_yojson
         ~error_deserializer)

  let request context (request : get_credentials_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_credentials_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCustomDomainAssociation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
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
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_custom_domain_association_request) -> [])
         ~input_serializer:(fun (request : get_custom_domain_association_request) ->
           Json_serializers.get_custom_domain_association_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetCustomDomainAssociation" ~service
         ~output_deserializer:Json_deserializers.get_custom_domain_association_response_of_yojson
         ~error_deserializer)

  let request context (request : get_custom_domain_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_custom_domain_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIdentityCenterAuthToken = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `DryRunException _ -> "com.amazonaws.redshiftserverless#DryRunException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DryRunException" ->
          `DryRunException (Json_deserializers.dry_run_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_identity_center_auth_token_request) -> [])
         ~input_serializer:(fun (request : get_identity_center_auth_token_request) ->
           Json_serializers.get_identity_center_auth_token_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetIdentityCenterAuthToken" ~service
         ~output_deserializer:Json_deserializers.get_identity_center_auth_token_response_of_yojson
         ~error_deserializer)

  let request context (request : get_identity_center_auth_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_identity_center_auth_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcePolicy = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_resource_policy_request) -> [])
         ~input_serializer:(fun (request : get_resource_policy_request) ->
           Json_serializers.get_resource_policy_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetResourcePolicy" ~service
         ~output_deserializer:Json_deserializers.get_resource_policy_response_of_yojson
         ~error_deserializer)

  let request context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTrack = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `DryRunException _ -> "com.amazonaws.redshiftserverless#DryRunException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DryRunException" ->
          `DryRunException (Json_deserializers.dry_run_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_track_request) -> [])
         ~input_serializer:(fun (request : get_track_request) ->
           Json_serializers.get_track_request_to_yojson request)
         ~shape_name:"RedshiftServerless.GetTrack" ~service
         ~output_deserializer:Json_deserializers.get_track_response_of_yojson ~error_deserializer)

  let request context (request : get_track_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_track_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCustomDomainAssociations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `InvalidPaginationException _ -> "com.amazonaws.redshiftserverless#InvalidPaginationException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidPaginationException" ->
          `InvalidPaginationException
            (Json_deserializers.invalid_pagination_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_custom_domain_associations_request) -> [])
         ~input_serializer:(fun (request : list_custom_domain_associations_request) ->
           Json_serializers.list_custom_domain_associations_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListCustomDomainAssociations" ~service
         ~output_deserializer:Json_deserializers.list_custom_domain_associations_response_of_yojson
         ~error_deserializer)

  let request context (request : list_custom_domain_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_custom_domain_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_custom_domain_associations_request)
          (output : list_custom_domain_associations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_custom_domain_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_custom_domain_associations_response) =
    match output.associations with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
         ~input_serializer:(fun (request : list_tags_for_resource_request) ->
           Json_serializers.list_tags_for_resource_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListTagsForResource" ~service
         ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
         ~error_deserializer)

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTracks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `InvalidPaginationException _ -> "com.amazonaws.redshiftserverless#InvalidPaginationException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidPaginationException" ->
          `InvalidPaginationException
            (Json_deserializers.invalid_pagination_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_tracks_request) -> [])
         ~input_serializer:(fun (request : list_tracks_request) ->
           Json_serializers.list_tracks_request_to_yojson request)
         ~shape_name:"RedshiftServerless.ListTracks" ~service
         ~output_deserializer:Json_deserializers.list_tracks_response_of_yojson ~error_deserializer)

  let request context (request : list_tracks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tracks_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tracks_request) (output : list_tracks_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tracks_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tracks_response) =
    match output.tracks with Some items -> items | None -> []
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.redshiftserverless#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : put_resource_policy_request) -> [])
         ~input_serializer:(fun (request : put_resource_policy_request) ->
           Json_serializers.put_resource_policy_request_to_yojson request)
         ~shape_name:"RedshiftServerless.PutResourcePolicy" ~service
         ~output_deserializer:Json_deserializers.put_resource_policy_response_of_yojson
         ~error_deserializer)

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreFromRecoveryPoint = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : restore_from_recovery_point_request) -> [])
         ~input_serializer:(fun (request : restore_from_recovery_point_request) ->
           Json_serializers.restore_from_recovery_point_request_to_yojson request)
         ~shape_name:"RedshiftServerless.RestoreFromRecoveryPoint" ~service
         ~output_deserializer:Json_deserializers.restore_from_recovery_point_response_of_yojson
         ~error_deserializer)

  let request context (request : restore_from_recovery_point_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_from_recovery_point_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreFromSnapshot = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.redshiftserverless#ServiceQuotaExceededException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : restore_from_snapshot_request) -> [])
         ~input_serializer:(fun (request : restore_from_snapshot_request) ->
           Json_serializers.restore_from_snapshot_request_to_yojson request)
         ~shape_name:"RedshiftServerless.RestoreFromSnapshot" ~service
         ~output_deserializer:Json_deserializers.restore_from_snapshot_response_of_yojson
         ~error_deserializer)

  let request context (request : restore_from_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_from_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreTableFromRecoveryPoint = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : restore_table_from_recovery_point_request) -> [])
         ~input_serializer:(fun (request : restore_table_from_recovery_point_request) ->
           Json_serializers.restore_table_from_recovery_point_request_to_yojson request)
         ~shape_name:"RedshiftServerless.RestoreTableFromRecoveryPoint" ~service
         ~output_deserializer:
           Json_deserializers.restore_table_from_recovery_point_response_of_yojson
         ~error_deserializer)

  let request context (request : restore_table_from_recovery_point_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_table_from_recovery_point_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreTableFromSnapshot = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : restore_table_from_snapshot_request) -> [])
         ~input_serializer:(fun (request : restore_table_from_snapshot_request) ->
           Json_serializers.restore_table_from_snapshot_request_to_yojson request)
         ~shape_name:"RedshiftServerless.RestoreTableFromSnapshot" ~service
         ~output_deserializer:Json_deserializers.restore_table_from_snapshot_response_of_yojson
         ~error_deserializer)

  let request context (request : restore_table_from_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_table_from_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `TooManyTagsException _ -> "com.amazonaws.redshiftserverless#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : tag_resource_request) -> [])
         ~input_serializer:(fun (request : tag_resource_request) ->
           Json_serializers.tag_resource_request_to_yojson request)
         ~shape_name:"RedshiftServerless.TagResource" ~service
         ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer)

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : untag_resource_request) -> [])
         ~input_serializer:(fun (request : untag_resource_request) ->
           Json_serializers.untag_resource_request_to_yojson request)
         ~shape_name:"RedshiftServerless.UntagResource" ~service
         ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson
         ~error_deserializer)

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCustomDomainAssociation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.redshiftserverless#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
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
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_custom_domain_association_request) -> [])
         ~input_serializer:(fun (request : update_custom_domain_association_request) ->
           Json_serializers.update_custom_domain_association_request_to_yojson request)
         ~shape_name:"RedshiftServerless.UpdateCustomDomainAssociation" ~service
         ~output_deserializer:Json_deserializers.update_custom_domain_association_response_of_yojson
         ~error_deserializer)

  let request context (request : update_custom_domain_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_custom_domain_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEndpointAccess = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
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
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_endpoint_access_request) -> [])
         ~input_serializer:(fun (request : update_endpoint_access_request) ->
           Json_serializers.update_endpoint_access_request_to_yojson request)
         ~shape_name:"RedshiftServerless.UpdateEndpointAccess" ~service
         ~output_deserializer:Json_deserializers.update_endpoint_access_response_of_yojson
         ~error_deserializer)

  let request context (request : update_endpoint_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_endpoint_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLakehouseConfiguration = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `DryRunException _ -> "com.amazonaws.redshiftserverless#DryRunException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DryRunException" ->
          `DryRunException (Json_deserializers.dry_run_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_lakehouse_configuration_request) -> [])
         ~input_serializer:(fun (request : update_lakehouse_configuration_request) ->
           Json_serializers.update_lakehouse_configuration_request_to_yojson request)
         ~shape_name:"RedshiftServerless.UpdateLakehouseConfiguration" ~service
         ~output_deserializer:Json_deserializers.update_lakehouse_configuration_response_of_yojson
         ~error_deserializer)

  let request context (request : update_lakehouse_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_lakehouse_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNamespace = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_namespace_request) -> [])
         ~input_serializer:(fun (request : update_namespace_request) ->
           Json_serializers.update_namespace_request_to_yojson request)
         ~shape_name:"RedshiftServerless.UpdateNamespace" ~service
         ~output_deserializer:Json_deserializers.update_namespace_response_of_yojson
         ~error_deserializer)

  let request context (request : update_namespace_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_namespace_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateScheduledAction = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_scheduled_action_request) -> [])
         ~input_serializer:(fun (request : update_scheduled_action_request) ->
           Json_serializers.update_scheduled_action_request_to_yojson request)
         ~shape_name:"RedshiftServerless.UpdateScheduledAction" ~service
         ~output_deserializer:Json_deserializers.update_scheduled_action_response_of_yojson
         ~error_deserializer)

  let request context (request : update_scheduled_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_scheduled_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSnapshot = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_snapshot_request) -> [])
         ~input_serializer:(fun (request : update_snapshot_request) ->
           Json_serializers.update_snapshot_request_to_yojson request)
         ~shape_name:"RedshiftServerless.UpdateSnapshot" ~service
         ~output_deserializer:Json_deserializers.update_snapshot_response_of_yojson
         ~error_deserializer)

  let request context (request : update_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSnapshotCopyConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.redshiftserverless#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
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
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_snapshot_copy_configuration_request) -> [])
         ~input_serializer:(fun (request : update_snapshot_copy_configuration_request) ->
           Json_serializers.update_snapshot_copy_configuration_request_to_yojson request)
         ~shape_name:"RedshiftServerless.UpdateSnapshotCopyConfiguration" ~service
         ~output_deserializer:
           Json_deserializers.update_snapshot_copy_configuration_response_of_yojson
         ~error_deserializer)

  let request context (request : update_snapshot_copy_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_snapshot_copy_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUsageLimit = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_usage_limit_request) -> [])
         ~input_serializer:(fun (request : update_usage_limit_request) ->
           Json_serializers.update_usage_limit_request_to_yojson request)
         ~shape_name:"RedshiftServerless.UpdateUsageLimit" ~service
         ~output_deserializer:Json_deserializers.update_usage_limit_response_of_yojson
         ~error_deserializer)

  let request context (request : update_usage_limit_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_usage_limit_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWorkgroup = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.redshiftserverless#ConflictException"
    | `InsufficientCapacityException _ ->
        "com.amazonaws.redshiftserverless#InsufficientCapacityException"
    | `InternalServerException _ -> "com.amazonaws.redshiftserverless#InternalServerException"
    | `Ipv6CidrBlockNotFoundException _ ->
        "com.amazonaws.redshiftserverless#Ipv6CidrBlockNotFoundException"
    | `ResourceNotFoundException _ -> "com.amazonaws.redshiftserverless#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.redshiftserverless#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InsufficientCapacityException" ->
          `InsufficientCapacityException
            (Json_deserializers.insufficient_capacity_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "Ipv6CidrBlockNotFoundException" ->
          `Ipv6CidrBlockNotFoundException
            (Json_deserializers.ipv6_cidr_block_not_found_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InsufficientCapacityException", false); ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_workgroup_request) -> [])
         ~input_serializer:(fun (request : update_workgroup_request) ->
           Json_serializers.update_workgroup_request_to_yojson request)
         ~shape_name:"RedshiftServerless.UpdateWorkgroup" ~service
         ~output_deserializer:Json_deserializers.update_workgroup_response_of_yojson
         ~error_deserializer)

  let request context (request : update_workgroup_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_workgroup_request) =
    Smaws_Lib.Direct.call context operation request
end
