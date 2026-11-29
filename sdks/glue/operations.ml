open Types
open Service_metadata

module AssociateGlossaryTerms = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_glossary_terms_request) -> [])
      ~input_serializer:(fun (request : associate_glossary_terms_request) ->
        Json_serializers.associate_glossary_terms_request_to_yojson request)
      ~shape_name:"AWSGlue.AssociateGlossaryTerms" ~service
      ~output_deserializer:Json_deserializers.associate_glossary_terms_response_of_yojson
      ~error_deserializer

  let request context (request : associate_glossary_terms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_glossary_terms_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchCreatePartition = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_create_partition_request) -> [])
      ~input_serializer:(fun (request : batch_create_partition_request) ->
        Json_serializers.batch_create_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchCreatePartition" ~service
      ~output_deserializer:Json_deserializers.batch_create_partition_response_of_yojson
      ~error_deserializer

  let request context (request : batch_create_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_create_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteConnection = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_connection_request) -> [])
      ~input_serializer:(fun (request : batch_delete_connection_request) ->
        Json_serializers.batch_delete_connection_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchDeleteConnection" ~service
      ~output_deserializer:Json_deserializers.batch_delete_connection_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeletePartition = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_partition_request) -> [])
      ~input_serializer:(fun (request : batch_delete_partition_request) ->
        Json_serializers.batch_delete_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchDeletePartition" ~service
      ~output_deserializer:Json_deserializers.batch_delete_partition_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteTable = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNotReadyException _ -> "com.amazonaws.glue#ResourceNotReadyException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_table_request) -> [])
      ~input_serializer:(fun (request : batch_delete_table_request) ->
        Json_serializers.batch_delete_table_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchDeleteTable" ~service
      ~output_deserializer:Json_deserializers.batch_delete_table_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteTableVersion = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_delete_table_version_request) -> [])
      ~input_serializer:(fun (request : batch_delete_table_version_request) ->
        Json_serializers.batch_delete_table_version_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchDeleteTableVersion" ~service
      ~output_deserializer:Json_deserializers.batch_delete_table_version_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_table_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_table_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetBlueprints = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_blueprints_request) -> [])
      ~input_serializer:(fun (request : batch_get_blueprints_request) ->
        Json_serializers.batch_get_blueprints_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetBlueprints" ~service
      ~output_deserializer:Json_deserializers.batch_get_blueprints_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_blueprints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_blueprints_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetCrawlers = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_crawlers_request) -> [])
      ~input_serializer:(fun (request : batch_get_crawlers_request) ->
        Json_serializers.batch_get_crawlers_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetCrawlers" ~service
      ~output_deserializer:Json_deserializers.batch_get_crawlers_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_crawlers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_crawlers_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetCustomEntityTypes = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_custom_entity_types_request) -> [])
      ~input_serializer:(fun (request : batch_get_custom_entity_types_request) ->
        Json_serializers.batch_get_custom_entity_types_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetCustomEntityTypes" ~service
      ~output_deserializer:Json_deserializers.batch_get_custom_entity_types_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_custom_entity_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_custom_entity_types_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetDataQualityResult = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_data_quality_result_request) -> [])
      ~input_serializer:(fun (request : batch_get_data_quality_result_request) ->
        Json_serializers.batch_get_data_quality_result_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetDataQualityResult" ~service
      ~output_deserializer:Json_deserializers.batch_get_data_quality_result_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_data_quality_result_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_data_quality_result_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetDevEndpoints = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_dev_endpoints_request) -> [])
      ~input_serializer:(fun (request : batch_get_dev_endpoints_request) ->
        Json_serializers.batch_get_dev_endpoints_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetDevEndpoints" ~service
      ~output_deserializer:Json_deserializers.batch_get_dev_endpoints_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_dev_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_dev_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetIterableForms = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_iterable_forms_request) -> [])
      ~input_serializer:(fun (request : batch_get_iterable_forms_request) ->
        Json_serializers.batch_get_iterable_forms_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetIterableForms" ~service
      ~output_deserializer:Json_deserializers.batch_get_iterable_forms_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_iterable_forms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_iterable_forms_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetJobs = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_jobs_request) -> [])
      ~input_serializer:(fun (request : batch_get_jobs_request) ->
        Json_serializers.batch_get_jobs_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetJobs" ~service
      ~output_deserializer:Json_deserializers.batch_get_jobs_response_of_yojson ~error_deserializer

  let request context (request : batch_get_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetPartition = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `InvalidStateException _ -> "com.amazonaws.glue#InvalidStateException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_partition_request) -> [])
      ~input_serializer:(fun (request : batch_get_partition_request) ->
        Json_serializers.batch_get_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetPartition" ~service
      ~output_deserializer:Json_deserializers.batch_get_partition_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetTableOptimizer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_table_optimizer_request) -> [])
      ~input_serializer:(fun (request : batch_get_table_optimizer_request) ->
        Json_serializers.batch_get_table_optimizer_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetTableOptimizer" ~service
      ~output_deserializer:Json_deserializers.batch_get_table_optimizer_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_table_optimizer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_table_optimizer_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetTriggers = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_triggers_request) -> [])
      ~input_serializer:(fun (request : batch_get_triggers_request) ->
        Json_serializers.batch_get_triggers_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetTriggers" ~service
      ~output_deserializer:Json_deserializers.batch_get_triggers_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_triggers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_triggers_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetWorkflows = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_workflows_request) -> [])
      ~input_serializer:(fun (request : batch_get_workflows_request) ->
        Json_serializers.batch_get_workflows_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchGetWorkflows" ~service
      ~output_deserializer:Json_deserializers.batch_get_workflows_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_workflows_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_workflows_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchPutDataQualityStatisticAnnotation = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_put_data_quality_statistic_annotation_request) -> [])
      ~input_serializer:(fun (request : batch_put_data_quality_statistic_annotation_request) ->
        Json_serializers.batch_put_data_quality_statistic_annotation_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchPutDataQualityStatisticAnnotation" ~service
      ~output_deserializer:
        Json_deserializers.batch_put_data_quality_statistic_annotation_response_of_yojson
      ~error_deserializer

  let request context (request : batch_put_data_quality_statistic_annotation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_put_data_quality_statistic_annotation_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module BatchStopJobRun = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_stop_job_run_request) -> [])
      ~input_serializer:(fun (request : batch_stop_job_run_request) ->
        Json_serializers.batch_stop_job_run_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchStopJobRun" ~service
      ~output_deserializer:Json_deserializers.batch_stop_job_run_response_of_yojson
      ~error_deserializer

  let request context (request : batch_stop_job_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_stop_job_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchUpdatePartition = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_update_partition_request) -> [])
      ~input_serializer:(fun (request : batch_update_partition_request) ->
        Json_serializers.batch_update_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.BatchUpdatePartition" ~service
      ~output_deserializer:Json_deserializers.batch_update_partition_response_of_yojson
      ~error_deserializer

  let request context (request : batch_update_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_update_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelDataQualityRuleRecommendationRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_data_quality_rule_recommendation_run_request) -> [])
      ~input_serializer:(fun (request : cancel_data_quality_rule_recommendation_run_request) ->
        Json_serializers.cancel_data_quality_rule_recommendation_run_request_to_yojson request)
      ~shape_name:"AWSGlue.CancelDataQualityRuleRecommendationRun" ~service
      ~output_deserializer:
        Json_deserializers.cancel_data_quality_rule_recommendation_run_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_data_quality_rule_recommendation_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_data_quality_rule_recommendation_run_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module CancelDataQualityRulesetEvaluationRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_data_quality_ruleset_evaluation_run_request) -> [])
      ~input_serializer:(fun (request : cancel_data_quality_ruleset_evaluation_run_request) ->
        Json_serializers.cancel_data_quality_ruleset_evaluation_run_request_to_yojson request)
      ~shape_name:"AWSGlue.CancelDataQualityRulesetEvaluationRun" ~service
      ~output_deserializer:
        Json_deserializers.cancel_data_quality_ruleset_evaluation_run_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_data_quality_ruleset_evaluation_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_data_quality_ruleset_evaluation_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelMLTaskRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_ml_task_run_request) -> [])
      ~input_serializer:(fun (request : cancel_ml_task_run_request) ->
        Json_serializers.cancel_ml_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.CancelMLTaskRun" ~service
      ~output_deserializer:Json_deserializers.cancel_ml_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_ml_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_ml_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelStatement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IllegalSessionStateException _ -> "com.amazonaws.glue#IllegalSessionStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IllegalSessionStateException" ->
          `IllegalSessionStateException
            (Json_deserializers.illegal_session_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_statement_request) -> [])
      ~input_serializer:(fun (request : cancel_statement_request) ->
        Json_serializers.cancel_statement_request_to_yojson request)
      ~shape_name:"AWSGlue.CancelStatement" ~service
      ~output_deserializer:Json_deserializers.cancel_statement_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_statement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_statement_request) =
    Smaws_Lib.Direct.call context operation request
end

