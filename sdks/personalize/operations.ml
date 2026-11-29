open Types
open Service_metadata

module CreateBatchInferenceJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_batch_inference_job_request) -> [])
      ~input_serializer:(fun (request : create_batch_inference_job_request) ->
        Json_serializers.create_batch_inference_job_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateBatchInferenceJob" ~service
      ~output_deserializer:Json_deserializers.create_batch_inference_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_batch_inference_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_batch_inference_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBatchSegmentJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_batch_segment_job_request) -> [])
      ~input_serializer:(fun (request : create_batch_segment_job_request) ->
        Json_serializers.create_batch_segment_job_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateBatchSegmentJob" ~service
      ~output_deserializer:Json_deserializers.create_batch_segment_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_batch_segment_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_batch_segment_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCampaign = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_campaign_request) -> [])
      ~input_serializer:(fun (request : create_campaign_request) ->
        Json_serializers.create_campaign_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateCampaign" ~service
      ~output_deserializer:Json_deserializers.create_campaign_response_of_yojson ~error_deserializer

  let request context (request : create_campaign_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_campaign_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataDeletionJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_data_deletion_job_request) -> [])
      ~input_serializer:(fun (request : create_data_deletion_job_request) ->
        Json_serializers.create_data_deletion_job_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateDataDeletionJob" ~service
      ~output_deserializer:Json_deserializers.create_data_deletion_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_data_deletion_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_data_deletion_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataset = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_dataset_request) -> [])
      ~input_serializer:(fun (request : create_dataset_request) ->
        Json_serializers.create_dataset_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateDataset" ~service
      ~output_deserializer:Json_deserializers.create_dataset_response_of_yojson ~error_deserializer

  let request context (request : create_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDatasetExportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_dataset_export_job_request) -> [])
      ~input_serializer:(fun (request : create_dataset_export_job_request) ->
        Json_serializers.create_dataset_export_job_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateDatasetExportJob" ~service
      ~output_deserializer:Json_deserializers.create_dataset_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_dataset_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dataset_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDatasetGroup = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_dataset_group_request) -> [])
      ~input_serializer:(fun (request : create_dataset_group_request) ->
        Json_serializers.create_dataset_group_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateDatasetGroup" ~service
      ~output_deserializer:Json_deserializers.create_dataset_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_dataset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dataset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDatasetImportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_dataset_import_job_request) -> [])
      ~input_serializer:(fun (request : create_dataset_import_job_request) ->
        Json_serializers.create_dataset_import_job_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateDatasetImportJob" ~service
      ~output_deserializer:Json_deserializers.create_dataset_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_dataset_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dataset_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEventTracker = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_event_tracker_request) -> [])
      ~input_serializer:(fun (request : create_event_tracker_request) ->
        Json_serializers.create_event_tracker_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateEventTracker" ~service
      ~output_deserializer:Json_deserializers.create_event_tracker_response_of_yojson
      ~error_deserializer

  let request context (request : create_event_tracker_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_event_tracker_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFilter = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_filter_request) -> [])
      ~input_serializer:(fun (request : create_filter_request) ->
        Json_serializers.create_filter_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateFilter" ~service
      ~output_deserializer:Json_deserializers.create_filter_response_of_yojson ~error_deserializer

  let request context (request : create_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMetricAttribution = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_metric_attribution_request) -> [])
      ~input_serializer:(fun (request : create_metric_attribution_request) ->
        Json_serializers.create_metric_attribution_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateMetricAttribution" ~service
      ~output_deserializer:Json_deserializers.create_metric_attribution_response_of_yojson
      ~error_deserializer

  let request context (request : create_metric_attribution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_metric_attribution_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRecommender = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_recommender_request) -> [])
      ~input_serializer:(fun (request : create_recommender_request) ->
        Json_serializers.create_recommender_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateRecommender" ~service
      ~output_deserializer:Json_deserializers.create_recommender_response_of_yojson
      ~error_deserializer

  let request context (request : create_recommender_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_recommender_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSchema = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_schema_request) -> [])
      ~input_serializer:(fun (request : create_schema_request) ->
        Json_serializers.create_schema_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateSchema" ~service
      ~output_deserializer:Json_deserializers.create_schema_response_of_yojson ~error_deserializer

  let request context (request : create_schema_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_schema_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSolution = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_solution_request) -> [])
      ~input_serializer:(fun (request : create_solution_request) ->
        Json_serializers.create_solution_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateSolution" ~service
      ~output_deserializer:Json_deserializers.create_solution_response_of_yojson ~error_deserializer

  let request context (request : create_solution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_solution_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSolutionVersion = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_solution_version_request) -> [])
      ~input_serializer:(fun (request : create_solution_version_request) ->
        Json_serializers.create_solution_version_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.CreateSolutionVersion" ~service
      ~output_deserializer:Json_deserializers.create_solution_version_response_of_yojson
      ~error_deserializer

  let request context (request : create_solution_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_solution_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCampaign = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_campaign_request) -> [])
      ~input_serializer:(fun (request : delete_campaign_request) ->
        Json_serializers.delete_campaign_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DeleteCampaign" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_campaign_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_campaign_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataset = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_dataset_request) -> [])
      ~input_serializer:(fun (request : delete_dataset_request) ->
        Json_serializers.delete_dataset_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DeleteDataset" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDatasetGroup = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_dataset_group_request) -> [])
      ~input_serializer:(fun (request : delete_dataset_group_request) ->
        Json_serializers.delete_dataset_group_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DeleteDatasetGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_dataset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dataset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEventTracker = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_event_tracker_request) -> [])
      ~input_serializer:(fun (request : delete_event_tracker_request) ->
        Json_serializers.delete_event_tracker_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DeleteEventTracker" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_event_tracker_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_event_tracker_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFilter = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_filter_request) -> [])
      ~input_serializer:(fun (request : delete_filter_request) ->
        Json_serializers.delete_filter_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DeleteFilter" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMetricAttribution = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_metric_attribution_request) -> [])
      ~input_serializer:(fun (request : delete_metric_attribution_request) ->
        Json_serializers.delete_metric_attribution_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DeleteMetricAttribution" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_metric_attribution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_metric_attribution_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRecommender = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_recommender_request) -> [])
      ~input_serializer:(fun (request : delete_recommender_request) ->
        Json_serializers.delete_recommender_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DeleteRecommender" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_recommender_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_recommender_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSchema = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_schema_request) -> [])
      ~input_serializer:(fun (request : delete_schema_request) ->
        Json_serializers.delete_schema_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DeleteSchema" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_schema_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_schema_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSolution = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_solution_request) -> [])
      ~input_serializer:(fun (request : delete_solution_request) ->
        Json_serializers.delete_solution_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DeleteSolution" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_solution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_solution_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAlgorithm = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_algorithm_request) -> [])
      ~input_serializer:(fun (request : describe_algorithm_request) ->
        Json_serializers.describe_algorithm_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeAlgorithm" ~service
      ~output_deserializer:Json_deserializers.describe_algorithm_response_of_yojson
      ~error_deserializer

  let request context (request : describe_algorithm_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_algorithm_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBatchInferenceJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_batch_inference_job_request) -> [])
      ~input_serializer:(fun (request : describe_batch_inference_job_request) ->
        Json_serializers.describe_batch_inference_job_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeBatchInferenceJob" ~service
      ~output_deserializer:Json_deserializers.describe_batch_inference_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_batch_inference_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_batch_inference_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBatchSegmentJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_batch_segment_job_request) -> [])
      ~input_serializer:(fun (request : describe_batch_segment_job_request) ->
        Json_serializers.describe_batch_segment_job_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeBatchSegmentJob" ~service
      ~output_deserializer:Json_deserializers.describe_batch_segment_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_batch_segment_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_batch_segment_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCampaign = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_campaign_request) -> [])
      ~input_serializer:(fun (request : describe_campaign_request) ->
        Json_serializers.describe_campaign_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeCampaign" ~service
      ~output_deserializer:Json_deserializers.describe_campaign_response_of_yojson
      ~error_deserializer

  let request context (request : describe_campaign_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_campaign_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDataDeletionJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_data_deletion_job_request) -> [])
      ~input_serializer:(fun (request : describe_data_deletion_job_request) ->
        Json_serializers.describe_data_deletion_job_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeDataDeletionJob" ~service
      ~output_deserializer:Json_deserializers.describe_data_deletion_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_data_deletion_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_data_deletion_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDataset = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_dataset_request) -> [])
      ~input_serializer:(fun (request : describe_dataset_request) ->
        Json_serializers.describe_dataset_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeDataset" ~service
      ~output_deserializer:Json_deserializers.describe_dataset_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDatasetExportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_dataset_export_job_request) -> [])
      ~input_serializer:(fun (request : describe_dataset_export_job_request) ->
        Json_serializers.describe_dataset_export_job_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeDatasetExportJob" ~service
      ~output_deserializer:Json_deserializers.describe_dataset_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dataset_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dataset_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDatasetGroup = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_dataset_group_request) -> [])
      ~input_serializer:(fun (request : describe_dataset_group_request) ->
        Json_serializers.describe_dataset_group_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeDatasetGroup" ~service
      ~output_deserializer:Json_deserializers.describe_dataset_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dataset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dataset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDatasetImportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_dataset_import_job_request) -> [])
      ~input_serializer:(fun (request : describe_dataset_import_job_request) ->
        Json_serializers.describe_dataset_import_job_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeDatasetImportJob" ~service
      ~output_deserializer:Json_deserializers.describe_dataset_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dataset_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dataset_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEventTracker = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_event_tracker_request) -> [])
      ~input_serializer:(fun (request : describe_event_tracker_request) ->
        Json_serializers.describe_event_tracker_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeEventTracker" ~service
      ~output_deserializer:Json_deserializers.describe_event_tracker_response_of_yojson
      ~error_deserializer

  let request context (request : describe_event_tracker_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_tracker_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFeatureTransformation = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_feature_transformation_request) -> [])
      ~input_serializer:(fun (request : describe_feature_transformation_request) ->
        Json_serializers.describe_feature_transformation_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeFeatureTransformation" ~service
      ~output_deserializer:Json_deserializers.describe_feature_transformation_response_of_yojson
      ~error_deserializer

  let request context (request : describe_feature_transformation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_feature_transformation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFilter = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_filter_request) -> [])
      ~input_serializer:(fun (request : describe_filter_request) ->
        Json_serializers.describe_filter_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeFilter" ~service
      ~output_deserializer:Json_deserializers.describe_filter_response_of_yojson ~error_deserializer

  let request context (request : describe_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMetricAttribution = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_metric_attribution_request) -> [])
      ~input_serializer:(fun (request : describe_metric_attribution_request) ->
        Json_serializers.describe_metric_attribution_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeMetricAttribution" ~service
      ~output_deserializer:Json_deserializers.describe_metric_attribution_response_of_yojson
      ~error_deserializer

  let request context (request : describe_metric_attribution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_metric_attribution_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRecipe = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_recipe_request) -> [])
      ~input_serializer:(fun (request : describe_recipe_request) ->
        Json_serializers.describe_recipe_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeRecipe" ~service
      ~output_deserializer:Json_deserializers.describe_recipe_response_of_yojson ~error_deserializer

  let request context (request : describe_recipe_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_recipe_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRecommender = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_recommender_request) -> [])
      ~input_serializer:(fun (request : describe_recommender_request) ->
        Json_serializers.describe_recommender_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeRecommender" ~service
      ~output_deserializer:Json_deserializers.describe_recommender_response_of_yojson
      ~error_deserializer

  let request context (request : describe_recommender_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_recommender_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSchema = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_schema_request) -> [])
      ~input_serializer:(fun (request : describe_schema_request) ->
        Json_serializers.describe_schema_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeSchema" ~service
      ~output_deserializer:Json_deserializers.describe_schema_response_of_yojson ~error_deserializer

  let request context (request : describe_schema_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_schema_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSolution = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_solution_request) -> [])
      ~input_serializer:(fun (request : describe_solution_request) ->
        Json_serializers.describe_solution_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeSolution" ~service
      ~output_deserializer:Json_deserializers.describe_solution_response_of_yojson
      ~error_deserializer

  let request context (request : describe_solution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_solution_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSolutionVersion = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_solution_version_request) -> [])
      ~input_serializer:(fun (request : describe_solution_version_request) ->
        Json_serializers.describe_solution_version_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.DescribeSolutionVersion" ~service
      ~output_deserializer:Json_deserializers.describe_solution_version_response_of_yojson
      ~error_deserializer

  let request context (request : describe_solution_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_solution_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSolutionMetrics = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_solution_metrics_request) -> [])
      ~input_serializer:(fun (request : get_solution_metrics_request) ->
        Json_serializers.get_solution_metrics_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.GetSolutionMetrics" ~service
      ~output_deserializer:Json_deserializers.get_solution_metrics_response_of_yojson
      ~error_deserializer

  let request context (request : get_solution_metrics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_solution_metrics_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListBatchInferenceJobs = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_batch_inference_jobs_request) -> [])
      ~input_serializer:(fun (request : list_batch_inference_jobs_request) ->
        Json_serializers.list_batch_inference_jobs_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListBatchInferenceJobs" ~service
      ~output_deserializer:Json_deserializers.list_batch_inference_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_batch_inference_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_batch_inference_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_batch_inference_jobs_request)
          (output : list_batch_inference_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_batch_inference_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_batch_inference_jobs_response) =
    match output.batch_inference_jobs with Some items -> items | None -> []
