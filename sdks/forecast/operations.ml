open Types
open Service_metadata

module CreateAutoPredictor = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_auto_predictor_request) -> [])
      ~input_serializer:(fun (request : create_auto_predictor_request) ->
        Json_serializers.create_auto_predictor_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateAutoPredictor" ~service
      ~output_deserializer:Json_deserializers.create_auto_predictor_response_of_yojson
      ~error_deserializer

  let request context (request : create_auto_predictor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_auto_predictor_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataset = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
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
      ~endpoint_params:(fun (_ : create_dataset_request) -> [])
      ~input_serializer:(fun (request : create_dataset_request) ->
        Json_serializers.create_dataset_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateDataset" ~service
      ~output_deserializer:Json_deserializers.create_dataset_response_of_yojson ~error_deserializer

  let request context (request : create_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDatasetGroup = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_dataset_group_request) -> [])
      ~input_serializer:(fun (request : create_dataset_group_request) ->
        Json_serializers.create_dataset_group_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateDatasetGroup" ~service
      ~output_deserializer:Json_deserializers.create_dataset_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_dataset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dataset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDatasetImportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_dataset_import_job_request) -> [])
      ~input_serializer:(fun (request : create_dataset_import_job_request) ->
        Json_serializers.create_dataset_import_job_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateDatasetImportJob" ~service
      ~output_deserializer:Json_deserializers.create_dataset_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_dataset_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dataset_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateExplainability = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_explainability_request) -> [])
      ~input_serializer:(fun (request : create_explainability_request) ->
        Json_serializers.create_explainability_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateExplainability" ~service
      ~output_deserializer:Json_deserializers.create_explainability_response_of_yojson
      ~error_deserializer

  let request context (request : create_explainability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_explainability_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateExplainabilityExport = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_explainability_export_request) -> [])
      ~input_serializer:(fun (request : create_explainability_export_request) ->
        Json_serializers.create_explainability_export_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateExplainabilityExport" ~service
      ~output_deserializer:Json_deserializers.create_explainability_export_response_of_yojson
      ~error_deserializer

  let request context (request : create_explainability_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_explainability_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateForecast = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_forecast_request) -> [])
      ~input_serializer:(fun (request : create_forecast_request) ->
        Json_serializers.create_forecast_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateForecast" ~service
      ~output_deserializer:Json_deserializers.create_forecast_response_of_yojson ~error_deserializer

  let request context (request : create_forecast_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_forecast_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateForecastExportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_forecast_export_job_request) -> [])
      ~input_serializer:(fun (request : create_forecast_export_job_request) ->
        Json_serializers.create_forecast_export_job_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateForecastExportJob" ~service
      ~output_deserializer:Json_deserializers.create_forecast_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_forecast_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_forecast_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMonitor = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_monitor_request) -> [])
      ~input_serializer:(fun (request : create_monitor_request) ->
        Json_serializers.create_monitor_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateMonitor" ~service
      ~output_deserializer:Json_deserializers.create_monitor_response_of_yojson ~error_deserializer

  let request context (request : create_monitor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_monitor_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePredictor = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_predictor_request) -> [])
      ~input_serializer:(fun (request : create_predictor_request) ->
        Json_serializers.create_predictor_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreatePredictor" ~service
      ~output_deserializer:Json_deserializers.create_predictor_response_of_yojson
      ~error_deserializer

  let request context (request : create_predictor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_predictor_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePredictorBacktestExportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_predictor_backtest_export_job_request) -> [])
      ~input_serializer:(fun (request : create_predictor_backtest_export_job_request) ->
        Json_serializers.create_predictor_backtest_export_job_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreatePredictorBacktestExportJob" ~service
      ~output_deserializer:
        Json_deserializers.create_predictor_backtest_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : create_predictor_backtest_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_predictor_backtest_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWhatIfAnalysis = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_what_if_analysis_request) -> [])
      ~input_serializer:(fun (request : create_what_if_analysis_request) ->
        Json_serializers.create_what_if_analysis_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateWhatIfAnalysis" ~service
      ~output_deserializer:Json_deserializers.create_what_if_analysis_response_of_yojson
      ~error_deserializer

  let request context (request : create_what_if_analysis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_what_if_analysis_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWhatIfForecast = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_what_if_forecast_request) -> [])
      ~input_serializer:(fun (request : create_what_if_forecast_request) ->
        Json_serializers.create_what_if_forecast_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateWhatIfForecast" ~service
      ~output_deserializer:Json_deserializers.create_what_if_forecast_response_of_yojson
      ~error_deserializer

  let request context (request : create_what_if_forecast_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_what_if_forecast_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateWhatIfForecastExport = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceAlreadyExistsException _ -> "com.amazonaws.forecast#ResourceAlreadyExistsException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : create_what_if_forecast_export_request) -> [])
      ~input_serializer:(fun (request : create_what_if_forecast_export_request) ->
        Json_serializers.create_what_if_forecast_export_request_to_yojson request)
      ~shape_name:"AmazonForecast.CreateWhatIfForecastExport" ~service
      ~output_deserializer:Json_deserializers.create_what_if_forecast_export_response_of_yojson
      ~error_deserializer

  let request context (request : create_what_if_forecast_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_what_if_forecast_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataset = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~shape_name:"AmazonForecast.DeleteDataset" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDatasetGroup = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~shape_name:"AmazonForecast.DeleteDatasetGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_dataset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dataset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDatasetImportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_dataset_import_job_request) -> [])
      ~input_serializer:(fun (request : delete_dataset_import_job_request) ->
        Json_serializers.delete_dataset_import_job_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeleteDatasetImportJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_dataset_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dataset_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteExplainability = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_explainability_request) -> [])
      ~input_serializer:(fun (request : delete_explainability_request) ->
        Json_serializers.delete_explainability_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeleteExplainability" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_explainability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_explainability_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteExplainabilityExport = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_explainability_export_request) -> [])
      ~input_serializer:(fun (request : delete_explainability_export_request) ->
        Json_serializers.delete_explainability_export_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeleteExplainabilityExport" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_explainability_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_explainability_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteForecast = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_forecast_request) -> [])
      ~input_serializer:(fun (request : delete_forecast_request) ->
        Json_serializers.delete_forecast_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeleteForecast" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_forecast_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_forecast_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteForecastExportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_forecast_export_job_request) -> [])
      ~input_serializer:(fun (request : delete_forecast_export_job_request) ->
        Json_serializers.delete_forecast_export_job_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeleteForecastExportJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_forecast_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_forecast_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMonitor = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_monitor_request) -> [])
      ~input_serializer:(fun (request : delete_monitor_request) ->
        Json_serializers.delete_monitor_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeleteMonitor" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_monitor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_monitor_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePredictor = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_predictor_request) -> [])
      ~input_serializer:(fun (request : delete_predictor_request) ->
        Json_serializers.delete_predictor_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeletePredictor" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_predictor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_predictor_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePredictorBacktestExportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_predictor_backtest_export_job_request) -> [])
      ~input_serializer:(fun (request : delete_predictor_backtest_export_job_request) ->
        Json_serializers.delete_predictor_backtest_export_job_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeletePredictorBacktestExportJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_predictor_backtest_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_predictor_backtest_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourceTree = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_resource_tree_request) -> [])
      ~input_serializer:(fun (request : delete_resource_tree_request) ->
        Json_serializers.delete_resource_tree_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeleteResourceTree" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_resource_tree_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_tree_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWhatIfAnalysis = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_what_if_analysis_request) -> [])
      ~input_serializer:(fun (request : delete_what_if_analysis_request) ->
        Json_serializers.delete_what_if_analysis_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeleteWhatIfAnalysis" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_what_if_analysis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_what_if_analysis_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWhatIfForecast = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_what_if_forecast_request) -> [])
      ~input_serializer:(fun (request : delete_what_if_forecast_request) ->
        Json_serializers.delete_what_if_forecast_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeleteWhatIfForecast" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_what_if_forecast_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_what_if_forecast_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteWhatIfForecastExport = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : delete_what_if_forecast_export_request) -> [])
      ~input_serializer:(fun (request : delete_what_if_forecast_export_request) ->
        Json_serializers.delete_what_if_forecast_export_request_to_yojson request)
      ~shape_name:"AmazonForecast.DeleteWhatIfForecastExport" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_what_if_forecast_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_what_if_forecast_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAutoPredictor = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_auto_predictor_request) -> [])
      ~input_serializer:(fun (request : describe_auto_predictor_request) ->
        Json_serializers.describe_auto_predictor_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribeAutoPredictor" ~service
      ~output_deserializer:Json_deserializers.describe_auto_predictor_response_of_yojson
      ~error_deserializer

  let request context (request : describe_auto_predictor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_auto_predictor_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDataset = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~shape_name:"AmazonForecast.DescribeDataset" ~service
      ~output_deserializer:Json_deserializers.describe_dataset_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDatasetGroup = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~shape_name:"AmazonForecast.DescribeDatasetGroup" ~service
      ~output_deserializer:Json_deserializers.describe_dataset_group_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dataset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dataset_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDatasetImportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~shape_name:"AmazonForecast.DescribeDatasetImportJob" ~service
      ~output_deserializer:Json_deserializers.describe_dataset_import_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dataset_import_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dataset_import_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExplainability = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_explainability_request) -> [])
      ~input_serializer:(fun (request : describe_explainability_request) ->
        Json_serializers.describe_explainability_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribeExplainability" ~service
      ~output_deserializer:Json_deserializers.describe_explainability_response_of_yojson
      ~error_deserializer

  let request context (request : describe_explainability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_explainability_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExplainabilityExport = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_explainability_export_request) -> [])
      ~input_serializer:(fun (request : describe_explainability_export_request) ->
        Json_serializers.describe_explainability_export_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribeExplainabilityExport" ~service
      ~output_deserializer:Json_deserializers.describe_explainability_export_response_of_yojson
      ~error_deserializer

  let request context (request : describe_explainability_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_explainability_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeForecast = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_forecast_request) -> [])
      ~input_serializer:(fun (request : describe_forecast_request) ->
        Json_serializers.describe_forecast_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribeForecast" ~service
      ~output_deserializer:Json_deserializers.describe_forecast_response_of_yojson
      ~error_deserializer

  let request context (request : describe_forecast_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_forecast_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeForecastExportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_forecast_export_job_request) -> [])
      ~input_serializer:(fun (request : describe_forecast_export_job_request) ->
        Json_serializers.describe_forecast_export_job_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribeForecastExportJob" ~service
      ~output_deserializer:Json_deserializers.describe_forecast_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_forecast_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_forecast_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMonitor = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_monitor_request) -> [])
      ~input_serializer:(fun (request : describe_monitor_request) ->
        Json_serializers.describe_monitor_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribeMonitor" ~service
      ~output_deserializer:Json_deserializers.describe_monitor_response_of_yojson
      ~error_deserializer

  let request context (request : describe_monitor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_monitor_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePredictor = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_predictor_request) -> [])
      ~input_serializer:(fun (request : describe_predictor_request) ->
        Json_serializers.describe_predictor_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribePredictor" ~service
      ~output_deserializer:Json_deserializers.describe_predictor_response_of_yojson
      ~error_deserializer

  let request context (request : describe_predictor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_predictor_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePredictorBacktestExportJob = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_predictor_backtest_export_job_request) -> [])
      ~input_serializer:(fun (request : describe_predictor_backtest_export_job_request) ->
        Json_serializers.describe_predictor_backtest_export_job_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribePredictorBacktestExportJob" ~service
      ~output_deserializer:
        Json_deserializers.describe_predictor_backtest_export_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_predictor_backtest_export_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_predictor_backtest_export_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWhatIfAnalysis = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_what_if_analysis_request) -> [])
      ~input_serializer:(fun (request : describe_what_if_analysis_request) ->
        Json_serializers.describe_what_if_analysis_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribeWhatIfAnalysis" ~service
      ~output_deserializer:Json_deserializers.describe_what_if_analysis_response_of_yojson
      ~error_deserializer

  let request context (request : describe_what_if_analysis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_what_if_analysis_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWhatIfForecast = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_what_if_forecast_request) -> [])
      ~input_serializer:(fun (request : describe_what_if_forecast_request) ->
        Json_serializers.describe_what_if_forecast_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribeWhatIfForecast" ~service
      ~output_deserializer:Json_deserializers.describe_what_if_forecast_response_of_yojson
      ~error_deserializer

  let request context (request : describe_what_if_forecast_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_what_if_forecast_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeWhatIfForecastExport = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : describe_what_if_forecast_export_request) -> [])
      ~input_serializer:(fun (request : describe_what_if_forecast_export_request) ->
        Json_serializers.describe_what_if_forecast_export_request_to_yojson request)
      ~shape_name:"AmazonForecast.DescribeWhatIfForecastExport" ~service
      ~output_deserializer:Json_deserializers.describe_what_if_forecast_export_response_of_yojson
      ~error_deserializer

  let request context (request : describe_what_if_forecast_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_what_if_forecast_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAccuracyMetrics = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : get_accuracy_metrics_request) -> [])
      ~input_serializer:(fun (request : get_accuracy_metrics_request) ->
        Json_serializers.get_accuracy_metrics_request_to_yojson request)
      ~shape_name:"AmazonForecast.GetAccuracyMetrics" ~service
      ~output_deserializer:Json_deserializers.get_accuracy_metrics_response_of_yojson
      ~error_deserializer

  let request context (request : get_accuracy_metrics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_accuracy_metrics_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDatasetGroups = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~shape_name:"AmazonForecast.ListDatasetGroups" ~service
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
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~shape_name:"AmazonForecast.ListDatasetImportJobs" ~service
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
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_datasets_request) -> [])
      ~input_serializer:(fun (request : list_datasets_request) ->
        Json_serializers.list_datasets_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListDatasets" ~service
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

module ListExplainabilities = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_explainabilities_request) -> [])
      ~input_serializer:(fun (request : list_explainabilities_request) ->
        Json_serializers.list_explainabilities_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListExplainabilities" ~service
      ~output_deserializer:Json_deserializers.list_explainabilities_response_of_yojson
      ~error_deserializer

  let request context (request : list_explainabilities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_explainabilities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_explainabilities_request) (output : list_explainabilities_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_explainabilities_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_explainabilities_response) =
    match output.explainabilities with Some items -> items | None -> []
end

module ListExplainabilityExports = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_explainability_exports_request) -> [])
      ~input_serializer:(fun (request : list_explainability_exports_request) ->
        Json_serializers.list_explainability_exports_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListExplainabilityExports" ~service
      ~output_deserializer:Json_deserializers.list_explainability_exports_response_of_yojson
      ~error_deserializer

  let request context (request : list_explainability_exports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_explainability_exports_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_explainability_exports_request)
          (output : list_explainability_exports_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_explainability_exports_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_explainability_exports_response) =
    match output.explainability_exports with Some items -> items | None -> []
end

module ListForecastExportJobs = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_forecast_export_jobs_request) -> [])
      ~input_serializer:(fun (request : list_forecast_export_jobs_request) ->
        Json_serializers.list_forecast_export_jobs_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListForecastExportJobs" ~service
      ~output_deserializer:Json_deserializers.list_forecast_export_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_forecast_export_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_forecast_export_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_forecast_export_jobs_request)
          (output : list_forecast_export_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_forecast_export_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_forecast_export_jobs_response) =
    match output.forecast_export_jobs with Some items -> items | None -> []