module CheckSchemaVersionValidity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : check_schema_version_validity_input) -> [])
      ~input_serializer:(fun (request : check_schema_version_validity_input) ->
        Json_serializers.check_schema_version_validity_input_to_yojson request)
      ~shape_name:"AWSGlue.CheckSchemaVersionValidity" ~service
      ~output_deserializer:Json_deserializers.check_schema_version_validity_response_of_yojson
      ~error_deserializer

  let request context (request : check_schema_version_validity_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : check_schema_version_validity_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBlueprint = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_blueprint_request) -> [])
      ~input_serializer:(fun (request : create_blueprint_request) ->
        Json_serializers.create_blueprint_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateBlueprint" ~service
      ~output_deserializer:Json_deserializers.create_blueprint_response_of_yojson
      ~error_deserializer

  let request context (request : create_blueprint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_blueprint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCatalog = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederatedResourceAlreadyExistsException _ ->
        "com.amazonaws.glue#FederatedResourceAlreadyExistsException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederatedResourceAlreadyExistsException" ->
          `FederatedResourceAlreadyExistsException
            (Json_deserializers.federated_resource_already_exists_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_catalog_request) -> [])
      ~input_serializer:(fun (request : create_catalog_request) ->
        Json_serializers.create_catalog_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateCatalog" ~service
      ~output_deserializer:Json_deserializers.create_catalog_response_of_yojson ~error_deserializer

  let request context (request : create_catalog_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_catalog_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateClassifier = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_classifier_request) -> [])
      ~input_serializer:(fun (request : create_classifier_request) ->
        Json_serializers.create_classifier_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateClassifier" ~service
      ~output_deserializer:Json_deserializers.create_classifier_response_of_yojson
      ~error_deserializer

  let request context (request : create_classifier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_classifier_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateColumnStatisticsTaskSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ColumnStatisticsTaskRunningException _ ->
        "com.amazonaws.glue#ColumnStatisticsTaskRunningException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ColumnStatisticsTaskRunningException" ->
          `ColumnStatisticsTaskRunningException
            (Json_deserializers.column_statistics_task_running_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_column_statistics_task_settings_request) -> [])
      ~input_serializer:(fun (request : create_column_statistics_task_settings_request) ->
        Json_serializers.create_column_statistics_task_settings_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateColumnStatisticsTaskSettings" ~service
      ~output_deserializer:
        Json_deserializers.create_column_statistics_task_settings_response_of_yojson
      ~error_deserializer

  let request context (request : create_column_statistics_task_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_column_statistics_task_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateConnection = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_connection_request) -> [])
      ~input_serializer:(fun (request : create_connection_request) ->
        Json_serializers.create_connection_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateConnection" ~service
      ~output_deserializer:Json_deserializers.create_connection_response_of_yojson
      ~error_deserializer

  let request context (request : create_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCrawler = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_crawler_request) -> [])
      ~input_serializer:(fun (request : create_crawler_request) ->
        Json_serializers.create_crawler_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateCrawler" ~service
      ~output_deserializer:Json_deserializers.create_crawler_response_of_yojson ~error_deserializer

  let request context (request : create_crawler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_crawler_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCustomEntityType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.glue#IdempotentParameterMismatchException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_custom_entity_type_request) -> [])
      ~input_serializer:(fun (request : create_custom_entity_type_request) ->
        Json_serializers.create_custom_entity_type_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateCustomEntityType" ~service
      ~output_deserializer:Json_deserializers.create_custom_entity_type_response_of_yojson
      ~error_deserializer

  let request context (request : create_custom_entity_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_custom_entity_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataQualityRuleset = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_data_quality_ruleset_request) -> [])
      ~input_serializer:(fun (request : create_data_quality_ruleset_request) ->
        Json_serializers.create_data_quality_ruleset_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateDataQualityRuleset" ~service
      ~output_deserializer:Json_deserializers.create_data_quality_ruleset_response_of_yojson
      ~error_deserializer

  let request context (request : create_data_quality_ruleset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_data_quality_ruleset_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDatabase = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `FederatedResourceAlreadyExistsException _ ->
        "com.amazonaws.glue#FederatedResourceAlreadyExistsException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "FederatedResourceAlreadyExistsException" ->
          `FederatedResourceAlreadyExistsException
            (Json_deserializers.federated_resource_already_exists_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_database_request) -> [])
      ~input_serializer:(fun (request : create_database_request) ->
        Json_serializers.create_database_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateDatabase" ~service
      ~output_deserializer:Json_deserializers.create_database_response_of_yojson ~error_deserializer

  let request context (request : create_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDevEndpoint = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.glue#IdempotentParameterMismatchException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_dev_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_dev_endpoint_request) ->
        Json_serializers.create_dev_endpoint_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateDevEndpoint" ~service
      ~output_deserializer:Json_deserializers.create_dev_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : create_dev_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dev_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGlossary = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_glossary_request) -> [])
      ~input_serializer:(fun (request : create_glossary_request) ->
        Json_serializers.create_glossary_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateGlossary" ~service
      ~output_deserializer:Json_deserializers.create_glossary_response_of_yojson ~error_deserializer

  let request context (request : create_glossary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_glossary_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGlossaryTerm = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_glossary_term_request) -> [])
      ~input_serializer:(fun (request : create_glossary_term_request) ->
        Json_serializers.create_glossary_term_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateGlossaryTerm" ~service
      ~output_deserializer:Json_deserializers.create_glossary_term_response_of_yojson
      ~error_deserializer

  let request context (request : create_glossary_term_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_glossary_term_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGlueIdentityCenterConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_glue_identity_center_configuration_request) -> [])
      ~input_serializer:(fun (request : create_glue_identity_center_configuration_request) ->
        Json_serializers.create_glue_identity_center_configuration_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateGlueIdentityCenterConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.create_glue_identity_center_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : create_glue_identity_center_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_glue_identity_center_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIntegration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IntegrationConflictOperationFault _ -> "com.amazonaws.glue#IntegrationConflictOperationFault"
    | `IntegrationQuotaExceededFault _ -> "com.amazonaws.glue#IntegrationQuotaExceededFault"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.glue#KMSKeyNotAccessibleFault"
    | `ResourceNotFoundException _ -> "com.amazonaws.glue#ResourceNotFoundException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IntegrationConflictOperationFault" ->
          `IntegrationConflictOperationFault
            (Json_deserializers.integration_conflict_operation_fault_of_yojson tree path)
      | _, "IntegrationQuotaExceededFault" ->
          `IntegrationQuotaExceededFault
            (Json_deserializers.integration_quota_exceeded_fault_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "KMSKeyNotAccessibleFault" ->
          `KMSKeyNotAccessibleFault
            (Json_deserializers.kms_key_not_accessible_fault_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_integration_request) -> [])
      ~input_serializer:(fun (request : create_integration_request) ->
        Json_serializers.create_integration_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateIntegration" ~service
      ~output_deserializer:Json_deserializers.create_integration_response_of_yojson
      ~error_deserializer

  let request context (request : create_integration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_integration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIntegrationResourceProperty = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.glue#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_integration_resource_property_request) -> [])
      ~input_serializer:(fun (request : create_integration_resource_property_request) ->
        Json_serializers.create_integration_resource_property_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateIntegrationResourceProperty" ~service
      ~output_deserializer:
        Json_deserializers.create_integration_resource_property_response_of_yojson
      ~error_deserializer

  let request context (request : create_integration_resource_property_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_integration_resource_property_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIntegrationTableProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.glue#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_integration_table_properties_request) -> [])
      ~input_serializer:(fun (request : create_integration_table_properties_request) ->
        Json_serializers.create_integration_table_properties_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateIntegrationTableProperties" ~service
      ~output_deserializer:Json_deserializers.create_integration_table_properties_response_of_yojson
      ~error_deserializer

  let request context (request : create_integration_table_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_integration_table_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateJob = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.glue#IdempotentParameterMismatchException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_job_request) -> [])
      ~input_serializer:(fun (request : create_job_request) ->
        Json_serializers.create_job_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateJob" ~service
      ~output_deserializer:Json_deserializers.create_job_response_of_yojson ~error_deserializer

  let request context (request : create_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMLTransform = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.glue#IdempotentParameterMismatchException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_ml_transform_request) -> [])
      ~input_serializer:(fun (request : create_ml_transform_request) ->
        Json_serializers.create_ml_transform_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateMLTransform" ~service
      ~output_deserializer:Json_deserializers.create_ml_transform_response_of_yojson
      ~error_deserializer

  let request context (request : create_ml_transform_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ml_transform_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePartition = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_partition_request) -> [])
      ~input_serializer:(fun (request : create_partition_request) ->
        Json_serializers.create_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.CreatePartition" ~service
      ~output_deserializer:Json_deserializers.create_partition_response_of_yojson
      ~error_deserializer

  let request context (request : create_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePartitionIndex = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_partition_index_request) -> [])
      ~input_serializer:(fun (request : create_partition_index_request) ->
        Json_serializers.create_partition_index_request_to_yojson request)
      ~shape_name:"AWSGlue.CreatePartitionIndex" ~service
      ~output_deserializer:Json_deserializers.create_partition_index_response_of_yojson
      ~error_deserializer

  let request context (request : create_partition_index_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_partition_index_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRegistry = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_registry_input) -> [])
      ~input_serializer:(fun (request : create_registry_input) ->
        Json_serializers.create_registry_input_to_yojson request)
      ~shape_name:"AWSGlue.CreateRegistry" ~service
      ~output_deserializer:Json_deserializers.create_registry_response_of_yojson ~error_deserializer

  let request context (request : create_registry_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_registry_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSchema = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_schema_input) -> [])
      ~input_serializer:(fun (request : create_schema_input) ->
        Json_serializers.create_schema_input_to_yojson request)
      ~shape_name:"AWSGlue.CreateSchema" ~service
      ~output_deserializer:Json_deserializers.create_schema_response_of_yojson ~error_deserializer

  let request context (request : create_schema_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_schema_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateScript = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_script_request) -> [])
      ~input_serializer:(fun (request : create_script_request) ->
        Json_serializers.create_script_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateScript" ~service
      ~output_deserializer:Json_deserializers.create_script_response_of_yojson ~error_deserializer

  let request context (request : create_script_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_script_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSecurityConfiguration = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_security_configuration_request) -> [])
      ~input_serializer:(fun (request : create_security_configuration_request) ->
        Json_serializers.create_security_configuration_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateSecurityConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_security_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : create_security_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_security_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSession = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.glue#IdempotentParameterMismatchException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationNotSupportedException _ -> "com.amazonaws.glue#OperationNotSupportedException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_session_request) -> [])
      ~input_serializer:(fun (request : create_session_request) ->
        Json_serializers.create_session_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateSession" ~service
      ~output_deserializer:Json_deserializers.create_session_response_of_yojson ~error_deserializer

  let request context (request : create_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTable = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNotReadyException _ -> "com.amazonaws.glue#ResourceNotReadyException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_table_request) -> [])
      ~input_serializer:(fun (request : create_table_request) ->
        Json_serializers.create_table_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateTable" ~service
      ~output_deserializer:Json_deserializers.create_table_response_of_yojson ~error_deserializer

  let request context (request : create_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTableOptimizer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_table_optimizer_request) -> [])
      ~input_serializer:(fun (request : create_table_optimizer_request) ->
        Json_serializers.create_table_optimizer_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateTableOptimizer" ~service
      ~output_deserializer:Json_deserializers.create_table_optimizer_response_of_yojson
      ~error_deserializer

  let request context (request : create_table_optimizer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_table_optimizer_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrigger = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.glue#IdempotentParameterMismatchException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_trigger_request) -> [])
      ~input_serializer:(fun (request : create_trigger_request) ->
        Json_serializers.create_trigger_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateTrigger" ~service
      ~output_deserializer:Json_deserializers.create_trigger_response_of_yojson ~error_deserializer

  let request context (request : create_trigger_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_trigger_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUsageProfile = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationNotSupportedException _ -> "com.amazonaws.glue#OperationNotSupportedException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_usage_profile_request) -> [])
      ~input_serializer:(fun (request : create_usage_profile_request) ->
        Json_serializers.create_usage_profile_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateUsageProfile" ~service
      ~output_deserializer:Json_deserializers.create_usage_profile_response_of_yojson
      ~error_deserializer

  let request context (request : create_usage_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_usage_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUserDefinedFunction = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_defined_function_request) -> [])
      ~input_serializer:(fun (request : create_user_defined_function_request) ->
        Json_serializers.create_user_defined_function_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateUserDefinedFunction" ~service
      ~output_deserializer:Json_deserializers.create_user_defined_function_response_of_yojson
      ~error_deserializer

  let request context (request : create_user_defined_function_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_defined_function_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWorkflow = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_workflow_request) -> [])
      ~input_serializer:(fun (request : create_workflow_request) ->
        Json_serializers.create_workflow_request_to_yojson request)
      ~shape_name:"AWSGlue.CreateWorkflow" ~service
      ~output_deserializer:Json_deserializers.create_workflow_response_of_yojson ~error_deserializer

  let request context (request : create_workflow_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_workflow_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAsset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_asset_request) -> [])
      ~input_serializer:(fun (request : delete_asset_request) ->
        Json_serializers.delete_asset_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteAsset" ~service
      ~output_deserializer:Json_deserializers.delete_asset_response_of_yojson ~error_deserializer

  let request context (request : delete_asset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_asset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAssetType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_asset_type_request) -> [])
      ~input_serializer:(fun (request : delete_asset_type_request) ->
        Json_serializers.delete_asset_type_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteAssetType" ~service
      ~output_deserializer:Json_deserializers.delete_asset_type_response_of_yojson
      ~error_deserializer

  let request context (request : delete_asset_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_asset_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAttachment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_attachment_request) -> [])
      ~input_serializer:(fun (request : delete_attachment_request) ->
        Json_serializers.delete_attachment_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteAttachment" ~service
      ~output_deserializer:Json_deserializers.delete_attachment_response_of_yojson
      ~error_deserializer

  let request context (request : delete_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBlueprint = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_blueprint_request) -> [])
      ~input_serializer:(fun (request : delete_blueprint_request) ->
        Json_serializers.delete_blueprint_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteBlueprint" ~service
      ~output_deserializer:Json_deserializers.delete_blueprint_response_of_yojson
      ~error_deserializer

  let request context (request : delete_blueprint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_blueprint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCatalog = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_catalog_request) -> [])
      ~input_serializer:(fun (request : delete_catalog_request) ->
        Json_serializers.delete_catalog_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteCatalog" ~service
      ~output_deserializer:Json_deserializers.delete_catalog_response_of_yojson ~error_deserializer

  let request context (request : delete_catalog_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_catalog_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteClassifier = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_classifier_request) -> [])
      ~input_serializer:(fun (request : delete_classifier_request) ->
        Json_serializers.delete_classifier_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteClassifier" ~service
      ~output_deserializer:Json_deserializers.delete_classifier_response_of_yojson
      ~error_deserializer

  let request context (request : delete_classifier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_classifier_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteColumnStatisticsForPartition = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_column_statistics_for_partition_request) -> [])
      ~input_serializer:(fun (request : delete_column_statistics_for_partition_request) ->
        Json_serializers.delete_column_statistics_for_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteColumnStatisticsForPartition" ~service
      ~output_deserializer:
        Json_deserializers.delete_column_statistics_for_partition_response_of_yojson
      ~error_deserializer

  let request context (request : delete_column_statistics_for_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_column_statistics_for_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteColumnStatisticsForTable = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_column_statistics_for_table_request) -> [])
      ~input_serializer:(fun (request : delete_column_statistics_for_table_request) ->
        Json_serializers.delete_column_statistics_for_table_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteColumnStatisticsForTable" ~service
      ~output_deserializer:Json_deserializers.delete_column_statistics_for_table_response_of_yojson
      ~error_deserializer

  let request context (request : delete_column_statistics_for_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_column_statistics_for_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteColumnStatisticsTaskSettings = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_column_statistics_task_settings_request) -> [])
      ~input_serializer:(fun (request : delete_column_statistics_task_settings_request) ->
        Json_serializers.delete_column_statistics_task_settings_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteColumnStatisticsTaskSettings" ~service
      ~output_deserializer:
        Json_deserializers.delete_column_statistics_task_settings_response_of_yojson
      ~error_deserializer

  let request context (request : delete_column_statistics_task_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_column_statistics_task_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConnection = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_connection_request) -> [])
      ~input_serializer:(fun (request : delete_connection_request) ->
        Json_serializers.delete_connection_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteConnection" ~service
      ~output_deserializer:Json_deserializers.delete_connection_response_of_yojson
      ~error_deserializer

  let request context (request : delete_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteConnectionType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_connection_type_request) -> [])
      ~input_serializer:(fun (request : delete_connection_type_request) ->
        Json_serializers.delete_connection_type_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteConnectionType" ~service
      ~output_deserializer:Json_deserializers.delete_connection_type_response_of_yojson
      ~error_deserializer

  let request context (request : delete_connection_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_connection_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCrawler = struct
  let error_to_string = function
    | `CrawlerRunningException _ -> "com.amazonaws.glue#CrawlerRunningException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `SchedulerTransitioningException _ -> "com.amazonaws.glue#SchedulerTransitioningException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CrawlerRunningException" ->
          `CrawlerRunningException
            (Json_deserializers.crawler_running_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "SchedulerTransitioningException" ->
          `SchedulerTransitioningException
            (Json_deserializers.scheduler_transitioning_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_crawler_request) -> [])
      ~input_serializer:(fun (request : delete_crawler_request) ->
        Json_serializers.delete_crawler_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteCrawler" ~service
      ~output_deserializer:Json_deserializers.delete_crawler_response_of_yojson ~error_deserializer

  let request context (request : delete_crawler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_crawler_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCustomEntityType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_custom_entity_type_request) -> [])
      ~input_serializer:(fun (request : delete_custom_entity_type_request) ->
        Json_serializers.delete_custom_entity_type_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteCustomEntityType" ~service
      ~output_deserializer:Json_deserializers.delete_custom_entity_type_response_of_yojson
      ~error_deserializer

  let request context (request : delete_custom_entity_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_custom_entity_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataQualityRuleset = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_data_quality_ruleset_request) -> [])
      ~input_serializer:(fun (request : delete_data_quality_ruleset_request) ->
        Json_serializers.delete_data_quality_ruleset_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteDataQualityRuleset" ~service
      ~output_deserializer:Json_deserializers.delete_data_quality_ruleset_response_of_yojson
      ~error_deserializer

  let request context (request : delete_data_quality_ruleset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_data_quality_ruleset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDatabase = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_database_request) -> [])
      ~input_serializer:(fun (request : delete_database_request) ->
        Json_serializers.delete_database_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteDatabase" ~service
      ~output_deserializer:Json_deserializers.delete_database_response_of_yojson ~error_deserializer

  let request context (request : delete_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDevEndpoint = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_dev_endpoint_request) -> [])
      ~input_serializer:(fun (request : delete_dev_endpoint_request) ->
        Json_serializers.delete_dev_endpoint_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteDevEndpoint" ~service
      ~output_deserializer:Json_deserializers.delete_dev_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : delete_dev_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dev_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFormType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_form_type_request) -> [])
      ~input_serializer:(fun (request : delete_form_type_request) ->
        Json_serializers.delete_form_type_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteFormType" ~service
      ~output_deserializer:Json_deserializers.delete_form_type_response_of_yojson
      ~error_deserializer

  let request context (request : delete_form_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_form_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGlossary = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_glossary_request) -> [])
      ~input_serializer:(fun (request : delete_glossary_request) ->
        Json_serializers.delete_glossary_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteGlossary" ~service
      ~output_deserializer:Json_deserializers.delete_glossary_response_of_yojson ~error_deserializer

  let request context (request : delete_glossary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_glossary_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGlossaryTerm = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_glossary_term_request) -> [])
      ~input_serializer:(fun (request : delete_glossary_term_request) ->
        Json_serializers.delete_glossary_term_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteGlossaryTerm" ~service
      ~output_deserializer:Json_deserializers.delete_glossary_term_response_of_yojson
      ~error_deserializer

  let request context (request : delete_glossary_term_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_glossary_term_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGlueIdentityCenterConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_glue_identity_center_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_glue_identity_center_configuration_request) ->
        Json_serializers.delete_glue_identity_center_configuration_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteGlueIdentityCenterConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.delete_glue_identity_center_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_glue_identity_center_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_glue_identity_center_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIntegration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IntegrationConflictOperationFault _ -> "com.amazonaws.glue#IntegrationConflictOperationFault"
    | `IntegrationNotFoundFault _ -> "com.amazonaws.glue#IntegrationNotFoundFault"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `InvalidIntegrationStateFault _ -> "com.amazonaws.glue#InvalidIntegrationStateFault"
    | `InvalidStateException _ -> "com.amazonaws.glue#InvalidStateException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IntegrationConflictOperationFault" ->
          `IntegrationConflictOperationFault
            (Json_deserializers.integration_conflict_operation_fault_of_yojson tree path)
      | _, "IntegrationNotFoundFault" ->
          `IntegrationNotFoundFault
            (Json_deserializers.integration_not_found_fault_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidIntegrationStateFault" ->
          `InvalidIntegrationStateFault
            (Json_deserializers.invalid_integration_state_fault_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_integration_request) -> [])
      ~input_serializer:(fun (request : delete_integration_request) ->
        Json_serializers.delete_integration_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteIntegration" ~service
      ~output_deserializer:Json_deserializers.delete_integration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_integration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_integration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIntegrationResourceProperty = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.glue#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_integration_resource_property_request) -> [])
      ~input_serializer:(fun (request : delete_integration_resource_property_request) ->
        Json_serializers.delete_integration_resource_property_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteIntegrationResourceProperty" ~service
      ~output_deserializer:
        Json_deserializers.delete_integration_resource_property_response_of_yojson
      ~error_deserializer

  let request context (request : delete_integration_resource_property_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_integration_resource_property_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIntegrationTableProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.glue#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_integration_table_properties_request) -> [])
      ~input_serializer:(fun (request : delete_integration_table_properties_request) ->
        Json_serializers.delete_integration_table_properties_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteIntegrationTableProperties" ~service
      ~output_deserializer:Json_deserializers.delete_integration_table_properties_response_of_yojson
      ~error_deserializer

  let request context (request : delete_integration_table_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_integration_table_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteJob = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_job_request) -> [])
      ~input_serializer:(fun (request : delete_job_request) ->
        Json_serializers.delete_job_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteJob" ~service
      ~output_deserializer:Json_deserializers.delete_job_response_of_yojson ~error_deserializer

  let request context (request : delete_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMLTransform = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_ml_transform_request) -> [])
      ~input_serializer:(fun (request : delete_ml_transform_request) ->
        Json_serializers.delete_ml_transform_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteMLTransform" ~service
      ~output_deserializer:Json_deserializers.delete_ml_transform_response_of_yojson
      ~error_deserializer

  let request context (request : delete_ml_transform_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ml_transform_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePartition = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_partition_request) -> [])
      ~input_serializer:(fun (request : delete_partition_request) ->
        Json_serializers.delete_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.DeletePartition" ~service
      ~output_deserializer:Json_deserializers.delete_partition_response_of_yojson
      ~error_deserializer

  let request context (request : delete_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePartitionIndex = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_partition_index_request) -> [])
      ~input_serializer:(fun (request : delete_partition_index_request) ->
        Json_serializers.delete_partition_index_request_to_yojson request)
      ~shape_name:"AWSGlue.DeletePartitionIndex" ~service
      ~output_deserializer:Json_deserializers.delete_partition_index_response_of_yojson
      ~error_deserializer

  let request context (request : delete_partition_index_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_partition_index_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRegistry = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_registry_input) -> [])
      ~input_serializer:(fun (request : delete_registry_input) ->
        Json_serializers.delete_registry_input_to_yojson request)
      ~shape_name:"AWSGlue.DeleteRegistry" ~service
      ~output_deserializer:Json_deserializers.delete_registry_response_of_yojson ~error_deserializer

  let request context (request : delete_registry_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_registry_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `ConditionCheckFailureException _ -> "com.amazonaws.glue#ConditionCheckFailureException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConditionCheckFailureException" ->
          `ConditionCheckFailureException
            (Json_deserializers.condition_check_failure_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_policy_request) -> [])
      ~input_serializer:(fun (request : delete_resource_policy_request) ->
        Json_serializers.delete_resource_policy_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSchema = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_schema_input) -> [])
      ~input_serializer:(fun (request : delete_schema_input) ->
        Json_serializers.delete_schema_input_to_yojson request)
      ~shape_name:"AWSGlue.DeleteSchema" ~service
      ~output_deserializer:Json_deserializers.delete_schema_response_of_yojson ~error_deserializer

  let request context (request : delete_schema_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_schema_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSchemaVersions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_schema_versions_input) -> [])
      ~input_serializer:(fun (request : delete_schema_versions_input) ->
        Json_serializers.delete_schema_versions_input_to_yojson request)
      ~shape_name:"AWSGlue.DeleteSchemaVersions" ~service
      ~output_deserializer:Json_deserializers.delete_schema_versions_response_of_yojson
      ~error_deserializer

  let request context (request : delete_schema_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_schema_versions_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSecurityConfiguration = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_security_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_security_configuration_request) ->
        Json_serializers.delete_security_configuration_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteSecurityConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_security_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_security_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_security_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSession = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `IllegalSessionStateException _ -> "com.amazonaws.glue#IllegalSessionStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "IllegalSessionStateException" ->
          `IllegalSessionStateException
            (Json_deserializers.illegal_session_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_session_request) -> [])
      ~input_serializer:(fun (request : delete_session_request) ->
        Json_serializers.delete_session_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteSession" ~service
      ~output_deserializer:Json_deserializers.delete_session_response_of_yojson ~error_deserializer

  let request context (request : delete_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTable = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNotReadyException _ -> "com.amazonaws.glue#ResourceNotReadyException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_table_request) -> [])
      ~input_serializer:(fun (request : delete_table_request) ->
        Json_serializers.delete_table_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteTable" ~service
      ~output_deserializer:Json_deserializers.delete_table_response_of_yojson ~error_deserializer

  let request context (request : delete_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTableOptimizer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_table_optimizer_request) -> [])
      ~input_serializer:(fun (request : delete_table_optimizer_request) ->
        Json_serializers.delete_table_optimizer_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteTableOptimizer" ~service
      ~output_deserializer:Json_deserializers.delete_table_optimizer_response_of_yojson
      ~error_deserializer

  let request context (request : delete_table_optimizer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_table_optimizer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTableVersion = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_table_version_request) -> [])
      ~input_serializer:(fun (request : delete_table_version_request) ->
        Json_serializers.delete_table_version_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteTableVersion" ~service
      ~output_deserializer:Json_deserializers.delete_table_version_response_of_yojson
      ~error_deserializer

  let request context (request : delete_table_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_table_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrigger = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_trigger_request) -> [])
      ~input_serializer:(fun (request : delete_trigger_request) ->
        Json_serializers.delete_trigger_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteTrigger" ~service
      ~output_deserializer:Json_deserializers.delete_trigger_response_of_yojson ~error_deserializer

  let request context (request : delete_trigger_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_trigger_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUsageProfile = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationNotSupportedException _ -> "com.amazonaws.glue#OperationNotSupportedException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_usage_profile_request) -> [])
      ~input_serializer:(fun (request : delete_usage_profile_request) ->
        Json_serializers.delete_usage_profile_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteUsageProfile" ~service
      ~output_deserializer:Json_deserializers.delete_usage_profile_response_of_yojson
      ~error_deserializer

  let request context (request : delete_usage_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_usage_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserDefinedFunction = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_defined_function_request) -> [])
      ~input_serializer:(fun (request : delete_user_defined_function_request) ->
        Json_serializers.delete_user_defined_function_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteUserDefinedFunction" ~service
      ~output_deserializer:Json_deserializers.delete_user_defined_function_response_of_yojson
      ~error_deserializer

  let request context (request : delete_user_defined_function_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_defined_function_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWorkflow = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_workflow_request) -> [])
      ~input_serializer:(fun (request : delete_workflow_request) ->
        Json_serializers.delete_workflow_request_to_yojson request)
      ~shape_name:"AWSGlue.DeleteWorkflow" ~service
      ~output_deserializer:Json_deserializers.delete_workflow_response_of_yojson ~error_deserializer

  let request context (request : delete_workflow_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_workflow_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConnectionType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_connection_type_request) -> [])
      ~input_serializer:(fun (request : describe_connection_type_request) ->
        Json_serializers.describe_connection_type_request_to_yojson request)
      ~shape_name:"AWSGlue.DescribeConnectionType" ~service
      ~output_deserializer:Json_deserializers.describe_connection_type_response_of_yojson
      ~error_deserializer

  let request context (request : describe_connection_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_connection_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEntity = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_entity_request) -> [])
      ~input_serializer:(fun (request : describe_entity_request) ->
        Json_serializers.describe_entity_request_to_yojson request)
      ~shape_name:"AWSGlue.DescribeEntity" ~service
      ~output_deserializer:Json_deserializers.describe_entity_response_of_yojson ~error_deserializer

  let request context (request : describe_entity_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_entity_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_entity_request) (output : describe_entity_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_entity_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_entity_response) =
    match output.fields with Some items -> items | None -> []
end

module DescribeInboundIntegrations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IntegrationNotFoundFault _ -> "com.amazonaws.glue#IntegrationNotFoundFault"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationNotSupportedException _ -> "com.amazonaws.glue#OperationNotSupportedException"
    | `TargetResourceNotFound _ -> "com.amazonaws.glue#TargetResourceNotFound"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IntegrationNotFoundFault" ->
          `IntegrationNotFoundFault
            (Json_deserializers.integration_not_found_fault_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "TargetResourceNotFound" ->
          `TargetResourceNotFound (Json_deserializers.target_resource_not_found_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_inbound_integrations_request) -> [])
      ~input_serializer:(fun (request : describe_inbound_integrations_request) ->
        Json_serializers.describe_inbound_integrations_request_to_yojson request)
      ~shape_name:"AWSGlue.DescribeInboundIntegrations" ~service
      ~output_deserializer:Json_deserializers.describe_inbound_integrations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_inbound_integrations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_inbound_integrations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIntegrations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IntegrationNotFoundFault _ -> "com.amazonaws.glue#IntegrationNotFoundFault"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IntegrationNotFoundFault" ->
          `IntegrationNotFoundFault
            (Json_deserializers.integration_not_found_fault_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_integrations_request) -> [])
      ~input_serializer:(fun (request : describe_integrations_request) ->
        Json_serializers.describe_integrations_request_to_yojson request)
      ~shape_name:"AWSGlue.DescribeIntegrations" ~service
      ~output_deserializer:Json_deserializers.describe_integrations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_integrations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_integrations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateGlossaryTerms = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_glossary_terms_request) -> [])
      ~input_serializer:(fun (request : disassociate_glossary_terms_request) ->
        Json_serializers.disassociate_glossary_terms_request_to_yojson request)
      ~shape_name:"AWSGlue.DisassociateGlossaryTerms" ~service
      ~output_deserializer:Json_deserializers.disassociate_glossary_terms_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_glossary_terms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_glossary_terms_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAsset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_asset_input) -> [])
      ~input_serializer:(fun (request : get_asset_input) ->
        Json_serializers.get_asset_input_to_yojson request)
      ~shape_name:"AWSGlue.GetAsset" ~service
      ~output_deserializer:Json_deserializers.get_asset_output_of_yojson ~error_deserializer

  let request context (request : get_asset_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_asset_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAssetType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_asset_type_request) -> [])
      ~input_serializer:(fun (request : get_asset_type_request) ->
        Json_serializers.get_asset_type_request_to_yojson request)
      ~shape_name:"AWSGlue.GetAssetType" ~service
      ~output_deserializer:Json_deserializers.get_asset_type_response_of_yojson ~error_deserializer

  let request context (request : get_asset_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_asset_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBlueprint = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_blueprint_request) -> [])
      ~input_serializer:(fun (request : get_blueprint_request) ->
        Json_serializers.get_blueprint_request_to_yojson request)
      ~shape_name:"AWSGlue.GetBlueprint" ~service
      ~output_deserializer:Json_deserializers.get_blueprint_response_of_yojson ~error_deserializer

  let request context (request : get_blueprint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_blueprint_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBlueprintRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_blueprint_run_request) -> [])
      ~input_serializer:(fun (request : get_blueprint_run_request) ->
        Json_serializers.get_blueprint_run_request_to_yojson request)
      ~shape_name:"AWSGlue.GetBlueprintRun" ~service
      ~output_deserializer:Json_deserializers.get_blueprint_run_response_of_yojson
      ~error_deserializer

  let request context (request : get_blueprint_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_blueprint_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetBlueprintRuns = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_blueprint_runs_request) -> [])
      ~input_serializer:(fun (request : get_blueprint_runs_request) ->
        Json_serializers.get_blueprint_runs_request_to_yojson request)
      ~shape_name:"AWSGlue.GetBlueprintRuns" ~service
      ~output_deserializer:Json_deserializers.get_blueprint_runs_response_of_yojson
      ~error_deserializer

  let request context (request : get_blueprint_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_blueprint_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_blueprint_runs_request) (output : get_blueprint_runs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_blueprint_runs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetCatalog = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_catalog_request) -> [])
      ~input_serializer:(fun (request : get_catalog_request) ->
        Json_serializers.get_catalog_request_to_yojson request)
      ~shape_name:"AWSGlue.GetCatalog" ~service
      ~output_deserializer:Json_deserializers.get_catalog_response_of_yojson ~error_deserializer

  let request context (request : get_catalog_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_catalog_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCatalogImportStatus = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_catalog_import_status_request) -> [])
      ~input_serializer:(fun (request : get_catalog_import_status_request) ->
        Json_serializers.get_catalog_import_status_request_to_yojson request)
      ~shape_name:"AWSGlue.GetCatalogImportStatus" ~service
      ~output_deserializer:Json_deserializers.get_catalog_import_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_catalog_import_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_catalog_import_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCatalogs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_catalogs_request) -> [])
      ~input_serializer:(fun (request : get_catalogs_request) ->
        Json_serializers.get_catalogs_request_to_yojson request)
      ~shape_name:"AWSGlue.GetCatalogs" ~service
      ~output_deserializer:Json_deserializers.get_catalogs_response_of_yojson ~error_deserializer

  let request context (request : get_catalogs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_catalogs_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetClassifier = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_classifier_request) -> [])
      ~input_serializer:(fun (request : get_classifier_request) ->
        Json_serializers.get_classifier_request_to_yojson request)
      ~shape_name:"AWSGlue.GetClassifier" ~service
      ~output_deserializer:Json_deserializers.get_classifier_response_of_yojson ~error_deserializer

  let request context (request : get_classifier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_classifier_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetClassifiers = struct
  let error_to_string = function
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_classifiers_request) -> [])
      ~input_serializer:(fun (request : get_classifiers_request) ->
        Json_serializers.get_classifiers_request_to_yojson request)
      ~shape_name:"AWSGlue.GetClassifiers" ~service
      ~output_deserializer:Json_deserializers.get_classifiers_response_of_yojson ~error_deserializer

  let request context (request : get_classifiers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_classifiers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_classifiers_request) (output : get_classifiers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_classifiers_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetColumnStatisticsForPartition = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_column_statistics_for_partition_request) -> [])
      ~input_serializer:(fun (request : get_column_statistics_for_partition_request) ->
        Json_serializers.get_column_statistics_for_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.GetColumnStatisticsForPartition" ~service
      ~output_deserializer:Json_deserializers.get_column_statistics_for_partition_response_of_yojson
      ~error_deserializer

  let request context (request : get_column_statistics_for_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_column_statistics_for_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetColumnStatisticsForTable = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_column_statistics_for_table_request) -> [])
      ~input_serializer:(fun (request : get_column_statistics_for_table_request) ->
        Json_serializers.get_column_statistics_for_table_request_to_yojson request)
      ~shape_name:"AWSGlue.GetColumnStatisticsForTable" ~service
      ~output_deserializer:Json_deserializers.get_column_statistics_for_table_response_of_yojson
      ~error_deserializer

  let request context (request : get_column_statistics_for_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_column_statistics_for_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetColumnStatisticsTaskRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_column_statistics_task_run_request) -> [])
      ~input_serializer:(fun (request : get_column_statistics_task_run_request) ->
        Json_serializers.get_column_statistics_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.GetColumnStatisticsTaskRun" ~service
      ~output_deserializer:Json_deserializers.get_column_statistics_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : get_column_statistics_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_column_statistics_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetColumnStatisticsTaskRuns = struct
  let error_to_string = function
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_column_statistics_task_runs_request) -> [])
      ~input_serializer:(fun (request : get_column_statistics_task_runs_request) ->
        Json_serializers.get_column_statistics_task_runs_request_to_yojson request)
      ~shape_name:"AWSGlue.GetColumnStatisticsTaskRuns" ~service
      ~output_deserializer:Json_deserializers.get_column_statistics_task_runs_response_of_yojson
      ~error_deserializer

  let request context (request : get_column_statistics_task_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_column_statistics_task_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_column_statistics_task_runs_request)
          (output : get_column_statistics_task_runs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_column_statistics_task_runs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetColumnStatisticsTaskSettings = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_column_statistics_task_settings_request) -> [])
      ~input_serializer:(fun (request : get_column_statistics_task_settings_request) ->
        Json_serializers.get_column_statistics_task_settings_request_to_yojson request)
      ~shape_name:"AWSGlue.GetColumnStatisticsTaskSettings" ~service
      ~output_deserializer:Json_deserializers.get_column_statistics_task_settings_response_of_yojson
      ~error_deserializer

  let request context (request : get_column_statistics_task_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_column_statistics_task_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConnection = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_connection_request) -> [])
      ~input_serializer:(fun (request : get_connection_request) ->
        Json_serializers.get_connection_request_to_yojson request)
      ~shape_name:"AWSGlue.GetConnection" ~service
      ~output_deserializer:Json_deserializers.get_connection_response_of_yojson ~error_deserializer

  let request context (request : get_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConnections = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_connections_request) -> [])
      ~input_serializer:(fun (request : get_connections_request) ->
        Json_serializers.get_connections_request_to_yojson request)
      ~shape_name:"AWSGlue.GetConnections" ~service
      ~output_deserializer:Json_deserializers.get_connections_response_of_yojson ~error_deserializer

  let request context (request : get_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_connections_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_connections_request) (output : get_connections_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_connections_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetCrawler = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_crawler_request) -> [])
      ~input_serializer:(fun (request : get_crawler_request) ->
        Json_serializers.get_crawler_request_to_yojson request)
      ~shape_name:"AWSGlue.GetCrawler" ~service
      ~output_deserializer:Json_deserializers.get_crawler_response_of_yojson ~error_deserializer

  let request context (request : get_crawler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_crawler_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCrawlerMetrics = struct
  let error_to_string = function
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_crawler_metrics_request) -> [])
      ~input_serializer:(fun (request : get_crawler_metrics_request) ->
        Json_serializers.get_crawler_metrics_request_to_yojson request)
      ~shape_name:"AWSGlue.GetCrawlerMetrics" ~service
      ~output_deserializer:Json_deserializers.get_crawler_metrics_response_of_yojson
      ~error_deserializer

  let request context (request : get_crawler_metrics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_crawler_metrics_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_crawler_metrics_request) (output : get_crawler_metrics_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_crawler_metrics_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetCrawlers = struct
  let error_to_string = function
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_crawlers_request) -> [])
      ~input_serializer:(fun (request : get_crawlers_request) ->
        Json_serializers.get_crawlers_request_to_yojson request)
      ~shape_name:"AWSGlue.GetCrawlers" ~service
      ~output_deserializer:Json_deserializers.get_crawlers_response_of_yojson ~error_deserializer

  let request context (request : get_crawlers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_crawlers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_crawlers_request) (output : get_crawlers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_crawlers_request) = Smaws_Lib.Direct.pages context paginator input