end

module ListBatchSegmentJobs = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_batch_segment_jobs_request) -> [])
      ~input_serializer:(fun (request : list_batch_segment_jobs_request) ->
        Json_serializers.list_batch_segment_jobs_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListBatchSegmentJobs" ~service
      ~output_deserializer:Json_deserializers.list_batch_segment_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_batch_segment_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_batch_segment_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_batch_segment_jobs_request)
          (output : list_batch_segment_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_batch_segment_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_batch_segment_jobs_response) =
    match output.batch_segment_jobs with Some items -> items | None -> []
end

module ListCampaigns = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_campaigns_request) -> [])
      ~input_serializer:(fun (request : list_campaigns_request) ->
        Json_serializers.list_campaigns_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListCampaigns" ~service
      ~output_deserializer:Json_deserializers.list_campaigns_response_of_yojson ~error_deserializer

  let request context (request : list_campaigns_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_campaigns_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_campaigns_request) (output : list_campaigns_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_campaigns_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_campaigns_response) =
    match output.campaigns with Some items -> items | None -> []
end

module ListDataDeletionJobs = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_data_deletion_jobs_request) -> [])
      ~input_serializer:(fun (request : list_data_deletion_jobs_request) ->
        Json_serializers.list_data_deletion_jobs_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListDataDeletionJobs" ~service
      ~output_deserializer:Json_deserializers.list_data_deletion_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_deletion_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_deletion_jobs_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDatasetExportJobs = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_dataset_export_jobs_request) -> [])
      ~input_serializer:(fun (request : list_dataset_export_jobs_request) ->
        Json_serializers.list_dataset_export_jobs_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListDatasetExportJobs" ~service
      ~output_deserializer:Json_deserializers.list_dataset_export_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_dataset_export_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dataset_export_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_dataset_export_jobs_request)
          (output : list_dataset_export_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_dataset_export_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_dataset_export_jobs_response) =
    match output.dataset_export_jobs with Some items -> items | None -> []
