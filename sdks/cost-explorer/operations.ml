open Types
open Service_metadata

module CreateAnomalyMonitor = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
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
      ~endpoint_params:(fun (_ : create_anomaly_monitor_request) -> [])
      ~input_serializer:(fun (request : create_anomaly_monitor_request) ->
        Json_serializers.create_anomaly_monitor_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.CreateAnomalyMonitor" ~service
      ~output_deserializer:Json_deserializers.create_anomaly_monitor_response_of_yojson
      ~error_deserializer

  let request context (request : create_anomaly_monitor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_anomaly_monitor_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAnomalySubscription = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `UnknownMonitorException _ -> "com.amazonaws.costexplorer#UnknownMonitorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "UnknownMonitorException" ->
          `UnknownMonitorException
            (Json_deserializers.unknown_monitor_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_anomaly_subscription_request) -> [])
      ~input_serializer:(fun (request : create_anomaly_subscription_request) ->
        Json_serializers.create_anomaly_subscription_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.CreateAnomalySubscription" ~service
      ~output_deserializer:Json_deserializers.create_anomaly_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : create_anomaly_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_anomaly_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCostCategoryDefinition = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.costexplorer#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_cost_category_definition_request) -> [])
      ~input_serializer:(fun (request : create_cost_category_definition_request) ->
        Json_serializers.create_cost_category_definition_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.CreateCostCategoryDefinition" ~service
      ~output_deserializer:Json_deserializers.create_cost_category_definition_response_of_yojson
      ~error_deserializer

  let request context (request : create_cost_category_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cost_category_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAnomalyMonitor = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `UnknownMonitorException _ -> "com.amazonaws.costexplorer#UnknownMonitorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "UnknownMonitorException" ->
          `UnknownMonitorException
            (Json_deserializers.unknown_monitor_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_anomaly_monitor_request) -> [])
      ~input_serializer:(fun (request : delete_anomaly_monitor_request) ->
        Json_serializers.delete_anomaly_monitor_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.DeleteAnomalyMonitor" ~service
      ~output_deserializer:Json_deserializers.delete_anomaly_monitor_response_of_yojson
      ~error_deserializer

  let request context (request : delete_anomaly_monitor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_anomaly_monitor_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAnomalySubscription = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `UnknownSubscriptionException _ -> "com.amazonaws.costexplorer#UnknownSubscriptionException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "UnknownSubscriptionException" ->
          `UnknownSubscriptionException
            (Json_deserializers.unknown_subscription_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_anomaly_subscription_request) -> [])
      ~input_serializer:(fun (request : delete_anomaly_subscription_request) ->
        Json_serializers.delete_anomaly_subscription_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.DeleteAnomalySubscription" ~service
      ~output_deserializer:Json_deserializers.delete_anomaly_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : delete_anomaly_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_anomaly_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCostCategoryDefinition = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : delete_cost_category_definition_request) -> [])
      ~input_serializer:(fun (request : delete_cost_category_definition_request) ->
        Json_serializers.delete_cost_category_definition_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.DeleteCostCategoryDefinition" ~service
      ~output_deserializer:Json_deserializers.delete_cost_category_definition_response_of_yojson
      ~error_deserializer

  let request context (request : delete_cost_category_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cost_category_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCostCategoryDefinition = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : describe_cost_category_definition_request) -> [])
      ~input_serializer:(fun (request : describe_cost_category_definition_request) ->
        Json_serializers.describe_cost_category_definition_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.DescribeCostCategoryDefinition" ~service
      ~output_deserializer:Json_deserializers.describe_cost_category_definition_response_of_yojson
      ~error_deserializer

  let request context (request : describe_cost_category_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cost_category_definition_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAnomalies = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_anomalies_request) -> [])
      ~input_serializer:(fun (request : get_anomalies_request) ->
        Json_serializers.get_anomalies_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetAnomalies" ~service
      ~output_deserializer:Json_deserializers.get_anomalies_response_of_yojson ~error_deserializer

  let request context (request : get_anomalies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_anomalies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_anomalies_request) (output : get_anomalies_response) ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : get_anomalies_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : get_anomalies_response) =
    match Some output.anomalies with Some items -> items | None -> []
end

module GetAnomalyMonitors = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `UnknownMonitorException _ -> "com.amazonaws.costexplorer#UnknownMonitorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "UnknownMonitorException" ->
          `UnknownMonitorException
            (Json_deserializers.unknown_monitor_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_anomaly_monitors_request) -> [])
      ~input_serializer:(fun (request : get_anomaly_monitors_request) ->
        Json_serializers.get_anomaly_monitors_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetAnomalyMonitors" ~service
      ~output_deserializer:Json_deserializers.get_anomaly_monitors_response_of_yojson
      ~error_deserializer

  let request context (request : get_anomaly_monitors_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_anomaly_monitors_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_anomaly_monitors_request) (output : get_anomaly_monitors_response) ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : get_anomaly_monitors_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_anomaly_monitors_response) =
    match Some output.anomaly_monitors with Some items -> items | None -> []
end

module GetAnomalySubscriptions = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `UnknownSubscriptionException _ -> "com.amazonaws.costexplorer#UnknownSubscriptionException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "UnknownSubscriptionException" ->
          `UnknownSubscriptionException
            (Json_deserializers.unknown_subscription_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_anomaly_subscriptions_request) -> [])
      ~input_serializer:(fun (request : get_anomaly_subscriptions_request) ->
        Json_serializers.get_anomaly_subscriptions_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetAnomalySubscriptions" ~service
      ~output_deserializer:Json_deserializers.get_anomaly_subscriptions_response_of_yojson
      ~error_deserializer

  let request context (request : get_anomaly_subscriptions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_anomaly_subscriptions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_anomaly_subscriptions_request)
          (output : get_anomaly_subscriptions_response)
        ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : get_anomaly_subscriptions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_anomaly_subscriptions_response) =
    match Some output.anomaly_subscriptions with Some items -> items | None -> []
end

module GetApproximateUsageRecords = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_approximate_usage_records_request) -> [])
      ~input_serializer:(fun (request : get_approximate_usage_records_request) ->
        Json_serializers.get_approximate_usage_records_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetApproximateUsageRecords" ~service
      ~output_deserializer:Json_deserializers.get_approximate_usage_records_response_of_yojson
      ~error_deserializer

  let request context (request : get_approximate_usage_records_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_approximate_usage_records_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCommitmentPurchaseAnalysis = struct
  let error_to_string = function
    | `AnalysisNotFoundException _ -> "com.amazonaws.costexplorer#AnalysisNotFoundException"
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AnalysisNotFoundException" ->
          `AnalysisNotFoundException
            (Json_deserializers.analysis_not_found_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_commitment_purchase_analysis_request) -> [])
      ~input_serializer:(fun (request : get_commitment_purchase_analysis_request) ->
        Json_serializers.get_commitment_purchase_analysis_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetCommitmentPurchaseAnalysis" ~service
      ~output_deserializer:Json_deserializers.get_commitment_purchase_analysis_response_of_yojson
      ~error_deserializer

  let request context (request : get_commitment_purchase_analysis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_commitment_purchase_analysis_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCostAndUsage = struct
  let error_to_string = function
    | `BillExpirationException _ -> "com.amazonaws.costexplorer#BillExpirationException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.costexplorer#BillingViewHealthStatusException"
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `RequestChangedException _ -> "com.amazonaws.costexplorer#RequestChangedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BillExpirationException" ->
          `BillExpirationException
            (Json_deserializers.bill_expiration_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RequestChangedException" ->
          `RequestChangedException
            (Json_deserializers.request_changed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_cost_and_usage_request) -> [])
      ~input_serializer:(fun (request : get_cost_and_usage_request) ->
        Json_serializers.get_cost_and_usage_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetCostAndUsage" ~service
      ~output_deserializer:Json_deserializers.get_cost_and_usage_response_of_yojson
      ~error_deserializer

  let request context (request : get_cost_and_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cost_and_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCostAndUsageComparisons = struct
  let error_to_string = function
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.costexplorer#BillingViewHealthStatusException"
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_cost_and_usage_comparisons_request) -> [])
      ~input_serializer:(fun (request : get_cost_and_usage_comparisons_request) ->
        Json_serializers.get_cost_and_usage_comparisons_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetCostAndUsageComparisons" ~service
      ~output_deserializer:Json_deserializers.get_cost_and_usage_comparisons_response_of_yojson
      ~error_deserializer

  let request context (request : get_cost_and_usage_comparisons_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cost_and_usage_comparisons_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_cost_and_usage_comparisons_request)
          (output : get_cost_and_usage_comparisons_response)
        ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : get_cost_and_usage_comparisons_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_cost_and_usage_comparisons_response) =
    match output.cost_and_usage_comparisons with Some items -> items | None -> []
end

module GetCostAndUsageWithResources = struct
  let error_to_string = function
    | `BillExpirationException _ -> "com.amazonaws.costexplorer#BillExpirationException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.costexplorer#BillingViewHealthStatusException"
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `RequestChangedException _ -> "com.amazonaws.costexplorer#RequestChangedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BillExpirationException" ->
          `BillExpirationException
            (Json_deserializers.bill_expiration_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RequestChangedException" ->
          `RequestChangedException
            (Json_deserializers.request_changed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_cost_and_usage_with_resources_request) -> [])
      ~input_serializer:(fun (request : get_cost_and_usage_with_resources_request) ->
        Json_serializers.get_cost_and_usage_with_resources_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetCostAndUsageWithResources" ~service
      ~output_deserializer:Json_deserializers.get_cost_and_usage_with_resources_response_of_yojson
      ~error_deserializer

  let request context (request : get_cost_and_usage_with_resources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cost_and_usage_with_resources_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCostCategories = struct
  let error_to_string = function
    | `BillExpirationException _ -> "com.amazonaws.costexplorer#BillExpirationException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.costexplorer#BillingViewHealthStatusException"
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `RequestChangedException _ -> "com.amazonaws.costexplorer#RequestChangedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BillExpirationException" ->
          `BillExpirationException
            (Json_deserializers.bill_expiration_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RequestChangedException" ->
          `RequestChangedException
            (Json_deserializers.request_changed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_cost_categories_request) -> [])
      ~input_serializer:(fun (request : get_cost_categories_request) ->
        Json_serializers.get_cost_categories_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetCostCategories" ~service
      ~output_deserializer:Json_deserializers.get_cost_categories_response_of_yojson
      ~error_deserializer

  let request context (request : get_cost_categories_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cost_categories_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCostComparisonDrivers = struct
  let error_to_string = function
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.costexplorer#BillingViewHealthStatusException"
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_cost_comparison_drivers_request) -> [])
      ~input_serializer:(fun (request : get_cost_comparison_drivers_request) ->
        Json_serializers.get_cost_comparison_drivers_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetCostComparisonDrivers" ~service
      ~output_deserializer:Json_deserializers.get_cost_comparison_drivers_response_of_yojson
      ~error_deserializer

  let request context (request : get_cost_comparison_drivers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cost_comparison_drivers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_cost_comparison_drivers_request)
          (output : get_cost_comparison_drivers_response)
        ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : get_cost_comparison_drivers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_cost_comparison_drivers_response) =
    match output.cost_comparison_drivers with Some items -> items | None -> []
end

module GetCostForecast = struct
  let error_to_string = function
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.costexplorer#BillingViewHealthStatusException"
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_cost_forecast_request) -> [])
      ~input_serializer:(fun (request : get_cost_forecast_request) ->
        Json_serializers.get_cost_forecast_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetCostForecast" ~service
      ~output_deserializer:Json_deserializers.get_cost_forecast_response_of_yojson
      ~error_deserializer

  let request context (request : get_cost_forecast_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cost_forecast_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDimensionValues = struct
  let error_to_string = function
    | `BillExpirationException _ -> "com.amazonaws.costexplorer#BillExpirationException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.costexplorer#BillingViewHealthStatusException"
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `RequestChangedException _ -> "com.amazonaws.costexplorer#RequestChangedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BillExpirationException" ->
          `BillExpirationException
            (Json_deserializers.bill_expiration_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RequestChangedException" ->
          `RequestChangedException
            (Json_deserializers.request_changed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_dimension_values_request) -> [])
      ~input_serializer:(fun (request : get_dimension_values_request) ->
        Json_serializers.get_dimension_values_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetDimensionValues" ~service
      ~output_deserializer:Json_deserializers.get_dimension_values_response_of_yojson
      ~error_deserializer

  let request context (request : get_dimension_values_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_dimension_values_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetReservationCoverage = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_reservation_coverage_request) -> [])
      ~input_serializer:(fun (request : get_reservation_coverage_request) ->
        Json_serializers.get_reservation_coverage_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetReservationCoverage" ~service
      ~output_deserializer:Json_deserializers.get_reservation_coverage_response_of_yojson
      ~error_deserializer

  let request context (request : get_reservation_coverage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_reservation_coverage_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetReservationPurchaseRecommendation = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_reservation_purchase_recommendation_request) -> [])
      ~input_serializer:(fun (request : get_reservation_purchase_recommendation_request) ->
        Json_serializers.get_reservation_purchase_recommendation_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetReservationPurchaseRecommendation" ~service
      ~output_deserializer:
        Json_deserializers.get_reservation_purchase_recommendation_response_of_yojson
      ~error_deserializer

  let request context (request : get_reservation_purchase_recommendation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_reservation_purchase_recommendation_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_reservation_purchase_recommendation_request)
          (output : get_reservation_purchase_recommendation_response)
        ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : get_reservation_purchase_recommendation_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_reservation_purchase_recommendation_response) =
    match output.recommendations with Some items -> items | None -> []
end

module GetReservationUtilization = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_reservation_utilization_request) -> [])
      ~input_serializer:(fun (request : get_reservation_utilization_request) ->
        Json_serializers.get_reservation_utilization_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetReservationUtilization" ~service
      ~output_deserializer:Json_deserializers.get_reservation_utilization_response_of_yojson
      ~error_deserializer

  let request context (request : get_reservation_utilization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_reservation_utilization_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRightsizingRecommendation = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_rightsizing_recommendation_request) -> [])
      ~input_serializer:(fun (request : get_rightsizing_recommendation_request) ->
        Json_serializers.get_rightsizing_recommendation_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetRightsizingRecommendation" ~service
      ~output_deserializer:Json_deserializers.get_rightsizing_recommendation_response_of_yojson
      ~error_deserializer

  let request context (request : get_rightsizing_recommendation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rightsizing_recommendation_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_rightsizing_recommendation_request)
          (output : get_rightsizing_recommendation_response)
        ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : get_rightsizing_recommendation_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_rightsizing_recommendation_response) =
    match output.rightsizing_recommendations with Some items -> items | None -> []