end

module GetCustomEntityType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_custom_entity_type_request) -> [])
      ~input_serializer:(fun (request : get_custom_entity_type_request) ->
        Json_serializers.get_custom_entity_type_request_to_yojson request)
      ~shape_name:"AWSGlue.GetCustomEntityType" ~service
      ~output_deserializer:Json_deserializers.get_custom_entity_type_response_of_yojson
      ~error_deserializer

  let request context (request : get_custom_entity_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_custom_entity_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDashboardUrl = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationNotSupportedException _ -> "com.amazonaws.glue#OperationNotSupportedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_dashboard_url_request) -> [])
      ~input_serializer:(fun (request : get_dashboard_url_request) ->
        Json_serializers.get_dashboard_url_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDashboardUrl" ~service
      ~output_deserializer:Json_deserializers.get_dashboard_url_response_of_yojson
      ~error_deserializer

  let request context (request : get_dashboard_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_dashboard_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataCatalogEncryptionSettings = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_data_catalog_encryption_settings_request) -> [])
      ~input_serializer:(fun (request : get_data_catalog_encryption_settings_request) ->
        Json_serializers.get_data_catalog_encryption_settings_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDataCatalogEncryptionSettings" ~service
      ~output_deserializer:
        Json_deserializers.get_data_catalog_encryption_settings_response_of_yojson
      ~error_deserializer

  let request context (request : get_data_catalog_encryption_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_catalog_encryption_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataQualityModel = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_data_quality_model_request) -> [])
      ~input_serializer:(fun (request : get_data_quality_model_request) ->
        Json_serializers.get_data_quality_model_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDataQualityModel" ~service
      ~output_deserializer:Json_deserializers.get_data_quality_model_response_of_yojson
      ~error_deserializer

  let request context (request : get_data_quality_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_quality_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataQualityModelResult = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_data_quality_model_result_request) -> [])
      ~input_serializer:(fun (request : get_data_quality_model_result_request) ->
        Json_serializers.get_data_quality_model_result_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDataQualityModelResult" ~service
      ~output_deserializer:Json_deserializers.get_data_quality_model_result_response_of_yojson
      ~error_deserializer

  let request context (request : get_data_quality_model_result_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_quality_model_result_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataQualityResult = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_data_quality_result_request) -> [])
      ~input_serializer:(fun (request : get_data_quality_result_request) ->
        Json_serializers.get_data_quality_result_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDataQualityResult" ~service
      ~output_deserializer:Json_deserializers.get_data_quality_result_response_of_yojson
      ~error_deserializer

  let request context (request : get_data_quality_result_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_quality_result_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataQualityRuleRecommendationRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_data_quality_rule_recommendation_run_request) -> [])
      ~input_serializer:(fun (request : get_data_quality_rule_recommendation_run_request) ->
        Json_serializers.get_data_quality_rule_recommendation_run_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDataQualityRuleRecommendationRun" ~service
      ~output_deserializer:
        Json_deserializers.get_data_quality_rule_recommendation_run_response_of_yojson
      ~error_deserializer

  let request context (request : get_data_quality_rule_recommendation_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_quality_rule_recommendation_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataQualityRuleset = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_data_quality_ruleset_request) -> [])
      ~input_serializer:(fun (request : get_data_quality_ruleset_request) ->
        Json_serializers.get_data_quality_ruleset_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDataQualityRuleset" ~service
      ~output_deserializer:Json_deserializers.get_data_quality_ruleset_response_of_yojson
      ~error_deserializer

  let request context (request : get_data_quality_ruleset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_quality_ruleset_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataQualityRulesetEvaluationRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_data_quality_ruleset_evaluation_run_request) -> [])
      ~input_serializer:(fun (request : get_data_quality_ruleset_evaluation_run_request) ->
        Json_serializers.get_data_quality_ruleset_evaluation_run_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDataQualityRulesetEvaluationRun" ~service
      ~output_deserializer:
        Json_deserializers.get_data_quality_ruleset_evaluation_run_response_of_yojson
      ~error_deserializer

  let request context (request : get_data_quality_ruleset_evaluation_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_quality_ruleset_evaluation_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDatabase = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_database_request) -> [])
      ~input_serializer:(fun (request : get_database_request) ->
        Json_serializers.get_database_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDatabase" ~service
      ~output_deserializer:Json_deserializers.get_database_response_of_yojson ~error_deserializer

  let request context (request : get_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDatabases = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_databases_request) -> [])
      ~input_serializer:(fun (request : get_databases_request) ->
        Json_serializers.get_databases_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDatabases" ~service
      ~output_deserializer:Json_deserializers.get_databases_response_of_yojson ~error_deserializer

  let request context (request : get_databases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_databases_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_databases_request) (output : get_databases_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_databases_request) = Smaws_Lib.Direct.pages context paginator input
end

module GetDataflowGraph = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_dataflow_graph_request) -> [])
      ~input_serializer:(fun (request : get_dataflow_graph_request) ->
        Json_serializers.get_dataflow_graph_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDataflowGraph" ~service
      ~output_deserializer:Json_deserializers.get_dataflow_graph_response_of_yojson
      ~error_deserializer

  let request context (request : get_dataflow_graph_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_dataflow_graph_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDevEndpoint = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_dev_endpoint_request) -> [])
      ~input_serializer:(fun (request : get_dev_endpoint_request) ->
        Json_serializers.get_dev_endpoint_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDevEndpoint" ~service
      ~output_deserializer:Json_deserializers.get_dev_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : get_dev_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_dev_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDevEndpoints = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_dev_endpoints_request) -> [])
      ~input_serializer:(fun (request : get_dev_endpoints_request) ->
        Json_serializers.get_dev_endpoints_request_to_yojson request)
      ~shape_name:"AWSGlue.GetDevEndpoints" ~service
      ~output_deserializer:Json_deserializers.get_dev_endpoints_response_of_yojson
      ~error_deserializer

  let request context (request : get_dev_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_dev_endpoints_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_dev_endpoints_request) (output : get_dev_endpoints_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_dev_endpoints_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetEntityRecords = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_entity_records_request) -> [])
      ~input_serializer:(fun (request : get_entity_records_request) ->
        Json_serializers.get_entity_records_request_to_yojson request)
      ~shape_name:"AWSGlue.GetEntityRecords" ~service
      ~output_deserializer:Json_deserializers.get_entity_records_response_of_yojson
      ~error_deserializer

  let request context (request : get_entity_records_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_entity_records_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFormType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_form_type_request) -> [])
      ~input_serializer:(fun (request : get_form_type_request) ->
        Json_serializers.get_form_type_request_to_yojson request)
      ~shape_name:"AWSGlue.GetFormType" ~service
      ~output_deserializer:Json_deserializers.get_form_type_response_of_yojson ~error_deserializer

  let request context (request : get_form_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_form_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetGlossary = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_glossary_request) -> [])
      ~input_serializer:(fun (request : get_glossary_request) ->
        Json_serializers.get_glossary_request_to_yojson request)
      ~shape_name:"AWSGlue.GetGlossary" ~service
      ~output_deserializer:Json_deserializers.get_glossary_response_of_yojson ~error_deserializer

  let request context (request : get_glossary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_glossary_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetGlossaryTerm = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_glossary_term_request) -> [])
      ~input_serializer:(fun (request : get_glossary_term_request) ->
        Json_serializers.get_glossary_term_request_to_yojson request)
      ~shape_name:"AWSGlue.GetGlossaryTerm" ~service
      ~output_deserializer:Json_deserializers.get_glossary_term_response_of_yojson
      ~error_deserializer

  let request context (request : get_glossary_term_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_glossary_term_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetGlueIdentityCenterConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_glue_identity_center_configuration_request) -> [])
      ~input_serializer:(fun (request : get_glue_identity_center_configuration_request) ->
        Json_serializers.get_glue_identity_center_configuration_request_to_yojson request)
      ~shape_name:"AWSGlue.GetGlueIdentityCenterConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.get_glue_identity_center_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_glue_identity_center_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_glue_identity_center_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIntegrationResourceProperty = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.glue#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_integration_resource_property_request) -> [])
      ~input_serializer:(fun (request : get_integration_resource_property_request) ->
        Json_serializers.get_integration_resource_property_request_to_yojson request)
      ~shape_name:"AWSGlue.GetIntegrationResourceProperty" ~service
      ~output_deserializer:Json_deserializers.get_integration_resource_property_response_of_yojson
      ~error_deserializer

  let request context (request : get_integration_resource_property_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_integration_resource_property_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIntegrationTableProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.glue#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_integration_table_properties_request) -> [])
      ~input_serializer:(fun (request : get_integration_table_properties_request) ->
        Json_serializers.get_integration_table_properties_request_to_yojson request)
      ~shape_name:"AWSGlue.GetIntegrationTableProperties" ~service
      ~output_deserializer:Json_deserializers.get_integration_table_properties_response_of_yojson
      ~error_deserializer

  let request context (request : get_integration_table_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_integration_table_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetJob = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_job_request) -> [])
      ~input_serializer:(fun (request : get_job_request) ->
        Json_serializers.get_job_request_to_yojson request)
      ~shape_name:"AWSGlue.GetJob" ~service
      ~output_deserializer:Json_deserializers.get_job_response_of_yojson ~error_deserializer

  let request context (request : get_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetJobBookmark = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_job_bookmark_request) -> [])
      ~input_serializer:(fun (request : get_job_bookmark_request) ->
        Json_serializers.get_job_bookmark_request_to_yojson request)
      ~shape_name:"AWSGlue.GetJobBookmark" ~service
      ~output_deserializer:Json_deserializers.get_job_bookmark_response_of_yojson
      ~error_deserializer

  let request context (request : get_job_bookmark_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_job_bookmark_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetJobRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_job_run_request) -> [])
      ~input_serializer:(fun (request : get_job_run_request) ->
        Json_serializers.get_job_run_request_to_yojson request)
      ~shape_name:"AWSGlue.GetJobRun" ~service
      ~output_deserializer:Json_deserializers.get_job_run_response_of_yojson ~error_deserializer

  let request context (request : get_job_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_job_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetJobRuns = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_job_runs_request) -> [])
      ~input_serializer:(fun (request : get_job_runs_request) ->
        Json_serializers.get_job_runs_request_to_yojson request)
      ~shape_name:"AWSGlue.GetJobRuns" ~service
      ~output_deserializer:Json_deserializers.get_job_runs_response_of_yojson ~error_deserializer

  let request context (request : get_job_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_job_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_job_runs_request) (output : get_job_runs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_job_runs_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : get_job_runs_response) =
    match output.job_runs with Some items -> items | None -> []
