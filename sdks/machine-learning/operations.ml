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
