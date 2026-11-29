open Types
open Service_metadata

module AssociateKmsKey = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_kms_key_request) -> [])
      ~input_serializer:(fun (request : associate_kms_key_request) ->
        Json_serializers.associate_kms_key_request_to_yojson request)
      ~shape_name:"Logs_20140328.AssociateKmsKey" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : associate_kms_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_kms_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateSourceToS3TableIntegration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.cloudwatchlogs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : associate_source_to_s3_table_integration_request) -> [])
      ~input_serializer:(fun (request : associate_source_to_s3_table_integration_request) ->
        Json_serializers.associate_source_to_s3_table_integration_request_to_yojson request)
      ~shape_name:"Logs_20140328.AssociateSourceToS3TableIntegration" ~service
      ~output_deserializer:
        Json_deserializers.associate_source_to_s3_table_integration_response_of_yojson
      ~error_deserializer

  let request context (request : associate_source_to_s3_table_integration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_source_to_s3_table_integration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelExportTask = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_export_task_request) -> [])
      ~input_serializer:(fun (request : cancel_export_task_request) ->
        Json_serializers.cancel_export_task_request_to_yojson request)
      ~shape_name:"Logs_20140328.CancelExportTask" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : cancel_export_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_export_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelImportTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : cancel_import_task_request) -> [])
      ~input_serializer:(fun (request : cancel_import_task_request) ->
        Json_serializers.cancel_import_task_request_to_yojson request)
      ~shape_name:"Logs_20140328.CancelImportTask" ~service
      ~output_deserializer:Json_deserializers.cancel_import_task_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_import_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_import_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDelivery = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_delivery_request) -> [])
      ~input_serializer:(fun (request : create_delivery_request) ->
        Json_serializers.create_delivery_request_to_yojson request)
      ~shape_name:"Logs_20140328.CreateDelivery" ~service
      ~output_deserializer:Json_deserializers.create_delivery_response_of_yojson ~error_deserializer

  let request context (request : create_delivery_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_delivery_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateExportTask = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.cloudwatchlogs#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_export_task_request) -> [])
      ~input_serializer:(fun (request : create_export_task_request) ->
        Json_serializers.create_export_task_request_to_yojson request)
      ~shape_name:"Logs_20140328.CreateExportTask" ~service
      ~output_deserializer:Json_deserializers.create_export_task_response_of_yojson
      ~error_deserializer

  let request context (request : create_export_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_export_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateImportTask = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_import_task_request) -> [])
      ~input_serializer:(fun (request : create_import_task_request) ->
        Json_serializers.create_import_task_request_to_yojson request)
      ~shape_name:"Logs_20140328.CreateImportTask" ~service
      ~output_deserializer:Json_deserializers.create_import_task_response_of_yojson
      ~error_deserializer

  let request context (request : create_import_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_import_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLogAnomalyDetector = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_log_anomaly_detector_request) -> [])
      ~input_serializer:(fun (request : create_log_anomaly_detector_request) ->
        Json_serializers.create_log_anomaly_detector_request_to_yojson request)
      ~shape_name:"Logs_20140328.CreateLogAnomalyDetector" ~service
      ~output_deserializer:Json_deserializers.create_log_anomaly_detector_response_of_yojson
      ~error_deserializer

  let request context (request : create_log_anomaly_detector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_log_anomaly_detector_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLogGroup = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.cloudwatchlogs#ResourceAlreadyExistsException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_log_group_request) -> [])
      ~input_serializer:(fun (request : create_log_group_request) ->
        Json_serializers.create_log_group_request_to_yojson request)
      ~shape_name:"Logs_20140328.CreateLogGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : create_log_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_log_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLogStream = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.cloudwatchlogs#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_log_stream_request) -> [])
      ~input_serializer:(fun (request : create_log_stream_request) ->
        Json_serializers.create_log_stream_request_to_yojson request)
      ~shape_name:"Logs_20140328.CreateLogStream" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : create_log_stream_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_log_stream_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLookupTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.cloudwatchlogs#ResourceAlreadyExistsException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_lookup_table_request) -> [])
      ~input_serializer:(fun (request : create_lookup_table_request) ->
        Json_serializers.create_lookup_table_request_to_yojson request)
      ~shape_name:"Logs_20140328.CreateLookupTable" ~service
      ~output_deserializer:Json_deserializers.create_lookup_table_response_of_yojson
      ~error_deserializer

  let request context (request : create_lookup_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_lookup_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateScheduledQuery = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.cloudwatchlogs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_scheduled_query_request) -> [])
      ~input_serializer:(fun (request : create_scheduled_query_request) ->
        Json_serializers.create_scheduled_query_request_to_yojson request)
      ~shape_name:"Logs_20140328.CreateScheduledQuery" ~service
      ~output_deserializer:Json_deserializers.create_scheduled_query_response_of_yojson
      ~error_deserializer

  let request context (request : create_scheduled_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_scheduled_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccountPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_account_policy_request) -> [])
      ~input_serializer:(fun (request : delete_account_policy_request) ->
        Json_serializers.delete_account_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteAccountPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_account_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_account_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataProtectionPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_data_protection_policy_request) -> [])
      ~input_serializer:(fun (request : delete_data_protection_policy_request) ->
        Json_serializers.delete_data_protection_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteDataProtectionPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_data_protection_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_data_protection_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDelivery = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_delivery_request) -> [])
      ~input_serializer:(fun (request : delete_delivery_request) ->
        Json_serializers.delete_delivery_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteDelivery" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_delivery_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_delivery_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDeliveryDestination = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_delivery_destination_request) -> [])
      ~input_serializer:(fun (request : delete_delivery_destination_request) ->
        Json_serializers.delete_delivery_destination_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteDeliveryDestination" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_delivery_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_delivery_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDeliveryDestinationPolicy = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_delivery_destination_policy_request) -> [])
      ~input_serializer:(fun (request : delete_delivery_destination_policy_request) ->
        Json_serializers.delete_delivery_destination_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteDeliveryDestinationPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_delivery_destination_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_delivery_destination_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDeliverySource = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_delivery_source_request) -> [])
      ~input_serializer:(fun (request : delete_delivery_source_request) ->
        Json_serializers.delete_delivery_source_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteDeliverySource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_delivery_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_delivery_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDestination = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_destination_request) -> [])
      ~input_serializer:(fun (request : delete_destination_request) ->
        Json_serializers.delete_destination_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteDestination" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIndexPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_index_policy_request) -> [])
      ~input_serializer:(fun (request : delete_index_policy_request) ->
        Json_serializers.delete_index_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteIndexPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_index_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_index_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_index_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIntegration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~shape_name:"Logs_20140328.DeleteIntegration" ~service
      ~output_deserializer:Json_deserializers.delete_integration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_integration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_integration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLogAnomalyDetector = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_log_anomaly_detector_request) -> [])
      ~input_serializer:(fun (request : delete_log_anomaly_detector_request) ->
        Json_serializers.delete_log_anomaly_detector_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteLogAnomalyDetector" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_log_anomaly_detector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_log_anomaly_detector_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLogGroup = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_log_group_request) -> [])
      ~input_serializer:(fun (request : delete_log_group_request) ->
        Json_serializers.delete_log_group_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteLogGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_log_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_log_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLogStream = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_log_stream_request) -> [])
      ~input_serializer:(fun (request : delete_log_stream_request) ->
        Json_serializers.delete_log_stream_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteLogStream" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_log_stream_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_log_stream_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLookupTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_lookup_table_request) -> [])
      ~input_serializer:(fun (request : delete_lookup_table_request) ->
        Json_serializers.delete_lookup_table_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteLookupTable" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_lookup_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_lookup_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMetricFilter = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_metric_filter_request) -> [])
      ~input_serializer:(fun (request : delete_metric_filter_request) ->
        Json_serializers.delete_metric_filter_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteMetricFilter" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_metric_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_metric_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteQueryDefinition = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_query_definition_request) -> [])
      ~input_serializer:(fun (request : delete_query_definition_request) ->
        Json_serializers.delete_query_definition_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteQueryDefinition" ~service
      ~output_deserializer:Json_deserializers.delete_query_definition_response_of_yojson
      ~error_deserializer

  let request context (request : delete_query_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_query_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_policy_request) -> [])
      ~input_serializer:(fun (request : delete_resource_policy_request) ->
        Json_serializers.delete_resource_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteResourcePolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRetentionPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_retention_policy_request) -> [])
      ~input_serializer:(fun (request : delete_retention_policy_request) ->
        Json_serializers.delete_retention_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteRetentionPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_retention_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_retention_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteScheduledQuery = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.cloudwatchlogs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_scheduled_query_request) -> [])
      ~input_serializer:(fun (request : delete_scheduled_query_request) ->
        Json_serializers.delete_scheduled_query_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteScheduledQuery" ~service
      ~output_deserializer:Json_deserializers.delete_scheduled_query_response_of_yojson
      ~error_deserializer

  let request context (request : delete_scheduled_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_scheduled_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSubscriptionFilter = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_subscription_filter_request) -> [])
      ~input_serializer:(fun (request : delete_subscription_filter_request) ->
        Json_serializers.delete_subscription_filter_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteSubscriptionFilter" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_subscription_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_subscription_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSyslogConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_syslog_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_syslog_configuration_request) ->
        Json_serializers.delete_syslog_configuration_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteSyslogConfiguration" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_syslog_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_syslog_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransformer = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_transformer_request) -> [])
      ~input_serializer:(fun (request : delete_transformer_request) ->
        Json_serializers.delete_transformer_request_to_yojson request)
      ~shape_name:"Logs_20140328.DeleteTransformer" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_transformer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transformer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountPolicies = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_account_policies_request) -> [])
      ~input_serializer:(fun (request : describe_account_policies_request) ->
        Json_serializers.describe_account_policies_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeAccountPolicies" ~service
      ~output_deserializer:Json_deserializers.describe_account_policies_response_of_yojson
      ~error_deserializer

  let request context (request : describe_account_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_policies_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConfigurationTemplates = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : describe_configuration_templates_request) -> [])
      ~input_serializer:(fun (request : describe_configuration_templates_request) ->
        Json_serializers.describe_configuration_templates_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeConfigurationTemplates" ~service
      ~output_deserializer:Json_deserializers.describe_configuration_templates_response_of_yojson
      ~error_deserializer

  let request context (request : describe_configuration_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_configuration_templates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_configuration_templates_request)
          (output : describe_configuration_templates_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_configuration_templates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_configuration_templates_response) =
    match output.configuration_templates with Some items -> items | None -> []
end

module DescribeDeliveries = struct
  let error_to_string = function
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : describe_deliveries_request) -> [])
      ~input_serializer:(fun (request : describe_deliveries_request) ->
        Json_serializers.describe_deliveries_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeDeliveries" ~service
      ~output_deserializer:Json_deserializers.describe_deliveries_response_of_yojson
      ~error_deserializer

  let request context (request : describe_deliveries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_deliveries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_deliveries_request) (output : describe_deliveries_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_deliveries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_deliveries_response) =
    match output.deliveries with Some items -> items | None -> []
end

module DescribeDeliveryDestinations = struct
  let error_to_string = function
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : describe_delivery_destinations_request) -> [])
      ~input_serializer:(fun (request : describe_delivery_destinations_request) ->
        Json_serializers.describe_delivery_destinations_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeDeliveryDestinations" ~service
      ~output_deserializer:Json_deserializers.describe_delivery_destinations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_delivery_destinations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_delivery_destinations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_delivery_destinations_request)
          (output : describe_delivery_destinations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_delivery_destinations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_delivery_destinations_response) =
    match output.delivery_destinations with Some items -> items | None -> []