end

module GetJobs = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_jobs_request) -> [])
      ~input_serializer:(fun (request : get_jobs_request) ->
        Json_serializers.get_jobs_request_to_yojson request)
      ~shape_name:"AWSGlue.GetJobs" ~service
      ~output_deserializer:Json_deserializers.get_jobs_response_of_yojson ~error_deserializer

  let request context (request : get_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_jobs_request) (output : get_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_jobs_request) = Smaws_Lib.Direct.pages context paginator input
  let items (output : get_jobs_response) = match output.jobs with Some items -> items | None -> []
end

module GetMLTaskRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ml_task_run_request) -> [])
      ~input_serializer:(fun (request : get_ml_task_run_request) ->
        Json_serializers.get_ml_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.GetMLTaskRun" ~service
      ~output_deserializer:Json_deserializers.get_ml_task_run_response_of_yojson ~error_deserializer

  let request context (request : get_ml_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ml_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMLTaskRuns = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ml_task_runs_request) -> [])
      ~input_serializer:(fun (request : get_ml_task_runs_request) ->
        Json_serializers.get_ml_task_runs_request_to_yojson request)
      ~shape_name:"AWSGlue.GetMLTaskRuns" ~service
      ~output_deserializer:Json_deserializers.get_ml_task_runs_response_of_yojson
      ~error_deserializer

  let request context (request : get_ml_task_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ml_task_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_ml_task_runs_request) (output : get_ml_task_runs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_ml_task_runs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetMLTransform = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ml_transform_request) -> [])
      ~input_serializer:(fun (request : get_ml_transform_request) ->
        Json_serializers.get_ml_transform_request_to_yojson request)
      ~shape_name:"AWSGlue.GetMLTransform" ~service
      ~output_deserializer:Json_deserializers.get_ml_transform_response_of_yojson
      ~error_deserializer

  let request context (request : get_ml_transform_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ml_transform_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMLTransforms = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ml_transforms_request) -> [])
      ~input_serializer:(fun (request : get_ml_transforms_request) ->
        Json_serializers.get_ml_transforms_request_to_yojson request)
      ~shape_name:"AWSGlue.GetMLTransforms" ~service
      ~output_deserializer:Json_deserializers.get_ml_transforms_response_of_yojson
      ~error_deserializer

  let request context (request : get_ml_transforms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ml_transforms_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_ml_transforms_request) (output : get_ml_transforms_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_ml_transforms_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetMapping = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_mapping_request) -> [])
      ~input_serializer:(fun (request : get_mapping_request) ->
        Json_serializers.get_mapping_request_to_yojson request)
      ~shape_name:"AWSGlue.GetMapping" ~service
      ~output_deserializer:Json_deserializers.get_mapping_response_of_yojson ~error_deserializer

  let request context (request : get_mapping_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_mapping_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMaterializedViewRefreshTaskRun = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_materialized_view_refresh_task_run_request) -> [])
      ~input_serializer:(fun (request : get_materialized_view_refresh_task_run_request) ->
        Json_serializers.get_materialized_view_refresh_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.GetMaterializedViewRefreshTaskRun" ~service
      ~output_deserializer:
        Json_deserializers.get_materialized_view_refresh_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : get_materialized_view_refresh_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_materialized_view_refresh_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPartition = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_partition_request) -> [])
      ~input_serializer:(fun (request : get_partition_request) ->
        Json_serializers.get_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.GetPartition" ~service
      ~output_deserializer:Json_deserializers.get_partition_response_of_yojson ~error_deserializer

  let request context (request : get_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPartitionIndexes = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_partition_indexes_request) -> [])
      ~input_serializer:(fun (request : get_partition_indexes_request) ->
        Json_serializers.get_partition_indexes_request_to_yojson request)
      ~shape_name:"AWSGlue.GetPartitionIndexes" ~service
      ~output_deserializer:Json_deserializers.get_partition_indexes_response_of_yojson
      ~error_deserializer

  let request context (request : get_partition_indexes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_partition_indexes_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_partition_indexes_request) (output : get_partition_indexes_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_partition_indexes_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_partition_indexes_response) =
    match output.partition_index_descriptor_list with Some items -> items | None -> []
end

