open Types
open Service_metadata

module AddTags = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `InvalidTagException _ -> "com.amazonaws.machinelearning#InvalidTagException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | `TagLimitExceededException _ -> "com.amazonaws.machinelearning#TagLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TagLimitExceededException" ->
          `TagLimitExceededException
            (Json_deserializers.tag_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : add_tags_input) -> [])
      ~input_serializer:(fun (request : add_tags_input) ->
        Json_serializers.add_tags_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.AddTags" ~service
      ~output_deserializer:Json_deserializers.add_tags_output_of_yojson ~error_deserializer

  let request context (request : add_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBatchPrediction = struct
  let error_to_string = function
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.machinelearning#IdempotentParameterMismatchException"
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_batch_prediction_input) -> [])
      ~input_serializer:(fun (request : create_batch_prediction_input) ->
        Json_serializers.create_batch_prediction_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.CreateBatchPrediction" ~service
      ~output_deserializer:Json_deserializers.create_batch_prediction_output_of_yojson
      ~error_deserializer

  let request context (request : create_batch_prediction_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_batch_prediction_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataSourceFromRDS = struct
  let error_to_string = function
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.machinelearning#IdempotentParameterMismatchException"
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_data_source_from_rds_input) -> [])
      ~input_serializer:(fun (request : create_data_source_from_rds_input) ->
        Json_serializers.create_data_source_from_rds_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.CreateDataSourceFromRDS" ~service
      ~output_deserializer:Json_deserializers.create_data_source_from_rds_output_of_yojson
      ~error_deserializer

  let request context (request : create_data_source_from_rds_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_data_source_from_rds_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataSourceFromRedshift = struct
  let error_to_string = function
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.machinelearning#IdempotentParameterMismatchException"
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_data_source_from_redshift_input) -> [])
      ~input_serializer:(fun (request : create_data_source_from_redshift_input) ->
        Json_serializers.create_data_source_from_redshift_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.CreateDataSourceFromRedshift" ~service
      ~output_deserializer:Json_deserializers.create_data_source_from_redshift_output_of_yojson
      ~error_deserializer

  let request context (request : create_data_source_from_redshift_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_data_source_from_redshift_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataSourceFromS3 = struct
  let error_to_string = function
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.machinelearning#IdempotentParameterMismatchException"
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_data_source_from_s3_input) -> [])
      ~input_serializer:(fun (request : create_data_source_from_s3_input) ->
        Json_serializers.create_data_source_from_s3_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.CreateDataSourceFromS3" ~service
      ~output_deserializer:Json_deserializers.create_data_source_from_s3_output_of_yojson
      ~error_deserializer

  let request context (request : create_data_source_from_s3_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_data_source_from_s3_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEvaluation = struct
  let error_to_string = function
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.machinelearning#IdempotentParameterMismatchException"
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_evaluation_input) -> [])
      ~input_serializer:(fun (request : create_evaluation_input) ->
        Json_serializers.create_evaluation_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.CreateEvaluation" ~service
      ~output_deserializer:Json_deserializers.create_evaluation_output_of_yojson ~error_deserializer

  let request context (request : create_evaluation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_evaluation_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMLModel = struct
  let error_to_string = function
    | `IdempotentParameterMismatchException _ ->
        "com.amazonaws.machinelearning#IdempotentParameterMismatchException"
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "IdempotentParameterMismatchException" ->
          `IdempotentParameterMismatchException
            (Json_deserializers.idempotent_parameter_mismatch_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_ml_model_input) -> [])
      ~input_serializer:(fun (request : create_ml_model_input) ->
        Json_serializers.create_ml_model_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.CreateMLModel" ~service
      ~output_deserializer:Json_deserializers.create_ml_model_output_of_yojson ~error_deserializer

  let request context (request : create_ml_model_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ml_model_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRealtimeEndpoint = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_realtime_endpoint_input) -> [])
      ~input_serializer:(fun (request : create_realtime_endpoint_input) ->
        Json_serializers.create_realtime_endpoint_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.CreateRealtimeEndpoint" ~service
      ~output_deserializer:Json_deserializers.create_realtime_endpoint_output_of_yojson
      ~error_deserializer

  let request context (request : create_realtime_endpoint_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_realtime_endpoint_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBatchPrediction = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_batch_prediction_input) -> [])
      ~input_serializer:(fun (request : delete_batch_prediction_input) ->
        Json_serializers.delete_batch_prediction_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DeleteBatchPrediction" ~service
      ~output_deserializer:Json_deserializers.delete_batch_prediction_output_of_yojson
      ~error_deserializer

  let request context (request : delete_batch_prediction_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_batch_prediction_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataSource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_data_source_input) -> [])
      ~input_serializer:(fun (request : delete_data_source_input) ->
        Json_serializers.delete_data_source_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DeleteDataSource" ~service
      ~output_deserializer:Json_deserializers.delete_data_source_output_of_yojson
      ~error_deserializer

  let request context (request : delete_data_source_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_data_source_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEvaluation = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_evaluation_input) -> [])
      ~input_serializer:(fun (request : delete_evaluation_input) ->
        Json_serializers.delete_evaluation_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DeleteEvaluation" ~service
      ~output_deserializer:Json_deserializers.delete_evaluation_output_of_yojson ~error_deserializer

  let request context (request : delete_evaluation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_evaluation_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMLModel = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_ml_model_input) -> [])
      ~input_serializer:(fun (request : delete_ml_model_input) ->
        Json_serializers.delete_ml_model_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DeleteMLModel" ~service
      ~output_deserializer:Json_deserializers.delete_ml_model_output_of_yojson ~error_deserializer

  let request context (request : delete_ml_model_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ml_model_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRealtimeEndpoint = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_realtime_endpoint_input) -> [])
      ~input_serializer:(fun (request : delete_realtime_endpoint_input) ->
        Json_serializers.delete_realtime_endpoint_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DeleteRealtimeEndpoint" ~service
      ~output_deserializer:Json_deserializers.delete_realtime_endpoint_output_of_yojson
      ~error_deserializer

  let request context (request : delete_realtime_endpoint_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_realtime_endpoint_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTags = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `InvalidTagException _ -> "com.amazonaws.machinelearning#InvalidTagException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "InvalidTagException" ->
          `InvalidTagException (Json_deserializers.invalid_tag_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_tags_input) -> [])
      ~input_serializer:(fun (request : delete_tags_input) ->
        Json_serializers.delete_tags_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DeleteTags" ~service
      ~output_deserializer:Json_deserializers.delete_tags_output_of_yojson ~error_deserializer

  let request context (request : delete_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBatchPredictions = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_batch_predictions_input) -> [])
      ~input_serializer:(fun (request : describe_batch_predictions_input) ->
        Json_serializers.describe_batch_predictions_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DescribeBatchPredictions" ~service
      ~output_deserializer:Json_deserializers.describe_batch_predictions_output_of_yojson
      ~error_deserializer

  let request context (request : describe_batch_predictions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_batch_predictions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_batch_predictions_input)
          (output : describe_batch_predictions_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_batch_predictions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_batch_predictions_output) =
    match output.results with Some items -> items | None -> []
end

module DescribeDataSources = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_data_sources_input) -> [])
      ~input_serializer:(fun (request : describe_data_sources_input) ->
        Json_serializers.describe_data_sources_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DescribeDataSources" ~service
      ~output_deserializer:Json_deserializers.describe_data_sources_output_of_yojson
      ~error_deserializer

  let request context (request : describe_data_sources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_data_sources_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_data_sources_input) (output : describe_data_sources_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_data_sources_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_data_sources_output) =
    match output.results with Some items -> items | None -> []
end

module DescribeEvaluations = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_evaluations_input) -> [])
      ~input_serializer:(fun (request : describe_evaluations_input) ->
        Json_serializers.describe_evaluations_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DescribeEvaluations" ~service
      ~output_deserializer:Json_deserializers.describe_evaluations_output_of_yojson
      ~error_deserializer

  let request context (request : describe_evaluations_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_evaluations_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_evaluations_input) (output : describe_evaluations_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_evaluations_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_evaluations_output) =
    match output.results with Some items -> items | None -> []
end

module DescribeMLModels = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ml_models_input) -> [])
      ~input_serializer:(fun (request : describe_ml_models_input) ->
        Json_serializers.describe_ml_models_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DescribeMLModels" ~service
      ~output_deserializer:Json_deserializers.describe_ml_models_output_of_yojson
      ~error_deserializer

  let request context (request : describe_ml_models_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ml_models_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_ml_models_input) (output : describe_ml_models_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_ml_models_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_ml_models_output) =
    match output.results with Some items -> items | None -> []
end

module DescribeTags = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : describe_tags_input) -> [])
      ~input_serializer:(fun (request : describe_tags_input) ->
        Json_serializers.describe_tags_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.DescribeTags" ~service
      ~output_deserializer:Json_deserializers.describe_tags_output_of_yojson ~error_deserializer

  let request context (request : describe_tags_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tags_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetBatchPrediction = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_batch_prediction_input) -> [])
      ~input_serializer:(fun (request : get_batch_prediction_input) ->
        Json_serializers.get_batch_prediction_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.GetBatchPrediction" ~service
      ~output_deserializer:Json_deserializers.get_batch_prediction_output_of_yojson
      ~error_deserializer

  let request context (request : get_batch_prediction_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_batch_prediction_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDataSource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_data_source_input) -> [])
      ~input_serializer:(fun (request : get_data_source_input) ->
        Json_serializers.get_data_source_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.GetDataSource" ~service
      ~output_deserializer:Json_deserializers.get_data_source_output_of_yojson ~error_deserializer

  let request context (request : get_data_source_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_data_source_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetEvaluation = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_evaluation_input) -> [])
      ~input_serializer:(fun (request : get_evaluation_input) ->
        Json_serializers.get_evaluation_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.GetEvaluation" ~service
      ~output_deserializer:Json_deserializers.get_evaluation_output_of_yojson ~error_deserializer

  let request context (request : get_evaluation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_evaluation_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetMLModel = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_ml_model_input) -> [])
      ~input_serializer:(fun (request : get_ml_model_input) ->
        Json_serializers.get_ml_model_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.GetMLModel" ~service
      ~output_deserializer:Json_deserializers.get_ml_model_output_of_yojson ~error_deserializer

  let request context (request : get_ml_model_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ml_model_input) =
    Smaws_Lib.Direct.call context operation request
end

module Predict = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.machinelearning#LimitExceededException"
    | `PredictorNotMountedException _ ->
        "com.amazonaws.machinelearning#PredictorNotMountedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "PredictorNotMountedException" ->
          `PredictorNotMountedException
            (Json_deserializers.predictor_not_mounted_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : predict_input) -> [])
      ~input_serializer:(fun (request : predict_input) ->
        Json_serializers.predict_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.Predict" ~service
      ~output_deserializer:Json_deserializers.predict_output_of_yojson ~error_deserializer

  let request context (request : predict_input) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : predict_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBatchPrediction = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_batch_prediction_input) -> [])
      ~input_serializer:(fun (request : update_batch_prediction_input) ->
        Json_serializers.update_batch_prediction_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.UpdateBatchPrediction" ~service
      ~output_deserializer:Json_deserializers.update_batch_prediction_output_of_yojson
      ~error_deserializer

  let request context (request : update_batch_prediction_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_batch_prediction_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDataSource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_data_source_input) -> [])
      ~input_serializer:(fun (request : update_data_source_input) ->
        Json_serializers.update_data_source_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.UpdateDataSource" ~service
      ~output_deserializer:Json_deserializers.update_data_source_output_of_yojson
      ~error_deserializer

  let request context (request : update_data_source_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_data_source_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEvaluation = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_evaluation_input) -> [])
      ~input_serializer:(fun (request : update_evaluation_input) ->
        Json_serializers.update_evaluation_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.UpdateEvaluation" ~service
      ~output_deserializer:Json_deserializers.update_evaluation_output_of_yojson ~error_deserializer

  let request context (request : update_evaluation_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_evaluation_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMLModel = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.machinelearning#InternalServerException"
    | `InvalidInputException _ -> "com.amazonaws.machinelearning#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.machinelearning#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_ml_model_input) -> [])
      ~input_serializer:(fun (request : update_ml_model_input) ->
        Json_serializers.update_ml_model_input_to_yojson request)
      ~shape_name:"AmazonML_20141212.UpdateMLModel" ~service
      ~output_deserializer:Json_deserializers.update_ml_model_output_of_yojson ~error_deserializer

  let request context (request : update_ml_model_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_ml_model_input) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_batch_predictions_output (x : describe_batch_predictions_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "Results",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_batch_predictions v) x.results );
      ]

  and jmespath_of_batch_predictions (x : batch_predictions) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_batch_prediction v) x)

  and jmespath_of_batch_prediction (x : batch_prediction) =
    Smaws_Lib.Jmespath.Object
      [
        ( "InvalidRecordCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.invalid_record_count );
        ( "TotalRecordCount",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.total_record_count );
        ( "StartedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.started_at );
        ( "FinishedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.finished_at );
        ( "ComputeTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.compute_time );
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "OutputUri",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.output_uri );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_entity_status v) x.status );
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ( "LastUpdatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_updated_at );
        ( "CreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "CreatedByIamUser",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.created_by_iam_user );
        ( "InputDataLocationS3",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.input_data_location_s3 );
        ( "BatchPredictionDataSourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.batch_prediction_data_source_id );
        ( "MLModelId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.ml_model_id );
        ( "BatchPredictionId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.batch_prediction_id );
      ]

  and jmespath_of_entity_status (x : entity_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DELETED -> "DELETED"
      | COMPLETED -> "COMPLETED"
      | FAILED -> "FAILED"
      | INPROGRESS -> "INPROGRESS"
      | PENDING -> "PENDING"
      | Unknown_value v -> v)

  and jmespath_of_describe_data_sources_output (x : describe_data_sources_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "Results",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_data_sources v) x.results );
      ]

  and jmespath_of_data_sources (x : data_sources) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_data_source v) x)

  and jmespath_of_data_source (x : data_source) =
    Smaws_Lib.Jmespath.Object
      [
        ( "StartedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.started_at );
        ( "FinishedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.finished_at );
        ( "ComputeTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.compute_time );
        ( "ComputeStatistics",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.compute_statistics );
        ( "RoleARN",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.role_ar_n );
        ( "RDSMetadata",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_rds_metadata v) x.rds_metadata );
        ( "RedshiftMetadata",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_redshift_metadata v)
            x.redshift_metadata );
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_entity_status v) x.status );
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ( "NumberOfFiles",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.number_of_files );
        ( "DataSizeInBytes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.data_size_in_bytes );
        ( "LastUpdatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_updated_at );
        ( "CreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "CreatedByIamUser",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.created_by_iam_user );
        ( "DataRearrangement",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.data_rearrangement );
        ( "DataLocationS3",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.data_location_s3 );
        ( "DataSourceId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.data_source_id
        );
      ]

  and jmespath_of_rds_metadata (x : rds_metadata) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DataPipelineId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.data_pipeline_id );
        ( "ServiceRole",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.service_role
        );
        ( "ResourceRole",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.resource_role
        );
        ( "SelectSqlQuery",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.select_sql_query );
        ( "DatabaseUserName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.database_user_name );
        ( "Database",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_rds_database v) x.database );
      ]

  and jmespath_of_rds_database (x : rds_database) =
    Smaws_Lib.Jmespath.Object
      [
        ("DatabaseName", Smaws_Lib.Jmespath.String x.database_name);
        ("InstanceIdentifier", Smaws_Lib.Jmespath.String x.instance_identifier);
      ]

  and jmespath_of_redshift_metadata (x : redshift_metadata) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SelectSqlQuery",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.select_sql_query );
        ( "DatabaseUserName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.database_user_name );
        ( "RedshiftDatabase",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_redshift_database v)
            x.redshift_database );
      ]

  and jmespath_of_redshift_database (x : redshift_database) =
    Smaws_Lib.Jmespath.Object
      [
        ("ClusterIdentifier", Smaws_Lib.Jmespath.String x.cluster_identifier);
        ("DatabaseName", Smaws_Lib.Jmespath.String x.database_name);
      ]

  and jmespath_of_describe_evaluations_output (x : describe_evaluations_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ( "Results",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_evaluations v) x.results );
      ]

  and jmespath_of_evaluations (x : evaluations) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_evaluation v) x)

  and jmespath_of_evaluation (x : evaluation) =
    Smaws_Lib.Jmespath.Object
      [
        ( "StartedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.started_at );
        ( "FinishedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.finished_at );
        ( "ComputeTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.compute_time );
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "PerformanceMetrics",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_performance_metrics v)
            x.performance_metrics );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_entity_status v) x.status );
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ( "LastUpdatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_updated_at );
        ( "CreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "CreatedByIamUser",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.created_by_iam_user );
        ( "InputDataLocationS3",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.input_data_location_s3 );
        ( "EvaluationDataSourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.evaluation_data_source_id );
        ( "MLModelId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.ml_model_id );
        ( "EvaluationId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.evaluation_id
        );
      ]

  and jmespath_of_performance_metrics (x : performance_metrics) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Properties",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_performance_metrics_properties v)
            x.properties );
      ]

  and jmespath_of_performance_metrics_properties (x : performance_metrics_properties) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_describe_ml_models_output (x : describe_ml_models_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NextToken",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.next_token );
        ("Results", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_ml_models v) x.results);
      ]

  and jmespath_of_ml_models (x : ml_models) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_ml_model v) x)

  and jmespath_of_ml_model (x : ml_model) =
    Smaws_Lib.Jmespath.Object
      [
        ( "StartedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.started_at );
        ( "FinishedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.finished_at );
        ( "ComputeTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.compute_time );
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "ScoreThresholdLastUpdatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.score_threshold_last_updated_at );
        ( "ScoreThreshold",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Number v)
            x.score_threshold );
        ( "MLModelType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_ml_model_type v) x.ml_model_type
        );
        ( "Algorithm",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_algorithm v) x.algorithm );
        ( "InputDataLocationS3",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.input_data_location_s3 );
        ( "TrainingParameters",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_training_parameters v)
            x.training_parameters );
        ( "EndpointInfo",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_realtime_endpoint_info v)
            x.endpoint_info );
        ( "SizeInBytes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.size_in_bytes );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_entity_status v) x.status );
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
        ( "LastUpdatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_updated_at );
        ( "CreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "CreatedByIamUser",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.created_by_iam_user );
        ( "TrainingDataSourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.training_data_source_id );
        ( "MLModelId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.ml_model_id );
      ]

  and jmespath_of_ml_model_type (x : ml_model_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | MULTICLASS -> "MULTICLASS"
      | BINARY -> "BINARY"
      | REGRESSION -> "REGRESSION"
      | Unknown_value v -> v)

  and jmespath_of_algorithm (x : algorithm) =
    Smaws_Lib.Jmespath.String (match x with SGD -> "sgd" | Unknown_value v -> v)

  and jmespath_of_training_parameters (x : training_parameters) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           (Smaws_Lib.Waiter.Convert.key (Smaws_Lib.Jmespath.String k), Smaws_Lib.Jmespath.String v))
         x)

  and jmespath_of_realtime_endpoint_info (x : realtime_endpoint_info) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EndpointStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_realtime_endpoint_status v)
            x.endpoint_status );
        ( "EndpointUrl",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.endpoint_url
        );
        ( "CreatedAt",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.created_at );
        ( "PeakRequestsPerSecond",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.peak_requests_per_second );
      ]

  and jmespath_of_realtime_endpoint_status (x : realtime_endpoint_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | UPDATING -> "UPDATING"
      | READY -> "READY"
      | NONE -> "NONE"
      | Unknown_value v -> v)

  let batch_prediction_available =
    {
      Smaws_Lib.Waiter.name = "BatchPredictionAvailable";
      operation = DescribeBatchPredictions.operation;
      to_jmespath = jmespath_of_describe_batch_predictions_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Results[].Status";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Results[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_batch_prediction_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait batch_prediction_available input

  let data_source_available =
    {
      Smaws_Lib.Waiter.name = "DataSourceAvailable";
      operation = DescribeDataSources.operation;
      to_jmespath = jmespath_of_describe_data_sources_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Results[].Status";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Results[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_data_source_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait data_source_available input

  let evaluation_available =
    {
      Smaws_Lib.Waiter.name = "EvaluationAvailable";
      operation = DescribeEvaluations.operation;
      to_jmespath = jmespath_of_describe_evaluations_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Results[].Status";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Results[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_evaluation_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait evaluation_available input

  let ml_model_available =
    {
      Smaws_Lib.Waiter.name = "MLModelAvailable";
      operation = DescribeMLModels.operation;
      to_jmespath = jmespath_of_describe_ml_models_output;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Results[].Status";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "Results[].Status";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_ml_model_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait ml_model_available input
end
