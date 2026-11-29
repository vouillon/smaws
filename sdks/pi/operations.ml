open Types
open Service_metadata

module CreatePerformanceAnalysisReport = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_performance_analysis_report_request) -> [])
      ~input_serializer:(fun (request : create_performance_analysis_report_request) ->
        Json_serializers.create_performance_analysis_report_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.CreatePerformanceAnalysisReport" ~service
      ~output_deserializer:Json_deserializers.create_performance_analysis_report_response_of_yojson
      ~error_deserializer

  let request context (request : create_performance_analysis_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_performance_analysis_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePerformanceAnalysisReport = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_performance_analysis_report_request) -> [])
      ~input_serializer:(fun (request : delete_performance_analysis_report_request) ->
        Json_serializers.delete_performance_analysis_report_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.DeletePerformanceAnalysisReport" ~service
      ~output_deserializer:Json_deserializers.delete_performance_analysis_report_response_of_yojson
      ~error_deserializer

  let request context (request : delete_performance_analysis_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_performance_analysis_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDimensionKeys = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_dimension_keys_request) -> [])
      ~input_serializer:(fun (request : describe_dimension_keys_request) ->
        Json_serializers.describe_dimension_keys_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.DescribeDimensionKeys" ~service
      ~output_deserializer:Json_deserializers.describe_dimension_keys_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dimension_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dimension_keys_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_dimension_keys_request)
          (output : describe_dimension_keys_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_dimension_keys_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetDimensionKeyDetails = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_dimension_key_details_request) -> [])
      ~input_serializer:(fun (request : get_dimension_key_details_request) ->
        Json_serializers.get_dimension_key_details_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.GetDimensionKeyDetails" ~service
      ~output_deserializer:Json_deserializers.get_dimension_key_details_response_of_yojson
      ~error_deserializer

  let request context (request : get_dimension_key_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_dimension_key_details_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPerformanceAnalysisReport = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_performance_analysis_report_request) -> [])
      ~input_serializer:(fun (request : get_performance_analysis_report_request) ->
        Json_serializers.get_performance_analysis_report_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.GetPerformanceAnalysisReport" ~service
      ~output_deserializer:Json_deserializers.get_performance_analysis_report_response_of_yojson
      ~error_deserializer

  let request context (request : get_performance_analysis_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_performance_analysis_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourceMetadata = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_metadata_request) -> [])
      ~input_serializer:(fun (request : get_resource_metadata_request) ->
        Json_serializers.get_resource_metadata_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.GetResourceMetadata" ~service
      ~output_deserializer:Json_deserializers.get_resource_metadata_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourceMetrics = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_resource_metrics_request) -> [])
      ~input_serializer:(fun (request : get_resource_metrics_request) ->
        Json_serializers.get_resource_metrics_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.GetResourceMetrics" ~service
      ~output_deserializer:Json_deserializers.get_resource_metrics_response_of_yojson
      ~error_deserializer

  let request context (request : get_resource_metrics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_metrics_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_resource_metrics_request) (output : get_resource_metrics_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_resource_metrics_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListAvailableResourceDimensions = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_available_resource_dimensions_request) -> [])
      ~input_serializer:(fun (request : list_available_resource_dimensions_request) ->
        Json_serializers.list_available_resource_dimensions_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.ListAvailableResourceDimensions" ~service
      ~output_deserializer:Json_deserializers.list_available_resource_dimensions_response_of_yojson
      ~error_deserializer

  let request context (request : list_available_resource_dimensions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_available_resource_dimensions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_available_resource_dimensions_request)
          (output : list_available_resource_dimensions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_available_resource_dimensions_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListAvailableResourceMetrics = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_available_resource_metrics_request) -> [])
      ~input_serializer:(fun (request : list_available_resource_metrics_request) ->
        Json_serializers.list_available_resource_metrics_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.ListAvailableResourceMetrics" ~service
      ~output_deserializer:Json_deserializers.list_available_resource_metrics_response_of_yojson
      ~error_deserializer

  let request context (request : list_available_resource_metrics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_available_resource_metrics_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_available_resource_metrics_request)
          (output : list_available_resource_metrics_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_available_resource_metrics_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListPerformanceAnalysisReportRecommendations = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_performance_analysis_report_recommendations_request) -> [])
      ~input_serializer:(fun (request : list_performance_analysis_report_recommendations_request) ->
        Json_serializers.list_performance_analysis_report_recommendations_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.ListPerformanceAnalysisReportRecommendations"
      ~service
      ~output_deserializer:
        Json_deserializers.list_performance_analysis_report_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : list_performance_analysis_report_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_performance_analysis_report_recommendations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_performance_analysis_report_recommendations_request)
          (output : list_performance_analysis_report_recommendations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_performance_analysis_report_recommendations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_performance_analysis_report_recommendations_response) =
    match output.recommendations with Some items -> items | None -> []
end

module ListPerformanceAnalysisReports = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_performance_analysis_reports_request) -> [])
      ~input_serializer:(fun (request : list_performance_analysis_reports_request) ->
        Json_serializers.list_performance_analysis_reports_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.ListPerformanceAnalysisReports" ~service
      ~output_deserializer:Json_deserializers.list_performance_analysis_reports_response_of_yojson
      ~error_deserializer

  let request context (request : list_performance_analysis_reports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_performance_analysis_reports_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_performance_analysis_reports_request)
          (output : list_performance_analysis_reports_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_performance_analysis_reports_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalServiceError _ -> "com.amazonaws.pi#InternalServiceError"
    | `InvalidArgumentException _ -> "com.amazonaws.pi#InvalidArgumentException"
    | `NotAuthorizedException _ -> "com.amazonaws.pi#NotAuthorizedException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceError" ->
          `InternalServiceError (Json_deserializers.internal_service_error_of_yojson tree path)
      | _, "InvalidArgumentException" ->
          `InvalidArgumentException
            (Json_deserializers.invalid_argument_exception_of_yojson tree path)
      | _, "NotAuthorizedException" ->
          `NotAuthorizedException (Json_deserializers.not_authorized_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"PerformanceInsightsv20180227.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end