end

module ListDatasetGroups = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_dataset_groups_request) -> [])
      ~input_serializer:(fun (request : list_dataset_groups_request) ->
        Json_serializers.list_dataset_groups_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListDatasetGroups" ~service
      ~output_deserializer:Json_deserializers.list_dataset_groups_response_of_yojson
      ~error_deserializer

  let request context (request : list_dataset_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dataset_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_dataset_groups_request) (output : list_dataset_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_dataset_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_dataset_groups_response) =
    match output.dataset_groups with Some items -> items | None -> []
end

module ListDatasetImportJobs = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_dataset_import_jobs_request) -> [])
      ~input_serializer:(fun (request : list_dataset_import_jobs_request) ->
        Json_serializers.list_dataset_import_jobs_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListDatasetImportJobs" ~service
      ~output_deserializer:Json_deserializers.list_dataset_import_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_dataset_import_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dataset_import_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_dataset_import_jobs_request)
          (output : list_dataset_import_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_dataset_import_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_dataset_import_jobs_response) =
    match output.dataset_import_jobs with Some items -> items | None -> []
end

module ListDatasets = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_datasets_request) -> [])
      ~input_serializer:(fun (request : list_datasets_request) ->
        Json_serializers.list_datasets_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListDatasets" ~service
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

  let items (output : list_datasets_response) =
    match output.datasets with Some items -> items | None -> []
end

module ListEventTrackers = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_event_trackers_request) -> [])
      ~input_serializer:(fun (request : list_event_trackers_request) ->
        Json_serializers.list_event_trackers_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListEventTrackers" ~service
      ~output_deserializer:Json_deserializers.list_event_trackers_response_of_yojson
      ~error_deserializer

  let request context (request : list_event_trackers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_event_trackers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_event_trackers_request) (output : list_event_trackers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_event_trackers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_event_trackers_response) =
    match output.event_trackers with Some items -> items | None -> []
end

module ListFilters = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_filters_request) -> [])
      ~input_serializer:(fun (request : list_filters_request) ->
        Json_serializers.list_filters_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListFilters" ~service
      ~output_deserializer:Json_deserializers.list_filters_response_of_yojson ~error_deserializer

  let request context (request : list_filters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_filters_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_filters_request) (output : list_filters_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_filters_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_filters_response) =
    match output.filters with Some items -> items | None -> []
end

module ListMetricAttributionMetrics = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_metric_attribution_metrics_request) -> [])
      ~input_serializer:(fun (request : list_metric_attribution_metrics_request) ->
        Json_serializers.list_metric_attribution_metrics_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListMetricAttributionMetrics" ~service
      ~output_deserializer:Json_deserializers.list_metric_attribution_metrics_response_of_yojson
      ~error_deserializer

  let request context (request : list_metric_attribution_metrics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_metric_attribution_metrics_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_metric_attribution_metrics_request)
          (output : list_metric_attribution_metrics_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_metric_attribution_metrics_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_metric_attribution_metrics_response) =
    match output.metrics with Some items -> items | None -> []
end

module ListMetricAttributions = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_metric_attributions_request) -> [])
      ~input_serializer:(fun (request : list_metric_attributions_request) ->
        Json_serializers.list_metric_attributions_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListMetricAttributions" ~service
      ~output_deserializer:Json_deserializers.list_metric_attributions_response_of_yojson
      ~error_deserializer

  let request context (request : list_metric_attributions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_metric_attributions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_metric_attributions_request)
          (output : list_metric_attributions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_metric_attributions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_metric_attributions_response) =
    match output.metric_attributions with Some items -> items | None -> []
end

module ListRecipes = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_recipes_request) -> [])
      ~input_serializer:(fun (request : list_recipes_request) ->
        Json_serializers.list_recipes_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListRecipes" ~service
      ~output_deserializer:Json_deserializers.list_recipes_response_of_yojson ~error_deserializer

  let request context (request : list_recipes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_recipes_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_recipes_request) (output : list_recipes_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_recipes_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_recipes_response) =
    match output.recipes with Some items -> items | None -> []
end

module ListRecommenders = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_recommenders_request) -> [])
      ~input_serializer:(fun (request : list_recommenders_request) ->
        Json_serializers.list_recommenders_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListRecommenders" ~service
      ~output_deserializer:Json_deserializers.list_recommenders_response_of_yojson
      ~error_deserializer

  let request context (request : list_recommenders_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_recommenders_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_recommenders_request) (output : list_recommenders_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_recommenders_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_recommenders_response) =
    match output.recommenders with Some items -> items | None -> []
end

module ListSchemas = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_schemas_request) -> [])
      ~input_serializer:(fun (request : list_schemas_request) ->
        Json_serializers.list_schemas_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListSchemas" ~service
      ~output_deserializer:Json_deserializers.list_schemas_response_of_yojson ~error_deserializer

  let request context (request : list_schemas_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_schemas_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_schemas_request) (output : list_schemas_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_schemas_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_schemas_response) =
    match output.schemas with Some items -> items | None -> []
end

module ListSolutionVersions = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_solution_versions_request) -> [])
      ~input_serializer:(fun (request : list_solution_versions_request) ->
        Json_serializers.list_solution_versions_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListSolutionVersions" ~service
      ~output_deserializer:Json_deserializers.list_solution_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_solution_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_solution_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_solution_versions_request) (output : list_solution_versions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_solution_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_solution_versions_response) =
    match output.solution_versions with Some items -> items | None -> []
