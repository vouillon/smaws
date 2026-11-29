open Types
open Service_metadata

module CreateCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.pcs#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : create_cluster_request) -> [])
         ~input_serializer:(fun (request : create_cluster_request) ->
           Json_serializers.create_cluster_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.CreateCluster" ~service
         ~output_deserializer:Json_deserializers.create_cluster_response_of_yojson
         ~error_deserializer)

  let request context (request : create_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateComputeNodeGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.pcs#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : create_compute_node_group_request) -> [])
         ~input_serializer:(fun (request : create_compute_node_group_request) ->
           Json_serializers.create_compute_node_group_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.CreateComputeNodeGroup" ~service
         ~output_deserializer:Json_deserializers.create_compute_node_group_response_of_yojson
         ~error_deserializer)

  let request context (request : create_compute_node_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_compute_node_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateQueue = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.pcs#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : create_queue_request) -> [])
         ~input_serializer:(fun (request : create_queue_request) ->
           Json_serializers.create_queue_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.CreateQueue" ~service
         ~output_deserializer:Json_deserializers.create_queue_response_of_yojson ~error_deserializer)

  let request context (request : create_queue_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_queue_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_cluster_request) -> [])
         ~input_serializer:(fun (request : delete_cluster_request) ->
           Json_serializers.delete_cluster_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.DeleteCluster" ~service
         ~output_deserializer:Json_deserializers.delete_cluster_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteComputeNodeGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_compute_node_group_request) -> [])
         ~input_serializer:(fun (request : delete_compute_node_group_request) ->
           Json_serializers.delete_compute_node_group_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.DeleteComputeNodeGroup" ~service
         ~output_deserializer:Json_deserializers.delete_compute_node_group_response_of_yojson
         ~error_deserializer)

  let request context (request : delete_compute_node_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_compute_node_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteQueue = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : delete_queue_request) -> [])
         ~input_serializer:(fun (request : delete_queue_request) ->
           Json_serializers.delete_queue_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.DeleteQueue" ~service
         ~output_deserializer:Json_deserializers.delete_queue_response_of_yojson ~error_deserializer)

  let request context (request : delete_queue_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_queue_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : get_cluster_request) -> [])
         ~input_serializer:(fun (request : get_cluster_request) ->
           Json_serializers.get_cluster_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.GetCluster" ~service
         ~output_deserializer:Json_deserializers.get_cluster_response_of_yojson ~error_deserializer)

  let request context (request : get_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetComputeNodeGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : get_compute_node_group_request) -> [])
         ~input_serializer:(fun (request : get_compute_node_group_request) ->
           Json_serializers.get_compute_node_group_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.GetComputeNodeGroup" ~service
         ~output_deserializer:Json_deserializers.get_compute_node_group_response_of_yojson
         ~error_deserializer)

  let request context (request : get_compute_node_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_compute_node_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetQueue = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : get_queue_request) -> [])
         ~input_serializer:(fun (request : get_queue_request) ->
           Json_serializers.get_queue_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.GetQueue" ~service
         ~output_deserializer:Json_deserializers.get_queue_response_of_yojson ~error_deserializer)

  let request context (request : get_queue_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_queue_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListClusters = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : list_clusters_request) -> [])
         ~input_serializer:(fun (request : list_clusters_request) ->
           Json_serializers.list_clusters_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.ListClusters" ~service
         ~output_deserializer:Json_deserializers.list_clusters_response_of_yojson
         ~error_deserializer)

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
    match Some output.clusters with Some items -> items | None -> []
end

module ListComputeNodeGroups = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : list_compute_node_groups_request) -> [])
         ~input_serializer:(fun (request : list_compute_node_groups_request) ->
           Json_serializers.list_compute_node_groups_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.ListComputeNodeGroups" ~service
         ~output_deserializer:Json_deserializers.list_compute_node_groups_response_of_yojson
         ~error_deserializer)

  let request context (request : list_compute_node_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_compute_node_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_compute_node_groups_request)
          (output : list_compute_node_groups_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_compute_node_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_compute_node_groups_response) =
    match Some output.compute_node_groups with Some items -> items | None -> []
end

module ListQueues = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : list_queues_request) -> [])
         ~input_serializer:(fun (request : list_queues_request) ->
           Json_serializers.list_queues_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.ListQueues" ~service
         ~output_deserializer:Json_deserializers.list_queues_response_of_yojson ~error_deserializer)

  let request context (request : list_queues_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_queues_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_queues_request) (output : list_queues_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_queues_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_queues_response) =
    match Some output.queues with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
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
      ~shape_name:"AWSParallelComputingService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterComputeNodeGroupInstance = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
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
         ~endpoint_params:(fun (_ : register_compute_node_group_instance_request) -> [])
         ~input_serializer:(fun (request : register_compute_node_group_instance_request) ->
           Json_serializers.register_compute_node_group_instance_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.RegisterComputeNodeGroupInstance" ~service
         ~output_deserializer:
           Json_deserializers.register_compute_node_group_instance_response_of_yojson
         ~error_deserializer)

  let request context (request : register_compute_node_group_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_compute_node_group_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.pcs#ServiceQuotaExceededException"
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
      ~shape_name:"AWSParallelComputingService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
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
      ~shape_name:"AWSParallelComputingService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCluster = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : update_cluster_request) -> [])
         ~input_serializer:(fun (request : update_cluster_request) ->
           Json_serializers.update_cluster_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.UpdateCluster" ~service
         ~output_deserializer:Json_deserializers.update_cluster_response_of_yojson
         ~error_deserializer)

  let request context (request : update_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateComputeNodeGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.pcs#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : update_compute_node_group_request) -> [])
         ~input_serializer:(fun (request : update_compute_node_group_request) ->
           Json_serializers.update_compute_node_group_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.UpdateComputeNodeGroup" ~service
         ~output_deserializer:Json_deserializers.update_compute_node_group_response_of_yojson
         ~error_deserializer)

  let request context (request : update_compute_node_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_compute_node_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateQueue = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.pcs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.pcs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.pcs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.pcs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.pcs#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.pcs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.pcs#ValidationException"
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
         ~endpoint_params:(fun (_ : update_queue_request) -> [])
         ~input_serializer:(fun (request : update_queue_request) ->
           Json_serializers.update_queue_request_to_yojson request)
         ~shape_name:"AWSParallelComputingService.UpdateQueue" ~service
         ~output_deserializer:Json_deserializers.update_queue_response_of_yojson ~error_deserializer)

  let request context (request : update_queue_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_queue_request) =
    Smaws_Lib.Direct.call context operation request
end