end

module ListForecasts = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_forecasts_request) -> [])
      ~input_serializer:(fun (request : list_forecasts_request) ->
        Json_serializers.list_forecasts_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListForecasts" ~service
      ~output_deserializer:Json_deserializers.list_forecasts_response_of_yojson ~error_deserializer

  let request context (request : list_forecasts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_forecasts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_forecasts_request) (output : list_forecasts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_forecasts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_forecasts_response) =
    match output.forecasts with Some items -> items | None -> []
end

module ListMonitorEvaluations = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : list_monitor_evaluations_request) -> [])
      ~input_serializer:(fun (request : list_monitor_evaluations_request) ->
        Json_serializers.list_monitor_evaluations_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListMonitorEvaluations" ~service
      ~output_deserializer:Json_deserializers.list_monitor_evaluations_response_of_yojson
      ~error_deserializer

  let request context (request : list_monitor_evaluations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_monitor_evaluations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_monitor_evaluations_request)
          (output : list_monitor_evaluations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_monitor_evaluations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_monitor_evaluations_response) =
    match output.predictor_monitor_evaluations with Some items -> items | None -> []
end

module ListMonitors = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_monitors_request) -> [])
      ~input_serializer:(fun (request : list_monitors_request) ->
        Json_serializers.list_monitors_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListMonitors" ~service
      ~output_deserializer:Json_deserializers.list_monitors_response_of_yojson ~error_deserializer

  let request context (request : list_monitors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_monitors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_monitors_request) (output : list_monitors_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_monitors_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_monitors_response) =
    match output.monitors with Some items -> items | None -> []
end

module ListPredictorBacktestExportJobs = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_predictor_backtest_export_jobs_request) -> [])
      ~input_serializer:(fun (request : list_predictor_backtest_export_jobs_request) ->
        Json_serializers.list_predictor_backtest_export_jobs_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListPredictorBacktestExportJobs" ~service
      ~output_deserializer:Json_deserializers.list_predictor_backtest_export_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_predictor_backtest_export_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_predictor_backtest_export_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_predictor_backtest_export_jobs_request)
          (output : list_predictor_backtest_export_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_predictor_backtest_export_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_predictor_backtest_export_jobs_response) =
    match output.predictor_backtest_export_jobs with Some items -> items | None -> []
