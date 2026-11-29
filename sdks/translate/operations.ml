open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `TooManyTagsException of too_many_tags_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `UnsupportedDisplayLanguageCodeException of unsupported_display_language_code_exception
    | `InvalidFilterException of invalid_filter_exception
    | `UnsupportedLanguagePairException of unsupported_language_pair_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `DetectedLanguageLowConfidenceException of detected_language_low_confidence_exception
    | `TextSizeLimitExceededException of text_size_limit_exceeded_exception ]

  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.translate#ConcurrentModificationException"
    | `ConflictException _ -> "com.amazonaws.translate#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.translate#InternalServerException"
    | `InvalidParameterValueException _ -> "com.amazonaws.translate#InvalidParameterValueException"
    | `InvalidRequestException _ -> "com.amazonaws.translate#InvalidRequestException"
    | `LimitExceededException _ -> "com.amazonaws.translate#LimitExceededException"
    | `TooManyRequestsException _ -> "com.amazonaws.translate#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.translate#TooManyTagsException"
    | `ResourceNotFoundException _ -> "com.amazonaws.translate#ResourceNotFoundException"
    | `UnsupportedDisplayLanguageCodeException _ ->
        "com.amazonaws.translate#UnsupportedDisplayLanguageCodeException"
    | `InvalidFilterException _ -> "com.amazonaws.translate#InvalidFilterException"
    | `UnsupportedLanguagePairException _ ->
        "com.amazonaws.translate#UnsupportedLanguagePairException"
    | `ServiceUnavailableException _ -> "com.amazonaws.translate#ServiceUnavailableException"
    | `DetectedLanguageLowConfidenceException _ ->
        "com.amazonaws.translate#DetectedLanguageLowConfidenceException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.translate#TextSizeLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "UnsupportedDisplayLanguageCodeException" ->
          `UnsupportedDisplayLanguageCodeException
            (Json_deserializers.unsupported_display_language_code_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "UnsupportedLanguagePairException" ->
          `UnsupportedLanguagePairException
            (Json_deserializers.unsupported_language_pair_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
      | _, "DetectedLanguageLowConfidenceException" ->
          `DetectedLanguageLowConfidenceException
            (Json_deserializers.detected_language_low_confidence_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module CreateParallelData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `TooManyTagsException of too_many_tags_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_parallel_data_request) -> [])
      ~input_serializer:(fun (request : create_parallel_data_request) ->
        Json_serializers.create_parallel_data_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.CreateParallelData" ~service
      ~output_deserializer:Json_deserializers.create_parallel_data_response_of_yojson
      ~error_deserializer

  let request context (request : create_parallel_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_parallel_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteParallelData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_parallel_data_request) -> [])
      ~input_serializer:(fun (request : delete_parallel_data_request) ->
        Json_serializers.delete_parallel_data_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.DeleteParallelData" ~service
      ~output_deserializer:Json_deserializers.delete_parallel_data_response_of_yojson
      ~error_deserializer

  let request context (request : delete_parallel_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_parallel_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTerminology = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_terminology_request) -> [])
      ~input_serializer:(fun (request : delete_terminology_request) ->
        Json_serializers.delete_terminology_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.DeleteTerminology" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_terminology_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_terminology_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTextTranslationJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_text_translation_job_request) -> [])
      ~input_serializer:(fun (request : describe_text_translation_job_request) ->
        Json_serializers.describe_text_translation_job_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.DescribeTextTranslationJob" ~service
      ~output_deserializer:Json_deserializers.describe_text_translation_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_text_translation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_text_translation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetParallelData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_parallel_data_request) -> [])
      ~input_serializer:(fun (request : get_parallel_data_request) ->
        Json_serializers.get_parallel_data_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.GetParallelData" ~service
      ~output_deserializer:Json_deserializers.get_parallel_data_response_of_yojson
      ~error_deserializer

  let request context (request : get_parallel_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_parallel_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTerminology = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_terminology_request) -> [])
      ~input_serializer:(fun (request : get_terminology_request) ->
        Json_serializers.get_terminology_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.GetTerminology" ~service
      ~output_deserializer:Json_deserializers.get_terminology_response_of_yojson ~error_deserializer

  let request context (request : get_terminology_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_terminology_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportTerminology = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `LimitExceededException of limit_exceeded_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `TooManyTagsException of too_many_tags_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_terminology_request) -> [])
      ~input_serializer:(fun (request : import_terminology_request) ->
        Json_serializers.import_terminology_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.ImportTerminology" ~service
      ~output_deserializer:Json_deserializers.import_terminology_response_of_yojson
      ~error_deserializer

  let request context (request : import_terminology_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_terminology_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListLanguages = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedDisplayLanguageCodeException of unsupported_display_language_code_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_languages_request) -> [])
      ~input_serializer:(fun (request : list_languages_request) ->
        Json_serializers.list_languages_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.ListLanguages" ~service
      ~output_deserializer:Json_deserializers.list_languages_response_of_yojson ~error_deserializer

  let request context (request : list_languages_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_languages_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_languages_request) (output : list_languages_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_languages_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListParallelData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_parallel_data_request) -> [])
      ~input_serializer:(fun (request : list_parallel_data_request) ->
        Json_serializers.list_parallel_data_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.ListParallelData" ~service
      ~output_deserializer:Json_deserializers.list_parallel_data_response_of_yojson
      ~error_deserializer

  let request context (request : list_parallel_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_parallel_data_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_parallel_data_request) (output : list_parallel_data_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_parallel_data_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTerminologies = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_terminologies_request) -> [])
      ~input_serializer:(fun (request : list_terminologies_request) ->
        Json_serializers.list_terminologies_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.ListTerminologies" ~service
      ~output_deserializer:Json_deserializers.list_terminologies_response_of_yojson
      ~error_deserializer

  let request context (request : list_terminologies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_terminologies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_terminologies_request) (output : list_terminologies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_terminologies_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTextTranslationJobs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidFilterException of invalid_filter_exception
    | `InvalidRequestException of invalid_request_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_text_translation_jobs_request) -> [])
      ~input_serializer:(fun (request : list_text_translation_jobs_request) ->
        Json_serializers.list_text_translation_jobs_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.ListTextTranslationJobs" ~service
      ~output_deserializer:Json_deserializers.list_text_translation_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_text_translation_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_text_translation_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_text_translation_jobs_request)
          (output : list_text_translation_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_text_translation_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module StartTextTranslationJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedLanguagePairException of unsupported_language_pair_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_text_translation_job_request) -> [])
      ~input_serializer:(fun (request : start_text_translation_job_request) ->
        Json_serializers.start_text_translation_job_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.StartTextTranslationJob" ~service
      ~output_deserializer:Json_deserializers.start_text_translation_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_text_translation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_text_translation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopTextTranslationJob = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_text_translation_job_request) -> [])
      ~input_serializer:(fun (request : stop_text_translation_job_request) ->
        Json_serializers.stop_text_translation_job_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.StopTextTranslationJob" ~service
      ~output_deserializer:Json_deserializers.stop_text_translation_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_text_translation_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_text_translation_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyTagsException of too_many_tags_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TranslateDocument = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InternalServerException of internal_server_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedLanguagePairException of unsupported_language_pair_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : translate_document_request) -> [])
      ~input_serializer:(fun (request : translate_document_request) ->
        Json_serializers.translate_document_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.TranslateDocument" ~service
      ~output_deserializer:Json_deserializers.translate_document_response_of_yojson
      ~error_deserializer

  let request context (request : translate_document_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : translate_document_request) =
    Smaws_Lib.Direct.call context operation request
end

module TranslateText = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DetectedLanguageLowConfidenceException of detected_language_low_confidence_exception
    | `InternalServerException of internal_server_exception
    | `InvalidRequestException of invalid_request_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceUnavailableException of service_unavailable_exception
    | `TextSizeLimitExceededException of text_size_limit_exceeded_exception
    | `TooManyRequestsException of too_many_requests_exception
    | `UnsupportedLanguagePairException of unsupported_language_pair_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : translate_text_request) -> [])
      ~input_serializer:(fun (request : translate_text_request) ->
        Json_serializers.translate_text_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.TranslateText" ~service
      ~output_deserializer:Json_deserializers.translate_text_response_of_yojson ~error_deserializer

  let request context (request : translate_text_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : translate_text_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateParallelData = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ConcurrentModificationException of concurrent_modification_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidRequestException of invalid_request_exception
    | `LimitExceededException of limit_exceeded_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `TooManyRequestsException of too_many_requests_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_parallel_data_request) -> [])
      ~input_serializer:(fun (request : update_parallel_data_request) ->
        Json_serializers.update_parallel_data_request_to_yojson request)
      ~shape_name:"AWSShineFrontendService_20170701.UpdateParallelData" ~service
      ~output_deserializer:Json_deserializers.update_parallel_data_response_of_yojson
      ~error_deserializer

  let request context (request : update_parallel_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_parallel_data_request) =
    Smaws_Lib.Direct.call context operation request
end