end

module DescribeDeliverySources = struct
  let error_to_string = function
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : describe_delivery_sources_request) -> [])
      ~input_serializer:(fun (request : describe_delivery_sources_request) ->
        Json_serializers.describe_delivery_sources_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeDeliverySources" ~service
      ~output_deserializer:Json_deserializers.describe_delivery_sources_response_of_yojson
      ~error_deserializer

  let request context (request : describe_delivery_sources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_delivery_sources_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_delivery_sources_request)
          (output : describe_delivery_sources_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_delivery_sources_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_delivery_sources_response) =
    match output.delivery_sources with Some items -> items | None -> []
end

module DescribeDestinations = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_destinations_request) -> [])
      ~input_serializer:(fun (request : describe_destinations_request) ->
        Json_serializers.describe_destinations_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeDestinations" ~service
      ~output_deserializer:Json_deserializers.describe_destinations_response_of_yojson
      ~error_deserializer

  let request context (request : describe_destinations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_destinations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_destinations_request) (output : describe_destinations_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_destinations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_destinations_response) =
    match output.destinations with Some items -> items | None -> []
end

module DescribeExportTasks = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_export_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_export_tasks_request) ->
        Json_serializers.describe_export_tasks_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeExportTasks" ~service
      ~output_deserializer:Json_deserializers.describe_export_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : describe_export_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_export_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFieldIndexes = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_field_indexes_request) -> [])
      ~input_serializer:(fun (request : describe_field_indexes_request) ->
        Json_serializers.describe_field_indexes_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeFieldIndexes" ~service
      ~output_deserializer:Json_deserializers.describe_field_indexes_response_of_yojson
      ~error_deserializer

  let request context (request : describe_field_indexes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_field_indexes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImportTaskBatches = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : describe_import_task_batches_request) -> [])
      ~input_serializer:(fun (request : describe_import_task_batches_request) ->
        Json_serializers.describe_import_task_batches_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeImportTaskBatches" ~service
      ~output_deserializer:Json_deserializers.describe_import_task_batches_response_of_yojson
      ~error_deserializer

  let request context (request : describe_import_task_batches_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_import_task_batches_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImportTasks = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : describe_import_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_import_tasks_request) ->
        Json_serializers.describe_import_tasks_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeImportTasks" ~service
      ~output_deserializer:Json_deserializers.describe_import_tasks_response_of_yojson
      ~error_deserializer

  let request context (request : describe_import_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_import_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIndexPolicies = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_index_policies_request) -> [])
      ~input_serializer:(fun (request : describe_index_policies_request) ->
        Json_serializers.describe_index_policies_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeIndexPolicies" ~service
      ~output_deserializer:Json_deserializers.describe_index_policies_response_of_yojson
      ~error_deserializer

  let request context (request : describe_index_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_index_policies_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLogGroups = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_log_groups_request) -> [])
      ~input_serializer:(fun (request : describe_log_groups_request) ->
        Json_serializers.describe_log_groups_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeLogGroups" ~service
      ~output_deserializer:Json_deserializers.describe_log_groups_response_of_yojson
      ~error_deserializer

  let request context (request : describe_log_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_log_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_log_groups_request) (output : describe_log_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_log_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_log_groups_response) =
    match output.log_groups with Some items -> items | None -> []
end

module DescribeLogStreams = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_log_streams_request) -> [])
      ~input_serializer:(fun (request : describe_log_streams_request) ->
        Json_serializers.describe_log_streams_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeLogStreams" ~service
      ~output_deserializer:Json_deserializers.describe_log_streams_response_of_yojson
      ~error_deserializer

  let request context (request : describe_log_streams_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_log_streams_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_log_streams_request) (output : describe_log_streams_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_log_streams_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_log_streams_response) =
    match output.log_streams with Some items -> items | None -> []
end

module DescribeLookupTables = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_lookup_tables_request) -> [])
      ~input_serializer:(fun (request : describe_lookup_tables_request) ->
        Json_serializers.describe_lookup_tables_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeLookupTables" ~service
      ~output_deserializer:Json_deserializers.describe_lookup_tables_response_of_yojson
      ~error_deserializer

  let request context (request : describe_lookup_tables_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_lookup_tables_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMetricFilters = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_metric_filters_request) -> [])
      ~input_serializer:(fun (request : describe_metric_filters_request) ->
        Json_serializers.describe_metric_filters_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeMetricFilters" ~service
      ~output_deserializer:Json_deserializers.describe_metric_filters_response_of_yojson
      ~error_deserializer

  let request context (request : describe_metric_filters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_metric_filters_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_metric_filters_request)
          (output : describe_metric_filters_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_metric_filters_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_metric_filters_response) =
    match output.metric_filters with Some items -> items | None -> []
end

module DescribeQueries = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_queries_request) -> [])
      ~input_serializer:(fun (request : describe_queries_request) ->
        Json_serializers.describe_queries_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeQueries" ~service
      ~output_deserializer:Json_deserializers.describe_queries_response_of_yojson
      ~error_deserializer

  let request context (request : describe_queries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_queries_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeQueryDefinitions = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_query_definitions_request) -> [])
      ~input_serializer:(fun (request : describe_query_definitions_request) ->
        Json_serializers.describe_query_definitions_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeQueryDefinitions" ~service
      ~output_deserializer:Json_deserializers.describe_query_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_query_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_query_definitions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeResourcePolicies = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_resource_policies_request) -> [])
      ~input_serializer:(fun (request : describe_resource_policies_request) ->
        Json_serializers.describe_resource_policies_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeResourcePolicies" ~service
      ~output_deserializer:Json_deserializers.describe_resource_policies_response_of_yojson
      ~error_deserializer

  let request context (request : describe_resource_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_resource_policies_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSubscriptionFilters = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_subscription_filters_request) -> [])
      ~input_serializer:(fun (request : describe_subscription_filters_request) ->
        Json_serializers.describe_subscription_filters_request_to_yojson request)
      ~shape_name:"Logs_20140328.DescribeSubscriptionFilters" ~service
      ~output_deserializer:Json_deserializers.describe_subscription_filters_response_of_yojson
      ~error_deserializer

  let request context (request : describe_subscription_filters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_subscription_filters_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_subscription_filters_request)
          (output : describe_subscription_filters_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_subscription_filters_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_subscription_filters_response) =
    match output.subscription_filters with Some items -> items | None -> []
