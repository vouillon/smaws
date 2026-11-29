open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentUpdateException of concurrent_update_exception
    | `InternalServiceException of internal_service_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ValidationException of validation_exception
    | `ObjectNotFoundException of object_not_found_exception
    | `InvalidNextTokenException of invalid_next_token_exception ]

  let error_to_string = function
    | `ConcurrentUpdateException _ -> "com.amazonaws.autoscalingplans#ConcurrentUpdateException"
    | `InternalServiceException _ -> "com.amazonaws.autoscalingplans#InternalServiceException"
    | `LimitExceededException _ -> "com.amazonaws.autoscalingplans#LimitExceededException"
    | `ValidationException _ -> "com.amazonaws.autoscalingplans#ValidationException"
    | `ObjectNotFoundException _ -> "com.amazonaws.autoscalingplans#ObjectNotFoundException"
    | `InvalidNextTokenException _ -> "com.amazonaws.autoscalingplans#InvalidNextTokenException"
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
      | _, "ObjectNotFoundException" ->
          `ObjectNotFoundException
            (Json_deserializers.object_not_found_exception_of_yojson tree path)
      | _, "InvalidNextTokenException" ->
          `InvalidNextTokenException
            (Json_deserializers.invalid_next_token_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module CreateScalingPlan = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentUpdateException of concurrent_update_exception
    | `InternalServiceException of internal_service_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_scaling_plan_request) -> [])
      ~input_serializer:(fun (request : create_scaling_plan_request) ->
        Json_serializers.create_scaling_plan_request_to_yojson request)
      ~shape_name:"AnyScaleScalingPlannerFrontendService.CreateScalingPlan" ~service
      ~output_deserializer:Json_deserializers.create_scaling_plan_response_of_yojson
      ~error_deserializer

  let request context (request : create_scaling_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_scaling_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteScalingPlan = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentUpdateException of concurrent_update_exception
    | `InternalServiceException of internal_service_exception
    | `ObjectNotFoundException of object_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_scaling_plan_request) -> [])
      ~input_serializer:(fun (request : delete_scaling_plan_request) ->
        Json_serializers.delete_scaling_plan_request_to_yojson request)
      ~shape_name:"AnyScaleScalingPlannerFrontendService.DeleteScalingPlan" ~service
      ~output_deserializer:Json_deserializers.delete_scaling_plan_response_of_yojson
      ~error_deserializer

  let request context (request : delete_scaling_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_scaling_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeScalingPlanResources = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentUpdateException of concurrent_update_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_scaling_plan_resources_request) -> [])
      ~input_serializer:(fun (request : describe_scaling_plan_resources_request) ->
        Json_serializers.describe_scaling_plan_resources_request_to_yojson request)
      ~shape_name:"AnyScaleScalingPlannerFrontendService.DescribeScalingPlanResources" ~service
      ~output_deserializer:Json_deserializers.describe_scaling_plan_resources_response_of_yojson
      ~error_deserializer

  let request context (request : describe_scaling_plan_resources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scaling_plan_resources_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeScalingPlans = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentUpdateException of concurrent_update_exception
    | `InternalServiceException of internal_service_exception
    | `InvalidNextTokenException of invalid_next_token_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_scaling_plans_request) -> [])
      ~input_serializer:(fun (request : describe_scaling_plans_request) ->
        Json_serializers.describe_scaling_plans_request_to_yojson request)
      ~shape_name:"AnyScaleScalingPlannerFrontendService.DescribeScalingPlans" ~service
      ~output_deserializer:Json_deserializers.describe_scaling_plans_response_of_yojson
      ~error_deserializer

  let request context (request : describe_scaling_plans_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scaling_plans_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetScalingPlanResourceForecastData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServiceException of internal_service_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_scaling_plan_resource_forecast_data_request) -> [])
      ~input_serializer:(fun (request : get_scaling_plan_resource_forecast_data_request) ->
        Json_serializers.get_scaling_plan_resource_forecast_data_request_to_yojson request)
      ~shape_name:"AnyScaleScalingPlannerFrontendService.GetScalingPlanResourceForecastData"
      ~service
      ~output_deserializer:
        Json_deserializers.get_scaling_plan_resource_forecast_data_response_of_yojson
      ~error_deserializer

  let request context (request : get_scaling_plan_resource_forecast_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_scaling_plan_resource_forecast_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateScalingPlan = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentUpdateException of concurrent_update_exception
    | `InternalServiceException of internal_service_exception
    | `ObjectNotFoundException of object_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_scaling_plan_request) -> [])
      ~input_serializer:(fun (request : update_scaling_plan_request) ->
        Json_serializers.update_scaling_plan_request_to_yojson request)
      ~shape_name:"AnyScaleScalingPlannerFrontendService.UpdateScalingPlan" ~service
      ~output_deserializer:Json_deserializers.update_scaling_plan_response_of_yojson
      ~error_deserializer

  let request context (request : update_scaling_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_scaling_plan_request) =
    Smaws_Lib.Direct.call context operation request
end