end

module ListPredictors = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_predictors_request) -> [])
      ~input_serializer:(fun (request : list_predictors_request) ->
        Json_serializers.list_predictors_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListPredictors" ~service
      ~output_deserializer:Json_deserializers.list_predictors_response_of_yojson ~error_deserializer

  let request context (request : list_predictors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_predictors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_predictors_request) (output : list_predictors_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_predictors_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_predictors_response) =
    match output.predictors with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListWhatIfAnalyses = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_what_if_analyses_request) -> [])
      ~input_serializer:(fun (request : list_what_if_analyses_request) ->
        Json_serializers.list_what_if_analyses_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListWhatIfAnalyses" ~service
      ~output_deserializer:Json_deserializers.list_what_if_analyses_response_of_yojson
      ~error_deserializer

  let request context (request : list_what_if_analyses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_what_if_analyses_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_what_if_analyses_request) (output : list_what_if_analyses_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_what_if_analyses_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_what_if_analyses_response) =
    match output.what_if_analyses with Some items -> items | None -> []
end

module ListWhatIfForecastExports = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_what_if_forecast_exports_request) -> [])
      ~input_serializer:(fun (request : list_what_if_forecast_exports_request) ->
        Json_serializers.list_what_if_forecast_exports_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListWhatIfForecastExports" ~service
      ~output_deserializer:Json_deserializers.list_what_if_forecast_exports_response_of_yojson
      ~error_deserializer

  let request context (request : list_what_if_forecast_exports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_what_if_forecast_exports_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_what_if_forecast_exports_request)
          (output : list_what_if_forecast_exports_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_what_if_forecast_exports_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_what_if_forecast_exports_response) =
    match output.what_if_forecast_exports with Some items -> items | None -> []
end

module ListWhatIfForecasts = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `InvalidNextTokenException _ -> "com.amazonaws.forecast#InvalidNextTokenException"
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
      ~endpoint_params:(fun (_ : list_what_if_forecasts_request) -> [])
      ~input_serializer:(fun (request : list_what_if_forecasts_request) ->
        Json_serializers.list_what_if_forecasts_request_to_yojson request)
      ~shape_name:"AmazonForecast.ListWhatIfForecasts" ~service
      ~output_deserializer:Json_deserializers.list_what_if_forecasts_response_of_yojson
      ~error_deserializer

  let request context (request : list_what_if_forecasts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_what_if_forecasts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_what_if_forecasts_request) (output : list_what_if_forecasts_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_what_if_forecasts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_what_if_forecasts_response) =
    match output.what_if_forecasts with Some items -> items | None -> []
end

module ResumeResource = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : resume_resource_request) -> [])
      ~input_serializer:(fun (request : resume_resource_request) ->
        Json_serializers.resume_resource_request_to_yojson request)
      ~shape_name:"AmazonForecast.ResumeResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : resume_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : resume_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopResource = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : stop_resource_request) -> [])
      ~input_serializer:(fun (request : stop_resource_request) ->
        Json_serializers.stop_resource_request_to_yojson request)
      ~shape_name:"AmazonForecast.StopResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `LimitExceededException _ -> "com.amazonaws.forecast#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidInputException" ->
          `InvalidInputException (Json_deserializers.invalid_input_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AmazonForecast.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AmazonForecast.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDatasetGroup = struct
  let error_to_string = function
    | `InvalidInputException _ -> "com.amazonaws.forecast#InvalidInputException"
    | `ResourceInUseException _ -> "com.amazonaws.forecast#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.forecast#ResourceNotFoundException"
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
      ~endpoint_params:(fun (_ : update_dataset_group_request) -> [])
      ~input_serializer:(fun (request : update_dataset_group_request) ->
        Json_serializers.update_dataset_group_request_to_yojson request)
      ~shape_name:"AmazonForecast.UpdateDatasetGroup" ~service
      ~output_deserializer:Json_deserializers.update_dataset_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_dataset_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_dataset_group_request) =
    Smaws_Lib.Direct.call context operation request
end