end

module DisassociateKmsKey = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_kms_key_request) -> [])
      ~input_serializer:(fun (request : disassociate_kms_key_request) ->
        Json_serializers.disassociate_kms_key_request_to_yojson request)
      ~shape_name:"Logs_20140328.DisassociateKmsKey" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : disassociate_kms_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_kms_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateSourceFromS3TableIntegration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.cloudwatchlogs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disassociate_source_from_s3_table_integration_request) -> [])
      ~input_serializer:(fun (request : disassociate_source_from_s3_table_integration_request) ->
        Json_serializers.disassociate_source_from_s3_table_integration_request_to_yojson request)
      ~shape_name:"Logs_20140328.DisassociateSourceFromS3TableIntegration" ~service
      ~output_deserializer:
        Json_deserializers.disassociate_source_from_s3_table_integration_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_source_from_s3_table_integration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : disassociate_source_from_s3_table_integration_request) =
    Smaws_Lib.Direct.call context operation request
end

module FilterLogEvents = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : filter_log_events_request) -> [])
      ~input_serializer:(fun (request : filter_log_events_request) ->
        Json_serializers.filter_log_events_request_to_yojson request)
      ~shape_name:"Logs_20140328.FilterLogEvents" ~service
      ~output_deserializer:Json_deserializers.filter_log_events_response_of_yojson
      ~error_deserializer

  let request context (request : filter_log_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : filter_log_events_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : filter_log_events_request) (output : filter_log_events_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : filter_log_events_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetDataProtectionPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_data_protection_policy_request) -> [])
      ~input_serializer:(fun (request : get_data_protection_policy_request) ->
        Json_serializers.get_data_protection_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetDataProtectionPolicy" ~service
      ~output_deserializer:Json_deserializers.get_data_protection_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_data_protection_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_protection_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDelivery = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_delivery_request) -> [])
      ~input_serializer:(fun (request : get_delivery_request) ->
        Json_serializers.get_delivery_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetDelivery" ~service
      ~output_deserializer:Json_deserializers.get_delivery_response_of_yojson ~error_deserializer

  let request context (request : get_delivery_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_delivery_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeliveryDestination = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_delivery_destination_request) -> [])
      ~input_serializer:(fun (request : get_delivery_destination_request) ->
        Json_serializers.get_delivery_destination_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetDeliveryDestination" ~service
      ~output_deserializer:Json_deserializers.get_delivery_destination_response_of_yojson
      ~error_deserializer

  let request context (request : get_delivery_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_delivery_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeliveryDestinationPolicy = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_delivery_destination_policy_request) -> [])
      ~input_serializer:(fun (request : get_delivery_destination_policy_request) ->
        Json_serializers.get_delivery_destination_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetDeliveryDestinationPolicy" ~service
      ~output_deserializer:Json_deserializers.get_delivery_destination_policy_response_of_yojson
      ~error_deserializer

  let request context (request : get_delivery_destination_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_delivery_destination_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeliverySource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_delivery_source_request) -> [])
      ~input_serializer:(fun (request : get_delivery_source_request) ->
        Json_serializers.get_delivery_source_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetDeliverySource" ~service
      ~output_deserializer:Json_deserializers.get_delivery_source_response_of_yojson
      ~error_deserializer

  let request context (request : get_delivery_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_delivery_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIntegration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_integration_request) -> [])
      ~input_serializer:(fun (request : get_integration_request) ->
        Json_serializers.get_integration_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetIntegration" ~service
      ~output_deserializer:Json_deserializers.get_integration_response_of_yojson ~error_deserializer

  let request context (request : get_integration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_integration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLogAnomalyDetector = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_log_anomaly_detector_request) -> [])
      ~input_serializer:(fun (request : get_log_anomaly_detector_request) ->
        Json_serializers.get_log_anomaly_detector_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetLogAnomalyDetector" ~service
      ~output_deserializer:Json_deserializers.get_log_anomaly_detector_response_of_yojson
      ~error_deserializer

  let request context (request : get_log_anomaly_detector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_log_anomaly_detector_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLogEvents = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_log_events_request) -> [])
      ~input_serializer:(fun (request : get_log_events_request) ->
        Json_serializers.get_log_events_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetLogEvents" ~service
      ~output_deserializer:Json_deserializers.get_log_events_response_of_yojson ~error_deserializer

  let request context (request : get_log_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_log_events_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_log_events_request) (output : get_log_events_response) ->
          match output.next_forward_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_log_events_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_log_events_response) =
    match output.events with Some items -> items | None -> []
