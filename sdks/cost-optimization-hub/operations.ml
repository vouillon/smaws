open Types
open Service_metadata

module GetPreferences = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.costoptimizationhub#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.costoptimizationhub#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.costoptimizationhub#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.costoptimizationhub#ValidationException"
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
      ~endpoint_params:(fun (_ : get_preferences_request) -> [])
      ~input_serializer:(fun (request : get_preferences_request) ->
        Json_serializers.get_preferences_request_to_yojson request)
      ~shape_name:"CostOptimizationHubService.GetPreferences" ~service
      ~output_deserializer:Json_deserializers.get_preferences_response_of_yojson ~error_deserializer

  let request context (request : get_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_preferences_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRecommendation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.costoptimizationhub#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.costoptimizationhub#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costoptimizationhub#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.costoptimizationhub#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.costoptimizationhub#ValidationException"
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
      ~endpoint_params:(fun (_ : get_recommendation_request) -> [])
      ~input_serializer:(fun (request : get_recommendation_request) ->
        Json_serializers.get_recommendation_request_to_yojson request)
      ~shape_name:"CostOptimizationHubService.GetRecommendation" ~service
      ~output_deserializer:Json_deserializers.get_recommendation_response_of_yojson
      ~error_deserializer

  let request context (request : get_recommendation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_recommendation_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListEfficiencyMetrics = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.costoptimizationhub#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.costoptimizationhub#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.costoptimizationhub#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.costoptimizationhub#ValidationException"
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
      ~endpoint_params:(fun (_ : list_efficiency_metrics_request) -> [])
      ~input_serializer:(fun (request : list_efficiency_metrics_request) ->
        Json_serializers.list_efficiency_metrics_request_to_yojson request)
      ~shape_name:"CostOptimizationHubService.ListEfficiencyMetrics" ~service
      ~output_deserializer:Json_deserializers.list_efficiency_metrics_response_of_yojson
      ~error_deserializer

  let request context (request : list_efficiency_metrics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_efficiency_metrics_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_efficiency_metrics_request)
          (output : list_efficiency_metrics_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_efficiency_metrics_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_efficiency_metrics_response) =
    match output.efficiency_metrics_by_group with Some items -> items | None -> []
end

module ListEnrollmentStatuses = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.costoptimizationhub#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.costoptimizationhub#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.costoptimizationhub#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.costoptimizationhub#ValidationException"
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
      ~endpoint_params:(fun (_ : list_enrollment_statuses_request) -> [])
      ~input_serializer:(fun (request : list_enrollment_statuses_request) ->
        Json_serializers.list_enrollment_statuses_request_to_yojson request)
      ~shape_name:"CostOptimizationHubService.ListEnrollmentStatuses" ~service
      ~output_deserializer:Json_deserializers.list_enrollment_statuses_response_of_yojson
      ~error_deserializer

  let request context (request : list_enrollment_statuses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_enrollment_statuses_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_enrollment_statuses_request)
          (output : list_enrollment_statuses_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_enrollment_statuses_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_enrollment_statuses_response) =
    match output.items with Some items -> items | None -> []
end

module ListRecommendationSummaries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.costoptimizationhub#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.costoptimizationhub#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.costoptimizationhub#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.costoptimizationhub#ValidationException"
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
      ~endpoint_params:(fun (_ : list_recommendation_summaries_request) -> [])
      ~input_serializer:(fun (request : list_recommendation_summaries_request) ->
        Json_serializers.list_recommendation_summaries_request_to_yojson request)
      ~shape_name:"CostOptimizationHubService.ListRecommendationSummaries" ~service
      ~output_deserializer:Json_deserializers.list_recommendation_summaries_response_of_yojson
      ~error_deserializer

  let request context (request : list_recommendation_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_recommendation_summaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_recommendation_summaries_request)
          (output : list_recommendation_summaries_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_recommendation_summaries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_recommendation_summaries_response) =
    match output.items with Some items -> items | None -> []
end

module ListRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.costoptimizationhub#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.costoptimizationhub#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.costoptimizationhub#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.costoptimizationhub#ValidationException"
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
      ~endpoint_params:(fun (_ : list_recommendations_request) -> [])
      ~input_serializer:(fun (request : list_recommendations_request) ->
        Json_serializers.list_recommendations_request_to_yojson request)
      ~shape_name:"CostOptimizationHubService.ListRecommendations" ~service
      ~output_deserializer:Json_deserializers.list_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : list_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_recommendations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_recommendations_request) (output : list_recommendations_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_recommendations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_recommendations_response) =
    match output.items with Some items -> items | None -> []
end

module UpdateEnrollmentStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.costoptimizationhub#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.costoptimizationhub#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.costoptimizationhub#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.costoptimizationhub#ValidationException"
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
      ~endpoint_params:(fun (_ : update_enrollment_status_request) -> [])
      ~input_serializer:(fun (request : update_enrollment_status_request) ->
        Json_serializers.update_enrollment_status_request_to_yojson request)
      ~shape_name:"CostOptimizationHubService.UpdateEnrollmentStatus" ~service
      ~output_deserializer:Json_deserializers.update_enrollment_status_response_of_yojson
      ~error_deserializer

  let request context (request : update_enrollment_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_enrollment_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePreferences = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.costoptimizationhub#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.costoptimizationhub#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.costoptimizationhub#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.costoptimizationhub#ValidationException"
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
      ~endpoint_params:(fun (_ : update_preferences_request) -> [])
      ~input_serializer:(fun (request : update_preferences_request) ->
        Json_serializers.update_preferences_request_to_yojson request)
      ~shape_name:"CostOptimizationHubService.UpdatePreferences" ~service
      ~output_deserializer:Json_deserializers.update_preferences_response_of_yojson
      ~error_deserializer

  let request context (request : update_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_preferences_request) =
    Smaws_Lib.Direct.call context operation request
end
