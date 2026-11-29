open Types
open Service_metadata

module CreateDataset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.lookoutequipment#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_dataset_request) -> [])
      ~input_serializer:(fun (request : create_dataset_request) ->
        Json_serializers.create_dataset_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.CreateDataset" ~service
      ~output_deserializer:Json_deserializers.create_dataset_response_of_yojson ~error_deserializer

  let request context (request : create_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInferenceScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.lookoutequipment#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : create_inference_scheduler_request) -> [])
      ~input_serializer:(fun (request : create_inference_scheduler_request) ->
        Json_serializers.create_inference_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.CreateInferenceScheduler" ~service
      ~output_deserializer:Json_deserializers.create_inference_scheduler_response_of_yojson
      ~error_deserializer

  let request context (request : create_inference_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_inference_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLabel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.lookoutequipment#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : create_label_request) -> [])
      ~input_serializer:(fun (request : create_label_request) ->
        Json_serializers.create_label_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.CreateLabel" ~service
      ~output_deserializer:Json_deserializers.create_label_response_of_yojson ~error_deserializer

  let request context (request : create_label_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_label_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLabelGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.lookoutequipment#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_label_group_request) -> [])
      ~input_serializer:(fun (request : create_label_group_request) ->
        Json_serializers.create_label_group_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.CreateLabelGroup" ~service
      ~output_deserializer:Json_deserializers.create_label_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_label_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_label_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateModel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.lookoutequipment#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : create_model_request) -> [])
      ~input_serializer:(fun (request : create_model_request) ->
        Json_serializers.create_model_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.CreateModel" ~service
      ~output_deserializer:Json_deserializers.create_model_response_of_yojson ~error_deserializer

  let request context (request : create_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRetrainingScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : create_retraining_scheduler_request) -> [])
      ~input_serializer:(fun (request : create_retraining_scheduler_request) ->
        Json_serializers.create_retraining_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.CreateRetrainingScheduler" ~service
      ~output_deserializer:Json_deserializers.create_retraining_scheduler_response_of_yojson
      ~error_deserializer

  let request context (request : create_retraining_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_retraining_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_dataset_request) -> [])
      ~input_serializer:(fun (request : delete_dataset_request) ->
        Json_serializers.delete_dataset_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DeleteDataset" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInferenceScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_inference_scheduler_request) -> [])
      ~input_serializer:(fun (request : delete_inference_scheduler_request) ->
        Json_serializers.delete_inference_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DeleteInferenceScheduler" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_inference_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_inference_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLabel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_label_request) -> [])
      ~input_serializer:(fun (request : delete_label_request) ->
        Json_serializers.delete_label_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DeleteLabel" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_label_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_label_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLabelGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_label_group_request) -> [])
      ~input_serializer:(fun (request : delete_label_group_request) ->
        Json_serializers.delete_label_group_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DeleteLabelGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_label_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_label_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteModel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_model_request) -> [])
      ~input_serializer:(fun (request : delete_model_request) ->
        Json_serializers.delete_model_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DeleteModel" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_resource_policy_request) -> [])
      ~input_serializer:(fun (request : delete_resource_policy_request) ->
        Json_serializers.delete_resource_policy_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DeleteResourcePolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRetrainingScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_retraining_scheduler_request) -> [])
      ~input_serializer:(fun (request : delete_retraining_scheduler_request) ->
        Json_serializers.delete_retraining_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DeleteRetrainingScheduler" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_retraining_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_retraining_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDataIngestionJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_data_ingestion_job_request) -> [])
      ~input_serializer:(fun (request : describe_data_ingestion_job_request) ->
        Json_serializers.describe_data_ingestion_job_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DescribeDataIngestionJob" ~service
      ~output_deserializer:Json_deserializers.describe_data_ingestion_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_data_ingestion_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_data_ingestion_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDataset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_dataset_request) -> [])
      ~input_serializer:(fun (request : describe_dataset_request) ->
        Json_serializers.describe_dataset_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DescribeDataset" ~service
      ~output_deserializer:Json_deserializers.describe_dataset_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInferenceScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_inference_scheduler_request) -> [])
      ~input_serializer:(fun (request : describe_inference_scheduler_request) ->
        Json_serializers.describe_inference_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DescribeInferenceScheduler" ~service
      ~output_deserializer:Json_deserializers.describe_inference_scheduler_response_of_yojson
      ~error_deserializer

  let request context (request : describe_inference_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_inference_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLabel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_label_request) -> [])
      ~input_serializer:(fun (request : describe_label_request) ->
        Json_serializers.describe_label_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DescribeLabel" ~service
      ~output_deserializer:Json_deserializers.describe_label_response_of_yojson ~error_deserializer

  let request context (request : describe_label_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_label_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLabelGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_label_group_request) -> [])
      ~input_serializer:(fun (request : describe_label_group_request) ->
        Json_serializers.describe_label_group_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DescribeLabelGroup" ~service
      ~output_deserializer:Json_deserializers.describe_label_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_label_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_label_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_model_request) -> [])
      ~input_serializer:(fun (request : describe_model_request) ->
        Json_serializers.describe_model_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DescribeModel" ~service
      ~output_deserializer:Json_deserializers.describe_model_response_of_yojson ~error_deserializer

  let request context (request : describe_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeModelVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_model_version_request) -> [])
      ~input_serializer:(fun (request : describe_model_version_request) ->
        Json_serializers.describe_model_version_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DescribeModelVersion" ~service
      ~output_deserializer:Json_deserializers.describe_model_version_response_of_yojson
      ~error_deserializer

  let request context (request : describe_model_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_model_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_resource_policy_request) -> [])
      ~input_serializer:(fun (request : describe_resource_policy_request) ->
        Json_serializers.describe_resource_policy_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DescribeResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.describe_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : describe_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRetrainingScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_retraining_scheduler_request) -> [])
      ~input_serializer:(fun (request : describe_retraining_scheduler_request) ->
        Json_serializers.describe_retraining_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.DescribeRetrainingScheduler" ~service
      ~output_deserializer:Json_deserializers.describe_retraining_scheduler_response_of_yojson
      ~error_deserializer

  let request context (request : describe_retraining_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_retraining_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportDataset = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.lookoutequipment#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : import_dataset_request) -> [])
      ~input_serializer:(fun (request : import_dataset_request) ->
        Json_serializers.import_dataset_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ImportDataset" ~service
      ~output_deserializer:Json_deserializers.import_dataset_response_of_yojson ~error_deserializer

  let request context (request : import_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportModelVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.lookoutequipment#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : import_model_version_request) -> [])
      ~input_serializer:(fun (request : import_model_version_request) ->
        Json_serializers.import_model_version_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ImportModelVersion" ~service
      ~output_deserializer:Json_deserializers.import_model_version_response_of_yojson
      ~error_deserializer

  let request context (request : import_model_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_model_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDataIngestionJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_data_ingestion_jobs_request) -> [])
      ~input_serializer:(fun (request : list_data_ingestion_jobs_request) ->
        Json_serializers.list_data_ingestion_jobs_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListDataIngestionJobs" ~service
      ~output_deserializer:Json_deserializers.list_data_ingestion_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_ingestion_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_ingestion_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_data_ingestion_jobs_request)
          (output : list_data_ingestion_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_data_ingestion_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDatasets = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_datasets_request) -> [])
      ~input_serializer:(fun (request : list_datasets_request) ->
        Json_serializers.list_datasets_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListDatasets" ~service
      ~output_deserializer:Json_deserializers.list_datasets_response_of_yojson ~error_deserializer

  let request context (request : list_datasets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_datasets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_datasets_request) (output : list_datasets_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_datasets_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListInferenceEvents = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_inference_events_request) -> [])
      ~input_serializer:(fun (request : list_inference_events_request) ->
        Json_serializers.list_inference_events_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListInferenceEvents" ~service
      ~output_deserializer:Json_deserializers.list_inference_events_response_of_yojson
      ~error_deserializer

  let request context (request : list_inference_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_inference_events_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_inference_events_request) (output : list_inference_events_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_inference_events_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListInferenceExecutions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_inference_executions_request) -> [])
      ~input_serializer:(fun (request : list_inference_executions_request) ->
        Json_serializers.list_inference_executions_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListInferenceExecutions" ~service
      ~output_deserializer:Json_deserializers.list_inference_executions_response_of_yojson
      ~error_deserializer

  let request context (request : list_inference_executions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_inference_executions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_inference_executions_request)
          (output : list_inference_executions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_inference_executions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListInferenceSchedulers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_inference_schedulers_request) -> [])
      ~input_serializer:(fun (request : list_inference_schedulers_request) ->
        Json_serializers.list_inference_schedulers_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListInferenceSchedulers" ~service
      ~output_deserializer:Json_deserializers.list_inference_schedulers_response_of_yojson
      ~error_deserializer

  let request context (request : list_inference_schedulers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_inference_schedulers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_inference_schedulers_request)
          (output : list_inference_schedulers_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_inference_schedulers_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListLabelGroups = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_label_groups_request) -> [])
      ~input_serializer:(fun (request : list_label_groups_request) ->
        Json_serializers.list_label_groups_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListLabelGroups" ~service
      ~output_deserializer:Json_deserializers.list_label_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_label_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_label_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_label_groups_request) (output : list_label_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_label_groups_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListLabels = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_labels_request) -> [])
      ~input_serializer:(fun (request : list_labels_request) ->
        Json_serializers.list_labels_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListLabels" ~service
      ~output_deserializer:Json_deserializers.list_labels_response_of_yojson ~error_deserializer

  let request context (request : list_labels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_labels_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_labels_request) (output : list_labels_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_labels_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListModelVersions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_model_versions_request) -> [])
      ~input_serializer:(fun (request : list_model_versions_request) ->
        Json_serializers.list_model_versions_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListModelVersions" ~service
      ~output_deserializer:Json_deserializers.list_model_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_model_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_model_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_model_versions_request) (output : list_model_versions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_model_versions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListModels = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_models_request) -> [])
      ~input_serializer:(fun (request : list_models_request) ->
        Json_serializers.list_models_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListModels" ~service
      ~output_deserializer:Json_deserializers.list_models_response_of_yojson ~error_deserializer

  let request context (request : list_models_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_models_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_models_request) (output : list_models_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_models_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListRetrainingSchedulers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_retraining_schedulers_request) -> [])
      ~input_serializer:(fun (request : list_retraining_schedulers_request) ->
        Json_serializers.list_retraining_schedulers_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListRetrainingSchedulers" ~service
      ~output_deserializer:Json_deserializers.list_retraining_schedulers_response_of_yojson
      ~error_deserializer

  let request context (request : list_retraining_schedulers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_retraining_schedulers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_retraining_schedulers_request)
          (output : list_retraining_schedulers_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_retraining_schedulers_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListSensorStatistics = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_sensor_statistics_request) -> [])
      ~input_serializer:(fun (request : list_sensor_statistics_request) ->
        Json_serializers.list_sensor_statistics_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListSensorStatistics" ~service
      ~output_deserializer:Json_deserializers.list_sensor_statistics_response_of_yojson
      ~error_deserializer

  let request context (request : list_sensor_statistics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sensor_statistics_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_sensor_statistics_request) (output : list_sensor_statistics_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_sensor_statistics_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.lookoutequipment#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : put_resource_policy_request) -> [])
      ~input_serializer:(fun (request : put_resource_policy_request) ->
        Json_serializers.put_resource_policy_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDataIngestionJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.lookoutequipment#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : start_data_ingestion_job_request) -> [])
      ~input_serializer:(fun (request : start_data_ingestion_job_request) ->
        Json_serializers.start_data_ingestion_job_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.StartDataIngestionJob" ~service
      ~output_deserializer:Json_deserializers.start_data_ingestion_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_data_ingestion_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_data_ingestion_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartInferenceScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : start_inference_scheduler_request) -> [])
      ~input_serializer:(fun (request : start_inference_scheduler_request) ->
        Json_serializers.start_inference_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.StartInferenceScheduler" ~service
      ~output_deserializer:Json_deserializers.start_inference_scheduler_response_of_yojson
      ~error_deserializer

  let request context (request : start_inference_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_inference_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartRetrainingScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : start_retraining_scheduler_request) -> [])
      ~input_serializer:(fun (request : start_retraining_scheduler_request) ->
        Json_serializers.start_retraining_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.StartRetrainingScheduler" ~service
      ~output_deserializer:Json_deserializers.start_retraining_scheduler_response_of_yojson
      ~error_deserializer

  let request context (request : start_retraining_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_retraining_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopInferenceScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : stop_inference_scheduler_request) -> [])
      ~input_serializer:(fun (request : stop_inference_scheduler_request) ->
        Json_serializers.stop_inference_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.StopInferenceScheduler" ~service
      ~output_deserializer:Json_deserializers.stop_inference_scheduler_response_of_yojson
      ~error_deserializer

  let request context (request : stop_inference_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_inference_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopRetrainingScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : stop_retraining_scheduler_request) -> [])
      ~input_serializer:(fun (request : stop_retraining_scheduler_request) ->
        Json_serializers.stop_retraining_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.StopRetrainingScheduler" ~service
      ~output_deserializer:Json_deserializers.stop_retraining_scheduler_response_of_yojson
      ~error_deserializer

  let request context (request : stop_retraining_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_retraining_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.lookoutequipment#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~shape_name:"AWSLookoutEquipmentFrontendService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateActiveModelVersion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : update_active_model_version_request) -> [])
      ~input_serializer:(fun (request : update_active_model_version_request) ->
        Json_serializers.update_active_model_version_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.UpdateActiveModelVersion" ~service
      ~output_deserializer:Json_deserializers.update_active_model_version_response_of_yojson
      ~error_deserializer

  let request context (request : update_active_model_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_active_model_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateInferenceScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : update_inference_scheduler_request) -> [])
      ~input_serializer:(fun (request : update_inference_scheduler_request) ->
        Json_serializers.update_inference_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.UpdateInferenceScheduler" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_inference_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_inference_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateLabelGroup = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : update_label_group_request) -> [])
      ~input_serializer:(fun (request : update_label_group_request) ->
        Json_serializers.update_label_group_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.UpdateLabelGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_label_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_label_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateModel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~shape_name:"AWSLookoutEquipmentFrontendService.UpdateModel" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRetrainingScheduler = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.lookoutequipment#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.lookoutequipment#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.lookoutequipment#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.lookoutequipment#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.lookoutequipment#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.lookoutequipment#ValidationException"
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
      ~endpoint_params:(fun (_ : update_retraining_scheduler_request) -> [])
      ~input_serializer:(fun (request : update_retraining_scheduler_request) ->
        Json_serializers.update_retraining_scheduler_request_to_yojson request)
      ~shape_name:"AWSLookoutEquipmentFrontendService.UpdateRetrainingScheduler" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_retraining_scheduler_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_retraining_scheduler_request) =
    Smaws_Lib.Direct.call context operation request
end
