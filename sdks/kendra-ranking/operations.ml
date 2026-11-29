open Types
open Service_metadata

module CreateRescoreExecutionPlan = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendraranking#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendraranking#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendraranking#InternalServerException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.kendraranking#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendraranking#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendraranking#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_rescore_execution_plan_request) -> [])
      ~input_serializer:(fun (request : create_rescore_execution_plan_request) ->
        Json_serializers.create_rescore_execution_plan_request_to_yojson request)
      ~shape_name:"AWSKendraRerankingFrontendService.CreateRescoreExecutionPlan" ~service
      ~output_deserializer:Json_deserializers.create_rescore_execution_plan_response_of_yojson
      ~error_deserializer

  let request context (request : create_rescore_execution_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rescore_execution_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRescoreExecutionPlan = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendraranking#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendraranking#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendraranking#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendraranking#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendraranking#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendraranking#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_rescore_execution_plan_request) -> [])
      ~input_serializer:(fun (request : delete_rescore_execution_plan_request) ->
        Json_serializers.delete_rescore_execution_plan_request_to_yojson request)
      ~shape_name:"AWSKendraRerankingFrontendService.DeleteRescoreExecutionPlan" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_rescore_execution_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rescore_execution_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRescoreExecutionPlan = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendraranking#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendraranking#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendraranking#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendraranking#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendraranking#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_rescore_execution_plan_request) -> [])
      ~input_serializer:(fun (request : describe_rescore_execution_plan_request) ->
        Json_serializers.describe_rescore_execution_plan_request_to_yojson request)
      ~shape_name:"AWSKendraRerankingFrontendService.DescribeRescoreExecutionPlan" ~service
      ~output_deserializer:Json_deserializers.describe_rescore_execution_plan_response_of_yojson
      ~error_deserializer

  let request context (request : describe_rescore_execution_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_rescore_execution_plan_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListRescoreExecutionPlans = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendraranking#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendraranking#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.kendraranking#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendraranking#ValidationException"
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
      ~endpoint_params:(fun (_ : list_rescore_execution_plans_request) -> [])
      ~input_serializer:(fun (request : list_rescore_execution_plans_request) ->
        Json_serializers.list_rescore_execution_plans_request_to_yojson request)
      ~shape_name:"AWSKendraRerankingFrontendService.ListRescoreExecutionPlans" ~service
      ~output_deserializer:Json_deserializers.list_rescore_execution_plans_response_of_yojson
      ~error_deserializer

  let request context (request : list_rescore_execution_plans_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rescore_execution_plans_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_rescore_execution_plans_request)
          (output : list_rescore_execution_plans_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_rescore_execution_plans_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendraranking#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendraranking#InternalServerException"
    | `ResourceUnavailableException _ -> "com.amazonaws.kendraranking#ResourceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.kendraranking#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendraranking#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSKendraRerankingFrontendService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module Rescore = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendraranking#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendraranking#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendraranking#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendraranking#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendraranking#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendraranking#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : rescore_request) -> [])
      ~input_serializer:(fun (request : rescore_request) ->
        Json_serializers.rescore_request_to_yojson request)
      ~shape_name:"AWSKendraRerankingFrontendService.Rescore" ~service
      ~output_deserializer:Json_deserializers.rescore_result_of_yojson ~error_deserializer

  let request context (request : rescore_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rescore_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendraranking#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendraranking#InternalServerException"
    | `ResourceUnavailableException _ -> "com.amazonaws.kendraranking#ResourceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.kendraranking#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendraranking#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSKendraRerankingFrontendService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendraranking#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendraranking#InternalServerException"
    | `ResourceUnavailableException _ -> "com.amazonaws.kendraranking#ResourceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.kendraranking#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendraranking#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSKendraRerankingFrontendService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRescoreExecutionPlan = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendraranking#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendraranking#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendraranking#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendraranking#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.kendraranking#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendraranking#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendraranking#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_rescore_execution_plan_request) -> [])
      ~input_serializer:(fun (request : update_rescore_execution_plan_request) ->
        Json_serializers.update_rescore_execution_plan_request_to_yojson request)
      ~shape_name:"AWSKendraRerankingFrontendService.UpdateRescoreExecutionPlan" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_rescore_execution_plan_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rescore_execution_plan_request) =
    Smaws_Lib.Direct.call context operation request
end
