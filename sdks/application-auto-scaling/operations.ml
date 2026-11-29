open Types
open Service_metadata

module DeleteScalingPolicy = struct
  let error_to_string = function
    | `ConcurrentUpdateException _ ->
        "com.amazonaws.applicationautoscaling#ConcurrentUpdateException"
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `ObjectNotFoundException _ -> "com.amazonaws.applicationautoscaling#ObjectNotFoundException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentUpdateException" ->
          `ConcurrentUpdateException
            (Json_deserializers.concurrent_update_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "ObjectNotFoundException" ->
          `ObjectNotFoundException
            (Json_deserializers.object_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_scaling_policy_request) -> [])
      ~input_serializer:(fun (request : delete_scaling_policy_request) ->
        Json_serializers.delete_scaling_policy_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.DeleteScalingPolicy" ~service
      ~output_deserializer:Json_deserializers.delete_scaling_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_scaling_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_scaling_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteScheduledAction = struct
  let error_to_string = function
    | `ConcurrentUpdateException _ ->
        "com.amazonaws.applicationautoscaling#ConcurrentUpdateException"
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `ObjectNotFoundException _ -> "com.amazonaws.applicationautoscaling#ObjectNotFoundException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentUpdateException" ->
          `ConcurrentUpdateException
            (Json_deserializers.concurrent_update_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "ObjectNotFoundException" ->
          `ObjectNotFoundException
            (Json_deserializers.object_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_scheduled_action_request) -> [])
      ~input_serializer:(fun (request : delete_scheduled_action_request) ->
        Json_serializers.delete_scheduled_action_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.DeleteScheduledAction" ~service
      ~output_deserializer:Json_deserializers.delete_scheduled_action_response_of_yojson
      ~error_deserializer

  let request context (request : delete_scheduled_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_scheduled_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterScalableTarget = struct
  let error_to_string = function
    | `ConcurrentUpdateException _ ->
        "com.amazonaws.applicationautoscaling#ConcurrentUpdateException"
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `ObjectNotFoundException _ -> "com.amazonaws.applicationautoscaling#ObjectNotFoundException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentUpdateException" ->
          `ConcurrentUpdateException
            (Json_deserializers.concurrent_update_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "ObjectNotFoundException" ->
          `ObjectNotFoundException
            (Json_deserializers.object_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : deregister_scalable_target_request) -> [])
      ~input_serializer:(fun (request : deregister_scalable_target_request) ->
        Json_serializers.deregister_scalable_target_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.DeregisterScalableTarget" ~service
      ~output_deserializer:Json_deserializers.deregister_scalable_target_response_of_yojson
      ~error_deserializer

  let request context (request : deregister_scalable_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_scalable_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeScalableTargets = struct
  let error_to_string = function
    | `ConcurrentUpdateException _ ->
        "com.amazonaws.applicationautoscaling#ConcurrentUpdateException"
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `InvalidNextTokenException _ ->
        "com.amazonaws.applicationautoscaling#InvalidNextTokenException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentUpdateException" ->
          `ConcurrentUpdateException
            (Json_deserializers.concurrent_update_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_scalable_targets_request) -> [])
      ~input_serializer:(fun (request : describe_scalable_targets_request) ->
        Json_serializers.describe_scalable_targets_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.DescribeScalableTargets" ~service
      ~output_deserializer:Json_deserializers.describe_scalable_targets_response_of_yojson
      ~error_deserializer

  let request context (request : describe_scalable_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scalable_targets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_scalable_targets_request)
          (output : describe_scalable_targets_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_scalable_targets_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_scalable_targets_response) =
    match output.scalable_targets with Some items -> items | None -> []
end

module DescribeScalingActivities = struct
  let error_to_string = function
    | `ConcurrentUpdateException _ ->
        "com.amazonaws.applicationautoscaling#ConcurrentUpdateException"
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `InvalidNextTokenException _ ->
        "com.amazonaws.applicationautoscaling#InvalidNextTokenException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentUpdateException" ->
          `ConcurrentUpdateException
            (Json_deserializers.concurrent_update_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_scaling_activities_request) -> [])
      ~input_serializer:(fun (request : describe_scaling_activities_request) ->
        Json_serializers.describe_scaling_activities_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.DescribeScalingActivities" ~service
      ~output_deserializer:Json_deserializers.describe_scaling_activities_response_of_yojson
      ~error_deserializer

  let request context (request : describe_scaling_activities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scaling_activities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_scaling_activities_request)
          (output : describe_scaling_activities_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_scaling_activities_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_scaling_activities_response) =
    match output.scaling_activities with Some items -> items | None -> []
end

module DescribeScalingPolicies = struct
  let error_to_string = function
    | `ConcurrentUpdateException _ ->
        "com.amazonaws.applicationautoscaling#ConcurrentUpdateException"
    | `FailedResourceAccessException _ ->
        "com.amazonaws.applicationautoscaling#FailedResourceAccessException"
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `InvalidNextTokenException _ ->
        "com.amazonaws.applicationautoscaling#InvalidNextTokenException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentUpdateException" ->
          `ConcurrentUpdateException
            (Json_deserializers.concurrent_update_exception_of_yojson tree path)
      | _, "FailedResourceAccessException" ->
          `FailedResourceAccessException
            (Json_deserializers.failed_resource_access_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_scaling_policies_request) -> [])
      ~input_serializer:(fun (request : describe_scaling_policies_request) ->
        Json_serializers.describe_scaling_policies_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.DescribeScalingPolicies" ~service
      ~output_deserializer:Json_deserializers.describe_scaling_policies_response_of_yojson
      ~error_deserializer

  let request context (request : describe_scaling_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scaling_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_scaling_policies_request)
          (output : describe_scaling_policies_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_scaling_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_scaling_policies_response) =
    match output.scaling_policies with Some items -> items | None -> []
end

module DescribeScheduledActions = struct
  let error_to_string = function
    | `ConcurrentUpdateException _ ->
        "com.amazonaws.applicationautoscaling#ConcurrentUpdateException"
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `InvalidNextTokenException _ ->
        "com.amazonaws.applicationautoscaling#InvalidNextTokenException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentUpdateException" ->
          `ConcurrentUpdateException
            (Json_deserializers.concurrent_update_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_scheduled_actions_request) -> [])
      ~input_serializer:(fun (request : describe_scheduled_actions_request) ->
        Json_serializers.describe_scheduled_actions_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.DescribeScheduledActions" ~service
      ~output_deserializer:Json_deserializers.describe_scheduled_actions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_scheduled_actions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scheduled_actions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_scheduled_actions_request)
          (output : describe_scheduled_actions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_scheduled_actions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_scheduled_actions_response) =
    match output.scheduled_actions with Some items -> items | None -> []
end

module GetPredictiveScalingForecast = struct
  let error_to_string = function
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_predictive_scaling_forecast_request) -> [])
      ~input_serializer:(fun (request : get_predictive_scaling_forecast_request) ->
        Json_serializers.get_predictive_scaling_forecast_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.GetPredictiveScalingForecast" ~service
      ~output_deserializer:Json_deserializers.get_predictive_scaling_forecast_response_of_yojson
      ~error_deserializer

  let request context (request : get_predictive_scaling_forecast_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_predictive_scaling_forecast_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ ->
        "com.amazonaws.applicationautoscaling#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~shape_name:"AnyScaleFrontendService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutScalingPolicy = struct
  let error_to_string = function
    | `ConcurrentUpdateException _ ->
        "com.amazonaws.applicationautoscaling#ConcurrentUpdateException"
    | `FailedResourceAccessException _ ->
        "com.amazonaws.applicationautoscaling#FailedResourceAccessException"
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `LimitExceededException _ -> "com.amazonaws.applicationautoscaling#LimitExceededException"
    | `ObjectNotFoundException _ -> "com.amazonaws.applicationautoscaling#ObjectNotFoundException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentUpdateException" ->
          `ConcurrentUpdateException
            (Json_deserializers.concurrent_update_exception_of_yojson tree path)
      | _, "FailedResourceAccessException" ->
          `FailedResourceAccessException
            (Json_deserializers.failed_resource_access_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ObjectNotFoundException" ->
          `ObjectNotFoundException
            (Json_deserializers.object_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_scaling_policy_request) -> [])
      ~input_serializer:(fun (request : put_scaling_policy_request) ->
        Json_serializers.put_scaling_policy_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.PutScalingPolicy" ~service
      ~output_deserializer:Json_deserializers.put_scaling_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_scaling_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_scaling_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutScheduledAction = struct
  let error_to_string = function
    | `ConcurrentUpdateException _ ->
        "com.amazonaws.applicationautoscaling#ConcurrentUpdateException"
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `LimitExceededException _ -> "com.amazonaws.applicationautoscaling#LimitExceededException"
    | `ObjectNotFoundException _ -> "com.amazonaws.applicationautoscaling#ObjectNotFoundException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentUpdateException" ->
          `ConcurrentUpdateException
            (Json_deserializers.concurrent_update_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "ObjectNotFoundException" ->
          `ObjectNotFoundException
            (Json_deserializers.object_not_found_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_scheduled_action_request) -> [])
      ~input_serializer:(fun (request : put_scheduled_action_request) ->
        Json_serializers.put_scheduled_action_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.PutScheduledAction" ~service
      ~output_deserializer:Json_deserializers.put_scheduled_action_response_of_yojson
      ~error_deserializer

  let request context (request : put_scheduled_action_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_scheduled_action_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterScalableTarget = struct
  let error_to_string = function
    | `ConcurrentUpdateException _ ->
        "com.amazonaws.applicationautoscaling#ConcurrentUpdateException"
    | `InternalServiceException _ -> "com.amazonaws.applicationautoscaling#InternalServiceException"
    | `LimitExceededException _ -> "com.amazonaws.applicationautoscaling#LimitExceededException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentUpdateException" ->
          `ConcurrentUpdateException
            (Json_deserializers.concurrent_update_exception_of_yojson tree path)
      | _, "InternalServiceException" ->
          `InternalServiceException
            (Json_deserializers.internal_service_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : register_scalable_target_request) -> [])
      ~input_serializer:(fun (request : register_scalable_target_request) ->
        Json_serializers.register_scalable_target_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.RegisterScalableTarget" ~service
      ~output_deserializer:Json_deserializers.register_scalable_target_response_of_yojson
      ~error_deserializer

  let request context (request : register_scalable_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_scalable_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ ->
        "com.amazonaws.applicationautoscaling#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.applicationautoscaling#TooManyTagsException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ ->
        "com.amazonaws.applicationautoscaling#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.applicationautoscaling#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AnyScaleFrontendService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end