end

module ListSolutions = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.personalize#InvalidNextTokenException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_solutions_request) -> [])
      ~input_serializer:(fun (request : list_solutions_request) ->
        Json_serializers.list_solutions_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.ListSolutions" ~service
      ~output_deserializer:Json_deserializers.list_solutions_response_of_yojson ~error_deserializer

  let request context (request : list_solutions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_solutions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_solutions_request) (output : list_solutions_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_solutions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_solutions_response) =
    match output.solutions with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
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
      ~shape_name:"AmazonPersonalize.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartRecommender = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_recommender_request) -> [])
      ~input_serializer:(fun (request : start_recommender_request) ->
        Json_serializers.start_recommender_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.StartRecommender" ~service
      ~output_deserializer:Json_deserializers.start_recommender_response_of_yojson
      ~error_deserializer

  let request context (request : start_recommender_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_recommender_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopRecommender = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_recommender_request) -> [])
      ~input_serializer:(fun (request : stop_recommender_request) ->
        Json_serializers.stop_recommender_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.StopRecommender" ~service
      ~output_deserializer:Json_deserializers.stop_recommender_response_of_yojson
      ~error_deserializer

  let request context (request : stop_recommender_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_recommender_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopSolutionVersionCreation = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_solution_version_creation_request) -> [])
      ~input_serializer:(fun (request : stop_solution_version_creation_request) ->
        Json_serializers.stop_solution_version_creation_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.StopSolutionVersionCreation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_solution_version_creation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_solution_version_creation_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.personalize#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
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
      ~shape_name:"AmazonPersonalize.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | `TooManyTagKeysException _ -> "com.amazonaws.personalize#TooManyTagKeysException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagKeysException" ->
          `TooManyTagKeysException
            (Json_deserializers.too_many_tag_keys_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCampaign = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_campaign_request) -> [])
      ~input_serializer:(fun (request : update_campaign_request) ->
        Json_serializers.update_campaign_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.UpdateCampaign" ~service
      ~output_deserializer:Json_deserializers.update_campaign_response_of_yojson ~error_deserializer

  let request context (request : update_campaign_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_campaign_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDataset = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_dataset_request) -> [])
      ~input_serializer:(fun (request : update_dataset_request) ->
        Json_serializers.update_dataset_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.UpdateDataset" ~service
      ~output_deserializer:Json_deserializers.update_dataset_response_of_yojson ~error_deserializer

  let request context (request : update_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMetricAttribution = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceAlreadyExistsException _ ->
        "com.amazonaws.personalize#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistsException" ->
          `ResourceAlreadyExistsException
            (Json_deserializers.resource_already_exists_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_metric_attribution_request) -> [])
      ~input_serializer:(fun (request : update_metric_attribution_request) ->
        Json_serializers.update_metric_attribution_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.UpdateMetricAttribution" ~service
      ~output_deserializer:Json_deserializers.update_metric_attribution_response_of_yojson
      ~error_deserializer

  let request context (request : update_metric_attribution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_metric_attribution_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRecommender = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_recommender_request) -> [])
      ~input_serializer:(fun (request : update_recommender_request) ->
        Json_serializers.update_recommender_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.UpdateRecommender" ~service
      ~output_deserializer:Json_deserializers.update_recommender_response_of_yojson
      ~error_deserializer

  let request context (request : update_recommender_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_recommender_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSolution = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.personalize#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.personalize#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.personalize#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.personalize#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_solution_request) -> [])
      ~input_serializer:(fun (request : update_solution_request) ->
        Json_serializers.update_solution_request_to_yojson request)
      ~shape_name:"AmazonPersonalize.UpdateSolution" ~service
      ~output_deserializer:Json_deserializers.update_solution_response_of_yojson ~error_deserializer

  let request context (request : update_solution_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_solution_request) =
    Smaws_Lib.Direct.call context operation request
end
