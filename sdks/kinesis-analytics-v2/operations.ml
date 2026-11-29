open Types
open Service_metadata

module AddApplicationCloudWatchLoggingOption = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidApplicationConfigurationException _ ->
        "com.amazonaws.kinesisanalyticsv2#InvalidApplicationConfigurationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidApplicationConfigurationException" ->
          `InvalidApplicationConfigurationException
            (Json_deserializers.invalid_application_configuration_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : add_application_cloud_watch_logging_option_request) -> [])
      ~input_serializer:(fun (request : add_application_cloud_watch_logging_option_request) ->
        Json_serializers.add_application_cloud_watch_logging_option_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.AddApplicationCloudWatchLoggingOption" ~service
      ~output_deserializer:
        Json_deserializers.add_application_cloud_watch_logging_option_response_of_yojson
      ~error_deserializer

  let request context (request : add_application_cloud_watch_logging_option_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_application_cloud_watch_logging_option_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddApplicationInput = struct
  let error_to_string = function
    | `CodeValidationException _ -> "com.amazonaws.kinesisanalyticsv2#CodeValidationException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CodeValidationException" ->
          `CodeValidationException
            (Json_deserializers.code_validation_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : add_application_input_request) -> [])
      ~input_serializer:(fun (request : add_application_input_request) ->
        Json_serializers.add_application_input_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.AddApplicationInput" ~service
      ~output_deserializer:Json_deserializers.add_application_input_response_of_yojson
      ~error_deserializer

  let request context (request : add_application_input_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_application_input_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddApplicationInputProcessingConfiguration = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : add_application_input_processing_configuration_request) -> [])
      ~input_serializer:(fun (request : add_application_input_processing_configuration_request) ->
        Json_serializers.add_application_input_processing_configuration_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.AddApplicationInputProcessingConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.add_application_input_processing_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : add_application_input_processing_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : add_application_input_processing_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddApplicationOutput = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : add_application_output_request) -> [])
      ~input_serializer:(fun (request : add_application_output_request) ->
        Json_serializers.add_application_output_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.AddApplicationOutput" ~service
      ~output_deserializer:Json_deserializers.add_application_output_response_of_yojson
      ~error_deserializer

  let request context (request : add_application_output_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_application_output_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddApplicationReferenceDataSource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : add_application_reference_data_source_request) -> [])
      ~input_serializer:(fun (request : add_application_reference_data_source_request) ->
        Json_serializers.add_application_reference_data_source_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.AddApplicationReferenceDataSource" ~service
      ~output_deserializer:
        Json_deserializers.add_application_reference_data_source_response_of_yojson
      ~error_deserializer

  let request context (request : add_application_reference_data_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_application_reference_data_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module AddApplicationVpcConfiguration = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidApplicationConfigurationException _ ->
        "com.amazonaws.kinesisanalyticsv2#InvalidApplicationConfigurationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidApplicationConfigurationException" ->
          `InvalidApplicationConfigurationException
            (Json_deserializers.invalid_application_configuration_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : add_application_vpc_configuration_request) -> [])
      ~input_serializer:(fun (request : add_application_vpc_configuration_request) ->
        Json_serializers.add_application_vpc_configuration_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.AddApplicationVpcConfiguration" ~service
      ~output_deserializer:Json_deserializers.add_application_vpc_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : add_application_vpc_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_application_vpc_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApplication = struct
  let error_to_string = function
    | `CodeValidationException _ -> "com.amazonaws.kinesisanalyticsv2#CodeValidationException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.kinesisanalyticsv2#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `TooManyTagsException _ -> "com.amazonaws.kinesisanalyticsv2#TooManyTagsException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CodeValidationException" ->
          `CodeValidationException
            (Json_deserializers.code_validation_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_application_request) -> [])
      ~input_serializer:(fun (request : create_application_request) ->
        Json_serializers.create_application_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.CreateApplication" ~service
      ~output_deserializer:Json_deserializers.create_application_response_of_yojson
      ~error_deserializer

  let request context (request : create_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApplicationPresignedUrl = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_application_presigned_url_request) -> [])
      ~input_serializer:(fun (request : create_application_presigned_url_request) ->
        Json_serializers.create_application_presigned_url_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.CreateApplicationPresignedUrl" ~service
      ~output_deserializer:Json_deserializers.create_application_presigned_url_response_of_yojson
      ~error_deserializer

  let request context (request : create_application_presigned_url_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_application_presigned_url_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateApplicationSnapshot = struct
  let error_to_string = function
    | `InvalidApplicationConfigurationException _ ->
        "com.amazonaws.kinesisanalyticsv2#InvalidApplicationConfigurationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.kinesisanalyticsv2#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidApplicationConfigurationException" ->
          `InvalidApplicationConfigurationException
            (Json_deserializers.invalid_application_configuration_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_application_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_application_snapshot_request) ->
        Json_serializers.create_application_snapshot_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.CreateApplicationSnapshot" ~service
      ~output_deserializer:Json_deserializers.create_application_snapshot_response_of_yojson
      ~error_deserializer

  let request context (request : create_application_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_application_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplication = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidApplicationConfigurationException _ ->
        "com.amazonaws.kinesisanalyticsv2#InvalidApplicationConfigurationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidApplicationConfigurationException" ->
          `InvalidApplicationConfigurationException
            (Json_deserializers.invalid_application_configuration_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_application_request) -> [])
      ~input_serializer:(fun (request : delete_application_request) ->
        Json_serializers.delete_application_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DeleteApplication" ~service
      ~output_deserializer:Json_deserializers.delete_application_response_of_yojson
      ~error_deserializer

  let request context (request : delete_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationCloudWatchLoggingOption = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidApplicationConfigurationException _ ->
        "com.amazonaws.kinesisanalyticsv2#InvalidApplicationConfigurationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidApplicationConfigurationException" ->
          `InvalidApplicationConfigurationException
            (Json_deserializers.invalid_application_configuration_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_application_cloud_watch_logging_option_request) -> [])
      ~input_serializer:(fun (request : delete_application_cloud_watch_logging_option_request) ->
        Json_serializers.delete_application_cloud_watch_logging_option_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DeleteApplicationCloudWatchLoggingOption" ~service
      ~output_deserializer:
        Json_deserializers.delete_application_cloud_watch_logging_option_response_of_yojson
      ~error_deserializer

  let request context (request : delete_application_cloud_watch_logging_option_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_application_cloud_watch_logging_option_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationInputProcessingConfiguration = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_application_input_processing_configuration_request) -> [])
      ~input_serializer:(fun
          (request : delete_application_input_processing_configuration_request) ->
        Json_serializers.delete_application_input_processing_configuration_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DeleteApplicationInputProcessingConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.delete_application_input_processing_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_application_input_processing_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_application_input_processing_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationOutput = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_application_output_request) -> [])
      ~input_serializer:(fun (request : delete_application_output_request) ->
        Json_serializers.delete_application_output_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DeleteApplicationOutput" ~service
      ~output_deserializer:Json_deserializers.delete_application_output_response_of_yojson
      ~error_deserializer

  let request context (request : delete_application_output_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_output_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationReferenceDataSource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_application_reference_data_source_request) -> [])
      ~input_serializer:(fun (request : delete_application_reference_data_source_request) ->
        Json_serializers.delete_application_reference_data_source_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DeleteApplicationReferenceDataSource" ~service
      ~output_deserializer:
        Json_deserializers.delete_application_reference_data_source_response_of_yojson
      ~error_deserializer

  let request context (request : delete_application_reference_data_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_reference_data_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationSnapshot = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_application_snapshot_request) -> [])
      ~input_serializer:(fun (request : delete_application_snapshot_request) ->
        Json_serializers.delete_application_snapshot_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DeleteApplicationSnapshot" ~service
      ~output_deserializer:Json_deserializers.delete_application_snapshot_response_of_yojson
      ~error_deserializer

  let request context (request : delete_application_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteApplicationVpcConfiguration = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidApplicationConfigurationException _ ->
        "com.amazonaws.kinesisanalyticsv2#InvalidApplicationConfigurationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidApplicationConfigurationException" ->
          `InvalidApplicationConfigurationException
            (Json_deserializers.invalid_application_configuration_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_application_vpc_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_application_vpc_configuration_request) ->
        Json_serializers.delete_application_vpc_configuration_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DeleteApplicationVpcConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.delete_application_vpc_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_application_vpc_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_application_vpc_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplication = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_application_request) -> [])
      ~input_serializer:(fun (request : describe_application_request) ->
        Json_serializers.describe_application_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DescribeApplication" ~service
      ~output_deserializer:Json_deserializers.describe_application_response_of_yojson
      ~error_deserializer

  let request context (request : describe_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplicationOperation = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_application_operation_request) -> [])
      ~input_serializer:(fun (request : describe_application_operation_request) ->
        Json_serializers.describe_application_operation_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DescribeApplicationOperation" ~service
      ~output_deserializer:Json_deserializers.describe_application_operation_response_of_yojson
      ~error_deserializer

  let request context (request : describe_application_operation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_application_operation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplicationSnapshot = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_application_snapshot_request) -> [])
      ~input_serializer:(fun (request : describe_application_snapshot_request) ->
        Json_serializers.describe_application_snapshot_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DescribeApplicationSnapshot" ~service
      ~output_deserializer:Json_deserializers.describe_application_snapshot_response_of_yojson
      ~error_deserializer

  let request context (request : describe_application_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_application_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeApplicationVersion = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_application_version_request) -> [])
      ~input_serializer:(fun (request : describe_application_version_request) ->
        Json_serializers.describe_application_version_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DescribeApplicationVersion" ~service
      ~output_deserializer:Json_deserializers.describe_application_version_response_of_yojson
      ~error_deserializer

  let request context (request : describe_application_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_application_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module DiscoverInputSchema = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceProvisionedThroughputExceededException _ ->
        "com.amazonaws.kinesisanalyticsv2#ResourceProvisionedThroughputExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.kinesisanalyticsv2#ServiceUnavailableException"
    | `UnableToDetectSchemaException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnableToDetectSchemaException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceProvisionedThroughputExceededException" ->
          `ResourceProvisionedThroughputExceededException
            (Json_deserializers.resource_provisioned_throughput_exceeded_exception_of_yojson tree
               path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "UnableToDetectSchemaException" ->
          `UnableToDetectSchemaException
            (Json_deserializers.unable_to_detect_schema_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : discover_input_schema_request) -> [])
      ~input_serializer:(fun (request : discover_input_schema_request) ->
        Json_serializers.discover_input_schema_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.DiscoverInputSchema" ~service
      ~output_deserializer:Json_deserializers.discover_input_schema_response_of_yojson
      ~error_deserializer

  let request context (request : discover_input_schema_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : discover_input_schema_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListApplicationOperations = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_operations_request) -> [])
      ~input_serializer:(fun (request : list_application_operations_request) ->
        Json_serializers.list_application_operations_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.ListApplicationOperations" ~service
      ~output_deserializer:Json_deserializers.list_application_operations_response_of_yojson
      ~error_deserializer

  let request context (request : list_application_operations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_operations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_operations_request)
          (output : list_application_operations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_operations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_application_operations_response) =
    match output.application_operation_info_list with Some items -> items | None -> []
end

module ListApplicationSnapshots = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_snapshots_request) -> [])
      ~input_serializer:(fun (request : list_application_snapshots_request) ->
        Json_serializers.list_application_snapshots_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.ListApplicationSnapshots" ~service
      ~output_deserializer:Json_deserializers.list_application_snapshots_response_of_yojson
      ~error_deserializer

  let request context (request : list_application_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_snapshots_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_snapshots_request)
          (output : list_application_snapshots_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_snapshots_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_application_snapshots_response) =
    match output.snapshot_summaries with Some items -> items | None -> []
end

module ListApplicationVersions = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_application_versions_request) -> [])
      ~input_serializer:(fun (request : list_application_versions_request) ->
        Json_serializers.list_application_versions_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.ListApplicationVersions" ~service
      ~output_deserializer:Json_deserializers.list_application_versions_response_of_yojson
      ~error_deserializer

  let request context (request : list_application_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_application_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_application_versions_request)
          (output : list_application_versions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_application_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_application_versions_response) =
    match output.application_version_summaries with Some items -> items | None -> []
end

module ListApplications = struct
  let error_to_string = function
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_applications_request) -> [])
      ~input_serializer:(fun (request : list_applications_request) ->
        Json_serializers.list_applications_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.ListApplications" ~service
      ~output_deserializer:Json_deserializers.list_applications_response_of_yojson
      ~error_deserializer

  let request context (request : list_applications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_applications_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_applications_request) (output : list_applications_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_applications_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_applications_response) =
    match Some output.application_summaries with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~shape_name:"KinesisAnalytics_20180523.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module RollbackApplication = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : rollback_application_request) -> [])
      ~input_serializer:(fun (request : rollback_application_request) ->
        Json_serializers.rollback_application_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.RollbackApplication" ~service
      ~output_deserializer:Json_deserializers.rollback_application_response_of_yojson
      ~error_deserializer

  let request context (request : rollback_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rollback_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartApplication = struct
  let error_to_string = function
    | `InvalidApplicationConfigurationException _ ->
        "com.amazonaws.kinesisanalyticsv2#InvalidApplicationConfigurationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidApplicationConfigurationException" ->
          `InvalidApplicationConfigurationException
            (Json_deserializers.invalid_application_configuration_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : start_application_request) -> [])
      ~input_serializer:(fun (request : start_application_request) ->
        Json_serializers.start_application_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.StartApplication" ~service
      ~output_deserializer:Json_deserializers.start_application_response_of_yojson
      ~error_deserializer

  let request context (request : start_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopApplication = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidApplicationConfigurationException _ ->
        "com.amazonaws.kinesisanalyticsv2#InvalidApplicationConfigurationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidApplicationConfigurationException" ->
          `InvalidApplicationConfigurationException
            (Json_deserializers.invalid_application_configuration_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : stop_application_request) -> [])
      ~input_serializer:(fun (request : stop_application_request) ->
        Json_serializers.stop_application_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.StopApplication" ~service
      ~output_deserializer:Json_deserializers.stop_application_response_of_yojson
      ~error_deserializer

  let request context (request : stop_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.kinesisanalyticsv2#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~shape_name:"KinesisAnalytics_20180523.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.kinesisanalyticsv2#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApplication = struct
  let error_to_string = function
    | `CodeValidationException _ -> "com.amazonaws.kinesisanalyticsv2#CodeValidationException"
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidApplicationConfigurationException _ ->
        "com.amazonaws.kinesisanalyticsv2#InvalidApplicationConfigurationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `InvalidRequestException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.kinesisanalyticsv2#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CodeValidationException" ->
          `CodeValidationException
            (Json_deserializers.code_validation_exception_of_yojson tree path)
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidApplicationConfigurationException" ->
          `InvalidApplicationConfigurationException
            (Json_deserializers.invalid_application_configuration_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_application_request) -> [])
      ~input_serializer:(fun (request : update_application_request) ->
        Json_serializers.update_application_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.UpdateApplication" ~service
      ~output_deserializer:Json_deserializers.update_application_response_of_yojson
      ~error_deserializer

  let request context (request : update_application_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_application_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateApplicationMaintenanceConfiguration = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.kinesisanalyticsv2#ConcurrentModificationException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesisanalyticsv2#InvalidArgumentException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesisanalyticsv2#ResourceNotFoundException"
    | `UnsupportedOperationException _ ->
        "com.amazonaws.kinesisanalyticsv2#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_application_maintenance_configuration_request) -> [])
      ~input_serializer:(fun (request : update_application_maintenance_configuration_request) ->
        Json_serializers.update_application_maintenance_configuration_request_to_yojson request)
      ~shape_name:"KinesisAnalytics_20180523.UpdateApplicationMaintenanceConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.update_application_maintenance_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_application_maintenance_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_application_maintenance_configuration_request)
      =
    Smaws_Lib.Direct.call context operation request
end
