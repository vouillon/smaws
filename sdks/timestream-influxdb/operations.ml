open Types
open Service_metadata

module CreateDbCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreaminfluxdb#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreaminfluxdb#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : create_db_cluster_input) -> [])
         ~input_serializer:(fun (request : create_db_cluster_input) ->
           Json_serializers.create_db_cluster_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.CreateDbCluster" ~service
         ~output_deserializer:Json_deserializers.create_db_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : create_db_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDbInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreaminfluxdb#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreaminfluxdb#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : create_db_instance_input) -> [])
         ~input_serializer:(fun (request : create_db_instance_input) ->
           Json_serializers.create_db_instance_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.CreateDbInstance" ~service
         ~output_deserializer:Json_deserializers.create_db_instance_output_of_yojson
         ~error_deserializer)

  let request context (request : create_db_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDbParameterGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreaminfluxdb#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreaminfluxdb#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : create_db_parameter_group_input) -> [])
         ~input_serializer:(fun (request : create_db_parameter_group_input) ->
           Json_serializers.create_db_parameter_group_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.CreateDbParameterGroup" ~service
         ~output_deserializer:Json_deserializers.create_db_parameter_group_output_of_yojson
         ~error_deserializer)

  let request context (request : create_db_parameter_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_parameter_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDbCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreaminfluxdb#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_db_cluster_input) -> [])
         ~input_serializer:(fun (request : delete_db_cluster_input) ->
           Json_serializers.delete_db_cluster_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.DeleteDbCluster" ~service
         ~output_deserializer:Json_deserializers.delete_db_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_db_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDbInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreaminfluxdb#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_db_instance_input) -> [])
         ~input_serializer:(fun (request : delete_db_instance_input) ->
           Json_serializers.delete_db_instance_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.DeleteDbInstance" ~service
         ~output_deserializer:Json_deserializers.delete_db_instance_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_db_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDbCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : get_db_cluster_input) -> [])
         ~input_serializer:(fun (request : get_db_cluster_input) ->
           Json_serializers.get_db_cluster_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.GetDbCluster" ~service
         ~output_deserializer:Json_deserializers.get_db_cluster_output_of_yojson ~error_deserializer)

  let request context (request : get_db_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_db_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDbInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : get_db_instance_input) -> [])
         ~input_serializer:(fun (request : get_db_instance_input) ->
           Json_serializers.get_db_instance_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.GetDbInstance" ~service
         ~output_deserializer:Json_deserializers.get_db_instance_output_of_yojson
         ~error_deserializer)

  let request context (request : get_db_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_db_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDbParameterGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : get_db_parameter_group_input) -> [])
         ~input_serializer:(fun (request : get_db_parameter_group_input) ->
           Json_serializers.get_db_parameter_group_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.GetDbParameterGroup" ~service
         ~output_deserializer:Json_deserializers.get_db_parameter_group_output_of_yojson
         ~error_deserializer)

  let request context (request : get_db_parameter_group_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_db_parameter_group_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListDbClusters = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : list_db_clusters_input) -> [])
         ~input_serializer:(fun (request : list_db_clusters_input) ->
           Json_serializers.list_db_clusters_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.ListDbClusters" ~service
         ~output_deserializer:Json_deserializers.list_db_clusters_output_of_yojson
         ~error_deserializer)

  let request context (request : list_db_clusters_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_db_clusters_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_db_clusters_input) (output : list_db_clusters_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_db_clusters_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_db_clusters_output) =
    match Some output.items with Some items -> items | None -> []
end

module ListDbInstances = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : list_db_instances_input) -> [])
         ~input_serializer:(fun (request : list_db_instances_input) ->
           Json_serializers.list_db_instances_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.ListDbInstances" ~service
         ~output_deserializer:Json_deserializers.list_db_instances_output_of_yojson
         ~error_deserializer)

  let request context (request : list_db_instances_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_db_instances_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_db_instances_input) (output : list_db_instances_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_db_instances_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_db_instances_output) =
    match Some output.items with Some items -> items | None -> []
end

module ListDbInstancesForCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : list_db_instances_for_cluster_input) -> [])
         ~input_serializer:(fun (request : list_db_instances_for_cluster_input) ->
           Json_serializers.list_db_instances_for_cluster_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.ListDbInstancesForCluster" ~service
         ~output_deserializer:Json_deserializers.list_db_instances_for_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : list_db_instances_for_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_db_instances_for_cluster_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_db_instances_for_cluster_input)
          (output : list_db_instances_for_cluster_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_db_instances_for_cluster_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_db_instances_for_cluster_output) =
    match Some output.items with Some items -> items | None -> []
end

module ListDbParameterGroups = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : list_db_parameter_groups_input) -> [])
         ~input_serializer:(fun (request : list_db_parameter_groups_input) ->
           Json_serializers.list_db_parameter_groups_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.ListDbParameterGroups" ~service
         ~output_deserializer:Json_deserializers.list_db_parameter_groups_output_of_yojson
         ~error_deserializer)

  let request context (request : list_db_parameter_groups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_db_parameter_groups_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_db_parameter_groups_input) (output : list_db_parameter_groups_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_db_parameter_groups_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_db_parameter_groups_output) =
    match Some output.items with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AmazonTimestreamInfluxDB.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module RebootDbCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreaminfluxdb#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : reboot_db_cluster_input) -> [])
         ~input_serializer:(fun (request : reboot_db_cluster_input) ->
           Json_serializers.reboot_db_cluster_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.RebootDbCluster" ~service
         ~output_deserializer:Json_deserializers.reboot_db_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : reboot_db_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_db_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module RebootDbInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreaminfluxdb#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : reboot_db_instance_input) -> [])
         ~input_serializer:(fun (request : reboot_db_instance_input) ->
           Json_serializers.reboot_db_instance_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.RebootDbInstance" ~service
         ~output_deserializer:Json_deserializers.reboot_db_instance_output_of_yojson
         ~error_deserializer)

  let request context (request : reboot_db_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_db_instance_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.timestreaminfluxdb#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AmazonTimestreamInfluxDB.TagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AmazonTimestreamInfluxDB.UntagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDbCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreaminfluxdb#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : update_db_cluster_input) -> [])
         ~input_serializer:(fun (request : update_db_cluster_input) ->
           Json_serializers.update_db_cluster_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.UpdateDbCluster" ~service
         ~output_deserializer:Json_deserializers.update_db_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : update_db_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_db_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDbInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.timestreaminfluxdb#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.timestreaminfluxdb#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.timestreaminfluxdb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.timestreaminfluxdb#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.timestreaminfluxdb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.timestreaminfluxdb#ValidationException"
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
         ~endpoint_params:(fun (_ : update_db_instance_input) -> [])
         ~input_serializer:(fun (request : update_db_instance_input) ->
           Json_serializers.update_db_instance_input_to_yojson request)
         ~shape_name:"AmazonTimestreamInfluxDB.UpdateDbInstance" ~service
         ~output_deserializer:Json_deserializers.update_db_instance_output_of_yojson
         ~error_deserializer)

  let request context (request : update_db_instance_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_db_instance_input) =
    Smaws_Lib.Direct.call context operation request
end