module GetPartitions = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `InvalidStateException _ -> "com.amazonaws.glue#InvalidStateException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNotReadyException _ -> "com.amazonaws.glue#ResourceNotReadyException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_partitions_request) -> [])
      ~input_serializer:(fun (request : get_partitions_request) ->
        Json_serializers.get_partitions_request_to_yojson request)
      ~shape_name:"AWSGlue.GetPartitions" ~service
      ~output_deserializer:Json_deserializers.get_partitions_response_of_yojson ~error_deserializer

  let request context (request : get_partitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_partitions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_partitions_request) (output : get_partitions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_partitions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetPlan = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_plan_request) -> [])
      ~input_serializer:(fun (request : get_plan_request) ->
        Json_serializers.get_plan_request_to_yojson request)
      ~shape_name:"AWSGlue.GetPlan" ~service
      ~output_deserializer:Json_deserializers.get_plan_response_of_yojson ~error_deserializer

  let request context (request : get_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRegistry = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_registry_input) -> [])
      ~input_serializer:(fun (request : get_registry_input) ->
        Json_serializers.get_registry_input_to_yojson request)
      ~shape_name:"AWSGlue.GetRegistry" ~service
      ~output_deserializer:Json_deserializers.get_registry_response_of_yojson ~error_deserializer

  let request context (request : get_registry_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_registry_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcePolicies = struct
  let error_to_string = function
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_policies_request) -> [])
      ~input_serializer:(fun (request : get_resource_policies_request) ->
        Json_serializers.get_resource_policies_request_to_yojson request)
      ~shape_name:"AWSGlue.GetResourcePolicies" ~service
      ~output_deserializer:Json_deserializers.get_resource_policies_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_resource_policies_request) (output : get_resource_policies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_resource_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_resource_policies_response) =
    match output.get_resource_policies_response_list with Some items -> items | None -> []
end

module GetResourcePolicy = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_policy_request) -> [])
      ~input_serializer:(fun (request : get_resource_policy_request) ->
        Json_serializers.get_resource_policy_request_to_yojson request)
      ~shape_name:"AWSGlue.GetResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.get_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSchema = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_schema_input) -> [])
      ~input_serializer:(fun (request : get_schema_input) ->
        Json_serializers.get_schema_input_to_yojson request)
      ~shape_name:"AWSGlue.GetSchema" ~service
      ~output_deserializer:Json_deserializers.get_schema_response_of_yojson ~error_deserializer

  let request context (request : get_schema_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_schema_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSchemaByDefinition = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_schema_by_definition_input) -> [])
      ~input_serializer:(fun (request : get_schema_by_definition_input) ->
        Json_serializers.get_schema_by_definition_input_to_yojson request)
      ~shape_name:"AWSGlue.GetSchemaByDefinition" ~service
      ~output_deserializer:Json_deserializers.get_schema_by_definition_response_of_yojson
      ~error_deserializer

  let request context (request : get_schema_by_definition_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_schema_by_definition_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSchemaVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_schema_version_input) -> [])
      ~input_serializer:(fun (request : get_schema_version_input) ->
        Json_serializers.get_schema_version_input_to_yojson request)
      ~shape_name:"AWSGlue.GetSchemaVersion" ~service
      ~output_deserializer:Json_deserializers.get_schema_version_response_of_yojson
      ~error_deserializer

  let request context (request : get_schema_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_schema_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSchemaVersionsDiff = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_schema_versions_diff_input) -> [])
      ~input_serializer:(fun (request : get_schema_versions_diff_input) ->
        Json_serializers.get_schema_versions_diff_input_to_yojson request)
      ~shape_name:"AWSGlue.GetSchemaVersionsDiff" ~service
      ~output_deserializer:Json_deserializers.get_schema_versions_diff_response_of_yojson
      ~error_deserializer

  let request context (request : get_schema_versions_diff_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_schema_versions_diff_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSecurityConfiguration = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_security_configuration_request) -> [])
      ~input_serializer:(fun (request : get_security_configuration_request) ->
        Json_serializers.get_security_configuration_request_to_yojson request)
      ~shape_name:"AWSGlue.GetSecurityConfiguration" ~service
      ~output_deserializer:Json_deserializers.get_security_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : get_security_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_security_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSecurityConfigurations = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_security_configurations_request) -> [])
      ~input_serializer:(fun (request : get_security_configurations_request) ->
        Json_serializers.get_security_configurations_request_to_yojson request)
      ~shape_name:"AWSGlue.GetSecurityConfigurations" ~service
      ~output_deserializer:Json_deserializers.get_security_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : get_security_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_security_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_security_configurations_request)
          (output : get_security_configurations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_security_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_security_configurations_response) =
    match output.security_configurations with Some items -> items | None -> []
end

module GetSession = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_session_request) -> [])
      ~input_serializer:(fun (request : get_session_request) ->
        Json_serializers.get_session_request_to_yojson request)
      ~shape_name:"AWSGlue.GetSession" ~service
      ~output_deserializer:Json_deserializers.get_session_response_of_yojson ~error_deserializer

  let request context (request : get_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSessionEndpoint = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IllegalSessionStateException _ -> "com.amazonaws.glue#IllegalSessionStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationNotSupportedException _ -> "com.amazonaws.glue#OperationNotSupportedException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IllegalSessionStateException" ->
          `IllegalSessionStateException
            (Json_deserializers.illegal_session_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_session_endpoint_request) -> [])
      ~input_serializer:(fun (request : get_session_endpoint_request) ->
        Json_serializers.get_session_endpoint_request_to_yojson request)
      ~shape_name:"AWSGlue.GetSessionEndpoint" ~service
      ~output_deserializer:Json_deserializers.get_session_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : get_session_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_session_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetStatement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IllegalSessionStateException _ -> "com.amazonaws.glue#IllegalSessionStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IllegalSessionStateException" ->
          `IllegalSessionStateException
            (Json_deserializers.illegal_session_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_statement_request) -> [])
      ~input_serializer:(fun (request : get_statement_request) ->
        Json_serializers.get_statement_request_to_yojson request)
      ~shape_name:"AWSGlue.GetStatement" ~service
      ~output_deserializer:Json_deserializers.get_statement_response_of_yojson ~error_deserializer

  let request context (request : get_statement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_statement_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTable = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNotReadyException _ -> "com.amazonaws.glue#ResourceNotReadyException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_table_request) -> [])
      ~input_serializer:(fun (request : get_table_request) ->
        Json_serializers.get_table_request_to_yojson request)
      ~shape_name:"AWSGlue.GetTable" ~service
      ~output_deserializer:Json_deserializers.get_table_response_of_yojson ~error_deserializer

  let request context (request : get_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTableOptimizer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_table_optimizer_request) -> [])
      ~input_serializer:(fun (request : get_table_optimizer_request) ->
        Json_serializers.get_table_optimizer_request_to_yojson request)
      ~shape_name:"AWSGlue.GetTableOptimizer" ~service
      ~output_deserializer:Json_deserializers.get_table_optimizer_response_of_yojson
      ~error_deserializer

  let request context (request : get_table_optimizer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_table_optimizer_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTableVersion = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_table_version_request) -> [])
      ~input_serializer:(fun (request : get_table_version_request) ->
        Json_serializers.get_table_version_request_to_yojson request)
      ~shape_name:"AWSGlue.GetTableVersion" ~service
      ~output_deserializer:Json_deserializers.get_table_version_response_of_yojson
      ~error_deserializer

  let request context (request : get_table_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_table_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTableVersions = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_table_versions_request) -> [])
      ~input_serializer:(fun (request : get_table_versions_request) ->
        Json_serializers.get_table_versions_request_to_yojson request)
      ~shape_name:"AWSGlue.GetTableVersions" ~service
      ~output_deserializer:Json_deserializers.get_table_versions_response_of_yojson
      ~error_deserializer

  let request context (request : get_table_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_table_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_table_versions_request) (output : get_table_versions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_table_versions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetTables = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_tables_request) -> [])
      ~input_serializer:(fun (request : get_tables_request) ->
        Json_serializers.get_tables_request_to_yojson request)
      ~shape_name:"AWSGlue.GetTables" ~service
      ~output_deserializer:Json_deserializers.get_tables_response_of_yojson ~error_deserializer

  let request context (request : get_tables_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_tables_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_tables_request) (output : get_tables_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_tables_request) = Smaws_Lib.Direct.pages context paginator input
end

module GetTags = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_tags_request) -> [])
      ~input_serializer:(fun (request : get_tags_request) ->
        Json_serializers.get_tags_request_to_yojson request)
      ~shape_name:"AWSGlue.GetTags" ~service
      ~output_deserializer:Json_deserializers.get_tags_response_of_yojson ~error_deserializer

  let request context (request : get_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTrigger = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_trigger_request) -> [])
      ~input_serializer:(fun (request : get_trigger_request) ->
        Json_serializers.get_trigger_request_to_yojson request)
      ~shape_name:"AWSGlue.GetTrigger" ~service
      ~output_deserializer:Json_deserializers.get_trigger_response_of_yojson ~error_deserializer

  let request context (request : get_trigger_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_trigger_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTriggers = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_triggers_request) -> [])
      ~input_serializer:(fun (request : get_triggers_request) ->
        Json_serializers.get_triggers_request_to_yojson request)
      ~shape_name:"AWSGlue.GetTriggers" ~service
      ~output_deserializer:Json_deserializers.get_triggers_response_of_yojson ~error_deserializer

  let request context (request : get_triggers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_triggers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_triggers_request) (output : get_triggers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_triggers_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : get_triggers_response) =
    match output.triggers with Some items -> items | None -> []
end

module GetUnfilteredPartitionMetadata = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `PermissionTypeMismatchException _ -> "com.amazonaws.glue#PermissionTypeMismatchException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "PermissionTypeMismatchException" ->
          `PermissionTypeMismatchException
            (Json_deserializers.permission_type_mismatch_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_unfiltered_partition_metadata_request) -> [])
      ~input_serializer:(fun (request : get_unfiltered_partition_metadata_request) ->
        Json_serializers.get_unfiltered_partition_metadata_request_to_yojson request)
      ~shape_name:"AWSGlue.GetUnfilteredPartitionMetadata" ~service
      ~output_deserializer:Json_deserializers.get_unfiltered_partition_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : get_unfiltered_partition_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_unfiltered_partition_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUnfilteredPartitionsMetadata = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `PermissionTypeMismatchException _ -> "com.amazonaws.glue#PermissionTypeMismatchException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "PermissionTypeMismatchException" ->
          `PermissionTypeMismatchException
            (Json_deserializers.permission_type_mismatch_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_unfiltered_partitions_metadata_request) -> [])
      ~input_serializer:(fun (request : get_unfiltered_partitions_metadata_request) ->
        Json_serializers.get_unfiltered_partitions_metadata_request_to_yojson request)
      ~shape_name:"AWSGlue.GetUnfilteredPartitionsMetadata" ~service
      ~output_deserializer:Json_deserializers.get_unfiltered_partitions_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : get_unfiltered_partitions_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_unfiltered_partitions_metadata_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_unfiltered_partitions_metadata_request)
          (output : get_unfiltered_partitions_metadata_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_unfiltered_partitions_metadata_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetUnfilteredTableMetadata = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `PermissionTypeMismatchException _ -> "com.amazonaws.glue#PermissionTypeMismatchException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "PermissionTypeMismatchException" ->
          `PermissionTypeMismatchException
            (Json_deserializers.permission_type_mismatch_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_unfiltered_table_metadata_request) -> [])
      ~input_serializer:(fun (request : get_unfiltered_table_metadata_request) ->
        Json_serializers.get_unfiltered_table_metadata_request_to_yojson request)
      ~shape_name:"AWSGlue.GetUnfilteredTableMetadata" ~service
      ~output_deserializer:Json_deserializers.get_unfiltered_table_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : get_unfiltered_table_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_unfiltered_table_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUsageProfile = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationNotSupportedException _ -> "com.amazonaws.glue#OperationNotSupportedException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_usage_profile_request) -> [])
      ~input_serializer:(fun (request : get_usage_profile_request) ->
        Json_serializers.get_usage_profile_request_to_yojson request)
      ~shape_name:"AWSGlue.GetUsageProfile" ~service
      ~output_deserializer:Json_deserializers.get_usage_profile_response_of_yojson
      ~error_deserializer

  let request context (request : get_usage_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_usage_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUserDefinedFunction = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_user_defined_function_request) -> [])
      ~input_serializer:(fun (request : get_user_defined_function_request) ->
        Json_serializers.get_user_defined_function_request_to_yojson request)
      ~shape_name:"AWSGlue.GetUserDefinedFunction" ~service
      ~output_deserializer:Json_deserializers.get_user_defined_function_response_of_yojson
      ~error_deserializer

  let request context (request : get_user_defined_function_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_user_defined_function_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUserDefinedFunctions = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_user_defined_functions_request) -> [])
      ~input_serializer:(fun (request : get_user_defined_functions_request) ->
        Json_serializers.get_user_defined_functions_request_to_yojson request)
      ~shape_name:"AWSGlue.GetUserDefinedFunctions" ~service
      ~output_deserializer:Json_deserializers.get_user_defined_functions_response_of_yojson
      ~error_deserializer

  let request context (request : get_user_defined_functions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_user_defined_functions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_user_defined_functions_request)
          (output : get_user_defined_functions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_user_defined_functions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetWorkflow = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_workflow_request) -> [])
      ~input_serializer:(fun (request : get_workflow_request) ->
        Json_serializers.get_workflow_request_to_yojson request)
      ~shape_name:"AWSGlue.GetWorkflow" ~service
      ~output_deserializer:Json_deserializers.get_workflow_response_of_yojson ~error_deserializer

  let request context (request : get_workflow_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_workflow_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetWorkflowRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_workflow_run_request) -> [])
      ~input_serializer:(fun (request : get_workflow_run_request) ->
        Json_serializers.get_workflow_run_request_to_yojson request)
      ~shape_name:"AWSGlue.GetWorkflowRun" ~service
      ~output_deserializer:Json_deserializers.get_workflow_run_response_of_yojson
      ~error_deserializer

  let request context (request : get_workflow_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_workflow_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetWorkflowRunProperties = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_workflow_run_properties_request) -> [])
      ~input_serializer:(fun (request : get_workflow_run_properties_request) ->
        Json_serializers.get_workflow_run_properties_request_to_yojson request)
      ~shape_name:"AWSGlue.GetWorkflowRunProperties" ~service
      ~output_deserializer:Json_deserializers.get_workflow_run_properties_response_of_yojson
      ~error_deserializer

  let request context (request : get_workflow_run_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_workflow_run_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetWorkflowRuns = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_workflow_runs_request) -> [])
      ~input_serializer:(fun (request : get_workflow_runs_request) ->
        Json_serializers.get_workflow_runs_request_to_yojson request)
      ~shape_name:"AWSGlue.GetWorkflowRuns" ~service
      ~output_deserializer:Json_deserializers.get_workflow_runs_response_of_yojson
      ~error_deserializer

  let request context (request : get_workflow_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_workflow_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_workflow_runs_request) (output : get_workflow_runs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_workflow_runs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_workflow_runs_response) =
    match output.runs with Some items -> items | None -> []
end

module ImportCatalogToGlue = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_catalog_to_glue_request) -> [])
      ~input_serializer:(fun (request : import_catalog_to_glue_request) ->
        Json_serializers.import_catalog_to_glue_request_to_yojson request)
      ~shape_name:"AWSGlue.ImportCatalogToGlue" ~service
      ~output_deserializer:Json_deserializers.import_catalog_to_glue_response_of_yojson
      ~error_deserializer

  let request context (request : import_catalog_to_glue_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_catalog_to_glue_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAssetTypes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_asset_types_request) -> [])
      ~input_serializer:(fun (request : list_asset_types_request) ->
        Json_serializers.list_asset_types_request_to_yojson request)
      ~shape_name:"AWSGlue.ListAssetTypes" ~service
      ~output_deserializer:Json_deserializers.list_asset_types_response_of_yojson
      ~error_deserializer

  let request context (request : list_asset_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_asset_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_asset_types_request) (output : list_asset_types_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_asset_types_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_asset_types_response) =
    match output.items with Some items -> items | None -> []
end

module ListBlueprints = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_blueprints_request) -> [])
      ~input_serializer:(fun (request : list_blueprints_request) ->
        Json_serializers.list_blueprints_request_to_yojson request)
      ~shape_name:"AWSGlue.ListBlueprints" ~service
      ~output_deserializer:Json_deserializers.list_blueprints_response_of_yojson ~error_deserializer

  let request context (request : list_blueprints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_blueprints_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_blueprints_request) (output : list_blueprints_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_blueprints_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_blueprints_response) =
    match output.blueprints with Some items -> items | None -> []
end

module ListColumnStatisticsTaskRuns = struct
  let error_to_string = function
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_column_statistics_task_runs_request) -> [])
      ~input_serializer:(fun (request : list_column_statistics_task_runs_request) ->
        Json_serializers.list_column_statistics_task_runs_request_to_yojson request)
      ~shape_name:"AWSGlue.ListColumnStatisticsTaskRuns" ~service
      ~output_deserializer:Json_deserializers.list_column_statistics_task_runs_response_of_yojson
      ~error_deserializer

  let request context (request : list_column_statistics_task_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_column_statistics_task_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_column_statistics_task_runs_request)
          (output : list_column_statistics_task_runs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_column_statistics_task_runs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListConnectionTypes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_connection_types_request) -> [])
      ~input_serializer:(fun (request : list_connection_types_request) ->
        Json_serializers.list_connection_types_request_to_yojson request)
      ~shape_name:"AWSGlue.ListConnectionTypes" ~service
      ~output_deserializer:Json_deserializers.list_connection_types_response_of_yojson
      ~error_deserializer

  let request context (request : list_connection_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_connection_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_connection_types_request) (output : list_connection_types_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_connection_types_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_connection_types_response) =
    match output.connection_types with Some items -> items | None -> []
end

module ListCrawlers = struct
  let error_to_string = function
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_crawlers_request) -> [])
      ~input_serializer:(fun (request : list_crawlers_request) ->
        Json_serializers.list_crawlers_request_to_yojson request)
      ~shape_name:"AWSGlue.ListCrawlers" ~service
      ~output_deserializer:Json_deserializers.list_crawlers_response_of_yojson ~error_deserializer

  let request context (request : list_crawlers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_crawlers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_crawlers_request) (output : list_crawlers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_crawlers_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListCrawls = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_crawls_request) -> [])
      ~input_serializer:(fun (request : list_crawls_request) ->
        Json_serializers.list_crawls_request_to_yojson request)
      ~shape_name:"AWSGlue.ListCrawls" ~service
      ~output_deserializer:Json_deserializers.list_crawls_response_of_yojson ~error_deserializer

  let request context (request : list_crawls_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_crawls_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCustomEntityTypes = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_custom_entity_types_request) -> [])
      ~input_serializer:(fun (request : list_custom_entity_types_request) ->
        Json_serializers.list_custom_entity_types_request_to_yojson request)
      ~shape_name:"AWSGlue.ListCustomEntityTypes" ~service
      ~output_deserializer:Json_deserializers.list_custom_entity_types_response_of_yojson
      ~error_deserializer

  let request context (request : list_custom_entity_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_custom_entity_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_custom_entity_types_request)
          (output : list_custom_entity_types_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_custom_entity_types_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDataQualityResults = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_data_quality_results_request) -> [])
      ~input_serializer:(fun (request : list_data_quality_results_request) ->
        Json_serializers.list_data_quality_results_request_to_yojson request)
      ~shape_name:"AWSGlue.ListDataQualityResults" ~service
      ~output_deserializer:Json_deserializers.list_data_quality_results_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_quality_results_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_quality_results_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_data_quality_results_request)
          (output : list_data_quality_results_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_data_quality_results_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDataQualityRuleRecommendationRuns = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_data_quality_rule_recommendation_runs_request) -> [])
      ~input_serializer:(fun (request : list_data_quality_rule_recommendation_runs_request) ->
        Json_serializers.list_data_quality_rule_recommendation_runs_request_to_yojson request)
      ~shape_name:"AWSGlue.ListDataQualityRuleRecommendationRuns" ~service
      ~output_deserializer:
        Json_deserializers.list_data_quality_rule_recommendation_runs_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_quality_rule_recommendation_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_quality_rule_recommendation_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_data_quality_rule_recommendation_runs_request)
          (output : list_data_quality_rule_recommendation_runs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_data_quality_rule_recommendation_runs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDataQualityRulesetEvaluationRuns = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_data_quality_ruleset_evaluation_runs_request) -> [])
      ~input_serializer:(fun (request : list_data_quality_ruleset_evaluation_runs_request) ->
        Json_serializers.list_data_quality_ruleset_evaluation_runs_request_to_yojson request)
      ~shape_name:"AWSGlue.ListDataQualityRulesetEvaluationRuns" ~service
      ~output_deserializer:
        Json_deserializers.list_data_quality_ruleset_evaluation_runs_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_quality_ruleset_evaluation_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_quality_ruleset_evaluation_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_data_quality_ruleset_evaluation_runs_request)
          (output : list_data_quality_ruleset_evaluation_runs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_data_quality_ruleset_evaluation_runs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDataQualityRulesets = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_data_quality_rulesets_request) -> [])
      ~input_serializer:(fun (request : list_data_quality_rulesets_request) ->
        Json_serializers.list_data_quality_rulesets_request_to_yojson request)
      ~shape_name:"AWSGlue.ListDataQualityRulesets" ~service
      ~output_deserializer:Json_deserializers.list_data_quality_rulesets_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_quality_rulesets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_quality_rulesets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_data_quality_rulesets_request)
          (output : list_data_quality_rulesets_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_data_quality_rulesets_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDataQualityStatisticAnnotations = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_data_quality_statistic_annotations_request) -> [])
      ~input_serializer:(fun (request : list_data_quality_statistic_annotations_request) ->
        Json_serializers.list_data_quality_statistic_annotations_request_to_yojson request)
      ~shape_name:"AWSGlue.ListDataQualityStatisticAnnotations" ~service
      ~output_deserializer:
        Json_deserializers.list_data_quality_statistic_annotations_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_quality_statistic_annotations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_quality_statistic_annotations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDataQualityStatistics = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_data_quality_statistics_request) -> [])
      ~input_serializer:(fun (request : list_data_quality_statistics_request) ->
        Json_serializers.list_data_quality_statistics_request_to_yojson request)
      ~shape_name:"AWSGlue.ListDataQualityStatistics" ~service
      ~output_deserializer:Json_deserializers.list_data_quality_statistics_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_quality_statistics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_quality_statistics_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDevEndpoints = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_dev_endpoints_request) -> [])
      ~input_serializer:(fun (request : list_dev_endpoints_request) ->
        Json_serializers.list_dev_endpoints_request_to_yojson request)
      ~shape_name:"AWSGlue.ListDevEndpoints" ~service
      ~output_deserializer:Json_deserializers.list_dev_endpoints_response_of_yojson
      ~error_deserializer

  let request context (request : list_dev_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dev_endpoints_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_dev_endpoints_request) (output : list_dev_endpoints_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_dev_endpoints_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListEntities = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_entities_request) -> [])
      ~input_serializer:(fun (request : list_entities_request) ->
        Json_serializers.list_entities_request_to_yojson request)
      ~shape_name:"AWSGlue.ListEntities" ~service
      ~output_deserializer:Json_deserializers.list_entities_response_of_yojson ~error_deserializer

  let request context (request : list_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_entities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_entities_request) (output : list_entities_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_entities_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_entities_response) =
    match output.entities with Some items -> items | None -> []
end

module ListFormTypes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_form_types_request) -> [])
      ~input_serializer:(fun (request : list_form_types_request) ->
        Json_serializers.list_form_types_request_to_yojson request)
      ~shape_name:"AWSGlue.ListFormTypes" ~service
      ~output_deserializer:Json_deserializers.list_form_types_response_of_yojson ~error_deserializer

  let request context (request : list_form_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_form_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_form_types_request) (output : list_form_types_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_form_types_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_form_types_response) =
    match Some output.items with Some items -> items | None -> []
end

module ListGlossaries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_glossaries_request) -> [])
      ~input_serializer:(fun (request : list_glossaries_request) ->
        Json_serializers.list_glossaries_request_to_yojson request)
      ~shape_name:"AWSGlue.ListGlossaries" ~service
      ~output_deserializer:Json_deserializers.list_glossaries_response_of_yojson ~error_deserializer

  let request context (request : list_glossaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_glossaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_glossaries_request) (output : list_glossaries_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_glossaries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_glossaries_response) =
    match output.items with Some items -> items | None -> []
end

module ListGlossaryTerms = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_glossary_terms_request) -> [])
      ~input_serializer:(fun (request : list_glossary_terms_request) ->
        Json_serializers.list_glossary_terms_request_to_yojson request)
      ~shape_name:"AWSGlue.ListGlossaryTerms" ~service
      ~output_deserializer:Json_deserializers.list_glossary_terms_response_of_yojson
      ~error_deserializer

  let request context (request : list_glossary_terms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_glossary_terms_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_glossary_terms_request) (output : list_glossary_terms_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_glossary_terms_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_glossary_terms_response) =
    match output.items with Some items -> items | None -> []
end

module ListIntegrationResourceProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.glue#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_integration_resource_properties_request) -> [])
      ~input_serializer:(fun (request : list_integration_resource_properties_request) ->
        Json_serializers.list_integration_resource_properties_request_to_yojson request)
      ~shape_name:"AWSGlue.ListIntegrationResourceProperties" ~service
      ~output_deserializer:
        Json_deserializers.list_integration_resource_properties_response_of_yojson
      ~error_deserializer

  let request context (request : list_integration_resource_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_integration_resource_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListIterableForms = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_iterable_forms_request) -> [])
      ~input_serializer:(fun (request : list_iterable_forms_request) ->
        Json_serializers.list_iterable_forms_request_to_yojson request)
      ~shape_name:"AWSGlue.ListIterableForms" ~service
      ~output_deserializer:Json_deserializers.list_iterable_forms_response_of_yojson
      ~error_deserializer

  let request context (request : list_iterable_forms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_iterable_forms_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_iterable_forms_request) (output : list_iterable_forms_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_iterable_forms_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_iterable_forms_response) =
    match output.items with Some items -> items | None -> []
end

module ListJobs = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_jobs_request) -> [])
      ~input_serializer:(fun (request : list_jobs_request) ->
        Json_serializers.list_jobs_request_to_yojson request)
      ~shape_name:"AWSGlue.ListJobs" ~service
      ~output_deserializer:Json_deserializers.list_jobs_response_of_yojson ~error_deserializer

  let request context (request : list_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_jobs_request) (output : list_jobs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_jobs_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_jobs_response) =
    match output.job_names with Some items -> items | None -> []
end

module ListMLTransforms = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_ml_transforms_request) -> [])
      ~input_serializer:(fun (request : list_ml_transforms_request) ->
        Json_serializers.list_ml_transforms_request_to_yojson request)
      ~shape_name:"AWSGlue.ListMLTransforms" ~service
      ~output_deserializer:Json_deserializers.list_ml_transforms_response_of_yojson
      ~error_deserializer

  let request context (request : list_ml_transforms_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_ml_transforms_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_ml_transforms_request) (output : list_ml_transforms_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_ml_transforms_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListMaterializedViewRefreshTaskRuns = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_materialized_view_refresh_task_runs_request) -> [])
      ~input_serializer:(fun (request : list_materialized_view_refresh_task_runs_request) ->
        Json_serializers.list_materialized_view_refresh_task_runs_request_to_yojson request)
      ~shape_name:"AWSGlue.ListMaterializedViewRefreshTaskRuns" ~service
      ~output_deserializer:
        Json_deserializers.list_materialized_view_refresh_task_runs_response_of_yojson
      ~error_deserializer

  let request context (request : list_materialized_view_refresh_task_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_materialized_view_refresh_task_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_materialized_view_refresh_task_runs_request)
          (output : list_materialized_view_refresh_task_runs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_materialized_view_refresh_task_runs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_materialized_view_refresh_task_runs_response) =
    match output.materialized_view_refresh_task_runs with Some items -> items | None -> []
end

module ListRegistries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_registries_input) -> [])
      ~input_serializer:(fun (request : list_registries_input) ->
        Json_serializers.list_registries_input_to_yojson request)
      ~shape_name:"AWSGlue.ListRegistries" ~service
      ~output_deserializer:Json_deserializers.list_registries_response_of_yojson ~error_deserializer

  let request context (request : list_registries_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_registries_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_registries_input) (output : list_registries_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_registries_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_registries_response) =
    match output.registries with Some items -> items | None -> []
end

module ListSchemaVersions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_schema_versions_input) -> [])
      ~input_serializer:(fun (request : list_schema_versions_input) ->
        Json_serializers.list_schema_versions_input_to_yojson request)
      ~shape_name:"AWSGlue.ListSchemaVersions" ~service
      ~output_deserializer:Json_deserializers.list_schema_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_schema_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_schema_versions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_schema_versions_input) (output : list_schema_versions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_schema_versions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_schema_versions_response) =
    match output.schemas with Some items -> items | None -> []
end

module ListSchemas = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_schemas_input) -> [])
      ~input_serializer:(fun (request : list_schemas_input) ->
        Json_serializers.list_schemas_input_to_yojson request)
      ~shape_name:"AWSGlue.ListSchemas" ~service
      ~output_deserializer:Json_deserializers.list_schemas_response_of_yojson ~error_deserializer

  let request context (request : list_schemas_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_schemas_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_schemas_input) (output : list_schemas_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_schemas_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_schemas_response) =
    match output.schemas with Some items -> items | None -> []
end

module ListSessions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_sessions_request) -> [])
      ~input_serializer:(fun (request : list_sessions_request) ->
        Json_serializers.list_sessions_request_to_yojson request)
      ~shape_name:"AWSGlue.ListSessions" ~service
      ~output_deserializer:Json_deserializers.list_sessions_response_of_yojson ~error_deserializer

  let request context (request : list_sessions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sessions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_sessions_request) (output : list_sessions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_sessions_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListStatements = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IllegalSessionStateException _ -> "com.amazonaws.glue#IllegalSessionStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IllegalSessionStateException" ->
          `IllegalSessionStateException
            (Json_deserializers.illegal_session_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_statements_request) -> [])
      ~input_serializer:(fun (request : list_statements_request) ->
        Json_serializers.list_statements_request_to_yojson request)
      ~shape_name:"AWSGlue.ListStatements" ~service
      ~output_deserializer:Json_deserializers.list_statements_response_of_yojson ~error_deserializer

  let request context (request : list_statements_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_statements_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTableOptimizerRuns = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_table_optimizer_runs_request) -> [])
      ~input_serializer:(fun (request : list_table_optimizer_runs_request) ->
        Json_serializers.list_table_optimizer_runs_request_to_yojson request)
      ~shape_name:"AWSGlue.ListTableOptimizerRuns" ~service
      ~output_deserializer:Json_deserializers.list_table_optimizer_runs_response_of_yojson
      ~error_deserializer

  let request context (request : list_table_optimizer_runs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_table_optimizer_runs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_table_optimizer_runs_request)
          (output : list_table_optimizer_runs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_table_optimizer_runs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_table_optimizer_runs_response) =
    match output.table_optimizer_runs with Some items -> items | None -> []
