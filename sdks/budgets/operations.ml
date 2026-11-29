open Types
open Service_metadata

module CreateBudget = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.budgets#BillingViewHealthStatusException"
    | `CreationLimitExceededException _ -> "com.amazonaws.budgets#CreationLimitExceededException"
    | `DuplicateRecordException _ -> "com.amazonaws.budgets#DuplicateRecordException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.budgets#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "CreationLimitExceededException" ->
          `CreationLimitExceededException
            (Json_deserializers.creation_limit_exceeded_exception_of_yojson tree path)
      | _, "DuplicateRecordException" ->
          `DuplicateRecordException
            (Json_deserializers.duplicate_record_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_budget_request) -> [])
      ~input_serializer:(fun (request : create_budget_request) ->
        Json_serializers.create_budget_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.CreateBudget" ~service
      ~output_deserializer:Json_deserializers.create_budget_response_of_yojson ~error_deserializer

  let request context (request : create_budget_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_budget_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBudgetAction = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `CreationLimitExceededException _ -> "com.amazonaws.budgets#CreationLimitExceededException"
    | `DuplicateRecordException _ -> "com.amazonaws.budgets#DuplicateRecordException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.budgets#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "CreationLimitExceededException" ->
          `CreationLimitExceededException
            (Json_deserializers.creation_limit_exceeded_exception_of_yojson tree path)
      | _, "DuplicateRecordException" ->
          `DuplicateRecordException
            (Json_deserializers.duplicate_record_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_budget_action_request) -> [])
      ~input_serializer:(fun (request : create_budget_action_request) ->
        Json_serializers.create_budget_action_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.CreateBudgetAction" ~service
      ~output_deserializer:Json_deserializers.create_budget_action_response_of_yojson
      ~error_deserializer

  let request context (request : create_budget_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_budget_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNotification = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `CreationLimitExceededException _ -> "com.amazonaws.budgets#CreationLimitExceededException"
    | `DuplicateRecordException _ -> "com.amazonaws.budgets#DuplicateRecordException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "CreationLimitExceededException" ->
          `CreationLimitExceededException
            (Json_deserializers.creation_limit_exceeded_exception_of_yojson tree path)
      | _, "DuplicateRecordException" ->
          `DuplicateRecordException
            (Json_deserializers.duplicate_record_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_notification_request) -> [])
      ~input_serializer:(fun (request : create_notification_request) ->
        Json_serializers.create_notification_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.CreateNotification" ~service
      ~output_deserializer:Json_deserializers.create_notification_response_of_yojson
      ~error_deserializer

  let request context (request : create_notification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_notification_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSubscriber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `CreationLimitExceededException _ -> "com.amazonaws.budgets#CreationLimitExceededException"
    | `DuplicateRecordException _ -> "com.amazonaws.budgets#DuplicateRecordException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "CreationLimitExceededException" ->
          `CreationLimitExceededException
            (Json_deserializers.creation_limit_exceeded_exception_of_yojson tree path)
      | _, "DuplicateRecordException" ->
          `DuplicateRecordException
            (Json_deserializers.duplicate_record_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_subscriber_request) -> [])
      ~input_serializer:(fun (request : create_subscriber_request) ->
        Json_serializers.create_subscriber_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.CreateSubscriber" ~service
      ~output_deserializer:Json_deserializers.create_subscriber_response_of_yojson
      ~error_deserializer

  let request context (request : create_subscriber_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_subscriber_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBudget = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_budget_request) -> [])
      ~input_serializer:(fun (request : delete_budget_request) ->
        Json_serializers.delete_budget_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DeleteBudget" ~service
      ~output_deserializer:Json_deserializers.delete_budget_response_of_yojson ~error_deserializer

  let request context (request : delete_budget_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_budget_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBudgetAction = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ResourceLockedException _ -> "com.amazonaws.budgets#ResourceLockedException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ResourceLockedException" ->
          `ResourceLockedException
            (Json_deserializers.resource_locked_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_budget_action_request) -> [])
      ~input_serializer:(fun (request : delete_budget_action_request) ->
        Json_serializers.delete_budget_action_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DeleteBudgetAction" ~service
      ~output_deserializer:Json_deserializers.delete_budget_action_response_of_yojson
      ~error_deserializer

  let request context (request : delete_budget_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_budget_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNotification = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_notification_request) -> [])
      ~input_serializer:(fun (request : delete_notification_request) ->
        Json_serializers.delete_notification_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DeleteNotification" ~service
      ~output_deserializer:Json_deserializers.delete_notification_response_of_yojson
      ~error_deserializer

  let request context (request : delete_notification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_notification_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSubscriber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_subscriber_request) -> [])
      ~input_serializer:(fun (request : delete_subscriber_request) ->
        Json_serializers.delete_subscriber_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DeleteSubscriber" ~service
      ~output_deserializer:Json_deserializers.delete_subscriber_response_of_yojson
      ~error_deserializer

  let request context (request : delete_subscriber_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_subscriber_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBudget = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_budget_request) -> [])
      ~input_serializer:(fun (request : describe_budget_request) ->
        Json_serializers.describe_budget_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DescribeBudget" ~service
      ~output_deserializer:Json_deserializers.describe_budget_response_of_yojson ~error_deserializer

  let request context (request : describe_budget_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_budget_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBudgetAction = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_budget_action_request) -> [])
      ~input_serializer:(fun (request : describe_budget_action_request) ->
        Json_serializers.describe_budget_action_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DescribeBudgetAction" ~service
      ~output_deserializer:Json_deserializers.describe_budget_action_response_of_yojson
      ~error_deserializer

  let request context (request : describe_budget_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_budget_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBudgetActionHistories = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidNextTokenException _ -> "com.amazonaws.budgets#InvalidNextTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_budget_action_histories_request) -> [])
      ~input_serializer:(fun (request : describe_budget_action_histories_request) ->
        Json_serializers.describe_budget_action_histories_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DescribeBudgetActionHistories" ~service
      ~output_deserializer:Json_deserializers.describe_budget_action_histories_response_of_yojson
      ~error_deserializer

  let request context (request : describe_budget_action_histories_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_budget_action_histories_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_budget_action_histories_request)
          (output : describe_budget_action_histories_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_budget_action_histories_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_budget_action_histories_response) =
    match Some output.action_histories with Some items -> items | None -> []
end

module DescribeBudgetActionsForAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidNextTokenException _ -> "com.amazonaws.budgets#InvalidNextTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_budget_actions_for_account_request) -> [])
      ~input_serializer:(fun (request : describe_budget_actions_for_account_request) ->
        Json_serializers.describe_budget_actions_for_account_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DescribeBudgetActionsForAccount" ~service
      ~output_deserializer:Json_deserializers.describe_budget_actions_for_account_response_of_yojson
      ~error_deserializer

  let request context (request : describe_budget_actions_for_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_budget_actions_for_account_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_budget_actions_for_account_request)
          (output : describe_budget_actions_for_account_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_budget_actions_for_account_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_budget_actions_for_account_response) =
    match Some output.actions with Some items -> items | None -> []
end

module DescribeBudgetActionsForBudget = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidNextTokenException _ -> "com.amazonaws.budgets#InvalidNextTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_budget_actions_for_budget_request) -> [])
      ~input_serializer:(fun (request : describe_budget_actions_for_budget_request) ->
        Json_serializers.describe_budget_actions_for_budget_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DescribeBudgetActionsForBudget" ~service
      ~output_deserializer:Json_deserializers.describe_budget_actions_for_budget_response_of_yojson
      ~error_deserializer

  let request context (request : describe_budget_actions_for_budget_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_budget_actions_for_budget_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_budget_actions_for_budget_request)
          (output : describe_budget_actions_for_budget_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_budget_actions_for_budget_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_budget_actions_for_budget_response) =
    match Some output.actions with Some items -> items | None -> []
end

module DescribeBudgetNotificationsForAccount = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `ExpiredNextTokenException _ -> "com.amazonaws.budgets#ExpiredNextTokenException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidNextTokenException _ -> "com.amazonaws.budgets#InvalidNextTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ExpiredNextTokenException" ->
          `ExpiredNextTokenException
            (Json_deserializers.expired_next_token_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_budget_notifications_for_account_request) -> [])
      ~input_serializer:(fun (request : describe_budget_notifications_for_account_request) ->
        Json_serializers.describe_budget_notifications_for_account_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DescribeBudgetNotificationsForAccount" ~service
      ~output_deserializer:
        Json_deserializers.describe_budget_notifications_for_account_response_of_yojson
      ~error_deserializer

  let request context (request : describe_budget_notifications_for_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_budget_notifications_for_account_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_budget_notifications_for_account_request)
          (output : describe_budget_notifications_for_account_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_budget_notifications_for_account_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_budget_notifications_for_account_response) =
    match output.budget_notifications_for_account with Some items -> items | None -> []
end

module DescribeBudgetPerformanceHistory = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.budgets#BillingViewHealthStatusException"
    | `ExpiredNextTokenException _ -> "com.amazonaws.budgets#ExpiredNextTokenException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidNextTokenException _ -> "com.amazonaws.budgets#InvalidNextTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "ExpiredNextTokenException" ->
          `ExpiredNextTokenException
            (Json_deserializers.expired_next_token_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_budget_performance_history_request) -> [])
      ~input_serializer:(fun (request : describe_budget_performance_history_request) ->
        Json_serializers.describe_budget_performance_history_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DescribeBudgetPerformanceHistory" ~service
      ~output_deserializer:Json_deserializers.describe_budget_performance_history_response_of_yojson
      ~error_deserializer

  let request context (request : describe_budget_performance_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_budget_performance_history_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_budget_performance_history_request)
          (output : describe_budget_performance_history_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_budget_performance_history_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module DescribeBudgets = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `ExpiredNextTokenException _ -> "com.amazonaws.budgets#ExpiredNextTokenException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidNextTokenException _ -> "com.amazonaws.budgets#InvalidNextTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ExpiredNextTokenException" ->
          `ExpiredNextTokenException
            (Json_deserializers.expired_next_token_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_budgets_request) -> [])
      ~input_serializer:(fun (request : describe_budgets_request) ->
        Json_serializers.describe_budgets_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DescribeBudgets" ~service
      ~output_deserializer:Json_deserializers.describe_budgets_response_of_yojson
      ~error_deserializer

  let request context (request : describe_budgets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_budgets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_budgets_request) (output : describe_budgets_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_budgets_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_budgets_response) =
    match output.budgets with Some items -> items | None -> []
end

module DescribeNotificationsForBudget = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `ExpiredNextTokenException _ -> "com.amazonaws.budgets#ExpiredNextTokenException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidNextTokenException _ -> "com.amazonaws.budgets#InvalidNextTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ExpiredNextTokenException" ->
          `ExpiredNextTokenException
            (Json_deserializers.expired_next_token_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_notifications_for_budget_request) -> [])
      ~input_serializer:(fun (request : describe_notifications_for_budget_request) ->
        Json_serializers.describe_notifications_for_budget_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DescribeNotificationsForBudget" ~service
      ~output_deserializer:Json_deserializers.describe_notifications_for_budget_response_of_yojson
      ~error_deserializer

  let request context (request : describe_notifications_for_budget_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_notifications_for_budget_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_notifications_for_budget_request)
          (output : describe_notifications_for_budget_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_notifications_for_budget_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_notifications_for_budget_response) =
    match output.notifications with Some items -> items | None -> []
end

module DescribeSubscribersForNotification = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `ExpiredNextTokenException _ -> "com.amazonaws.budgets#ExpiredNextTokenException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidNextTokenException _ -> "com.amazonaws.budgets#InvalidNextTokenException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ExpiredNextTokenException" ->
          `ExpiredNextTokenException
            (Json_deserializers.expired_next_token_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_subscribers_for_notification_request) -> [])
      ~input_serializer:(fun (request : describe_subscribers_for_notification_request) ->
        Json_serializers.describe_subscribers_for_notification_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.DescribeSubscribersForNotification" ~service
      ~output_deserializer:
        Json_deserializers.describe_subscribers_for_notification_response_of_yojson
      ~error_deserializer

  let request context (request : describe_subscribers_for_notification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_subscribers_for_notification_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_subscribers_for_notification_request)
          (output : describe_subscribers_for_notification_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_subscribers_for_notification_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_subscribers_for_notification_response) =
    match output.subscribers with Some items -> items | None -> []
end

module ExecuteBudgetAction = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ResourceLockedException _ -> "com.amazonaws.budgets#ResourceLockedException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ResourceLockedException" ->
          `ResourceLockedException
            (Json_deserializers.resource_locked_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : execute_budget_action_request) -> [])
      ~input_serializer:(fun (request : execute_budget_action_request) ->
        Json_serializers.execute_budget_action_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.ExecuteBudgetAction" ~service
      ~output_deserializer:Json_deserializers.execute_budget_action_response_of_yojson
      ~error_deserializer

  let request context (request : execute_budget_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : execute_budget_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.budgets#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBudget = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `BillingViewHealthStatusException _ ->
        "com.amazonaws.budgets#BillingViewHealthStatusException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.budgets#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "BillingViewHealthStatusException" ->
          `BillingViewHealthStatusException
            (Json_deserializers.billing_view_health_status_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_budget_request) -> [])
      ~input_serializer:(fun (request : update_budget_request) ->
        Json_serializers.update_budget_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.UpdateBudget" ~service
      ~output_deserializer:Json_deserializers.update_budget_response_of_yojson ~error_deserializer

  let request context (request : update_budget_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_budget_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateBudgetAction = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ResourceLockedException _ -> "com.amazonaws.budgets#ResourceLockedException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ResourceLockedException" ->
          `ResourceLockedException
            (Json_deserializers.resource_locked_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_budget_action_request) -> [])
      ~input_serializer:(fun (request : update_budget_action_request) ->
        Json_serializers.update_budget_action_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.UpdateBudgetAction" ~service
      ~output_deserializer:Json_deserializers.update_budget_action_response_of_yojson
      ~error_deserializer

  let request context (request : update_budget_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_budget_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateNotification = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `DuplicateRecordException _ -> "com.amazonaws.budgets#DuplicateRecordException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DuplicateRecordException" ->
          `DuplicateRecordException
            (Json_deserializers.duplicate_record_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_notification_request) -> [])
      ~input_serializer:(fun (request : update_notification_request) ->
        Json_serializers.update_notification_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.UpdateNotification" ~service
      ~output_deserializer:Json_deserializers.update_notification_response_of_yojson
      ~error_deserializer

  let request context (request : update_notification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_notification_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSubscriber = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.budgets#AccessDeniedException"
    | `DuplicateRecordException _ -> "com.amazonaws.budgets#DuplicateRecordException"
    | `InternalErrorException _ -> "com.amazonaws.budgets#InternalErrorException"
    | `InvalidParameterException _ -> "com.amazonaws.budgets#InvalidParameterException"
    | `NotFoundException _ -> "com.amazonaws.budgets#NotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.budgets#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DuplicateRecordException" ->
          `DuplicateRecordException
            (Json_deserializers.duplicate_record_exception_of_yojson tree path)
      | _, "InternalErrorException" ->
          `InternalErrorException (Json_deserializers.internal_error_exception_of_yojson tree path)
      | _, "InvalidParameterException" ->
          `InvalidParameterException
            (Json_deserializers.invalid_parameter_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_subscriber_request) -> [])
      ~input_serializer:(fun (request : update_subscriber_request) ->
        Json_serializers.update_subscriber_request_to_yojson request)
      ~shape_name:"AWSBudgetServiceGateway.UpdateSubscriber" ~service
      ~output_deserializer:Json_deserializers.update_subscriber_response_of_yojson
      ~error_deserializer

  let request context (request : update_subscriber_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_subscriber_request) =
    Smaws_Lib.Direct.call context operation request
end
