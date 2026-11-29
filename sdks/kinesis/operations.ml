open Types
open Service_metadata

module AddTagsToStream = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : add_tags_to_stream_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : add_tags_to_stream_input) ->
        Json_serializers.add_tags_to_stream_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.AddTagsToStream" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : add_tags_to_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_to_stream_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStream = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ValidationException _ -> "com.amazonaws.kinesis#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_stream_input) -> [])
      ~input_serializer:(fun (request : create_stream_input) ->
        Json_serializers.create_stream_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.CreateStream" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : create_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_stream_input) =
    Smaws_Lib.Direct.call context operation request
end

module DecreaseStreamRetentionPeriod = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : decrease_stream_retention_period_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : decrease_stream_retention_period_input) ->
        Json_serializers.decrease_stream_retention_period_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.DecreaseStreamRetentionPeriod" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : decrease_stream_retention_period_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : decrease_stream_retention_period_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : delete_resource_policy_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Some ("ResourceARN", Smaws_Lib.Endpoints.String request.resource_ar_n);
          ])
      ~input_serializer:(fun (request : delete_resource_policy_input) ->
        Json_serializers.delete_resource_policy_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.DeleteResourcePolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteStream = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : delete_stream_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : delete_stream_input) ->
        Json_serializers.delete_stream_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.DeleteStream" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_stream_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterStreamConsumer = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : deregister_stream_consumer_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map
              (fun v -> ("ConsumerARN", Smaws_Lib.Endpoints.String v))
              request.consumer_ar_n;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : deregister_stream_consumer_input) ->
        Json_serializers.deregister_stream_consumer_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.DeregisterStreamConsumer" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : deregister_stream_consumer_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_stream_consumer_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountSettings = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_account_settings_input) -> [])
      ~input_serializer:(fun (request : describe_account_settings_input) ->
        Json_serializers.describe_account_settings_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.DescribeAccountSettings" ~service
      ~output_deserializer:Json_deserializers.describe_account_settings_output_of_yojson
      ~error_deserializer

  let request context (request : describe_account_settings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_settings_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLimits = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_limits_input) -> [])
      ~input_serializer:(fun (request : describe_limits_input) ->
        Json_serializers.describe_limits_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.DescribeLimits" ~service
      ~output_deserializer:Json_deserializers.describe_limits_output_of_yojson ~error_deserializer

  let request context (request : describe_limits_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_limits_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStream = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : describe_stream_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : describe_stream_input) ->
        Json_serializers.describe_stream_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.DescribeStream" ~service
      ~output_deserializer:Json_deserializers.describe_stream_output_of_yojson ~error_deserializer

  let request context (request : describe_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stream_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStreamConsumer = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : describe_stream_consumer_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map
              (fun v -> ("ConsumerARN", Smaws_Lib.Endpoints.String v))
              request.consumer_ar_n;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : describe_stream_consumer_input) ->
        Json_serializers.describe_stream_consumer_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.DescribeStreamConsumer" ~service
      ~output_deserializer:Json_deserializers.describe_stream_consumer_output_of_yojson
      ~error_deserializer

  let request context (request : describe_stream_consumer_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stream_consumer_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStreamSummary = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : describe_stream_summary_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : describe_stream_summary_input) ->
        Json_serializers.describe_stream_summary_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.DescribeStreamSummary" ~service
      ~output_deserializer:Json_deserializers.describe_stream_summary_output_of_yojson
      ~error_deserializer

  let request context (request : describe_stream_summary_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stream_summary_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisableEnhancedMonitoring = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : disable_enhanced_monitoring_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : disable_enhanced_monitoring_input) ->
        Json_serializers.disable_enhanced_monitoring_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.DisableEnhancedMonitoring" ~service
      ~output_deserializer:Json_deserializers.enhanced_monitoring_output_of_yojson
      ~error_deserializer

  let request context (request : disable_enhanced_monitoring_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_enhanced_monitoring_input) =
    Smaws_Lib.Direct.call context operation request
end

module EnableEnhancedMonitoring = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : enable_enhanced_monitoring_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : enable_enhanced_monitoring_input) ->
        Json_serializers.enable_enhanced_monitoring_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.EnableEnhancedMonitoring" ~service
      ~output_deserializer:Json_deserializers.enhanced_monitoring_output_of_yojson
      ~error_deserializer

  let request context (request : enable_enhanced_monitoring_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_enhanced_monitoring_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetRecords = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `ExpiredIteratorException _ -> "com.amazonaws.kinesis#ExpiredIteratorException"
    | `InternalFailureException _ -> "com.amazonaws.kinesis#InternalFailureException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `KMSAccessDeniedException _ -> "com.amazonaws.kinesis#KMSAccessDeniedException"
    | `KMSDisabledException _ -> "com.amazonaws.kinesis#KMSDisabledException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kinesis#KMSInvalidStateException"
    | `KMSNotFoundException _ -> "com.amazonaws.kinesis#KMSNotFoundException"
    | `KMSOptInRequired _ -> "com.amazonaws.kinesis#KMSOptInRequired"
    | `KMSThrottlingException _ -> "com.amazonaws.kinesis#KMSThrottlingException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.kinesis#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ExpiredIteratorException" ->
          `ExpiredIteratorException
            (Json_deserializers.expired_iterator_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "KMSAccessDeniedException" ->
          `KMSAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KMSDisabledException" ->
          `KMSDisabledException (Json_deserializers.kms_disabled_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KMSNotFoundException" ->
          `KMSNotFoundException (Json_deserializers.kms_not_found_exception_of_yojson tree path)
      | _, "KMSOptInRequired" ->
          `KMSOptInRequired (Json_deserializers.kms_opt_in_required_of_yojson tree path)
      | _, "KMSThrottlingException" ->
          `KMSThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : get_records_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "data");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : get_records_input) ->
        Json_serializers.get_records_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.GetRecords" ~service
      ~output_deserializer:Json_deserializers.get_records_output_of_yojson ~error_deserializer

  let request context (request : get_records_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_records_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : get_resource_policy_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Some ("ResourceARN", Smaws_Lib.Endpoints.String request.resource_ar_n);
          ])
      ~input_serializer:(fun (request : get_resource_policy_input) ->
        Json_serializers.get_resource_policy_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.GetResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.get_resource_policy_output_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetShardIterator = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InternalFailureException _ -> "com.amazonaws.kinesis#InternalFailureException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.kinesis#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : get_shard_iterator_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "data");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : get_shard_iterator_input) ->
        Json_serializers.get_shard_iterator_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.GetShardIterator" ~service
      ~output_deserializer:Json_deserializers.get_shard_iterator_output_of_yojson
      ~error_deserializer

  let request context (request : get_shard_iterator_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_shard_iterator_input) =
    Smaws_Lib.Direct.call context operation request
end

module IncreaseStreamRetentionPeriod = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : increase_stream_retention_period_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : increase_stream_retention_period_input) ->
        Json_serializers.increase_stream_retention_period_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.IncreaseStreamRetentionPeriod" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : increase_stream_retention_period_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : increase_stream_retention_period_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListShards = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `ExpiredNextTokenException _ -> "com.amazonaws.kinesis#ExpiredNextTokenException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ExpiredNextTokenException" ->
          `ExpiredNextTokenException
            (Json_deserializers.expired_next_token_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : list_shards_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : list_shards_input) ->
        Json_serializers.list_shards_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.ListShards" ~service
      ~output_deserializer:Json_deserializers.list_shards_output_of_yojson ~error_deserializer

  let request context (request : list_shards_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_shards_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListStreamConsumers = struct
  let error_to_string = function
    | `ExpiredNextTokenException _ -> "com.amazonaws.kinesis#ExpiredNextTokenException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExpiredNextTokenException" ->
          `ExpiredNextTokenException
            (Json_deserializers.expired_next_token_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : list_stream_consumers_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Some ("StreamARN", Smaws_Lib.Endpoints.String request.stream_ar_n);
          ])
      ~input_serializer:(fun (request : list_stream_consumers_input) ->
        Json_serializers.list_stream_consumers_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.ListStreamConsumers" ~service
      ~output_deserializer:Json_deserializers.list_stream_consumers_output_of_yojson
      ~error_deserializer

  let request context (request : list_stream_consumers_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_stream_consumers_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_stream_consumers_input) (output : list_stream_consumers_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_stream_consumers_input) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListStreams = struct
  let error_to_string = function
    | `ExpiredNextTokenException _ -> "com.amazonaws.kinesis#ExpiredNextTokenException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ExpiredNextTokenException" ->
          `ExpiredNextTokenException
            (Json_deserializers.expired_next_token_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_streams_input) -> [])
      ~input_serializer:(fun (request : list_streams_input) ->
        Json_serializers.list_streams_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.ListStreams" ~service
      ~output_deserializer:Json_deserializers.list_streams_output_of_yojson ~error_deserializer

  let request context (request : list_streams_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_streams_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_streams_input) (output : list_streams_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_streams_input) = Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : list_tags_for_resource_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Some ("ResourceARN", Smaws_Lib.Endpoints.String request.resource_ar_n);
          ])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForStream = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : list_tags_for_stream_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : list_tags_for_stream_input) ->
        Json_serializers.list_tags_for_stream_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.ListTagsForStream" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_stream_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_stream_input) =
    Smaws_Lib.Direct.call context operation request
end

module MergeShards = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.kinesis#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : merge_shards_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : merge_shards_input) ->
        Json_serializers.merge_shards_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.MergeShards" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : merge_shards_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : merge_shards_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutRecord = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InternalFailureException _ -> "com.amazonaws.kinesis#InternalFailureException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `KMSAccessDeniedException _ -> "com.amazonaws.kinesis#KMSAccessDeniedException"
    | `KMSDisabledException _ -> "com.amazonaws.kinesis#KMSDisabledException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kinesis#KMSInvalidStateException"
    | `KMSNotFoundException _ -> "com.amazonaws.kinesis#KMSNotFoundException"
    | `KMSOptInRequired _ -> "com.amazonaws.kinesis#KMSOptInRequired"
    | `KMSThrottlingException _ -> "com.amazonaws.kinesis#KMSThrottlingException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.kinesis#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "KMSAccessDeniedException" ->
          `KMSAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KMSDisabledException" ->
          `KMSDisabledException (Json_deserializers.kms_disabled_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KMSNotFoundException" ->
          `KMSNotFoundException (Json_deserializers.kms_not_found_exception_of_yojson tree path)
      | _, "KMSOptInRequired" ->
          `KMSOptInRequired (Json_deserializers.kms_opt_in_required_of_yojson tree path)
      | _, "KMSThrottlingException" ->
          `KMSThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : put_record_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "data");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : put_record_input) ->
        Json_serializers.put_record_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.PutRecord" ~service
      ~output_deserializer:Json_deserializers.put_record_output_of_yojson ~error_deserializer

  let request context (request : put_record_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_record_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutRecords = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InternalFailureException _ -> "com.amazonaws.kinesis#InternalFailureException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `KMSAccessDeniedException _ -> "com.amazonaws.kinesis#KMSAccessDeniedException"
    | `KMSDisabledException _ -> "com.amazonaws.kinesis#KMSDisabledException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kinesis#KMSInvalidStateException"
    | `KMSNotFoundException _ -> "com.amazonaws.kinesis#KMSNotFoundException"
    | `KMSOptInRequired _ -> "com.amazonaws.kinesis#KMSOptInRequired"
    | `KMSThrottlingException _ -> "com.amazonaws.kinesis#KMSThrottlingException"
    | `ProvisionedThroughputExceededException _ ->
        "com.amazonaws.kinesis#ProvisionedThroughputExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "KMSAccessDeniedException" ->
          `KMSAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KMSDisabledException" ->
          `KMSDisabledException (Json_deserializers.kms_disabled_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KMSNotFoundException" ->
          `KMSNotFoundException (Json_deserializers.kms_not_found_exception_of_yojson tree path)
      | _, "KMSOptInRequired" ->
          `KMSOptInRequired (Json_deserializers.kms_opt_in_required_of_yojson tree path)
      | _, "KMSThrottlingException" ->
          `KMSThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
      | _, "ProvisionedThroughputExceededException" ->
          `ProvisionedThroughputExceededException
            (Json_deserializers.provisioned_throughput_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (request : put_records_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "data");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : put_records_input) ->
        Json_serializers.put_records_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.PutRecords" ~service
      ~output_deserializer:Json_deserializers.put_records_output_of_yojson ~error_deserializer

  let request context (request : put_records_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_records_input) =
    Smaws_Lib.Direct.call context operation request
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : put_resource_policy_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Some ("ResourceARN", Smaws_Lib.Endpoints.String request.resource_ar_n);
          ])
      ~input_serializer:(fun (request : put_resource_policy_input) ->
        Json_serializers.put_resource_policy_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.PutResourcePolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterStreamConsumer = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : register_stream_consumer_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Some ("StreamARN", Smaws_Lib.Endpoints.String request.stream_ar_n);
          ])
      ~input_serializer:(fun (request : register_stream_consumer_input) ->
        Json_serializers.register_stream_consumer_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.RegisterStreamConsumer" ~service
      ~output_deserializer:Json_deserializers.register_stream_consumer_output_of_yojson
      ~error_deserializer

  let request context (request : register_stream_consumer_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_stream_consumer_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTagsFromStream = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : remove_tags_from_stream_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : remove_tags_from_stream_input) ->
        Json_serializers.remove_tags_from_stream_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.RemoveTagsFromStream" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : remove_tags_from_stream_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_from_stream_input) =
    Smaws_Lib.Direct.call context operation request
end

module SplitShard = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.kinesis#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : split_shard_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : split_shard_input) ->
        Json_serializers.split_shard_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.SplitShard" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : split_shard_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : split_shard_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartStreamEncryption = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `KMSAccessDeniedException _ -> "com.amazonaws.kinesis#KMSAccessDeniedException"
    | `KMSDisabledException _ -> "com.amazonaws.kinesis#KMSDisabledException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kinesis#KMSInvalidStateException"
    | `KMSNotFoundException _ -> "com.amazonaws.kinesis#KMSNotFoundException"
    | `KMSOptInRequired _ -> "com.amazonaws.kinesis#KMSOptInRequired"
    | `KMSThrottlingException _ -> "com.amazonaws.kinesis#KMSThrottlingException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "KMSAccessDeniedException" ->
          `KMSAccessDeniedException
            (Json_deserializers.kms_access_denied_exception_of_yojson tree path)
      | _, "KMSDisabledException" ->
          `KMSDisabledException (Json_deserializers.kms_disabled_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "KMSNotFoundException" ->
          `KMSNotFoundException (Json_deserializers.kms_not_found_exception_of_yojson tree path)
      | _, "KMSOptInRequired" ->
          `KMSOptInRequired (Json_deserializers.kms_opt_in_required_of_yojson tree path)
      | _, "KMSThrottlingException" ->
          `KMSThrottlingException (Json_deserializers.kms_throttling_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : start_stream_encryption_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : start_stream_encryption_input) ->
        Json_serializers.start_stream_encryption_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.StartStreamEncryption" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : start_stream_encryption_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_stream_encryption_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopStreamEncryption = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : stop_stream_encryption_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : stop_stream_encryption_input) ->
        Json_serializers.stop_stream_encryption_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.StopStreamEncryption" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_stream_encryption_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_stream_encryption_input) =
    Smaws_Lib.Direct.call context operation request
end

module SubscribeToShard = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : subscribe_to_shard_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "data");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Some ("ConsumerARN", Smaws_Lib.Endpoints.String request.consumer_ar_n);
          ])
      ~input_serializer:(fun (request : subscribe_to_shard_input) ->
        Json_serializers.subscribe_to_shard_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.SubscribeToShard" ~service
      ~output_deserializer:Json_deserializers.subscribe_to_shard_output_of_yojson
      ~error_deserializer

  let request context (request : subscribe_to_shard_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : subscribe_to_shard_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : tag_resource_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Some ("ResourceARN", Smaws_Lib.Endpoints.String request.resource_ar_n);
          ])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.TagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : untag_resource_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Some ("ResourceARN", Smaws_Lib.Endpoints.String request.resource_ar_n);
          ])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.UntagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccountSettings = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ValidationException _ -> "com.amazonaws.kinesis#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_account_settings_input) -> [])
      ~input_serializer:(fun (request : update_account_settings_input) ->
        Json_serializers.update_account_settings_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.UpdateAccountSettings" ~service
      ~output_deserializer:Json_deserializers.update_account_settings_output_of_yojson
      ~error_deserializer

  let request context (request : update_account_settings_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_account_settings_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMaxRecordSize = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.kinesis#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : update_max_record_size_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : update_max_record_size_input) ->
        Json_serializers.update_max_record_size_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.UpdateMaxRecordSize" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_max_record_size_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_max_record_size_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateShardCount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.kinesis#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : update_shard_count_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : update_shard_count_input) ->
        Json_serializers.update_shard_count_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.UpdateShardCount" ~service
      ~output_deserializer:Json_deserializers.update_shard_count_output_of_yojson
      ~error_deserializer

  let request context (request : update_shard_count_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_shard_count_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStreamMode = struct
  let error_to_string = function
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.kinesis#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : update_stream_mode_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Some ("StreamARN", Smaws_Lib.Endpoints.String request.stream_ar_n);
          ])
      ~input_serializer:(fun (request : update_stream_mode_input) ->
        Json_serializers.update_stream_mode_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.UpdateStreamMode" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_stream_mode_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_stream_mode_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateStreamWarmThroughput = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kinesis#AccessDeniedException"
    | `InvalidArgumentException _ -> "com.amazonaws.kinesis#InvalidArgumentException"
    | `LimitExceededException _ -> "com.amazonaws.kinesis#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.kinesis#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kinesis#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.kinesis#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (request : update_stream_warm_throughput_input) ->
        List.filter_map Fun.id
          [
            Some ("OperationType", Smaws_Lib.Endpoints.String "control");
            Option.map (fun v -> ("StreamId", Smaws_Lib.Endpoints.String v)) request.stream_id;
            Option.map (fun v -> ("StreamARN", Smaws_Lib.Endpoints.String v)) request.stream_ar_n;
          ])
      ~input_serializer:(fun (request : update_stream_warm_throughput_input) ->
        Json_serializers.update_stream_warm_throughput_input_to_yojson request)
      ~shape_name:"Kinesis_20131202.UpdateStreamWarmThroughput" ~service
      ~output_deserializer:Json_deserializers.update_stream_warm_throughput_output_of_yojson
      ~error_deserializer

  let request context (request : update_stream_warm_throughput_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_stream_warm_throughput_input) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_stream_output (x : describe_stream_output) =
    Smaws_Lib.Jmespath.Object
      [ ("StreamDescription", jmespath_of_stream_description x.stream_description) ]

  and jmespath_of_stream_description (x : stream_description) =
    Smaws_Lib.Jmespath.Object
      [
        ("KeyId", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.key_id);
        ( "EncryptionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_encryption_type v)
            x.encryption_type );
        ("EnhancedMonitoring", jmespath_of_enhanced_monitoring_list x.enhanced_monitoring);
        ( "StreamCreationTimestamp",
          Smaws_Lib.Waiter.Convert.of_timestamp x.stream_creation_timestamp );
        ("RetentionPeriodHours", Smaws_Lib.Waiter.Convert.of_int x.retention_period_hours);
        ("HasMoreShards", Smaws_Lib.Jmespath.Bool x.has_more_shards);
        ("Shards", jmespath_of_shard_list x.shards);
        ( "StreamModeDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_stream_mode_details v)
            x.stream_mode_details );
        ("StreamStatus", jmespath_of_stream_status x.stream_status);
        ("StreamARN", Smaws_Lib.Jmespath.String x.stream_ar_n);
        ("StreamName", Smaws_Lib.Jmespath.String x.stream_name);
      ]

  and jmespath_of_encryption_type (x : encryption_type) =
    Smaws_Lib.Jmespath.String (match x with KMS -> "KMS" | NONE -> "NONE" | Unknown_value v -> v)

  and jmespath_of_enhanced_monitoring_list (x : enhanced_monitoring_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_enhanced_metrics v) x)

  and jmespath_of_enhanced_metrics (x : enhanced_metrics) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ShardLevelMetrics",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_metrics_name_list v)
            x.shard_level_metrics );
      ]

  and jmespath_of_metrics_name_list (x : metrics_name_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_metrics_name v) x)

  and jmespath_of_metrics_name (x : metrics_name) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ALL -> "ALL"
      | ITERATOR_AGE_MILLISECONDS -> "IteratorAgeMilliseconds"
      | READ_PROVISIONED_THROUGHPUT_EXCEEDED -> "ReadProvisionedThroughputExceeded"
      | WRITE_PROVISIONED_THROUGHPUT_EXCEEDED -> "WriteProvisionedThroughputExceeded"
      | OUTGOING_RECORDS -> "OutgoingRecords"
      | OUTGOING_BYTES -> "OutgoingBytes"
      | INCOMING_RECORDS -> "IncomingRecords"
      | INCOMING_BYTES -> "IncomingBytes"
      | Unknown_value v -> v)

  and jmespath_of_shard_list (x : shard_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_shard v) x)

  and jmespath_of_shard (x : shard) =
    Smaws_Lib.Jmespath.Object
      [
        ("SequenceNumberRange", jmespath_of_sequence_number_range x.sequence_number_range);
        ("HashKeyRange", jmespath_of_hash_key_range x.hash_key_range);
        ( "AdjacentParentShardId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.adjacent_parent_shard_id );
        ( "ParentShardId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.parent_shard_id );
        ("ShardId", Smaws_Lib.Jmespath.String x.shard_id);
      ]

  and jmespath_of_sequence_number_range (x : sequence_number_range) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EndingSequenceNumber",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ending_sequence_number );
        ("StartingSequenceNumber", Smaws_Lib.Jmespath.String x.starting_sequence_number);
      ]

  and jmespath_of_hash_key_range (x : hash_key_range) =
    Smaws_Lib.Jmespath.Object
      [
        ("EndingHashKey", Smaws_Lib.Jmespath.String x.ending_hash_key);
        ("StartingHashKey", Smaws_Lib.Jmespath.String x.starting_hash_key);
      ]

  and jmespath_of_stream_mode_details (x : stream_mode_details) =
    Smaws_Lib.Jmespath.Object [ ("StreamMode", jmespath_of_stream_mode x.stream_mode) ]

  and jmespath_of_stream_mode (x : stream_mode) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ON_DEMAND -> "ON_DEMAND"
      | PROVISIONED -> "PROVISIONED"
      | Unknown_value v -> v)

  and jmespath_of_stream_status (x : stream_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UPDATING -> "UPDATING"
      | ACTIVE -> "ACTIVE"
      | DELETING -> "DELETING"
      | CREATING -> "CREATING"
      | Unknown_value v -> v)

  let stream_exists =
    {
      Smaws_Lib.Waiter.name = "StreamExists";
      operation = DescribeStream.operation;
      to_jmespath = jmespath_of_describe_stream_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "StreamDescription.StreamStatus";
                  expected = "ACTIVE";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_stream_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait stream_exists input

  let stream_not_exists =
    {
      Smaws_Lib.Waiter.name = "StreamNotExists";
      operation = DescribeStream.operation;
      to_jmespath = (fun _ -> Smaws_Lib.Jmespath.Null);
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ResourceNotFoundException";
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_stream_not_exists context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait stream_not_exists input
end