end

module ListTriggers = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_triggers_request) -> [])
      ~input_serializer:(fun (request : list_triggers_request) ->
        Json_serializers.list_triggers_request_to_yojson request)
      ~shape_name:"AWSGlue.ListTriggers" ~service
      ~output_deserializer:Json_deserializers.list_triggers_response_of_yojson ~error_deserializer

  let request context (request : list_triggers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_triggers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_triggers_request) (output : list_triggers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_triggers_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_triggers_response) =
    match output.trigger_names with Some items -> items | None -> []
end

module ListUsageProfiles = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationNotSupportedException _ -> "com.amazonaws.glue#OperationNotSupportedException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_usage_profiles_request) -> [])
      ~input_serializer:(fun (request : list_usage_profiles_request) ->
        Json_serializers.list_usage_profiles_request_to_yojson request)
      ~shape_name:"AWSGlue.ListUsageProfiles" ~service
      ~output_deserializer:Json_deserializers.list_usage_profiles_response_of_yojson
      ~error_deserializer

  let request context (request : list_usage_profiles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_usage_profiles_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_usage_profiles_request) (output : list_usage_profiles_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_usage_profiles_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_usage_profiles_response) =
    match output.profiles with Some items -> items | None -> []
end

module ListWorkflows = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_workflows_request) -> [])
      ~input_serializer:(fun (request : list_workflows_request) ->
        Json_serializers.list_workflows_request_to_yojson request)
      ~shape_name:"AWSGlue.ListWorkflows" ~service
      ~output_deserializer:Json_deserializers.list_workflows_response_of_yojson ~error_deserializer

  let request context (request : list_workflows_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_workflows_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_workflows_request) (output : list_workflows_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_workflows_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_workflows_response) =
    match output.workflows with Some items -> items | None -> []
end

module ModifyIntegration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IntegrationConflictOperationFault _ -> "com.amazonaws.glue#IntegrationConflictOperationFault"
    | `IntegrationNotFoundFault _ -> "com.amazonaws.glue#IntegrationNotFoundFault"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `InvalidIntegrationStateFault _ -> "com.amazonaws.glue#InvalidIntegrationStateFault"
    | `InvalidStateException _ -> "com.amazonaws.glue#InvalidStateException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IntegrationConflictOperationFault" ->
          `IntegrationConflictOperationFault
            (Json_deserializers.integration_conflict_operation_fault_of_yojson tree path)
      | _, "IntegrationNotFoundFault" ->
          `IntegrationNotFoundFault
            (Json_deserializers.integration_not_found_fault_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidIntegrationStateFault" ->
          `InvalidIntegrationStateFault
            (Json_deserializers.invalid_integration_state_fault_of_yojson tree path)
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : modify_integration_request) -> [])
      ~input_serializer:(fun (request : modify_integration_request) ->
        Json_serializers.modify_integration_request_to_yojson request)
      ~shape_name:"AWSGlue.ModifyIntegration" ~service
      ~output_deserializer:Json_deserializers.modify_integration_response_of_yojson
      ~error_deserializer

  let request context (request : modify_integration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_integration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAsset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_asset_request) -> [])
      ~input_serializer:(fun (request : put_asset_request) ->
        Json_serializers.put_asset_request_to_yojson request)
      ~shape_name:"AWSGlue.PutAsset" ~service
      ~output_deserializer:Json_deserializers.put_asset_response_of_yojson ~error_deserializer

  let request context (request : put_asset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_asset_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAssetType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_asset_type_request) -> [])
      ~input_serializer:(fun (request : put_asset_type_request) ->
        Json_serializers.put_asset_type_request_to_yojson request)
      ~shape_name:"AWSGlue.PutAssetType" ~service
      ~output_deserializer:Json_deserializers.put_asset_type_response_of_yojson ~error_deserializer

  let request context (request : put_asset_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_asset_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAttachment = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_attachment_request) -> [])
      ~input_serializer:(fun (request : put_attachment_request) ->
        Json_serializers.put_attachment_request_to_yojson request)
      ~shape_name:"AWSGlue.PutAttachment" ~service
      ~output_deserializer:Json_deserializers.put_attachment_response_of_yojson ~error_deserializer

  let request context (request : put_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutDataCatalogEncryptionSettings = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_data_catalog_encryption_settings_request) -> [])
      ~input_serializer:(fun (request : put_data_catalog_encryption_settings_request) ->
        Json_serializers.put_data_catalog_encryption_settings_request_to_yojson request)
      ~shape_name:"AWSGlue.PutDataCatalogEncryptionSettings" ~service
      ~output_deserializer:
        Json_deserializers.put_data_catalog_encryption_settings_response_of_yojson
      ~error_deserializer

  let request context (request : put_data_catalog_encryption_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_data_catalog_encryption_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutDataQualityProfileAnnotation = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_data_quality_profile_annotation_request) -> [])
      ~input_serializer:(fun (request : put_data_quality_profile_annotation_request) ->
        Json_serializers.put_data_quality_profile_annotation_request_to_yojson request)
      ~shape_name:"AWSGlue.PutDataQualityProfileAnnotation" ~service
      ~output_deserializer:Json_deserializers.put_data_quality_profile_annotation_response_of_yojson
      ~error_deserializer

  let request context (request : put_data_quality_profile_annotation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_data_quality_profile_annotation_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutFormType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_form_type_request) -> [])
      ~input_serializer:(fun (request : put_form_type_request) ->
        Json_serializers.put_form_type_request_to_yojson request)
      ~shape_name:"AWSGlue.PutFormType" ~service
      ~output_deserializer:Json_deserializers.put_form_type_response_of_yojson ~error_deserializer

  let request context (request : put_form_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_form_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `ConditionCheckFailureException _ -> "com.amazonaws.glue#ConditionCheckFailureException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConditionCheckFailureException" ->
          `ConditionCheckFailureException
            (Json_deserializers.condition_check_failure_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resource_policy_request) -> [])
      ~input_serializer:(fun (request : put_resource_policy_request) ->
        Json_serializers.put_resource_policy_request_to_yojson request)
      ~shape_name:"AWSGlue.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutSchemaVersionMetadata = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_schema_version_metadata_input) -> [])
      ~input_serializer:(fun (request : put_schema_version_metadata_input) ->
        Json_serializers.put_schema_version_metadata_input_to_yojson request)
      ~shape_name:"AWSGlue.PutSchemaVersionMetadata" ~service
      ~output_deserializer:Json_deserializers.put_schema_version_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : put_schema_version_metadata_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_schema_version_metadata_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutWorkflowRunProperties = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_workflow_run_properties_request) -> [])
      ~input_serializer:(fun (request : put_workflow_run_properties_request) ->
        Json_serializers.put_workflow_run_properties_request_to_yojson request)
      ~shape_name:"AWSGlue.PutWorkflowRunProperties" ~service
      ~output_deserializer:Json_deserializers.put_workflow_run_properties_response_of_yojson
      ~error_deserializer

  let request context (request : put_workflow_run_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_workflow_run_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module QuerySchemaVersionMetadata = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : query_schema_version_metadata_input) -> [])
      ~input_serializer:(fun (request : query_schema_version_metadata_input) ->
        Json_serializers.query_schema_version_metadata_input_to_yojson request)
      ~shape_name:"AWSGlue.QuerySchemaVersionMetadata" ~service
      ~output_deserializer:Json_deserializers.query_schema_version_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : query_schema_version_metadata_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : query_schema_version_metadata_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterConnectionType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_connection_type_request) -> [])
      ~input_serializer:(fun (request : register_connection_type_request) ->
        Json_serializers.register_connection_type_request_to_yojson request)
      ~shape_name:"AWSGlue.RegisterConnectionType" ~service
      ~output_deserializer:Json_deserializers.register_connection_type_response_of_yojson
      ~error_deserializer

  let request context (request : register_connection_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_connection_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterSchemaVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : register_schema_version_input) -> [])
      ~input_serializer:(fun (request : register_schema_version_input) ->
        Json_serializers.register_schema_version_input_to_yojson request)
      ~shape_name:"AWSGlue.RegisterSchemaVersion" ~service
      ~output_deserializer:Json_deserializers.register_schema_version_response_of_yojson
      ~error_deserializer

  let request context (request : register_schema_version_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_schema_version_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveSchemaVersionMetadata = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : remove_schema_version_metadata_input) -> [])
      ~input_serializer:(fun (request : remove_schema_version_metadata_input) ->
        Json_serializers.remove_schema_version_metadata_input_to_yojson request)
      ~shape_name:"AWSGlue.RemoveSchemaVersionMetadata" ~service
      ~output_deserializer:Json_deserializers.remove_schema_version_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : remove_schema_version_metadata_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_schema_version_metadata_input) =
    Smaws_Lib.Direct.call context operation request