end

module GetSavingsPlanPurchaseRecommendationDetails = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_savings_plan_purchase_recommendation_details_request) -> [])
      ~input_serializer:(fun (request : get_savings_plan_purchase_recommendation_details_request) ->
        Json_serializers.get_savings_plan_purchase_recommendation_details_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetSavingsPlanPurchaseRecommendationDetails" ~service
      ~output_deserializer:
        Json_deserializers.get_savings_plan_purchase_recommendation_details_response_of_yojson
      ~error_deserializer

  let request context (request : get_savings_plan_purchase_recommendation_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_savings_plan_purchase_recommendation_details_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSavingsPlansCoverage = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_savings_plans_coverage_request) -> [])
      ~input_serializer:(fun (request : get_savings_plans_coverage_request) ->
        Json_serializers.get_savings_plans_coverage_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetSavingsPlansCoverage" ~service
      ~output_deserializer:Json_deserializers.get_savings_plans_coverage_response_of_yojson
      ~error_deserializer

  let request context (request : get_savings_plans_coverage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_savings_plans_coverage_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_savings_plans_coverage_request)
          (output : get_savings_plans_coverage_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_savings_plans_coverage_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetSavingsPlansPurchaseRecommendation = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_savings_plans_purchase_recommendation_request) -> [])
      ~input_serializer:(fun (request : get_savings_plans_purchase_recommendation_request) ->
        Json_serializers.get_savings_plans_purchase_recommendation_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetSavingsPlansPurchaseRecommendation" ~service
      ~output_deserializer:
        Json_deserializers.get_savings_plans_purchase_recommendation_response_of_yojson
      ~error_deserializer

  let request context (request : get_savings_plans_purchase_recommendation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_savings_plans_purchase_recommendation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSavingsPlansUtilization = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_savings_plans_utilization_request) -> [])
      ~input_serializer:(fun (request : get_savings_plans_utilization_request) ->
        Json_serializers.get_savings_plans_utilization_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetSavingsPlansUtilization" ~service
      ~output_deserializer:Json_deserializers.get_savings_plans_utilization_response_of_yojson
      ~error_deserializer

  let request context (request : get_savings_plans_utilization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_savings_plans_utilization_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSavingsPlansUtilizationDetails = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_savings_plans_utilization_details_request) -> [])
      ~input_serializer:(fun (request : get_savings_plans_utilization_details_request) ->
        Json_serializers.get_savings_plans_utilization_details_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetSavingsPlansUtilizationDetails" ~service
      ~output_deserializer:
        Json_deserializers.get_savings_plans_utilization_details_response_of_yojson
      ~error_deserializer

  let request context (request : get_savings_plans_utilization_details_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_savings_plans_utilization_details_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_savings_plans_utilization_details_request)
          (output : get_savings_plans_utilization_details_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_savings_plans_utilization_details_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module GetTags = struct
  let error_to_string = function
    | `BillExpirationException _ -> "com.amazonaws.costexplorer#BillExpirationException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.costexplorer#BillingViewHealthStatusException"
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `RequestChangedException _ -> "com.amazonaws.costexplorer#RequestChangedException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BillExpirationException" ->
          `BillExpirationException
            (Json_deserializers.bill_expiration_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "RequestChangedException" ->
          `RequestChangedException
            (Json_deserializers.request_changed_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_tags_request) -> [])
      ~input_serializer:(fun (request : get_tags_request) ->
        Json_serializers.get_tags_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetTags" ~service
      ~output_deserializer:Json_deserializers.get_tags_response_of_yojson ~error_deserializer

  let request context (request : get_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetUsageForecast = struct
  let error_to_string = function
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.costexplorer#BillingViewHealthStatusException"
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | `UnresolvableUsageUnitException _ ->
        "com.amazonaws.costexplorer#UnresolvableUsageUnitException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnresolvableUsageUnitException" ->
          `UnresolvableUsageUnitException
            (Json_deserializers.unresolvable_usage_unit_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_usage_forecast_request) -> [])
      ~input_serializer:(fun (request : get_usage_forecast_request) ->
        Json_serializers.get_usage_forecast_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.GetUsageForecast" ~service
      ~output_deserializer:Json_deserializers.get_usage_forecast_response_of_yojson
      ~error_deserializer

  let request context (request : get_usage_forecast_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_usage_forecast_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCommitmentPurchaseAnalyses = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_commitment_purchase_analyses_request) -> [])
      ~input_serializer:(fun (request : list_commitment_purchase_analyses_request) ->
        Json_serializers.list_commitment_purchase_analyses_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.ListCommitmentPurchaseAnalyses" ~service
      ~output_deserializer:Json_deserializers.list_commitment_purchase_analyses_response_of_yojson
      ~error_deserializer

  let request context (request : list_commitment_purchase_analyses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_commitment_purchase_analyses_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_commitment_purchase_analyses_request)
          (output : list_commitment_purchase_analyses_response)
        ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : list_commitment_purchase_analyses_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_commitment_purchase_analyses_response) =
    match output.analysis_summary_list with Some items -> items | None -> []
end

module ListCostAllocationTagBackfillHistory = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_cost_allocation_tag_backfill_history_request) -> [])
      ~input_serializer:(fun (request : list_cost_allocation_tag_backfill_history_request) ->
        Json_serializers.list_cost_allocation_tag_backfill_history_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.ListCostAllocationTagBackfillHistory" ~service
      ~output_deserializer:
        Json_deserializers.list_cost_allocation_tag_backfill_history_response_of_yojson
      ~error_deserializer

  let request context (request : list_cost_allocation_tag_backfill_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cost_allocation_tag_backfill_history_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cost_allocation_tag_backfill_history_request)
          (output : list_cost_allocation_tag_backfill_history_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cost_allocation_tag_backfill_history_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cost_allocation_tag_backfill_history_response) =
    match output.backfill_requests with Some items -> items | None -> []
end

module ListCostAllocationTags = struct
  let error_to_string = function
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_cost_allocation_tags_request) -> [])
      ~input_serializer:(fun (request : list_cost_allocation_tags_request) ->
        Json_serializers.list_cost_allocation_tags_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.ListCostAllocationTags" ~service
      ~output_deserializer:Json_deserializers.list_cost_allocation_tags_response_of_yojson
      ~error_deserializer

  let request context (request : list_cost_allocation_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cost_allocation_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cost_allocation_tags_request)
          (output : list_cost_allocation_tags_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cost_allocation_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cost_allocation_tags_response) =
    match output.cost_allocation_tags with Some items -> items | None -> []
end

module ListCostCategoryDefinitions = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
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
      ~endpoint_params:(fun (_ : list_cost_category_definitions_request) -> [])
      ~input_serializer:(fun (request : list_cost_category_definitions_request) ->
        Json_serializers.list_cost_category_definitions_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.ListCostCategoryDefinitions" ~service
      ~output_deserializer:Json_deserializers.list_cost_category_definitions_response_of_yojson
      ~error_deserializer

  let request context (request : list_cost_category_definitions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cost_category_definitions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cost_category_definitions_request)
          (output : list_cost_category_definitions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cost_category_definitions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cost_category_definitions_response) =
    match output.cost_category_references with Some items -> items | None -> []
end

module ListCostCategoryResourceAssociations = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : list_cost_category_resource_associations_request) -> [])
      ~input_serializer:(fun (request : list_cost_category_resource_associations_request) ->
        Json_serializers.list_cost_category_resource_associations_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.ListCostCategoryResourceAssociations" ~service
      ~output_deserializer:
        Json_deserializers.list_cost_category_resource_associations_response_of_yojson
      ~error_deserializer

  let request context (request : list_cost_category_resource_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cost_category_resource_associations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cost_category_resource_associations_request)
          (output : list_cost_category_resource_associations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cost_category_resource_associations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cost_category_resource_associations_response) =
    match output.cost_category_resource_associations with Some items -> items | None -> []
end

module ListSavingsPlansPurchaseRecommendationGeneration = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `InvalidNextTokenException _ -> "com.amazonaws.costexplorer#InvalidNextTokenException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_savings_plans_purchase_recommendation_generation_request) ->
        [])
      ~input_serializer:(fun
          (request : list_savings_plans_purchase_recommendation_generation_request) ->
        Json_serializers.list_savings_plans_purchase_recommendation_generation_request_to_yojson
          request)
      ~shape_name:"AWSInsightsIndexService.ListSavingsPlansPurchaseRecommendationGeneration"
      ~service
      ~output_deserializer:
        Json_deserializers.list_savings_plans_purchase_recommendation_generation_response_of_yojson
      ~error_deserializer

  let request context (request : list_savings_plans_purchase_recommendation_generation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : list_savings_plans_purchase_recommendation_generation_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_savings_plans_purchase_recommendation_generation_request)
          (output : list_savings_plans_purchase_recommendation_generation_response)
        ->
          match output.next_page_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_page_token = Some token -> None
          | Some token -> Some { input with next_page_token = Some token });
    }

  let pages context (input : list_savings_plans_purchase_recommendation_generation_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_savings_plans_purchase_recommendation_generation_response) =
    match output.generation_summary_list with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ProvideAnomalyFeedback = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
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
      ~endpoint_params:(fun (_ : provide_anomaly_feedback_request) -> [])
      ~input_serializer:(fun (request : provide_anomaly_feedback_request) ->
        Json_serializers.provide_anomaly_feedback_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.ProvideAnomalyFeedback" ~service
      ~output_deserializer:Json_deserializers.provide_anomaly_feedback_response_of_yojson
      ~error_deserializer

  let request context (request : provide_anomaly_feedback_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : provide_anomaly_feedback_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartCommitmentPurchaseAnalysis = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `GenerationExistsException _ -> "com.amazonaws.costexplorer#GenerationExistsException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.costexplorer#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "GenerationExistsException" ->
          `GenerationExistsException
            (Json_deserializers.generation_exists_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_commitment_purchase_analysis_request) -> [])
      ~input_serializer:(fun (request : start_commitment_purchase_analysis_request) ->
        Json_serializers.start_commitment_purchase_analysis_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.StartCommitmentPurchaseAnalysis" ~service
      ~output_deserializer:Json_deserializers.start_commitment_purchase_analysis_response_of_yojson
      ~error_deserializer

  let request context (request : start_commitment_purchase_analysis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_commitment_purchase_analysis_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartCostAllocationTagBackfill = struct
  let error_to_string = function
    | `BackfillLimitExceededException _ ->
        "com.amazonaws.costexplorer#BackfillLimitExceededException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BackfillLimitExceededException" ->
          `BackfillLimitExceededException
            (Json_deserializers.backfill_limit_exceeded_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_cost_allocation_tag_backfill_request) -> [])
      ~input_serializer:(fun (request : start_cost_allocation_tag_backfill_request) ->
        Json_serializers.start_cost_allocation_tag_backfill_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.StartCostAllocationTagBackfill" ~service
      ~output_deserializer:Json_deserializers.start_cost_allocation_tag_backfill_response_of_yojson
      ~error_deserializer

  let request context (request : start_cost_allocation_tag_backfill_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_cost_allocation_tag_backfill_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartSavingsPlansPurchaseRecommendationGeneration = struct
  let error_to_string = function
    | `DataUnavailableException _ -> "com.amazonaws.costexplorer#DataUnavailableException"
    | `GenerationExistsException _ -> "com.amazonaws.costexplorer#GenerationExistsException"
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.costexplorer#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DataUnavailableException" ->
          `DataUnavailableException
            (Json_deserializers.data_unavailable_exception_of_yojson tree path)
      | _, "GenerationExistsException" ->
          `GenerationExistsException
            (Json_deserializers.generation_exists_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_savings_plans_purchase_recommendation_generation_request) ->
        [])
      ~input_serializer:(fun
          (request : start_savings_plans_purchase_recommendation_generation_request) ->
        Json_serializers.start_savings_plans_purchase_recommendation_generation_request_to_yojson
          request)
      ~shape_name:"AWSInsightsIndexService.StartSavingsPlansPurchaseRecommendationGeneration"
      ~service
      ~output_deserializer:
        Json_deserializers.start_savings_plans_purchase_recommendation_generation_response_of_yojson
      ~error_deserializer

  let request context (request : start_savings_plans_purchase_recommendation_generation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : start_savings_plans_purchase_recommendation_generation_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.costexplorer#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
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
      ~shape_name:"AWSInsightsIndexService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAnomalyMonitor = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `UnknownMonitorException _ -> "com.amazonaws.costexplorer#UnknownMonitorException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "UnknownMonitorException" ->
          `UnknownMonitorException
            (Json_deserializers.unknown_monitor_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_anomaly_monitor_request) -> [])
      ~input_serializer:(fun (request : update_anomaly_monitor_request) ->
        Json_serializers.update_anomaly_monitor_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.UpdateAnomalyMonitor" ~service
      ~output_deserializer:Json_deserializers.update_anomaly_monitor_response_of_yojson
      ~error_deserializer

  let request context (request : update_anomaly_monitor_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_anomaly_monitor_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAnomalySubscription = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `UnknownMonitorException _ -> "com.amazonaws.costexplorer#UnknownMonitorException"
    | `UnknownSubscriptionException _ -> "com.amazonaws.costexplorer#UnknownSubscriptionException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "UnknownMonitorException" ->
          `UnknownMonitorException
            (Json_deserializers.unknown_monitor_exception_of_yojson tree path)
      | _, "UnknownSubscriptionException" ->
          `UnknownSubscriptionException
            (Json_deserializers.unknown_subscription_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_anomaly_subscription_request) -> [])
      ~input_serializer:(fun (request : update_anomaly_subscription_request) ->
        Json_serializers.update_anomaly_subscription_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.UpdateAnomalySubscription" ~service
      ~output_deserializer:Json_deserializers.update_anomaly_subscription_response_of_yojson
      ~error_deserializer

  let request context (request : update_anomaly_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_anomaly_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCostAllocationTagsStatus = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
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
      ~endpoint_params:(fun (_ : update_cost_allocation_tags_status_request) -> [])
      ~input_serializer:(fun (request : update_cost_allocation_tags_status_request) ->
        Json_serializers.update_cost_allocation_tags_status_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.UpdateCostAllocationTagsStatus" ~service
      ~output_deserializer:Json_deserializers.update_cost_allocation_tags_status_response_of_yojson
      ~error_deserializer

  let request context (request : update_cost_allocation_tags_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cost_allocation_tags_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCostCategoryDefinition = struct
  let error_to_string = function
    | `LimitExceededException _ -> "com.amazonaws.costexplorer#LimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.costexplorer#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.costexplorer#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_cost_category_definition_request) -> [])
      ~input_serializer:(fun (request : update_cost_category_definition_request) ->
        Json_serializers.update_cost_category_definition_request_to_yojson request)
      ~shape_name:"AWSInsightsIndexService.UpdateCostCategoryDefinition" ~service
      ~output_deserializer:Json_deserializers.update_cost_category_definition_response_of_yojson
      ~error_deserializer

  let request context (request : update_cost_category_definition_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cost_category_definition_request) =
    Smaws_Lib.Direct.call context operation request
end
