open Types
open Service_metadata

module BatchCreateVariable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : batch_create_variable_request) -> [])
      ~input_serializer:(fun (request : batch_create_variable_request) ->
        Json_serializers.batch_create_variable_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.BatchCreateVariable" ~service
      ~output_deserializer:Json_deserializers.batch_create_variable_result_of_yojson
      ~error_deserializer

  let request context (request : batch_create_variable_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_create_variable_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetVariable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : batch_get_variable_request) -> [])
      ~input_serializer:(fun (request : batch_get_variable_request) ->
        Json_serializers.batch_get_variable_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.BatchGetVariable" ~service
      ~output_deserializer:Json_deserializers.batch_get_variable_result_of_yojson
      ~error_deserializer

  let request context (request : batch_get_variable_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_variable_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelBatchImportJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : cancel_batch_import_job_request) -> [])
      ~input_serializer:(fun (request : cancel_batch_import_job_request) ->
        Json_serializers.cancel_batch_import_job_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.CancelBatchImportJob" ~service
      ~output_deserializer:Json_deserializers.cancel_batch_import_job_result_of_yojson
      ~error_deserializer

  let request context (request : cancel_batch_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_batch_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelBatchPredictionJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : cancel_batch_prediction_job_request) -> [])
      ~input_serializer:(fun (request : cancel_batch_prediction_job_request) ->
        Json_serializers.cancel_batch_prediction_job_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.CancelBatchPredictionJob" ~service
      ~output_deserializer:Json_deserializers.cancel_batch_prediction_job_result_of_yojson
      ~error_deserializer

  let request context (request : cancel_batch_prediction_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_batch_prediction_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBatchImportJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : create_batch_import_job_request) -> [])
      ~input_serializer:(fun (request : create_batch_import_job_request) ->
        Json_serializers.create_batch_import_job_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.CreateBatchImportJob" ~service
      ~output_deserializer:Json_deserializers.create_batch_import_job_result_of_yojson
      ~error_deserializer

  let request context (request : create_batch_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_batch_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBatchPredictionJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : create_batch_prediction_job_request) -> [])
      ~input_serializer:(fun (request : create_batch_prediction_job_request) ->
        Json_serializers.create_batch_prediction_job_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.CreateBatchPredictionJob" ~service
      ~output_deserializer:Json_deserializers.create_batch_prediction_job_result_of_yojson
      ~error_deserializer

  let request context (request : create_batch_prediction_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_batch_prediction_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDetectorVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : create_detector_version_request) -> [])
      ~input_serializer:(fun (request : create_detector_version_request) ->
        Json_serializers.create_detector_version_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.CreateDetectorVersion" ~service
      ~output_deserializer:Json_deserializers.create_detector_version_result_of_yojson
      ~error_deserializer

  let request context (request : create_detector_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_detector_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateList = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : create_list_request) -> [])
      ~input_serializer:(fun (request : create_list_request) ->
        Json_serializers.create_list_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.CreateList" ~service
      ~output_deserializer:Json_deserializers.create_list_result_of_yojson ~error_deserializer

  let request context (request : create_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : create_model_request) -> [])
      ~input_serializer:(fun (request : create_model_request) ->
        Json_serializers.create_model_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.CreateModel" ~service
      ~output_deserializer:Json_deserializers.create_model_result_of_yojson ~error_deserializer

  let request context (request : create_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModelVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : create_model_version_request) -> [])
      ~input_serializer:(fun (request : create_model_version_request) ->
        Json_serializers.create_model_version_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.CreateModelVersion" ~service
      ~output_deserializer:Json_deserializers.create_model_version_result_of_yojson
      ~error_deserializer

  let request context (request : create_model_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRule = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : create_rule_request) -> [])
      ~input_serializer:(fun (request : create_rule_request) ->
        Json_serializers.create_rule_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.CreateRule" ~service
      ~output_deserializer:Json_deserializers.create_rule_result_of_yojson ~error_deserializer

  let request context (request : create_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVariable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : create_variable_request) -> [])
      ~input_serializer:(fun (request : create_variable_request) ->
        Json_serializers.create_variable_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.CreateVariable" ~service
      ~output_deserializer:Json_deserializers.create_variable_result_of_yojson ~error_deserializer

  let request context (request : create_variable_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_variable_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBatchImportJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_batch_import_job_request) -> [])
      ~input_serializer:(fun (request : delete_batch_import_job_request) ->
        Json_serializers.delete_batch_import_job_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteBatchImportJob" ~service
      ~output_deserializer:Json_deserializers.delete_batch_import_job_result_of_yojson
      ~error_deserializer

  let request context (request : delete_batch_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_batch_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBatchPredictionJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_batch_prediction_job_request) -> [])
      ~input_serializer:(fun (request : delete_batch_prediction_job_request) ->
        Json_serializers.delete_batch_prediction_job_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteBatchPredictionJob" ~service
      ~output_deserializer:Json_deserializers.delete_batch_prediction_job_result_of_yojson
      ~error_deserializer

  let request context (request : delete_batch_prediction_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_batch_prediction_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDetector = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_detector_request) -> [])
      ~input_serializer:(fun (request : delete_detector_request) ->
        Json_serializers.delete_detector_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteDetector" ~service
      ~output_deserializer:Json_deserializers.delete_detector_result_of_yojson ~error_deserializer

  let request context (request : delete_detector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_detector_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDetectorVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_detector_version_request) -> [])
      ~input_serializer:(fun (request : delete_detector_version_request) ->
        Json_serializers.delete_detector_version_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteDetectorVersion" ~service
      ~output_deserializer:Json_deserializers.delete_detector_version_result_of_yojson
      ~error_deserializer

  let request context (request : delete_detector_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_detector_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEntityType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_entity_type_request) -> [])
      ~input_serializer:(fun (request : delete_entity_type_request) ->
        Json_serializers.delete_entity_type_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteEntityType" ~service
      ~output_deserializer:Json_deserializers.delete_entity_type_result_of_yojson
      ~error_deserializer

  let request context (request : delete_entity_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_entity_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEvent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_event_request) -> [])
      ~input_serializer:(fun (request : delete_event_request) ->
        Json_serializers.delete_event_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteEvent" ~service
      ~output_deserializer:Json_deserializers.delete_event_result_of_yojson ~error_deserializer

  let request context (request : delete_event_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_event_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEventType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_event_type_request) -> [])
      ~input_serializer:(fun (request : delete_event_type_request) ->
        Json_serializers.delete_event_type_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteEventType" ~service
      ~output_deserializer:Json_deserializers.delete_event_type_result_of_yojson ~error_deserializer

  let request context (request : delete_event_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_event_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEventsByEventType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_events_by_event_type_request) -> [])
      ~input_serializer:(fun (request : delete_events_by_event_type_request) ->
        Json_serializers.delete_events_by_event_type_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteEventsByEventType" ~service
      ~output_deserializer:Json_deserializers.delete_events_by_event_type_result_of_yojson
      ~error_deserializer

  let request context (request : delete_events_by_event_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_events_by_event_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteExternalModel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_external_model_request) -> [])
      ~input_serializer:(fun (request : delete_external_model_request) ->
        Json_serializers.delete_external_model_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteExternalModel" ~service
      ~output_deserializer:Json_deserializers.delete_external_model_result_of_yojson
      ~error_deserializer

  let request context (request : delete_external_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_external_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLabel = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_label_request) -> [])
      ~input_serializer:(fun (request : delete_label_request) ->
        Json_serializers.delete_label_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteLabel" ~service
      ~output_deserializer:Json_deserializers.delete_label_result_of_yojson ~error_deserializer

  let request context (request : delete_label_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_label_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteList = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_list_request) -> [])
      ~input_serializer:(fun (request : delete_list_request) ->
        Json_serializers.delete_list_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteList" ~service
      ~output_deserializer:Json_deserializers.delete_list_result_of_yojson ~error_deserializer

  let request context (request : delete_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_model_request) -> [])
      ~input_serializer:(fun (request : delete_model_request) ->
        Json_serializers.delete_model_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteModel" ~service
      ~output_deserializer:Json_deserializers.delete_model_result_of_yojson ~error_deserializer

  let request context (request : delete_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModelVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_model_version_request) -> [])
      ~input_serializer:(fun (request : delete_model_version_request) ->
        Json_serializers.delete_model_version_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteModelVersion" ~service
      ~output_deserializer:Json_deserializers.delete_model_version_result_of_yojson
      ~error_deserializer

  let request context (request : delete_model_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOutcome = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_outcome_request) -> [])
      ~input_serializer:(fun (request : delete_outcome_request) ->
        Json_serializers.delete_outcome_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteOutcome" ~service
      ~output_deserializer:Json_deserializers.delete_outcome_result_of_yojson ~error_deserializer

  let request context (request : delete_outcome_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_outcome_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRule = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_rule_request) -> [])
      ~input_serializer:(fun (request : delete_rule_request) ->
        Json_serializers.delete_rule_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteRule" ~service
      ~output_deserializer:Json_deserializers.delete_rule_result_of_yojson ~error_deserializer

  let request context (request : delete_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVariable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_variable_request) -> [])
      ~input_serializer:(fun (request : delete_variable_request) ->
        Json_serializers.delete_variable_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DeleteVariable" ~service
      ~output_deserializer:Json_deserializers.delete_variable_result_of_yojson ~error_deserializer

  let request context (request : delete_variable_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_variable_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDetector = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_detector_request) -> [])
      ~input_serializer:(fun (request : describe_detector_request) ->
        Json_serializers.describe_detector_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DescribeDetector" ~service
      ~output_deserializer:Json_deserializers.describe_detector_result_of_yojson ~error_deserializer

  let request context (request : describe_detector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_detector_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModelVersions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_model_versions_request) -> [])
      ~input_serializer:(fun (request : describe_model_versions_request) ->
        Json_serializers.describe_model_versions_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.DescribeModelVersions" ~service
      ~output_deserializer:Json_deserializers.describe_model_versions_result_of_yojson
      ~error_deserializer

  let request context (request : describe_model_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_model_versions_request) (output : describe_model_versions_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_model_versions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetBatchImportJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_batch_import_jobs_request) -> [])
      ~input_serializer:(fun (request : get_batch_import_jobs_request) ->
        Json_serializers.get_batch_import_jobs_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetBatchImportJobs" ~service
      ~output_deserializer:Json_deserializers.get_batch_import_jobs_result_of_yojson
      ~error_deserializer

  let request context (request : get_batch_import_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_batch_import_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_batch_import_jobs_request) (output : get_batch_import_jobs_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_batch_import_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetBatchPredictionJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_batch_prediction_jobs_request) -> [])
      ~input_serializer:(fun (request : get_batch_prediction_jobs_request) ->
        Json_serializers.get_batch_prediction_jobs_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetBatchPredictionJobs" ~service
      ~output_deserializer:Json_deserializers.get_batch_prediction_jobs_result_of_yojson
      ~error_deserializer

  let request context (request : get_batch_prediction_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_batch_prediction_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_batch_prediction_jobs_request)
          (output : get_batch_prediction_jobs_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_batch_prediction_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetDeleteEventsByEventTypeStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_delete_events_by_event_type_status_request) -> [])
      ~input_serializer:(fun (request : get_delete_events_by_event_type_status_request) ->
        Json_serializers.get_delete_events_by_event_type_status_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetDeleteEventsByEventTypeStatus" ~service
      ~output_deserializer:
        Json_deserializers.get_delete_events_by_event_type_status_result_of_yojson
      ~error_deserializer

  let request context (request : get_delete_events_by_event_type_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_delete_events_by_event_type_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDetectorVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_detector_version_request) -> [])
      ~input_serializer:(fun (request : get_detector_version_request) ->
        Json_serializers.get_detector_version_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetDetectorVersion" ~service
      ~output_deserializer:Json_deserializers.get_detector_version_result_of_yojson
      ~error_deserializer

  let request context (request : get_detector_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_detector_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDetectors = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_detectors_request) -> [])
      ~input_serializer:(fun (request : get_detectors_request) ->
        Json_serializers.get_detectors_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetDetectors" ~service
      ~output_deserializer:Json_deserializers.get_detectors_result_of_yojson ~error_deserializer

  let request context (request : get_detectors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_detectors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_detectors_request) (output : get_detectors_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_detectors_request) = Smaws_Lib.Direct.pages context paginator input
end

module GetEntityTypes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_entity_types_request) -> [])
      ~input_serializer:(fun (request : get_entity_types_request) ->
        Json_serializers.get_entity_types_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetEntityTypes" ~service
      ~output_deserializer:Json_deserializers.get_entity_types_result_of_yojson ~error_deserializer

  let request context (request : get_entity_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_entity_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_entity_types_request) (output : get_entity_types_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_entity_types_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetEvent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_event_request) -> [])
      ~input_serializer:(fun (request : get_event_request) ->
        Json_serializers.get_event_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetEvent" ~service
      ~output_deserializer:Json_deserializers.get_event_result_of_yojson ~error_deserializer

  let request context (request : get_event_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_event_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEventPrediction = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.frauddetector#ResourceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_event_prediction_request) -> [])
      ~input_serializer:(fun (request : get_event_prediction_request) ->
        Json_serializers.get_event_prediction_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetEventPrediction" ~service
      ~output_deserializer:Json_deserializers.get_event_prediction_result_of_yojson
      ~error_deserializer

  let request context (request : get_event_prediction_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_event_prediction_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEventPredictionMetadata = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_event_prediction_metadata_request) -> [])
      ~input_serializer:(fun (request : get_event_prediction_metadata_request) ->
        Json_serializers.get_event_prediction_metadata_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetEventPredictionMetadata" ~service
      ~output_deserializer:Json_deserializers.get_event_prediction_metadata_result_of_yojson
      ~error_deserializer

  let request context (request : get_event_prediction_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_event_prediction_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEventTypes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_event_types_request) -> [])
      ~input_serializer:(fun (request : get_event_types_request) ->
        Json_serializers.get_event_types_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetEventTypes" ~service
      ~output_deserializer:Json_deserializers.get_event_types_result_of_yojson ~error_deserializer

  let request context (request : get_event_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_event_types_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_event_types_request) (output : get_event_types_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_event_types_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetExternalModels = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_external_models_request) -> [])
      ~input_serializer:(fun (request : get_external_models_request) ->
        Json_serializers.get_external_models_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetExternalModels" ~service
      ~output_deserializer:Json_deserializers.get_external_models_result_of_yojson
      ~error_deserializer

  let request context (request : get_external_models_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_external_models_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_external_models_request) (output : get_external_models_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_external_models_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetKMSEncryptionKey = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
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
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : Smaws_Lib.Smithy_api.Types.unit_) -> [])
      ~input_serializer:(fun (request : Smaws_Lib.Smithy_api.Types.unit_) ->
        Smaws_Lib.Smithy_api.Json_serializers.unit__to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetKMSEncryptionKey" ~service
      ~output_deserializer:Json_deserializers.get_kms_encryption_key_result_of_yojson
      ~error_deserializer

  let request context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : Smaws_Lib.Smithy_api.Types.unit_) =
    Smaws_Lib.Direct.call context operation request
end

module GetLabels = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_labels_request) -> [])
      ~input_serializer:(fun (request : get_labels_request) ->
        Json_serializers.get_labels_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetLabels" ~service
      ~output_deserializer:Json_deserializers.get_labels_result_of_yojson ~error_deserializer

  let request context (request : get_labels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_labels_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_labels_request) (output : get_labels_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_labels_request) = Smaws_Lib.Direct.pages context paginator input
end

module GetListElements = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_list_elements_request) -> [])
      ~input_serializer:(fun (request : get_list_elements_request) ->
        Json_serializers.get_list_elements_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetListElements" ~service
      ~output_deserializer:Json_deserializers.get_list_elements_result_of_yojson ~error_deserializer

  let request context (request : get_list_elements_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_list_elements_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_list_elements_request) (output : get_list_elements_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_list_elements_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetListsMetadata = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_lists_metadata_request) -> [])
      ~input_serializer:(fun (request : get_lists_metadata_request) ->
        Json_serializers.get_lists_metadata_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetListsMetadata" ~service
      ~output_deserializer:Json_deserializers.get_lists_metadata_result_of_yojson
      ~error_deserializer

  let request context (request : get_lists_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_lists_metadata_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_lists_metadata_request) (output : get_lists_metadata_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_lists_metadata_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetModelVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_model_version_request) -> [])
      ~input_serializer:(fun (request : get_model_version_request) ->
        Json_serializers.get_model_version_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetModelVersion" ~service
      ~output_deserializer:Json_deserializers.get_model_version_result_of_yojson ~error_deserializer

  let request context (request : get_model_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_model_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetModels = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_models_request) -> [])
      ~input_serializer:(fun (request : get_models_request) ->
        Json_serializers.get_models_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetModels" ~service
      ~output_deserializer:Json_deserializers.get_models_result_of_yojson ~error_deserializer

  let request context (request : get_models_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_models_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_models_request) (output : get_models_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_models_request) = Smaws_Lib.Direct.pages context paginator input
end

module GetOutcomes = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_outcomes_request) -> [])
      ~input_serializer:(fun (request : get_outcomes_request) ->
        Json_serializers.get_outcomes_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetOutcomes" ~service
      ~output_deserializer:Json_deserializers.get_outcomes_result_of_yojson ~error_deserializer

  let request context (request : get_outcomes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_outcomes_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_outcomes_request) (output : get_outcomes_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_outcomes_request) = Smaws_Lib.Direct.pages context paginator input
end

module GetRules = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_rules_request) -> [])
      ~input_serializer:(fun (request : get_rules_request) ->
        Json_serializers.get_rules_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetRules" ~service
      ~output_deserializer:Json_deserializers.get_rules_result_of_yojson ~error_deserializer

  let request context (request : get_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rules_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_rules_request) (output : get_rules_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_rules_request) = Smaws_Lib.Direct.pages context paginator input
end

module GetVariables = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : get_variables_request) -> [])
      ~input_serializer:(fun (request : get_variables_request) ->
        Json_serializers.get_variables_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.GetVariables" ~service
      ~output_deserializer:Json_deserializers.get_variables_result_of_yojson ~error_deserializer

  let request context (request : get_variables_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_variables_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_variables_request) (output : get_variables_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_variables_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListEventPredictions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : list_event_predictions_request) -> [])
      ~input_serializer:(fun (request : list_event_predictions_request) ->
        Json_serializers.list_event_predictions_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.ListEventPredictions" ~service
      ~output_deserializer:Json_deserializers.list_event_predictions_result_of_yojson
      ~error_deserializer

  let request context (request : list_event_predictions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_event_predictions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_event_predictions_request) (output : list_event_predictions_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_event_predictions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_result_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_request) (output : list_tags_for_resource_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module PutDetector = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : put_detector_request) -> [])
      ~input_serializer:(fun (request : put_detector_request) ->
        Json_serializers.put_detector_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.PutDetector" ~service
      ~output_deserializer:Json_deserializers.put_detector_result_of_yojson ~error_deserializer

  let request context (request : put_detector_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_detector_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutEntityType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : put_entity_type_request) -> [])
      ~input_serializer:(fun (request : put_entity_type_request) ->
        Json_serializers.put_entity_type_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.PutEntityType" ~service
      ~output_deserializer:Json_deserializers.put_entity_type_result_of_yojson ~error_deserializer

  let request context (request : put_entity_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_entity_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutEventType = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : put_event_type_request) -> [])
      ~input_serializer:(fun (request : put_event_type_request) ->
        Json_serializers.put_event_type_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.PutEventType" ~service
      ~output_deserializer:Json_deserializers.put_event_type_result_of_yojson ~error_deserializer

  let request context (request : put_event_type_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_event_type_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutExternalModel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : put_external_model_request) -> [])
      ~input_serializer:(fun (request : put_external_model_request) ->
        Json_serializers.put_external_model_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.PutExternalModel" ~service
      ~output_deserializer:Json_deserializers.put_external_model_result_of_yojson
      ~error_deserializer

  let request context (request : put_external_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_external_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutKMSEncryptionKey = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : put_kms_encryption_key_request) -> [])
      ~input_serializer:(fun (request : put_kms_encryption_key_request) ->
        Json_serializers.put_kms_encryption_key_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.PutKMSEncryptionKey" ~service
      ~output_deserializer:Json_deserializers.put_kms_encryption_key_result_of_yojson
      ~error_deserializer

  let request context (request : put_kms_encryption_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_kms_encryption_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutLabel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : put_label_request) -> [])
      ~input_serializer:(fun (request : put_label_request) ->
        Json_serializers.put_label_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.PutLabel" ~service
      ~output_deserializer:Json_deserializers.put_label_result_of_yojson ~error_deserializer

  let request context (request : put_label_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_label_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutOutcome = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : put_outcome_request) -> [])
      ~input_serializer:(fun (request : put_outcome_request) ->
        Json_serializers.put_outcome_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.PutOutcome" ~service
      ~output_deserializer:Json_deserializers.put_outcome_result_of_yojson ~error_deserializer

  let request context (request : put_outcome_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_outcome_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendEvent = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : send_event_request) -> [])
      ~input_serializer:(fun (request : send_event_request) ->
        Json_serializers.send_event_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.SendEvent" ~service
      ~output_deserializer:Json_deserializers.send_event_result_of_yojson ~error_deserializer

  let request context (request : send_event_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_event_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_result_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_result_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDetectorVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_detector_version_request) -> [])
      ~input_serializer:(fun (request : update_detector_version_request) ->
        Json_serializers.update_detector_version_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateDetectorVersion" ~service
      ~output_deserializer:Json_deserializers.update_detector_version_result_of_yojson
      ~error_deserializer

  let request context (request : update_detector_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_detector_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDetectorVersionMetadata = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_detector_version_metadata_request) -> [])
      ~input_serializer:(fun (request : update_detector_version_metadata_request) ->
        Json_serializers.update_detector_version_metadata_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateDetectorVersionMetadata" ~service
      ~output_deserializer:Json_deserializers.update_detector_version_metadata_result_of_yojson
      ~error_deserializer

  let request context (request : update_detector_version_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_detector_version_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDetectorVersionStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_detector_version_status_request) -> [])
      ~input_serializer:(fun (request : update_detector_version_status_request) ->
        Json_serializers.update_detector_version_status_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateDetectorVersionStatus" ~service
      ~output_deserializer:Json_deserializers.update_detector_version_status_result_of_yojson
      ~error_deserializer

  let request context (request : update_detector_version_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_detector_version_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEventLabel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_event_label_request) -> [])
      ~input_serializer:(fun (request : update_event_label_request) ->
        Json_serializers.update_event_label_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateEventLabel" ~service
      ~output_deserializer:Json_deserializers.update_event_label_result_of_yojson
      ~error_deserializer

  let request context (request : update_event_label_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_event_label_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateList = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_list_request) -> [])
      ~input_serializer:(fun (request : update_list_request) ->
        Json_serializers.update_list_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateList" ~service
      ~output_deserializer:Json_deserializers.update_list_result_of_yojson ~error_deserializer

  let request context (request : update_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateModel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_model_request) -> [])
      ~input_serializer:(fun (request : update_model_request) ->
        Json_serializers.update_model_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateModel" ~service
      ~output_deserializer:Json_deserializers.update_model_result_of_yojson ~error_deserializer

  let request context (request : update_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateModelVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_model_version_request) -> [])
      ~input_serializer:(fun (request : update_model_version_request) ->
        Json_serializers.update_model_version_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateModelVersion" ~service
      ~output_deserializer:Json_deserializers.update_model_version_result_of_yojson
      ~error_deserializer

  let request context (request : update_model_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_model_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateModelVersionStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_model_version_status_request) -> [])
      ~input_serializer:(fun (request : update_model_version_status_request) ->
        Json_serializers.update_model_version_status_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateModelVersionStatus" ~service
      ~output_deserializer:Json_deserializers.update_model_version_status_result_of_yojson
      ~error_deserializer

  let request context (request : update_model_version_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_model_version_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRuleMetadata = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_rule_metadata_request) -> [])
      ~input_serializer:(fun (request : update_rule_metadata_request) ->
        Json_serializers.update_rule_metadata_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateRuleMetadata" ~service
      ~output_deserializer:Json_deserializers.update_rule_metadata_result_of_yojson
      ~error_deserializer

  let request context (request : update_rule_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rule_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRuleVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_rule_version_request) -> [])
      ~input_serializer:(fun (request : update_rule_version_request) ->
        Json_serializers.update_rule_version_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateRuleVersion" ~service
      ~output_deserializer:Json_deserializers.update_rule_version_result_of_yojson
      ~error_deserializer

  let request context (request : update_rule_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rule_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateVariable = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.frauddetector#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.frauddetector#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.frauddetector#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.frauddetector#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.frauddetector#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.frauddetector#ValidationException"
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
      ~endpoint_params:(fun (_ : update_variable_request) -> [])
      ~input_serializer:(fun (request : update_variable_request) ->
        Json_serializers.update_variable_request_to_yojson request)
      ~shape_name:"AWSHawksNestServiceFacade.UpdateVariable" ~service
      ~output_deserializer:Json_deserializers.update_variable_result_of_yojson ~error_deserializer

  let request context (request : update_variable_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_variable_request) =
    Smaws_Lib.Direct.call context operation request
end