end

module GetLogFields = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_log_fields_request) -> [])
      ~input_serializer:(fun (request : get_log_fields_request) ->
        Json_serializers.get_log_fields_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetLogFields" ~service
      ~output_deserializer:Json_deserializers.get_log_fields_response_of_yojson ~error_deserializer

  let request context (request : get_log_fields_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_log_fields_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLogGroupFields = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_log_group_fields_request) -> [])
      ~input_serializer:(fun (request : get_log_group_fields_request) ->
        Json_serializers.get_log_group_fields_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetLogGroupFields" ~service
      ~output_deserializer:Json_deserializers.get_log_group_fields_response_of_yojson
      ~error_deserializer

  let request context (request : get_log_group_fields_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_log_group_fields_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLogObject = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_log_object_request) -> [])
      ~input_serializer:(fun (request : get_log_object_request) ->
        Json_serializers.get_log_object_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetLogObject" ~service
      ~output_deserializer:Json_deserializers.get_log_object_response_of_yojson ~error_deserializer

  let request context (request : get_log_object_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_log_object_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLogRecord = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_log_record_request) -> [])
      ~input_serializer:(fun (request : get_log_record_request) ->
        Json_serializers.get_log_record_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetLogRecord" ~service
      ~output_deserializer:Json_deserializers.get_log_record_response_of_yojson ~error_deserializer

  let request context (request : get_log_record_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_log_record_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLookupTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_lookup_table_request) -> [])
      ~input_serializer:(fun (request : get_lookup_table_request) ->
        Json_serializers.get_lookup_table_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetLookupTable" ~service
      ~output_deserializer:Json_deserializers.get_lookup_table_response_of_yojson
      ~error_deserializer

  let request context (request : get_lookup_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_lookup_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetQueryResults = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_query_results_request) -> [])
      ~input_serializer:(fun (request : get_query_results_request) ->
        Json_serializers.get_query_results_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetQueryResults" ~service
      ~output_deserializer:Json_deserializers.get_query_results_response_of_yojson
      ~error_deserializer

  let request context (request : get_query_results_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_query_results_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetScheduledQuery = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.cloudwatchlogs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_scheduled_query_request) -> [])
      ~input_serializer:(fun (request : get_scheduled_query_request) ->
        Json_serializers.get_scheduled_query_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetScheduledQuery" ~service
      ~output_deserializer:Json_deserializers.get_scheduled_query_response_of_yojson
      ~error_deserializer

  let request context (request : get_scheduled_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_scheduled_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetScheduledQueryHistory = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.cloudwatchlogs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_scheduled_query_history_request) -> [])
      ~input_serializer:(fun (request : get_scheduled_query_history_request) ->
        Json_serializers.get_scheduled_query_history_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetScheduledQueryHistory" ~service
      ~output_deserializer:Json_deserializers.get_scheduled_query_history_response_of_yojson
      ~error_deserializer

  let request context (request : get_scheduled_query_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_scheduled_query_history_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_scheduled_query_history_request)
          (output : get_scheduled_query_history_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_scheduled_query_history_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_scheduled_query_history_response) =
    match output.trigger_history with Some items -> items | None -> []
end

module GetTransformer = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_transformer_request) -> [])
      ~input_serializer:(fun (request : get_transformer_request) ->
        Json_serializers.get_transformer_request_to_yojson request)
      ~shape_name:"Logs_20140328.GetTransformer" ~service
      ~output_deserializer:Json_deserializers.get_transformer_response_of_yojson ~error_deserializer

  let request context (request : get_transformer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_transformer_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAggregateLogGroupSummaries = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_aggregate_log_group_summaries_request) -> [])
      ~input_serializer:(fun (request : list_aggregate_log_group_summaries_request) ->
        Json_serializers.list_aggregate_log_group_summaries_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListAggregateLogGroupSummaries" ~service
      ~output_deserializer:Json_deserializers.list_aggregate_log_group_summaries_response_of_yojson
      ~error_deserializer

  let request context (request : list_aggregate_log_group_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_aggregate_log_group_summaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_aggregate_log_group_summaries_request)
          (output : list_aggregate_log_group_summaries_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_aggregate_log_group_summaries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_aggregate_log_group_summaries_response) =
    match output.aggregate_log_group_summaries with Some items -> items | None -> []
end

module ListAnomalies = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_anomalies_request) -> [])
      ~input_serializer:(fun (request : list_anomalies_request) ->
        Json_serializers.list_anomalies_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListAnomalies" ~service
      ~output_deserializer:Json_deserializers.list_anomalies_response_of_yojson ~error_deserializer

  let request context (request : list_anomalies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_anomalies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_anomalies_request) (output : list_anomalies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_anomalies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_anomalies_response) =
    match output.anomalies with Some items -> items | None -> []
end

module ListIntegrations = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_integrations_request) -> [])
      ~input_serializer:(fun (request : list_integrations_request) ->
        Json_serializers.list_integrations_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListIntegrations" ~service
      ~output_deserializer:Json_deserializers.list_integrations_response_of_yojson
      ~error_deserializer

  let request context (request : list_integrations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_integrations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLogAnomalyDetectors = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_log_anomaly_detectors_request) -> [])
      ~input_serializer:(fun (request : list_log_anomaly_detectors_request) ->
        Json_serializers.list_log_anomaly_detectors_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListLogAnomalyDetectors" ~service
      ~output_deserializer:Json_deserializers.list_log_anomaly_detectors_response_of_yojson
      ~error_deserializer

  let request context (request : list_log_anomaly_detectors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_log_anomaly_detectors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_log_anomaly_detectors_request)
          (output : list_log_anomaly_detectors_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_log_anomaly_detectors_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_log_anomaly_detectors_response) =
    match output.anomaly_detectors with Some items -> items | None -> []
end

module ListLogGroups = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_log_groups_request) -> [])
      ~input_serializer:(fun (request : list_log_groups_request) ->
        Json_serializers.list_log_groups_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListLogGroups" ~service
      ~output_deserializer:Json_deserializers.list_log_groups_response_of_yojson ~error_deserializer

  let request context (request : list_log_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_log_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLogGroupsForQuery = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_log_groups_for_query_request) -> [])
      ~input_serializer:(fun (request : list_log_groups_for_query_request) ->
        Json_serializers.list_log_groups_for_query_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListLogGroupsForQuery" ~service
      ~output_deserializer:Json_deserializers.list_log_groups_for_query_response_of_yojson
      ~error_deserializer

  let request context (request : list_log_groups_for_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_log_groups_for_query_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_log_groups_for_query_request)
          (output : list_log_groups_for_query_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_log_groups_for_query_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_log_groups_for_query_response) =
    match output.log_group_identifiers with Some items -> items | None -> []
end

module ListScheduledQueries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.cloudwatchlogs#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_scheduled_queries_request) -> [])
      ~input_serializer:(fun (request : list_scheduled_queries_request) ->
        Json_serializers.list_scheduled_queries_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListScheduledQueries" ~service
      ~output_deserializer:Json_deserializers.list_scheduled_queries_response_of_yojson
      ~error_deserializer

  let request context (request : list_scheduled_queries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_scheduled_queries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_scheduled_queries_request) (output : list_scheduled_queries_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_scheduled_queries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_scheduled_queries_response) =
    match output.scheduled_queries with Some items -> items | None -> []
end

module ListSourcesForS3TableIntegration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.cloudwatchlogs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_sources_for_s3_table_integration_request) -> [])
      ~input_serializer:(fun (request : list_sources_for_s3_table_integration_request) ->
        Json_serializers.list_sources_for_s3_table_integration_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListSourcesForS3TableIntegration" ~service
      ~output_deserializer:
        Json_deserializers.list_sources_for_s3_table_integration_response_of_yojson
      ~error_deserializer

  let request context (request : list_sources_for_s3_table_integration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sources_for_s3_table_integration_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_sources_for_s3_table_integration_request)
          (output : list_sources_for_s3_table_integration_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_sources_for_s3_table_integration_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_sources_for_s3_table_integration_response) =
    match output.sources with Some items -> items | None -> []
end

module ListSyslogConfigurations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_syslog_configurations_request) -> [])
      ~input_serializer:(fun (request : list_syslog_configurations_request) ->
        Json_serializers.list_syslog_configurations_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListSyslogConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_syslog_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_syslog_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_syslog_configurations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsLogGroup = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_log_group_request) -> [])
      ~input_serializer:(fun (request : list_tags_log_group_request) ->
        Json_serializers.list_tags_log_group_request_to_yojson request)
      ~shape_name:"Logs_20140328.ListTagsLogGroup" ~service
      ~output_deserializer:Json_deserializers.list_tags_log_group_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_log_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_log_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutAccountPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_account_policy_request) -> [])
      ~input_serializer:(fun (request : put_account_policy_request) ->
        Json_serializers.put_account_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutAccountPolicy" ~service
      ~output_deserializer:Json_deserializers.put_account_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_account_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_account_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutBearerTokenAuthentication = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_bearer_token_authentication_request) -> [])
      ~input_serializer:(fun (request : put_bearer_token_authentication_request) ->
        Json_serializers.put_bearer_token_authentication_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutBearerTokenAuthentication" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_bearer_token_authentication_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_bearer_token_authentication_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutDataProtectionPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_data_protection_policy_request) -> [])
      ~input_serializer:(fun (request : put_data_protection_policy_request) ->
        Json_serializers.put_data_protection_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutDataProtectionPolicy" ~service
      ~output_deserializer:Json_deserializers.put_data_protection_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_data_protection_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_data_protection_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutDeliveryDestination = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : put_delivery_destination_request) -> [])
      ~input_serializer:(fun (request : put_delivery_destination_request) ->
        Json_serializers.put_delivery_destination_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutDeliveryDestination" ~service
      ~output_deserializer:Json_deserializers.put_delivery_destination_response_of_yojson
      ~error_deserializer

  let request context (request : put_delivery_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_delivery_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutDeliveryDestinationPolicy = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_delivery_destination_policy_request) -> [])
      ~input_serializer:(fun (request : put_delivery_destination_policy_request) ->
        Json_serializers.put_delivery_destination_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutDeliveryDestinationPolicy" ~service
      ~output_deserializer:Json_deserializers.put_delivery_destination_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_delivery_destination_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_delivery_destination_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutDeliverySource = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.cloudwatchlogs#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : put_delivery_source_request) -> [])
      ~input_serializer:(fun (request : put_delivery_source_request) ->
        Json_serializers.put_delivery_source_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutDeliverySource" ~service
      ~output_deserializer:Json_deserializers.put_delivery_source_response_of_yojson
      ~error_deserializer

  let request context (request : put_delivery_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_delivery_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutDestination = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_destination_request) -> [])
      ~input_serializer:(fun (request : put_destination_request) ->
        Json_serializers.put_destination_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutDestination" ~service
      ~output_deserializer:Json_deserializers.put_destination_response_of_yojson ~error_deserializer

  let request context (request : put_destination_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_destination_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutDestinationPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_destination_policy_request) -> [])
      ~input_serializer:(fun (request : put_destination_policy_request) ->
        Json_serializers.put_destination_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutDestinationPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_destination_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_destination_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutIndexPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_index_policy_request) -> [])
      ~input_serializer:(fun (request : put_index_policy_request) ->
        Json_serializers.put_index_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutIndexPolicy" ~service
      ~output_deserializer:Json_deserializers.put_index_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_index_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_index_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutIntegration = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_integration_request) -> [])
      ~input_serializer:(fun (request : put_integration_request) ->
        Json_serializers.put_integration_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutIntegration" ~service
      ~output_deserializer:Json_deserializers.put_integration_response_of_yojson ~error_deserializer

  let request context (request : put_integration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_integration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutLogEvents = struct
  let error_to_string = function
    | `DataAlreadyAcceptedException _ -> "com.amazonaws.cloudwatchlogs#DataAlreadyAcceptedException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `InvalidSequenceTokenException _ ->
        "com.amazonaws.cloudwatchlogs#InvalidSequenceTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `UnrecognizedClientException _ -> "com.amazonaws.cloudwatchlogs#UnrecognizedClientException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataAlreadyAcceptedException" ->
          `DataAlreadyAcceptedException
            (Json_deserializers.data_already_accepted_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "InvalidSequenceTokenException" ->
          `InvalidSequenceTokenException
            (Json_deserializers.invalid_sequence_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "UnrecognizedClientException" ->
          `UnrecognizedClientException
            (Json_deserializers.unrecognized_client_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_log_events_request) -> [])
      ~input_serializer:(fun (request : put_log_events_request) ->
        Json_serializers.put_log_events_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutLogEvents" ~service
      ~output_deserializer:Json_deserializers.put_log_events_response_of_yojson ~error_deserializer

  let request context (request : put_log_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_log_events_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutLogGroupDeletionProtection = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_log_group_deletion_protection_request) -> [])
      ~input_serializer:(fun (request : put_log_group_deletion_protection_request) ->
        Json_serializers.put_log_group_deletion_protection_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutLogGroupDeletionProtection" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_log_group_deletion_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_log_group_deletion_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutMetricFilter = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_metric_filter_request) -> [])
      ~input_serializer:(fun (request : put_metric_filter_request) ->
        Json_serializers.put_metric_filter_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutMetricFilter" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_metric_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_metric_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutQueryDefinition = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_query_definition_request) -> [])
      ~input_serializer:(fun (request : put_query_definition_request) ->
        Json_serializers.put_query_definition_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutQueryDefinition" ~service
      ~output_deserializer:Json_deserializers.put_query_definition_response_of_yojson
      ~error_deserializer

  let request context (request : put_query_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_query_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resource_policy_request) -> [])
      ~input_serializer:(fun (request : put_resource_policy_request) ->
        Json_serializers.put_resource_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutRetentionPolicy = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_retention_policy_request) -> [])
      ~input_serializer:(fun (request : put_retention_policy_request) ->
        Json_serializers.put_retention_policy_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutRetentionPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_retention_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_retention_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutSubscriptionFilter = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_subscription_filter_request) -> [])
      ~input_serializer:(fun (request : put_subscription_filter_request) ->
        Json_serializers.put_subscription_filter_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutSubscriptionFilter" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_subscription_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_subscription_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutSyslogConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_syslog_configuration_request) -> [])
      ~input_serializer:(fun (request : put_syslog_configuration_request) ->
        Json_serializers.put_syslog_configuration_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutSyslogConfiguration" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_syslog_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_syslog_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutTransformer = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_transformer_request) -> [])
      ~input_serializer:(fun (request : put_transformer_request) ->
        Json_serializers.put_transformer_request_to_yojson request)
      ~shape_name:"Logs_20140328.PutTransformer" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_transformer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_transformer_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartLiveTail = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : start_live_tail_request) -> [])
      ~input_serializer:(fun (request : start_live_tail_request) ->
        Json_serializers.start_live_tail_request_to_yojson request)
      ~shape_name:"Logs_20140328.StartLiveTail" ~service
      ~output_deserializer:Json_deserializers.start_live_tail_response_of_yojson ~error_deserializer

  let request context (request : start_live_tail_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_live_tail_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartQuery = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `LimitExceededException _ -> "com.amazonaws.cloudwatchlogs#LimitExceededException"
    | `MalformedQueryException _ -> "com.amazonaws.cloudwatchlogs#MalformedQueryException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MalformedQueryException" ->
          `MalformedQueryException
            (Json_deserializers.malformed_query_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_query_request) -> [])
      ~input_serializer:(fun (request : start_query_request) ->
        Json_serializers.start_query_request_to_yojson request)
      ~shape_name:"Logs_20140328.StartQuery" ~service
      ~output_deserializer:Json_deserializers.start_query_response_of_yojson ~error_deserializer

  let request context (request : start_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopQuery = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_query_request) -> [])
      ~input_serializer:(fun (request : stop_query_request) ->
        Json_serializers.stop_query_request_to_yojson request)
      ~shape_name:"Logs_20140328.StopQuery" ~service
      ~output_deserializer:Json_deserializers.stop_query_response_of_yojson ~error_deserializer

  let request context (request : stop_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_query_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagLogGroup = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_log_group_request) -> [])
      ~input_serializer:(fun (request : tag_log_group_request) ->
        Json_serializers.tag_log_group_request_to_yojson request)
      ~shape_name:"Logs_20140328.TagLogGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_log_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_log_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `TooManyTagsException _ -> "com.amazonaws.cloudwatchlogs#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"Logs_20140328.TagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestMetricFilter = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_metric_filter_request) -> [])
      ~input_serializer:(fun (request : test_metric_filter_request) ->
        Json_serializers.test_metric_filter_request_to_yojson request)
      ~shape_name:"Logs_20140328.TestMetricFilter" ~service
      ~output_deserializer:Json_deserializers.test_metric_filter_response_of_yojson
      ~error_deserializer

  let request context (request : test_metric_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_metric_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestTransformer = struct
  let error_to_string = function
    | `InvalidOperationException _ -> "com.amazonaws.cloudwatchlogs#InvalidOperationException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidOperationException" ->
          `InvalidOperationException
            (Json_deserializers.invalid_operation_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : test_transformer_request) -> [])
      ~input_serializer:(fun (request : test_transformer_request) ->
        Json_serializers.test_transformer_request_to_yojson request)
      ~shape_name:"Logs_20140328.TestTransformer" ~service
      ~output_deserializer:Json_deserializers.test_transformer_response_of_yojson
      ~error_deserializer

  let request context (request : test_transformer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_transformer_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagLogGroup = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : untag_log_group_request) -> [])
      ~input_serializer:(fun (request : untag_log_group_request) ->
        Json_serializers.untag_log_group_request_to_yojson request)
      ~shape_name:"Logs_20140328.UntagLogGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_log_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_log_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"Logs_20140328.UntagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAnomaly = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_anomaly_request) -> [])
      ~input_serializer:(fun (request : update_anomaly_request) ->
        Json_serializers.update_anomaly_request_to_yojson request)
      ~shape_name:"Logs_20140328.UpdateAnomaly" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_anomaly_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_anomaly_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDeliveryConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_delivery_configuration_request) -> [])
      ~input_serializer:(fun (request : update_delivery_configuration_request) ->
        Json_serializers.update_delivery_configuration_request_to_yojson request)
      ~shape_name:"Logs_20140328.UpdateDeliveryConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_delivery_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_delivery_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_delivery_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLogAnomalyDetector = struct
  let error_to_string = function
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `OperationAbortedException _ -> "com.amazonaws.cloudwatchlogs#OperationAbortedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "OperationAbortedException" ->
          `OperationAbortedException
            (Json_deserializers.operation_aborted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_log_anomaly_detector_request) -> [])
      ~input_serializer:(fun (request : update_log_anomaly_detector_request) ->
        Json_serializers.update_log_anomaly_detector_request_to_yojson request)
      ~shape_name:"Logs_20140328.UpdateLogAnomalyDetector" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_log_anomaly_detector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_log_anomaly_detector_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLookupTable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `InvalidParameterException _ -> "com.amazonaws.cloudwatchlogs#InvalidParameterException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.cloudwatchlogs#ServiceUnavailableException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_lookup_table_request) -> [])
      ~input_serializer:(fun (request : update_lookup_table_request) ->
        Json_serializers.update_lookup_table_request_to_yojson request)
      ~shape_name:"Logs_20140328.UpdateLookupTable" ~service
      ~output_deserializer:Json_deserializers.update_lookup_table_response_of_yojson
      ~error_deserializer

  let request context (request : update_lookup_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_lookup_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateScheduledQuery = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.cloudwatchlogs#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.cloudwatchlogs#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.cloudwatchlogs#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.cloudwatchlogs#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.cloudwatchlogs#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.cloudwatchlogs#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_scheduled_query_request) -> [])
      ~input_serializer:(fun (request : update_scheduled_query_request) ->
        Json_serializers.update_scheduled_query_request_to_yojson request)
      ~shape_name:"Logs_20140328.UpdateScheduledQuery" ~service
      ~output_deserializer:Json_deserializers.update_scheduled_query_response_of_yojson
      ~error_deserializer

  let request context (request : update_scheduled_query_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_scheduled_query_request) =
    Smaws_Lib.Direct.call context operation request
end
