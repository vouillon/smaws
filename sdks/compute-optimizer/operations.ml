open Types
open Service_metadata

module DeleteRecommendationPreferences = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_recommendation_preferences_request) -> [])
      ~input_serializer:(fun (request : delete_recommendation_preferences_request) ->
        Json_serializers.delete_recommendation_preferences_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.DeleteRecommendationPreferences" ~service
      ~output_deserializer:Json_deserializers.delete_recommendation_preferences_response_of_yojson
      ~error_deserializer

  let request context (request : delete_recommendation_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_recommendation_preferences_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRecommendationExportJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_recommendation_export_jobs_request) -> [])
      ~input_serializer:(fun (request : describe_recommendation_export_jobs_request) ->
        Json_serializers.describe_recommendation_export_jobs_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.DescribeRecommendationExportJobs" ~service
      ~output_deserializer:Json_deserializers.describe_recommendation_export_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : describe_recommendation_export_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_recommendation_export_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_recommendation_export_jobs_request)
          (output : describe_recommendation_export_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_recommendation_export_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_recommendation_export_jobs_response) =
    match output.recommendation_export_jobs with Some items -> items | None -> []
end

module ExportAutoScalingGroupRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.computeoptimizer#LimitExceededException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_auto_scaling_group_recommendations_request) -> [])
      ~input_serializer:(fun (request : export_auto_scaling_group_recommendations_request) ->
        Json_serializers.export_auto_scaling_group_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.ExportAutoScalingGroupRecommendations" ~service
      ~output_deserializer:
        Json_deserializers.export_auto_scaling_group_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : export_auto_scaling_group_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_auto_scaling_group_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportEBSVolumeRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.computeoptimizer#LimitExceededException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_ebs_volume_recommendations_request) -> [])
      ~input_serializer:(fun (request : export_ebs_volume_recommendations_request) ->
        Json_serializers.export_ebs_volume_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.ExportEBSVolumeRecommendations" ~service
      ~output_deserializer:Json_deserializers.export_ebs_volume_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : export_ebs_volume_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_ebs_volume_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportEC2InstanceRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.computeoptimizer#LimitExceededException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_ec2_instance_recommendations_request) -> [])
      ~input_serializer:(fun (request : export_ec2_instance_recommendations_request) ->
        Json_serializers.export_ec2_instance_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.ExportEC2InstanceRecommendations" ~service
      ~output_deserializer:Json_deserializers.export_ec2_instance_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : export_ec2_instance_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_ec2_instance_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportECSServiceRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.computeoptimizer#LimitExceededException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_ecs_service_recommendations_request) -> [])
      ~input_serializer:(fun (request : export_ecs_service_recommendations_request) ->
        Json_serializers.export_ecs_service_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.ExportECSServiceRecommendations" ~service
      ~output_deserializer:Json_deserializers.export_ecs_service_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : export_ecs_service_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_ecs_service_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportIdleRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.computeoptimizer#LimitExceededException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_idle_recommendations_request) -> [])
      ~input_serializer:(fun (request : export_idle_recommendations_request) ->
        Json_serializers.export_idle_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.ExportIdleRecommendations" ~service
      ~output_deserializer:Json_deserializers.export_idle_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : export_idle_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_idle_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportLambdaFunctionRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.computeoptimizer#LimitExceededException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_lambda_function_recommendations_request) -> [])
      ~input_serializer:(fun (request : export_lambda_function_recommendations_request) ->
        Json_serializers.export_lambda_function_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.ExportLambdaFunctionRecommendations" ~service
      ~output_deserializer:
        Json_deserializers.export_lambda_function_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : export_lambda_function_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_lambda_function_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportLicenseRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.computeoptimizer#LimitExceededException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_license_recommendations_request) -> [])
      ~input_serializer:(fun (request : export_license_recommendations_request) ->
        Json_serializers.export_license_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.ExportLicenseRecommendations" ~service
      ~output_deserializer:Json_deserializers.export_license_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : export_license_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_license_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportRDSDatabaseRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.computeoptimizer#LimitExceededException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : export_rds_database_recommendations_request) -> [])
      ~input_serializer:(fun (request : export_rds_database_recommendations_request) ->
        Json_serializers.export_rds_database_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.ExportRDSDatabaseRecommendations" ~service
      ~output_deserializer:Json_deserializers.export_rds_database_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : export_rds_database_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_rds_database_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAutoScalingGroupRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_auto_scaling_group_recommendations_request) -> [])
      ~input_serializer:(fun (request : get_auto_scaling_group_recommendations_request) ->
        Json_serializers.get_auto_scaling_group_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetAutoScalingGroupRecommendations" ~service
      ~output_deserializer:
        Json_deserializers.get_auto_scaling_group_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : get_auto_scaling_group_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_auto_scaling_group_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEBSVolumeRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ebs_volume_recommendations_request) -> [])
      ~input_serializer:(fun (request : get_ebs_volume_recommendations_request) ->
        Json_serializers.get_ebs_volume_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetEBSVolumeRecommendations" ~service
      ~output_deserializer:Json_deserializers.get_ebs_volume_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : get_ebs_volume_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ebs_volume_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEC2InstanceRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ec2_instance_recommendations_request) -> [])
      ~input_serializer:(fun (request : get_ec2_instance_recommendations_request) ->
        Json_serializers.get_ec2_instance_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetEC2InstanceRecommendations" ~service
      ~output_deserializer:Json_deserializers.get_ec2_instance_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : get_ec2_instance_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ec2_instance_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEC2RecommendationProjectedMetrics = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ec2_recommendation_projected_metrics_request) -> [])
      ~input_serializer:(fun (request : get_ec2_recommendation_projected_metrics_request) ->
        Json_serializers.get_ec2_recommendation_projected_metrics_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetEC2RecommendationProjectedMetrics" ~service
      ~output_deserializer:
        Json_deserializers.get_ec2_recommendation_projected_metrics_response_of_yojson
      ~error_deserializer

  let request context (request : get_ec2_recommendation_projected_metrics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ec2_recommendation_projected_metrics_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetECSServiceRecommendationProjectedMetrics = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ecs_service_recommendation_projected_metrics_request) -> [])
      ~input_serializer:(fun (request : get_ecs_service_recommendation_projected_metrics_request) ->
        Json_serializers.get_ecs_service_recommendation_projected_metrics_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetECSServiceRecommendationProjectedMetrics" ~service
      ~output_deserializer:
        Json_deserializers.get_ecs_service_recommendation_projected_metrics_response_of_yojson
      ~error_deserializer

  let request context (request : get_ecs_service_recommendation_projected_metrics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_ecs_service_recommendation_projected_metrics_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetECSServiceRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_ecs_service_recommendations_request) -> [])
      ~input_serializer:(fun (request : get_ecs_service_recommendations_request) ->
        Json_serializers.get_ecs_service_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetECSServiceRecommendations" ~service
      ~output_deserializer:Json_deserializers.get_ecs_service_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : get_ecs_service_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ecs_service_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEffectiveRecommendationPreferences = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_effective_recommendation_preferences_request) -> [])
      ~input_serializer:(fun (request : get_effective_recommendation_preferences_request) ->
        Json_serializers.get_effective_recommendation_preferences_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetEffectiveRecommendationPreferences" ~service
      ~output_deserializer:
        Json_deserializers.get_effective_recommendation_preferences_response_of_yojson
      ~error_deserializer

  let request context (request : get_effective_recommendation_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_effective_recommendation_preferences_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEnrollmentStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_enrollment_status_request) -> [])
      ~input_serializer:(fun (request : get_enrollment_status_request) ->
        Json_serializers.get_enrollment_status_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetEnrollmentStatus" ~service
      ~output_deserializer:Json_deserializers.get_enrollment_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_enrollment_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_enrollment_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEnrollmentStatusesForOrganization = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_enrollment_statuses_for_organization_request) -> [])
      ~input_serializer:(fun (request : get_enrollment_statuses_for_organization_request) ->
        Json_serializers.get_enrollment_statuses_for_organization_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetEnrollmentStatusesForOrganization" ~service
      ~output_deserializer:
        Json_deserializers.get_enrollment_statuses_for_organization_response_of_yojson
      ~error_deserializer

  let request context (request : get_enrollment_statuses_for_organization_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_enrollment_statuses_for_organization_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_enrollment_statuses_for_organization_request)
          (output : get_enrollment_statuses_for_organization_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_enrollment_statuses_for_organization_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_enrollment_statuses_for_organization_response) =
    match output.account_enrollment_statuses with Some items -> items | None -> []
end

module GetIdleRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_idle_recommendations_request) -> [])
      ~input_serializer:(fun (request : get_idle_recommendations_request) ->
        Json_serializers.get_idle_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetIdleRecommendations" ~service
      ~output_deserializer:Json_deserializers.get_idle_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : get_idle_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_idle_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLambdaFunctionRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `LimitExceededException _ -> "com.amazonaws.computeoptimizer#LimitExceededException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_lambda_function_recommendations_request) -> [])
      ~input_serializer:(fun (request : get_lambda_function_recommendations_request) ->
        Json_serializers.get_lambda_function_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetLambdaFunctionRecommendations" ~service
      ~output_deserializer:Json_deserializers.get_lambda_function_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : get_lambda_function_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_lambda_function_recommendations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_lambda_function_recommendations_request)
          (output : get_lambda_function_recommendations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_lambda_function_recommendations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_lambda_function_recommendations_response) =
    match output.lambda_function_recommendations with Some items -> items | None -> []
end

module GetLicenseRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_license_recommendations_request) -> [])
      ~input_serializer:(fun (request : get_license_recommendations_request) ->
        Json_serializers.get_license_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetLicenseRecommendations" ~service
      ~output_deserializer:Json_deserializers.get_license_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : get_license_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_license_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRDSDatabaseRecommendationProjectedMetrics = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_rds_database_recommendation_projected_metrics_request) -> [])
      ~input_serializer:(fun
          (request : get_rds_database_recommendation_projected_metrics_request) ->
        Json_serializers.get_rds_database_recommendation_projected_metrics_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetRDSDatabaseRecommendationProjectedMetrics" ~service
      ~output_deserializer:
        Json_deserializers.get_rds_database_recommendation_projected_metrics_response_of_yojson
      ~error_deserializer

  let request context (request : get_rds_database_recommendation_projected_metrics_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_rds_database_recommendation_projected_metrics_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRDSDatabaseRecommendations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_rds_database_recommendations_request) -> [])
      ~input_serializer:(fun (request : get_rds_database_recommendations_request) ->
        Json_serializers.get_rds_database_recommendations_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetRDSDatabaseRecommendations" ~service
      ~output_deserializer:Json_deserializers.get_rds_database_recommendations_response_of_yojson
      ~error_deserializer

  let request context (request : get_rds_database_recommendations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rds_database_recommendations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRecommendationPreferences = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_recommendation_preferences_request) -> [])
      ~input_serializer:(fun (request : get_recommendation_preferences_request) ->
        Json_serializers.get_recommendation_preferences_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetRecommendationPreferences" ~service
      ~output_deserializer:Json_deserializers.get_recommendation_preferences_response_of_yojson
      ~error_deserializer

  let request context (request : get_recommendation_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_recommendation_preferences_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_recommendation_preferences_request)
          (output : get_recommendation_preferences_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_recommendation_preferences_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_recommendation_preferences_response) =
    match output.recommendation_preferences_details with Some items -> items | None -> []
end

module GetRecommendationSummaries = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_recommendation_summaries_request) -> [])
      ~input_serializer:(fun (request : get_recommendation_summaries_request) ->
        Json_serializers.get_recommendation_summaries_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.GetRecommendationSummaries" ~service
      ~output_deserializer:Json_deserializers.get_recommendation_summaries_response_of_yojson
      ~error_deserializer

  let request context (request : get_recommendation_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_recommendation_summaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_recommendation_summaries_request)
          (output : get_recommendation_summaries_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_recommendation_summaries_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : get_recommendation_summaries_response) =
    match output.recommendation_summaries with Some items -> items | None -> []
end

module PutRecommendationPreferences = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `OptInRequiredException _ -> "com.amazonaws.computeoptimizer#OptInRequiredException"
    | `ResourceNotFoundException _ -> "com.amazonaws.computeoptimizer#ResourceNotFoundException"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "OptInRequiredException" ->
          `OptInRequiredException (Json_deserializers.opt_in_required_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_recommendation_preferences_request) -> [])
      ~input_serializer:(fun (request : put_recommendation_preferences_request) ->
        Json_serializers.put_recommendation_preferences_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.PutRecommendationPreferences" ~service
      ~output_deserializer:Json_deserializers.put_recommendation_preferences_response_of_yojson
      ~error_deserializer

  let request context (request : put_recommendation_preferences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_recommendation_preferences_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEnrollmentStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.computeoptimizer#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.computeoptimizer#InternalServerException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.computeoptimizer#InvalidParameterValueException"
    | `MissingAuthenticationToken _ -> "com.amazonaws.computeoptimizer#MissingAuthenticationToken"
    | `ServiceUnavailableException _ -> "com.amazonaws.computeoptimizer#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.computeoptimizer#ThrottlingException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "MissingAuthenticationToken" ->
          `MissingAuthenticationToken
            (Json_deserializers.missing_authentication_token_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_enrollment_status_request) -> [])
      ~input_serializer:(fun (request : update_enrollment_status_request) ->
        Json_serializers.update_enrollment_status_request_to_yojson request)
      ~shape_name:"ComputeOptimizerService.UpdateEnrollmentStatus" ~service
      ~output_deserializer:Json_deserializers.update_enrollment_status_response_of_yojson
      ~error_deserializer

  let request context (request : update_enrollment_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_enrollment_status_request) =
    Smaws_Lib.Direct.call context operation request
end