end

module ResetJobBookmark = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reset_job_bookmark_request) -> [])
      ~input_serializer:(fun (request : reset_job_bookmark_request) ->
        Json_serializers.reset_job_bookmark_request_to_yojson request)
      ~shape_name:"AWSGlue.ResetJobBookmark" ~service
      ~output_deserializer:Json_deserializers.reset_job_bookmark_response_of_yojson
      ~error_deserializer

  let request context (request : reset_job_bookmark_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_job_bookmark_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResumeWorkflowRun = struct
  let error_to_string = function
    | `ConcurrentRunsExceededException _ -> "com.amazonaws.glue#ConcurrentRunsExceededException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IllegalWorkflowStateException _ -> "com.amazonaws.glue#IllegalWorkflowStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentRunsExceededException" ->
          `ConcurrentRunsExceededException
            (Json_deserializers.concurrent_runs_exceeded_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IllegalWorkflowStateException" ->
          `IllegalWorkflowStateException
            (Json_deserializers.illegal_workflow_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : resume_workflow_run_request) -> [])
      ~input_serializer:(fun (request : resume_workflow_run_request) ->
        Json_serializers.resume_workflow_run_request_to_yojson request)
      ~shape_name:"AWSGlue.ResumeWorkflowRun" ~service
      ~output_deserializer:Json_deserializers.resume_workflow_run_response_of_yojson
      ~error_deserializer

  let request context (request : resume_workflow_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resume_workflow_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module RunStatement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IllegalSessionStateException _ -> "com.amazonaws.glue#IllegalSessionStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationNotSupportedException _ -> "com.amazonaws.glue#OperationNotSupportedException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | `SessionBusyException _ -> "com.amazonaws.glue#SessionBusyException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IllegalSessionStateException" ->
          `IllegalSessionStateException
            (Json_deserializers.illegal_session_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _, "SessionBusyException" ->
          `SessionBusyException (Json_deserializers.session_busy_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : run_statement_request) -> [])
      ~input_serializer:(fun (request : run_statement_request) ->
        Json_serializers.run_statement_request_to_yojson request)
      ~shape_name:"AWSGlue.RunStatement" ~service
      ~output_deserializer:Json_deserializers.run_statement_response_of_yojson ~error_deserializer

  let request context (request : run_statement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : run_statement_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchAssets = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_assets_input) -> [])
      ~input_serializer:(fun (request : search_assets_input) ->
        Json_serializers.search_assets_input_to_yojson request)
      ~shape_name:"AWSGlue.SearchAssets" ~service
      ~output_deserializer:Json_deserializers.search_assets_output_of_yojson ~error_deserializer

  let request context (request : search_assets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_assets_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_assets_input) (output : search_assets_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_assets_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : search_assets_output) =
    match output.items with Some items -> items | None -> []
end

module SearchTables = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : search_tables_request) -> [])
      ~input_serializer:(fun (request : search_tables_request) ->
        Json_serializers.search_tables_request_to_yojson request)
      ~shape_name:"AWSGlue.SearchTables" ~service
      ~output_deserializer:Json_deserializers.search_tables_response_of_yojson ~error_deserializer

  let request context (request : search_tables_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_tables_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : search_tables_request) (output : search_tables_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : search_tables_request) = Smaws_Lib.Direct.pages context paginator input
end

module StartBlueprintRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IllegalBlueprintStateException _ -> "com.amazonaws.glue#IllegalBlueprintStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IllegalBlueprintStateException" ->
          `IllegalBlueprintStateException
            (Json_deserializers.illegal_blueprint_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_blueprint_run_request) -> [])
      ~input_serializer:(fun (request : start_blueprint_run_request) ->
        Json_serializers.start_blueprint_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartBlueprintRun" ~service
      ~output_deserializer:Json_deserializers.start_blueprint_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_blueprint_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_blueprint_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartColumnStatisticsTaskRun = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ColumnStatisticsTaskRunningException _ ->
        "com.amazonaws.glue#ColumnStatisticsTaskRunningException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ColumnStatisticsTaskRunningException" ->
          `ColumnStatisticsTaskRunningException
            (Json_deserializers.column_statistics_task_running_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_column_statistics_task_run_request) -> [])
      ~input_serializer:(fun (request : start_column_statistics_task_run_request) ->
        Json_serializers.start_column_statistics_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartColumnStatisticsTaskRun" ~service
      ~output_deserializer:Json_deserializers.start_column_statistics_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_column_statistics_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_column_statistics_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartColumnStatisticsTaskRunSchedule = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_column_statistics_task_run_schedule_request) -> [])
      ~input_serializer:(fun (request : start_column_statistics_task_run_schedule_request) ->
        Json_serializers.start_column_statistics_task_run_schedule_request_to_yojson request)
      ~shape_name:"AWSGlue.StartColumnStatisticsTaskRunSchedule" ~service
      ~output_deserializer:
        Json_deserializers.start_column_statistics_task_run_schedule_response_of_yojson
      ~error_deserializer

  let request context (request : start_column_statistics_task_run_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_column_statistics_task_run_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartCrawler = struct
  let error_to_string = function
    | `CrawlerRunningException _ -> "com.amazonaws.glue#CrawlerRunningException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CrawlerRunningException" ->
          `CrawlerRunningException
            (Json_deserializers.crawler_running_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_crawler_request) -> [])
      ~input_serializer:(fun (request : start_crawler_request) ->
        Json_serializers.start_crawler_request_to_yojson request)
      ~shape_name:"AWSGlue.StartCrawler" ~service
      ~output_deserializer:Json_deserializers.start_crawler_response_of_yojson ~error_deserializer

  let request context (request : start_crawler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_crawler_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartCrawlerSchedule = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `NoScheduleException _ -> "com.amazonaws.glue#NoScheduleException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `SchedulerRunningException _ -> "com.amazonaws.glue#SchedulerRunningException"
    | `SchedulerTransitioningException _ -> "com.amazonaws.glue#SchedulerTransitioningException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "NoScheduleException" ->
          `NoScheduleException (Json_deserializers.no_schedule_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "SchedulerRunningException" ->
          `SchedulerRunningException
            (Json_deserializers.scheduler_running_exception_of_yojson tree path)
      | _, "SchedulerTransitioningException" ->
          `SchedulerTransitioningException
            (Json_deserializers.scheduler_transitioning_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_crawler_schedule_request) -> [])
      ~input_serializer:(fun (request : start_crawler_schedule_request) ->
        Json_serializers.start_crawler_schedule_request_to_yojson request)
      ~shape_name:"AWSGlue.StartCrawlerSchedule" ~service
      ~output_deserializer:Json_deserializers.start_crawler_schedule_response_of_yojson
      ~error_deserializer

  let request context (request : start_crawler_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_crawler_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDataQualityRuleRecommendationRun = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_data_quality_rule_recommendation_run_request) -> [])
      ~input_serializer:(fun (request : start_data_quality_rule_recommendation_run_request) ->
        Json_serializers.start_data_quality_rule_recommendation_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartDataQualityRuleRecommendationRun" ~service
      ~output_deserializer:
        Json_deserializers.start_data_quality_rule_recommendation_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_data_quality_rule_recommendation_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_data_quality_rule_recommendation_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDataQualityRulesetEvaluationRun = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_data_quality_ruleset_evaluation_run_request) -> [])
      ~input_serializer:(fun (request : start_data_quality_ruleset_evaluation_run_request) ->
        Json_serializers.start_data_quality_ruleset_evaluation_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartDataQualityRulesetEvaluationRun" ~service
      ~output_deserializer:
        Json_deserializers.start_data_quality_ruleset_evaluation_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_data_quality_ruleset_evaluation_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_data_quality_ruleset_evaluation_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartExportLabelsTaskRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_export_labels_task_run_request) -> [])
      ~input_serializer:(fun (request : start_export_labels_task_run_request) ->
        Json_serializers.start_export_labels_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartExportLabelsTaskRun" ~service
      ~output_deserializer:Json_deserializers.start_export_labels_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_export_labels_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_export_labels_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartImportLabelsTaskRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_import_labels_task_run_request) -> [])
      ~input_serializer:(fun (request : start_import_labels_task_run_request) ->
        Json_serializers.start_import_labels_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartImportLabelsTaskRun" ~service
      ~output_deserializer:Json_deserializers.start_import_labels_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_import_labels_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_import_labels_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartJobRun = struct
  let error_to_string = function
    | `ConcurrentRunsExceededException _ -> "com.amazonaws.glue#ConcurrentRunsExceededException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentRunsExceededException" ->
          `ConcurrentRunsExceededException
            (Json_deserializers.concurrent_runs_exceeded_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_job_run_request) -> [])
      ~input_serializer:(fun (request : start_job_run_request) ->
        Json_serializers.start_job_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartJobRun" ~service
      ~output_deserializer:Json_deserializers.start_job_run_response_of_yojson ~error_deserializer

  let request context (request : start_job_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_job_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartMLEvaluationTaskRun = struct
  let error_to_string = function
    | `ConcurrentRunsExceededException _ -> "com.amazonaws.glue#ConcurrentRunsExceededException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `MLTransformNotReadyException _ -> "com.amazonaws.glue#MLTransformNotReadyException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentRunsExceededException" ->
          `ConcurrentRunsExceededException
            (Json_deserializers.concurrent_runs_exceeded_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "MLTransformNotReadyException" ->
          `MLTransformNotReadyException
            (Json_deserializers.ml_transform_not_ready_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_ml_evaluation_task_run_request) -> [])
      ~input_serializer:(fun (request : start_ml_evaluation_task_run_request) ->
        Json_serializers.start_ml_evaluation_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartMLEvaluationTaskRun" ~service
      ~output_deserializer:Json_deserializers.start_ml_evaluation_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_ml_evaluation_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_ml_evaluation_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartMLLabelingSetGenerationTaskRun = struct
  let error_to_string = function
    | `ConcurrentRunsExceededException _ -> "com.amazonaws.glue#ConcurrentRunsExceededException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentRunsExceededException" ->
          `ConcurrentRunsExceededException
            (Json_deserializers.concurrent_runs_exceeded_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_ml_labeling_set_generation_task_run_request) -> [])
      ~input_serializer:(fun (request : start_ml_labeling_set_generation_task_run_request) ->
        Json_serializers.start_ml_labeling_set_generation_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartMLLabelingSetGenerationTaskRun" ~service
      ~output_deserializer:
        Json_deserializers.start_ml_labeling_set_generation_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_ml_labeling_set_generation_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_ml_labeling_set_generation_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartMaterializedViewRefreshTaskRun = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `MaterializedViewRefreshTaskRunningException _ ->
        "com.amazonaws.glue#MaterializedViewRefreshTaskRunningException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "MaterializedViewRefreshTaskRunningException" ->
          `MaterializedViewRefreshTaskRunningException
            (Json_deserializers.materialized_view_refresh_task_running_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_materialized_view_refresh_task_run_request) -> [])
      ~input_serializer:(fun (request : start_materialized_view_refresh_task_run_request) ->
        Json_serializers.start_materialized_view_refresh_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartMaterializedViewRefreshTaskRun" ~service
      ~output_deserializer:
        Json_deserializers.start_materialized_view_refresh_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_materialized_view_refresh_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_materialized_view_refresh_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartTrigger = struct
  let error_to_string = function
    | `ConcurrentRunsExceededException _ -> "com.amazonaws.glue#ConcurrentRunsExceededException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentRunsExceededException" ->
          `ConcurrentRunsExceededException
            (Json_deserializers.concurrent_runs_exceeded_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_trigger_request) -> [])
      ~input_serializer:(fun (request : start_trigger_request) ->
        Json_serializers.start_trigger_request_to_yojson request)
      ~shape_name:"AWSGlue.StartTrigger" ~service
      ~output_deserializer:Json_deserializers.start_trigger_response_of_yojson ~error_deserializer

  let request context (request : start_trigger_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_trigger_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartWorkflowRun = struct
  let error_to_string = function
    | `ConcurrentRunsExceededException _ -> "com.amazonaws.glue#ConcurrentRunsExceededException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentRunsExceededException" ->
          `ConcurrentRunsExceededException
            (Json_deserializers.concurrent_runs_exceeded_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_workflow_run_request) -> [])
      ~input_serializer:(fun (request : start_workflow_run_request) ->
        Json_serializers.start_workflow_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StartWorkflowRun" ~service
      ~output_deserializer:Json_deserializers.start_workflow_run_response_of_yojson
      ~error_deserializer

  let request context (request : start_workflow_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_workflow_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopColumnStatisticsTaskRun = struct
  let error_to_string = function
    | `ColumnStatisticsTaskNotRunningException _ ->
        "com.amazonaws.glue#ColumnStatisticsTaskNotRunningException"
    | `ColumnStatisticsTaskStoppingException _ ->
        "com.amazonaws.glue#ColumnStatisticsTaskStoppingException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ColumnStatisticsTaskNotRunningException" ->
          `ColumnStatisticsTaskNotRunningException
            (Json_deserializers.column_statistics_task_not_running_exception_of_yojson tree path)
      | _, "ColumnStatisticsTaskStoppingException" ->
          `ColumnStatisticsTaskStoppingException
            (Json_deserializers.column_statistics_task_stopping_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_column_statistics_task_run_request) -> [])
      ~input_serializer:(fun (request : stop_column_statistics_task_run_request) ->
        Json_serializers.stop_column_statistics_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StopColumnStatisticsTaskRun" ~service
      ~output_deserializer:Json_deserializers.stop_column_statistics_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : stop_column_statistics_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_column_statistics_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopColumnStatisticsTaskRunSchedule = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_column_statistics_task_run_schedule_request) -> [])
      ~input_serializer:(fun (request : stop_column_statistics_task_run_schedule_request) ->
        Json_serializers.stop_column_statistics_task_run_schedule_request_to_yojson request)
      ~shape_name:"AWSGlue.StopColumnStatisticsTaskRunSchedule" ~service
      ~output_deserializer:
        Json_deserializers.stop_column_statistics_task_run_schedule_response_of_yojson
      ~error_deserializer

  let request context (request : stop_column_statistics_task_run_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_column_statistics_task_run_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopCrawler = struct
  let error_to_string = function
    | `CrawlerNotRunningException _ -> "com.amazonaws.glue#CrawlerNotRunningException"
    | `CrawlerStoppingException _ -> "com.amazonaws.glue#CrawlerStoppingException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CrawlerNotRunningException" ->
          `CrawlerNotRunningException
            (Json_deserializers.crawler_not_running_exception_of_yojson tree path)
      | _, "CrawlerStoppingException" ->
          `CrawlerStoppingException
            (Json_deserializers.crawler_stopping_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_crawler_request) -> [])
      ~input_serializer:(fun (request : stop_crawler_request) ->
        Json_serializers.stop_crawler_request_to_yojson request)
      ~shape_name:"AWSGlue.StopCrawler" ~service
      ~output_deserializer:Json_deserializers.stop_crawler_response_of_yojson ~error_deserializer

  let request context (request : stop_crawler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_crawler_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopCrawlerSchedule = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `SchedulerNotRunningException _ -> "com.amazonaws.glue#SchedulerNotRunningException"
    | `SchedulerTransitioningException _ -> "com.amazonaws.glue#SchedulerTransitioningException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "SchedulerNotRunningException" ->
          `SchedulerNotRunningException
            (Json_deserializers.scheduler_not_running_exception_of_yojson tree path)
      | _, "SchedulerTransitioningException" ->
          `SchedulerTransitioningException
            (Json_deserializers.scheduler_transitioning_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_crawler_schedule_request) -> [])
      ~input_serializer:(fun (request : stop_crawler_schedule_request) ->
        Json_serializers.stop_crawler_schedule_request_to_yojson request)
      ~shape_name:"AWSGlue.StopCrawlerSchedule" ~service
      ~output_deserializer:Json_deserializers.stop_crawler_schedule_response_of_yojson
      ~error_deserializer

  let request context (request : stop_crawler_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_crawler_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopMaterializedViewRefreshTaskRun = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `MaterializedViewRefreshTaskNotRunningException _ ->
        "com.amazonaws.glue#MaterializedViewRefreshTaskNotRunningException"
    | `MaterializedViewRefreshTaskStoppingException _ ->
        "com.amazonaws.glue#MaterializedViewRefreshTaskStoppingException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "MaterializedViewRefreshTaskNotRunningException" ->
          `MaterializedViewRefreshTaskNotRunningException
            (Json_deserializers.materialized_view_refresh_task_not_running_exception_of_yojson tree
               path)
      | _, "MaterializedViewRefreshTaskStoppingException" ->
          `MaterializedViewRefreshTaskStoppingException
            (Json_deserializers.materialized_view_refresh_task_stopping_exception_of_yojson tree
               path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_materialized_view_refresh_task_run_request) -> [])
      ~input_serializer:(fun (request : stop_materialized_view_refresh_task_run_request) ->
        Json_serializers.stop_materialized_view_refresh_task_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StopMaterializedViewRefreshTaskRun" ~service
      ~output_deserializer:
        Json_deserializers.stop_materialized_view_refresh_task_run_response_of_yojson
      ~error_deserializer

  let request context (request : stop_materialized_view_refresh_task_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_materialized_view_refresh_task_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopSession = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `IllegalSessionStateException _ -> "com.amazonaws.glue#IllegalSessionStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "IllegalSessionStateException" ->
          `IllegalSessionStateException
            (Json_deserializers.illegal_session_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_session_request) -> [])
      ~input_serializer:(fun (request : stop_session_request) ->
        Json_serializers.stop_session_request_to_yojson request)
      ~shape_name:"AWSGlue.StopSession" ~service
      ~output_deserializer:Json_deserializers.stop_session_response_of_yojson ~error_deserializer

  let request context (request : stop_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopTrigger = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_trigger_request) -> [])
      ~input_serializer:(fun (request : stop_trigger_request) ->
        Json_serializers.stop_trigger_request_to_yojson request)
      ~shape_name:"AWSGlue.StopTrigger" ~service
      ~output_deserializer:Json_deserializers.stop_trigger_response_of_yojson ~error_deserializer

  let request context (request : stop_trigger_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_trigger_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopWorkflowRun = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IllegalWorkflowStateException _ -> "com.amazonaws.glue#IllegalWorkflowStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IllegalWorkflowStateException" ->
          `IllegalWorkflowStateException
            (Json_deserializers.illegal_workflow_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_workflow_run_request) -> [])
      ~input_serializer:(fun (request : stop_workflow_run_request) ->
        Json_serializers.stop_workflow_run_request_to_yojson request)
      ~shape_name:"AWSGlue.StopWorkflowRun" ~service
      ~output_deserializer:Json_deserializers.stop_workflow_run_response_of_yojson
      ~error_deserializer

  let request context (request : stop_workflow_run_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_workflow_run_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSGlue.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestConnection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.glue#ConflictException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_connection_request) -> [])
      ~input_serializer:(fun (request : test_connection_request) ->
        Json_serializers.test_connection_request_to_yojson request)
      ~shape_name:"AWSGlue.TestConnection" ~service
      ~output_deserializer:Json_deserializers.test_connection_response_of_yojson ~error_deserializer

  let request context (request : test_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSGlue.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAsset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_asset_request) -> [])
      ~input_serializer:(fun (request : update_asset_request) ->
        Json_serializers.update_asset_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateAsset" ~service
      ~output_deserializer:Json_deserializers.update_asset_response_of_yojson ~error_deserializer

  let request context (request : update_asset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_asset_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBlueprint = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IllegalBlueprintStateException _ -> "com.amazonaws.glue#IllegalBlueprintStateException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IllegalBlueprintStateException" ->
          `IllegalBlueprintStateException
            (Json_deserializers.illegal_blueprint_state_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_blueprint_request) -> [])
      ~input_serializer:(fun (request : update_blueprint_request) ->
        Json_serializers.update_blueprint_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateBlueprint" ~service
      ~output_deserializer:Json_deserializers.update_blueprint_response_of_yojson
      ~error_deserializer

  let request context (request : update_blueprint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_blueprint_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCatalog = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_catalog_request) -> [])
      ~input_serializer:(fun (request : update_catalog_request) ->
        Json_serializers.update_catalog_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateCatalog" ~service
      ~output_deserializer:Json_deserializers.update_catalog_response_of_yojson ~error_deserializer

  let request context (request : update_catalog_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_catalog_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateClassifier = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `VersionMismatchException _ -> "com.amazonaws.glue#VersionMismatchException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "VersionMismatchException" ->
          `VersionMismatchException
            (Json_deserializers.version_mismatch_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_classifier_request) -> [])
      ~input_serializer:(fun (request : update_classifier_request) ->
        Json_serializers.update_classifier_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateClassifier" ~service
      ~output_deserializer:Json_deserializers.update_classifier_response_of_yojson
      ~error_deserializer

  let request context (request : update_classifier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_classifier_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateColumnStatisticsForPartition = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_column_statistics_for_partition_request) -> [])
      ~input_serializer:(fun (request : update_column_statistics_for_partition_request) ->
        Json_serializers.update_column_statistics_for_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateColumnStatisticsForPartition" ~service
      ~output_deserializer:
        Json_deserializers.update_column_statistics_for_partition_response_of_yojson
      ~error_deserializer

  let request context (request : update_column_statistics_for_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_column_statistics_for_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateColumnStatisticsForTable = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_column_statistics_for_table_request) -> [])
      ~input_serializer:(fun (request : update_column_statistics_for_table_request) ->
        Json_serializers.update_column_statistics_for_table_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateColumnStatisticsForTable" ~service
      ~output_deserializer:Json_deserializers.update_column_statistics_for_table_response_of_yojson
      ~error_deserializer

  let request context (request : update_column_statistics_for_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_column_statistics_for_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateColumnStatisticsTaskSettings = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `VersionMismatchException _ -> "com.amazonaws.glue#VersionMismatchException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "VersionMismatchException" ->
          `VersionMismatchException
            (Json_deserializers.version_mismatch_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_column_statistics_task_settings_request) -> [])
      ~input_serializer:(fun (request : update_column_statistics_task_settings_request) ->
        Json_serializers.update_column_statistics_task_settings_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateColumnStatisticsTaskSettings" ~service
      ~output_deserializer:
        Json_deserializers.update_column_statistics_task_settings_response_of_yojson
      ~error_deserializer

  let request context (request : update_column_statistics_task_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_column_statistics_task_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateConnection = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_connection_request) -> [])
      ~input_serializer:(fun (request : update_connection_request) ->
        Json_serializers.update_connection_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateConnection" ~service
      ~output_deserializer:Json_deserializers.update_connection_response_of_yojson
      ~error_deserializer

  let request context (request : update_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCrawler = struct
  let error_to_string = function
    | `CrawlerRunningException _ -> "com.amazonaws.glue#CrawlerRunningException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `VersionMismatchException _ -> "com.amazonaws.glue#VersionMismatchException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CrawlerRunningException" ->
          `CrawlerRunningException
            (Json_deserializers.crawler_running_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "VersionMismatchException" ->
          `VersionMismatchException
            (Json_deserializers.version_mismatch_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_crawler_request) -> [])
      ~input_serializer:(fun (request : update_crawler_request) ->
        Json_serializers.update_crawler_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateCrawler" ~service
      ~output_deserializer:Json_deserializers.update_crawler_response_of_yojson ~error_deserializer

  let request context (request : update_crawler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_crawler_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCrawlerSchedule = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `SchedulerTransitioningException _ -> "com.amazonaws.glue#SchedulerTransitioningException"
    | `VersionMismatchException _ -> "com.amazonaws.glue#VersionMismatchException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "SchedulerTransitioningException" ->
          `SchedulerTransitioningException
            (Json_deserializers.scheduler_transitioning_exception_of_yojson tree path)
      | _, "VersionMismatchException" ->
          `VersionMismatchException
            (Json_deserializers.version_mismatch_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_crawler_schedule_request) -> [])
      ~input_serializer:(fun (request : update_crawler_schedule_request) ->
        Json_serializers.update_crawler_schedule_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateCrawlerSchedule" ~service
      ~output_deserializer:Json_deserializers.update_crawler_schedule_response_of_yojson
      ~error_deserializer

  let request context (request : update_crawler_schedule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_crawler_schedule_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDataQualityRuleset = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.glue#IdempotentParameterMismatchException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_data_quality_ruleset_request) -> [])
      ~input_serializer:(fun (request : update_data_quality_ruleset_request) ->
        Json_serializers.update_data_quality_ruleset_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateDataQualityRuleset" ~service
      ~output_deserializer:Json_deserializers.update_data_quality_ruleset_response_of_yojson
      ~error_deserializer

  let request context (request : update_data_quality_ruleset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_data_quality_ruleset_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDatabase = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_database_request) -> [])
      ~input_serializer:(fun (request : update_database_request) ->
        Json_serializers.update_database_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateDatabase" ~service
      ~output_deserializer:Json_deserializers.update_database_response_of_yojson ~error_deserializer

  let request context (request : update_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDevEndpoint = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_dev_endpoint_request) -> [])
      ~input_serializer:(fun (request : update_dev_endpoint_request) ->
        Json_serializers.update_dev_endpoint_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateDevEndpoint" ~service
      ~output_deserializer:Json_deserializers.update_dev_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : update_dev_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_dev_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGlossary = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_glossary_request) -> [])
      ~input_serializer:(fun (request : update_glossary_request) ->
        Json_serializers.update_glossary_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateGlossary" ~service
      ~output_deserializer:Json_deserializers.update_glossary_response_of_yojson ~error_deserializer

  let request context (request : update_glossary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_glossary_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGlossaryTerm = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_glossary_term_request) -> [])
      ~input_serializer:(fun (request : update_glossary_term_request) ->
        Json_serializers.update_glossary_term_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateGlossaryTerm" ~service
      ~output_deserializer:Json_deserializers.update_glossary_term_response_of_yojson
      ~error_deserializer

  let request context (request : update_glossary_term_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_glossary_term_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateGlueIdentityCenterConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_glue_identity_center_configuration_request) -> [])
      ~input_serializer:(fun (request : update_glue_identity_center_configuration_request) ->
        Json_serializers.update_glue_identity_center_configuration_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateGlueIdentityCenterConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.update_glue_identity_center_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_glue_identity_center_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_glue_identity_center_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateIntegrationResourceProperty = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.glue#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_integration_resource_property_request) -> [])
      ~input_serializer:(fun (request : update_integration_resource_property_request) ->
        Json_serializers.update_integration_resource_property_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateIntegrationResourceProperty" ~service
      ~output_deserializer:
        Json_deserializers.update_integration_resource_property_response_of_yojson
      ~error_deserializer

  let request context (request : update_integration_resource_property_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_integration_resource_property_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateIntegrationTableProperties = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServerException _ -> "com.amazonaws.glue#InternalServerException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.glue#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_integration_table_properties_request) -> [])
      ~input_serializer:(fun (request : update_integration_table_properties_request) ->
        Json_serializers.update_integration_table_properties_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateIntegrationTableProperties" ~service
      ~output_deserializer:Json_deserializers.update_integration_table_properties_response_of_yojson
      ~error_deserializer

  let request context (request : update_integration_table_properties_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_integration_table_properties_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateJob = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_job_request) -> [])
      ~input_serializer:(fun (request : update_job_request) ->
        Json_serializers.update_job_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateJob" ~service
      ~output_deserializer:Json_deserializers.update_job_response_of_yojson ~error_deserializer

  let request context (request : update_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateJobFromSourceControl = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_job_from_source_control_request) -> [])
      ~input_serializer:(fun (request : update_job_from_source_control_request) ->
        Json_serializers.update_job_from_source_control_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateJobFromSourceControl" ~service
      ~output_deserializer:Json_deserializers.update_job_from_source_control_response_of_yojson
      ~error_deserializer

  let request context (request : update_job_from_source_control_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_job_from_source_control_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMLTransform = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_ml_transform_request) -> [])
      ~input_serializer:(fun (request : update_ml_transform_request) ->
        Json_serializers.update_ml_transform_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateMLTransform" ~service
      ~output_deserializer:Json_deserializers.update_ml_transform_response_of_yojson
      ~error_deserializer

  let request context (request : update_ml_transform_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_ml_transform_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePartition = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_partition_request) -> [])
      ~input_serializer:(fun (request : update_partition_request) ->
        Json_serializers.update_partition_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdatePartition" ~service
      ~output_deserializer:Json_deserializers.update_partition_response_of_yojson
      ~error_deserializer

  let request context (request : update_partition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_partition_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRegistry = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_registry_input) -> [])
      ~input_serializer:(fun (request : update_registry_input) ->
        Json_serializers.update_registry_input_to_yojson request)
      ~shape_name:"AWSGlue.UpdateRegistry" ~service
      ~output_deserializer:Json_deserializers.update_registry_response_of_yojson ~error_deserializer

  let request context (request : update_registry_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_registry_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSchema = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_schema_input) -> [])
      ~input_serializer:(fun (request : update_schema_input) ->
        Json_serializers.update_schema_input_to_yojson request)
      ~shape_name:"AWSGlue.UpdateSchema" ~service
      ~output_deserializer:Json_deserializers.update_schema_response_of_yojson ~error_deserializer

  let request context (request : update_schema_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_schema_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSourceControlFromJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_source_control_from_job_request) -> [])
      ~input_serializer:(fun (request : update_source_control_from_job_request) ->
        Json_serializers.update_source_control_from_job_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateSourceControlFromJob" ~service
      ~output_deserializer:Json_deserializers.update_source_control_from_job_response_of_yojson
      ~error_deserializer

  let request context (request : update_source_control_from_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_source_control_from_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTable = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.glue#AlreadyExistsException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `FederationSourceException _ -> "com.amazonaws.glue#FederationSourceException"
    | `FederationSourceRetryableException _ ->
        "com.amazonaws.glue#FederationSourceRetryableException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | `ResourceNotReadyException _ -> "com.amazonaws.glue#ResourceNotReadyException"
    | `ResourceNumberLimitExceededException _ ->
        "com.amazonaws.glue#ResourceNumberLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "FederationSourceException" ->
          `FederationSourceException
            (Json_deserializers.federation_source_exception_of_yojson tree path)
      | _, "FederationSourceRetryableException" ->
          `FederationSourceRetryableException
            (Json_deserializers.federation_source_retryable_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _, "ResourceNotReadyException" ->
          `ResourceNotReadyException
            (Json_deserializers.resource_not_ready_exception_of_yojson tree path)
      | _, "ResourceNumberLimitExceededException" ->
          `ResourceNumberLimitExceededException
            (Json_deserializers.resource_number_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_table_request) -> [])
      ~input_serializer:(fun (request : update_table_request) ->
        Json_serializers.update_table_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateTable" ~service
      ~output_deserializer:Json_deserializers.update_table_response_of_yojson ~error_deserializer

  let request context (request : update_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTableOptimizer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.glue#AccessDeniedException"
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `ThrottlingException _ -> "com.amazonaws.glue#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.glue#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_table_optimizer_request) -> [])
      ~input_serializer:(fun (request : update_table_optimizer_request) ->
        Json_serializers.update_table_optimizer_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateTableOptimizer" ~service
      ~output_deserializer:Json_deserializers.update_table_optimizer_response_of_yojson
      ~error_deserializer

  let request context (request : update_table_optimizer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_table_optimizer_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTrigger = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_trigger_request) -> [])
      ~input_serializer:(fun (request : update_trigger_request) ->
        Json_serializers.update_trigger_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateTrigger" ~service
      ~output_deserializer:Json_deserializers.update_trigger_response_of_yojson ~error_deserializer

  let request context (request : update_trigger_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_trigger_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUsageProfile = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationNotSupportedException _ -> "com.amazonaws.glue#OperationNotSupportedException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationNotSupportedException" ->
          `OperationNotSupportedException
            (Json_deserializers.operation_not_supported_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_usage_profile_request) -> [])
      ~input_serializer:(fun (request : update_usage_profile_request) ->
        Json_serializers.update_usage_profile_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateUsageProfile" ~service
      ~output_deserializer:Json_deserializers.update_usage_profile_response_of_yojson
      ~error_deserializer

  let request context (request : update_usage_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_usage_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUserDefinedFunction = struct
  let error_to_string = function
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `GlueEncryptionException _ -> "com.amazonaws.glue#GlueEncryptionException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "GlueEncryptionException" ->
          `GlueEncryptionException
            (Json_deserializers.glue_encryption_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_defined_function_request) -> [])
      ~input_serializer:(fun (request : update_user_defined_function_request) ->
        Json_serializers.update_user_defined_function_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateUserDefinedFunction" ~service
      ~output_deserializer:Json_deserializers.update_user_defined_function_response_of_yojson
      ~error_deserializer

  let request context (request : update_user_defined_function_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_defined_function_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateWorkflow = struct
  let error_to_string = function
    | `ConcurrentModificationException _ -> "com.amazonaws.glue#ConcurrentModificationException"
    | `EntityNotFoundException _ -> "com.amazonaws.glue#EntityNotFoundException"
    | `InternalServiceException _ -> "com.amazonaws.glue#InternalServiceException"
    | `InvalidInputException _ -> "com.amazonaws.glue#InvalidInputException"
    | `OperationTimeoutException _ -> "com.amazonaws.glue#OperationTimeoutException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "EntityNotFoundException" ->
          `EntityNotFoundException
            (Json_deserializers.entity_not_found_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "OperationTimeoutException" ->
          `OperationTimeoutException
            (Json_deserializers.operation_timeout_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_workflow_request) -> [])
      ~input_serializer:(fun (request : update_workflow_request) ->
        Json_serializers.update_workflow_request_to_yojson request)
      ~shape_name:"AWSGlue.UpdateWorkflow" ~service
      ~output_deserializer:Json_deserializers.update_workflow_response_of_yojson ~error_deserializer

  let request context (request : update_workflow_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_workflow_request) =
    Smaws_Lib.Direct.call context operation request
end
