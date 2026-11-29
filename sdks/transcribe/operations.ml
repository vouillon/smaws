open Types
open Service_metadata

module CreateCallAnalyticsCategory = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_call_analytics_category_request) -> [])
      ~input_serializer:(fun (request : create_call_analytics_category_request) ->
        Json_serializers.create_call_analytics_category_request_to_yojson request)
      ~shape_name:"Transcribe.CreateCallAnalyticsCategory" ~service
      ~output_deserializer:Json_deserializers.create_call_analytics_category_response_of_yojson
      ~error_deserializer

  let request context (request : create_call_analytics_category_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_call_analytics_category_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLanguageModel = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_language_model_request) -> [])
      ~input_serializer:(fun (request : create_language_model_request) ->
        Json_serializers.create_language_model_request_to_yojson request)
      ~shape_name:"Transcribe.CreateLanguageModel" ~service
      ~output_deserializer:Json_deserializers.create_language_model_response_of_yojson
      ~error_deserializer

  let request context (request : create_language_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_language_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMedicalVocabulary = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_medical_vocabulary_request) -> [])
      ~input_serializer:(fun (request : create_medical_vocabulary_request) ->
        Json_serializers.create_medical_vocabulary_request_to_yojson request)
      ~shape_name:"Transcribe.CreateMedicalVocabulary" ~service
      ~output_deserializer:Json_deserializers.create_medical_vocabulary_response_of_yojson
      ~error_deserializer

  let request context (request : create_medical_vocabulary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_medical_vocabulary_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVocabulary = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_vocabulary_request) -> [])
      ~input_serializer:(fun (request : create_vocabulary_request) ->
        Json_serializers.create_vocabulary_request_to_yojson request)
      ~shape_name:"Transcribe.CreateVocabulary" ~service
      ~output_deserializer:Json_deserializers.create_vocabulary_response_of_yojson
      ~error_deserializer

  let request context (request : create_vocabulary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vocabulary_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVocabularyFilter = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_vocabulary_filter_request) -> [])
      ~input_serializer:(fun (request : create_vocabulary_filter_request) ->
        Json_serializers.create_vocabulary_filter_request_to_yojson request)
      ~shape_name:"Transcribe.CreateVocabularyFilter" ~service
      ~output_deserializer:Json_deserializers.create_vocabulary_filter_response_of_yojson
      ~error_deserializer

  let request context (request : create_vocabulary_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vocabulary_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCallAnalyticsCategory = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_call_analytics_category_request) -> [])
      ~input_serializer:(fun (request : delete_call_analytics_category_request) ->
        Json_serializers.delete_call_analytics_category_request_to_yojson request)
      ~shape_name:"Transcribe.DeleteCallAnalyticsCategory" ~service
      ~output_deserializer:Json_deserializers.delete_call_analytics_category_response_of_yojson
      ~error_deserializer

  let request context (request : delete_call_analytics_category_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_call_analytics_category_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCallAnalyticsJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_call_analytics_job_request) -> [])
      ~input_serializer:(fun (request : delete_call_analytics_job_request) ->
        Json_serializers.delete_call_analytics_job_request_to_yojson request)
      ~shape_name:"Transcribe.DeleteCallAnalyticsJob" ~service
      ~output_deserializer:Json_deserializers.delete_call_analytics_job_response_of_yojson
      ~error_deserializer

  let request context (request : delete_call_analytics_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_call_analytics_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLanguageModel = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_language_model_request) -> [])
      ~input_serializer:(fun (request : delete_language_model_request) ->
        Json_serializers.delete_language_model_request_to_yojson request)
      ~shape_name:"Transcribe.DeleteLanguageModel" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_language_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_language_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMedicalScribeJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_medical_scribe_job_request) -> [])
      ~input_serializer:(fun (request : delete_medical_scribe_job_request) ->
        Json_serializers.delete_medical_scribe_job_request_to_yojson request)
      ~shape_name:"Transcribe.DeleteMedicalScribeJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_medical_scribe_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_medical_scribe_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMedicalTranscriptionJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_medical_transcription_job_request) -> [])
      ~input_serializer:(fun (request : delete_medical_transcription_job_request) ->
        Json_serializers.delete_medical_transcription_job_request_to_yojson request)
      ~shape_name:"Transcribe.DeleteMedicalTranscriptionJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_medical_transcription_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_medical_transcription_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMedicalVocabulary = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_medical_vocabulary_request) -> [])
      ~input_serializer:(fun (request : delete_medical_vocabulary_request) ->
        Json_serializers.delete_medical_vocabulary_request_to_yojson request)
      ~shape_name:"Transcribe.DeleteMedicalVocabulary" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_medical_vocabulary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_medical_vocabulary_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTranscriptionJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_transcription_job_request) -> [])
      ~input_serializer:(fun (request : delete_transcription_job_request) ->
        Json_serializers.delete_transcription_job_request_to_yojson request)
      ~shape_name:"Transcribe.DeleteTranscriptionJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_transcription_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transcription_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVocabulary = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_vocabulary_request) -> [])
      ~input_serializer:(fun (request : delete_vocabulary_request) ->
        Json_serializers.delete_vocabulary_request_to_yojson request)
      ~shape_name:"Transcribe.DeleteVocabulary" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_vocabulary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vocabulary_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVocabularyFilter = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_vocabulary_filter_request) -> [])
      ~input_serializer:(fun (request : delete_vocabulary_filter_request) ->
        Json_serializers.delete_vocabulary_filter_request_to_yojson request)
      ~shape_name:"Transcribe.DeleteVocabularyFilter" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_vocabulary_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vocabulary_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLanguageModel = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_language_model_request) -> [])
      ~input_serializer:(fun (request : describe_language_model_request) ->
        Json_serializers.describe_language_model_request_to_yojson request)
      ~shape_name:"Transcribe.DescribeLanguageModel" ~service
      ~output_deserializer:Json_deserializers.describe_language_model_response_of_yojson
      ~error_deserializer

  let request context (request : describe_language_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_language_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCallAnalyticsCategory = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_call_analytics_category_request) -> [])
      ~input_serializer:(fun (request : get_call_analytics_category_request) ->
        Json_serializers.get_call_analytics_category_request_to_yojson request)
      ~shape_name:"Transcribe.GetCallAnalyticsCategory" ~service
      ~output_deserializer:Json_deserializers.get_call_analytics_category_response_of_yojson
      ~error_deserializer

  let request context (request : get_call_analytics_category_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_call_analytics_category_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCallAnalyticsJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_call_analytics_job_request) -> [])
      ~input_serializer:(fun (request : get_call_analytics_job_request) ->
        Json_serializers.get_call_analytics_job_request_to_yojson request)
      ~shape_name:"Transcribe.GetCallAnalyticsJob" ~service
      ~output_deserializer:Json_deserializers.get_call_analytics_job_response_of_yojson
      ~error_deserializer

  let request context (request : get_call_analytics_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_call_analytics_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMedicalScribeJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_medical_scribe_job_request) -> [])
      ~input_serializer:(fun (request : get_medical_scribe_job_request) ->
        Json_serializers.get_medical_scribe_job_request_to_yojson request)
      ~shape_name:"Transcribe.GetMedicalScribeJob" ~service
      ~output_deserializer:Json_deserializers.get_medical_scribe_job_response_of_yojson
      ~error_deserializer

  let request context (request : get_medical_scribe_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_medical_scribe_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMedicalTranscriptionJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_medical_transcription_job_request) -> [])
      ~input_serializer:(fun (request : get_medical_transcription_job_request) ->
        Json_serializers.get_medical_transcription_job_request_to_yojson request)
      ~shape_name:"Transcribe.GetMedicalTranscriptionJob" ~service
      ~output_deserializer:Json_deserializers.get_medical_transcription_job_response_of_yojson
      ~error_deserializer

  let request context (request : get_medical_transcription_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_medical_transcription_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetMedicalVocabulary = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_medical_vocabulary_request) -> [])
      ~input_serializer:(fun (request : get_medical_vocabulary_request) ->
        Json_serializers.get_medical_vocabulary_request_to_yojson request)
      ~shape_name:"Transcribe.GetMedicalVocabulary" ~service
      ~output_deserializer:Json_deserializers.get_medical_vocabulary_response_of_yojson
      ~error_deserializer

  let request context (request : get_medical_vocabulary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_medical_vocabulary_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTranscriptionJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_transcription_job_request) -> [])
      ~input_serializer:(fun (request : get_transcription_job_request) ->
        Json_serializers.get_transcription_job_request_to_yojson request)
      ~shape_name:"Transcribe.GetTranscriptionJob" ~service
      ~output_deserializer:Json_deserializers.get_transcription_job_response_of_yojson
      ~error_deserializer

  let request context (request : get_transcription_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_transcription_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVocabulary = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_vocabulary_request) -> [])
      ~input_serializer:(fun (request : get_vocabulary_request) ->
        Json_serializers.get_vocabulary_request_to_yojson request)
      ~shape_name:"Transcribe.GetVocabulary" ~service
      ~output_deserializer:Json_deserializers.get_vocabulary_response_of_yojson ~error_deserializer

  let request context (request : get_vocabulary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_vocabulary_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVocabularyFilter = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_vocabulary_filter_request) -> [])
      ~input_serializer:(fun (request : get_vocabulary_filter_request) ->
        Json_serializers.get_vocabulary_filter_request_to_yojson request)
      ~shape_name:"Transcribe.GetVocabularyFilter" ~service
      ~output_deserializer:Json_deserializers.get_vocabulary_filter_response_of_yojson
      ~error_deserializer

  let request context (request : get_vocabulary_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_vocabulary_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCallAnalyticsCategories = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_call_analytics_categories_request) -> [])
      ~input_serializer:(fun (request : list_call_analytics_categories_request) ->
        Json_serializers.list_call_analytics_categories_request_to_yojson request)
      ~shape_name:"Transcribe.ListCallAnalyticsCategories" ~service
      ~output_deserializer:Json_deserializers.list_call_analytics_categories_response_of_yojson
      ~error_deserializer

  let request context (request : list_call_analytics_categories_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_call_analytics_categories_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_call_analytics_categories_request)
          (output : list_call_analytics_categories_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_call_analytics_categories_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListCallAnalyticsJobs = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_call_analytics_jobs_request) -> [])
      ~input_serializer:(fun (request : list_call_analytics_jobs_request) ->
        Json_serializers.list_call_analytics_jobs_request_to_yojson request)
      ~shape_name:"Transcribe.ListCallAnalyticsJobs" ~service
      ~output_deserializer:Json_deserializers.list_call_analytics_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_call_analytics_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_call_analytics_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_call_analytics_jobs_request)
          (output : list_call_analytics_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_call_analytics_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListLanguageModels = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_language_models_request) -> [])
      ~input_serializer:(fun (request : list_language_models_request) ->
        Json_serializers.list_language_models_request_to_yojson request)
      ~shape_name:"Transcribe.ListLanguageModels" ~service
      ~output_deserializer:Json_deserializers.list_language_models_response_of_yojson
      ~error_deserializer

  let request context (request : list_language_models_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_language_models_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_language_models_request) (output : list_language_models_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_language_models_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListMedicalScribeJobs = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_medical_scribe_jobs_request) -> [])
      ~input_serializer:(fun (request : list_medical_scribe_jobs_request) ->
        Json_serializers.list_medical_scribe_jobs_request_to_yojson request)
      ~shape_name:"Transcribe.ListMedicalScribeJobs" ~service
      ~output_deserializer:Json_deserializers.list_medical_scribe_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_medical_scribe_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_medical_scribe_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_medical_scribe_jobs_request)
          (output : list_medical_scribe_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_medical_scribe_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListMedicalTranscriptionJobs = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_medical_transcription_jobs_request) -> [])
      ~input_serializer:(fun (request : list_medical_transcription_jobs_request) ->
        Json_serializers.list_medical_transcription_jobs_request_to_yojson request)
      ~shape_name:"Transcribe.ListMedicalTranscriptionJobs" ~service
      ~output_deserializer:Json_deserializers.list_medical_transcription_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_medical_transcription_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_medical_transcription_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_medical_transcription_jobs_request)
          (output : list_medical_transcription_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_medical_transcription_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListMedicalVocabularies = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_medical_vocabularies_request) -> [])
      ~input_serializer:(fun (request : list_medical_vocabularies_request) ->
        Json_serializers.list_medical_vocabularies_request_to_yojson request)
      ~shape_name:"Transcribe.ListMedicalVocabularies" ~service
      ~output_deserializer:Json_deserializers.list_medical_vocabularies_response_of_yojson
      ~error_deserializer

  let request context (request : list_medical_vocabularies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_medical_vocabularies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_medical_vocabularies_request)
          (output : list_medical_vocabularies_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_medical_vocabularies_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"Transcribe.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTranscriptionJobs = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_transcription_jobs_request) -> [])
      ~input_serializer:(fun (request : list_transcription_jobs_request) ->
        Json_serializers.list_transcription_jobs_request_to_yojson request)
      ~shape_name:"Transcribe.ListTranscriptionJobs" ~service
      ~output_deserializer:Json_deserializers.list_transcription_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_transcription_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_transcription_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_transcription_jobs_request)
          (output : list_transcription_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_transcription_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListVocabularies = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_vocabularies_request) -> [])
      ~input_serializer:(fun (request : list_vocabularies_request) ->
        Json_serializers.list_vocabularies_request_to_yojson request)
      ~shape_name:"Transcribe.ListVocabularies" ~service
      ~output_deserializer:Json_deserializers.list_vocabularies_response_of_yojson
      ~error_deserializer

  let request context (request : list_vocabularies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_vocabularies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_vocabularies_request) (output : list_vocabularies_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_vocabularies_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListVocabularyFilters = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_vocabulary_filters_request) -> [])
      ~input_serializer:(fun (request : list_vocabulary_filters_request) ->
        Json_serializers.list_vocabulary_filters_request_to_yojson request)
      ~shape_name:"Transcribe.ListVocabularyFilters" ~service
      ~output_deserializer:Json_deserializers.list_vocabulary_filters_response_of_yojson
      ~error_deserializer

  let request context (request : list_vocabulary_filters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_vocabulary_filters_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_vocabulary_filters_request)
          (output : list_vocabulary_filters_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_vocabulary_filters_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module StartCallAnalyticsJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_call_analytics_job_request) -> [])
      ~input_serializer:(fun (request : start_call_analytics_job_request) ->
        Json_serializers.start_call_analytics_job_request_to_yojson request)
      ~shape_name:"Transcribe.StartCallAnalyticsJob" ~service
      ~output_deserializer:Json_deserializers.start_call_analytics_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_call_analytics_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_call_analytics_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartMedicalScribeJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_medical_scribe_job_request) -> [])
      ~input_serializer:(fun (request : start_medical_scribe_job_request) ->
        Json_serializers.start_medical_scribe_job_request_to_yojson request)
      ~shape_name:"Transcribe.StartMedicalScribeJob" ~service
      ~output_deserializer:Json_deserializers.start_medical_scribe_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_medical_scribe_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_medical_scribe_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartMedicalTranscriptionJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_medical_transcription_job_request) -> [])
      ~input_serializer:(fun (request : start_medical_transcription_job_request) ->
        Json_serializers.start_medical_transcription_job_request_to_yojson request)
      ~shape_name:"Transcribe.StartMedicalTranscriptionJob" ~service
      ~output_deserializer:Json_deserializers.start_medical_transcription_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_medical_transcription_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_medical_transcription_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartTranscriptionJob = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_transcription_job_request) -> [])
      ~input_serializer:(fun (request : start_transcription_job_request) ->
        Json_serializers.start_transcription_job_request_to_yojson request)
      ~shape_name:"Transcribe.StartTranscriptionJob" ~service
      ~output_deserializer:Json_deserializers.start_transcription_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_transcription_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_transcription_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"Transcribe.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"Transcribe.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCallAnalyticsCategory = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_call_analytics_category_request) -> [])
      ~input_serializer:(fun (request : update_call_analytics_category_request) ->
        Json_serializers.update_call_analytics_category_request_to_yojson request)
      ~shape_name:"Transcribe.UpdateCallAnalyticsCategory" ~service
      ~output_deserializer:Json_deserializers.update_call_analytics_category_response_of_yojson
      ~error_deserializer

  let request context (request : update_call_analytics_category_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_call_analytics_category_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMedicalVocabulary = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_medical_vocabulary_request) -> [])
      ~input_serializer:(fun (request : update_medical_vocabulary_request) ->
        Json_serializers.update_medical_vocabulary_request_to_yojson request)
      ~shape_name:"Transcribe.UpdateMedicalVocabulary" ~service
      ~output_deserializer:Json_deserializers.update_medical_vocabulary_response_of_yojson
      ~error_deserializer

  let request context (request : update_medical_vocabulary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_medical_vocabulary_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateVocabulary = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `ConflictException _ -> "com.amazonaws.transcribe#ConflictException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_vocabulary_request) -> [])
      ~input_serializer:(fun (request : update_vocabulary_request) ->
        Json_serializers.update_vocabulary_request_to_yojson request)
      ~shape_name:"Transcribe.UpdateVocabulary" ~service
      ~output_deserializer:Json_deserializers.update_vocabulary_response_of_yojson
      ~error_deserializer

  let request context (request : update_vocabulary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_vocabulary_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateVocabularyFilter = struct
  let error_to_string = function
    | `BadRequestException _ -> "com.amazonaws.transcribe#BadRequestException"
    | `InternalFailureException _ -> "com.amazonaws.transcribe#InternalFailureException"
    | `LimitExceededException _ -> "com.amazonaws.transcribe#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.transcribe#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BadRequestException" ->
          `BadRequestException (Json_deserializers.bad_request_exception_of_yojson tree path)
      | _, "InternalFailureException" ->
          `InternalFailureException
            (Json_deserializers.internal_failure_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_vocabulary_filter_request) -> [])
      ~input_serializer:(fun (request : update_vocabulary_filter_request) ->
        Json_serializers.update_vocabulary_filter_request_to_yojson request)
      ~shape_name:"Transcribe.UpdateVocabularyFilter" ~service
      ~output_deserializer:Json_deserializers.update_vocabulary_filter_response_of_yojson
      ~error_deserializer

  let request context (request : update_vocabulary_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_vocabulary_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_describe_language_model_response (x : describe_language_model_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LanguageModel",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_language_model v)
            x.language_model );
      ]

  and jmespath_of_language_model (x : language_model) =
    Smaws_Lib.Jmespath.Object
      [
        ( "InputDataConfig",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_input_data_config v)
            x.input_data_config );
        ( "FailureReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_reason
        );
        ( "UpgradeAvailability",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.upgrade_availability );
        ( "ModelStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_model_status v) x.model_status );
        ( "BaseModelName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_base_model_name v)
            x.base_model_name );
        ( "LanguageCode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_clm_language_code v)
            x.language_code );
        ( "LastModifiedTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_modified_time );
        ( "CreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.create_time );
        ( "ModelName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.model_name );
      ]

  and jmespath_of_input_data_config (x : input_data_config) =
    Smaws_Lib.Jmespath.Object
      [
        ("DataAccessRoleArn", Smaws_Lib.Jmespath.String x.data_access_role_arn);
        ( "TuningDataS3Uri",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.tuning_data_s3_uri );
        ("S3Uri", Smaws_Lib.Jmespath.String x.s3_uri);
      ]

  and jmespath_of_model_status (x : model_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | COMPLETED -> "COMPLETED"
      | FAILED -> "FAILED"
      | IN_PROGRESS -> "IN_PROGRESS"
      | Unknown_value v -> v)

  and jmespath_of_base_model_name (x : base_model_name) =
    Smaws_Lib.Jmespath.String
      (match x with WIDE_BAND -> "WideBand" | NARROW_BAND -> "NarrowBand" | Unknown_value v -> v)

  and jmespath_of_clm_language_code (x : clm_language_code) =
    Smaws_Lib.Jmespath.String
      (match x with
      | JA_JP -> "ja-JP"
      | DE_DE -> "de-DE"
      | EN_AU -> "en-AU"
      | EN_GB -> "en-GB"
      | ES_US -> "es-US"
      | HI_IN -> "hi-IN"
      | EN_US -> "en-US"
      | Unknown_value v -> v)

  and jmespath_of_get_call_analytics_job_response (x : get_call_analytics_job_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CallAnalyticsJob",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_call_analytics_job v)
            x.call_analytics_job );
      ]

  and jmespath_of_call_analytics_job (x : call_analytics_job) =
    Smaws_Lib.Jmespath.Object
      [
        ("Tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tags);
        ( "ChannelDefinitions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_channel_definitions v)
            x.channel_definitions );
        ( "Settings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_call_analytics_job_settings v)
            x.settings );
        ( "IdentifiedLanguageScore",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Number v)
            x.identified_language_score );
        ( "DataAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.data_access_role_arn );
        ( "FailureReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_reason
        );
        ( "CompletionTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.completion_time );
        ( "CreationTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.creation_time );
        ( "StartTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_time );
        ( "Transcript",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_transcript v) x.transcript );
        ("Media", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_media v) x.media);
        ( "MediaFormat",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_media_format v) x.media_format );
        ( "MediaSampleRateHertz",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.media_sample_rate_hertz );
        ( "LanguageCode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_language_code v) x.language_code
        );
        ( "CallAnalyticsJobDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_call_analytics_job_details v)
            x.call_analytics_job_details );
        ( "CallAnalyticsJobStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_call_analytics_job_status v)
            x.call_analytics_job_status );
        ( "CallAnalyticsJobName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.call_analytics_job_name );
      ]

  and jmespath_of_tag_list (x : tag_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tag v) x)

  and jmespath_of_tag (x : tag) =
    Smaws_Lib.Jmespath.Object
      [ ("Value", Smaws_Lib.Jmespath.String x.value); ("Key", Smaws_Lib.Jmespath.String x.key) ]

  and jmespath_of_channel_definitions (x : channel_definitions) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_channel_definition v) x)

  and jmespath_of_channel_definition (x : channel_definition) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ParticipantRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_participant_role v)
            x.participant_role );
        ( "ChannelId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.channel_id );
      ]

  and jmespath_of_participant_role (x : participant_role) =
    Smaws_Lib.Jmespath.String
      (match x with CUSTOMER -> "CUSTOMER" | AGENT -> "AGENT" | Unknown_value v -> v)

  and jmespath_of_call_analytics_job_settings (x : call_analytics_job_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Summarization",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_summarization v) x.summarization
        );
        ( "LanguageIdSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_language_id_settings_map v)
            x.language_id_settings );
        ( "LanguageOptions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_language_options v)
            x.language_options );
        ( "ContentRedaction",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_content_redaction v)
            x.content_redaction );
        ( "LanguageModelName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.language_model_name );
        ( "VocabularyFilterMethod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vocabulary_filter_method v)
            x.vocabulary_filter_method );
        ( "VocabularyFilterName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_filter_name );
        ( "VocabularyName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_name );
      ]

  and jmespath_of_summarization (x : summarization) =
    Smaws_Lib.Jmespath.Object
      [ ("GenerateAbstractiveSummary", Smaws_Lib.Jmespath.Bool x.generate_abstractive_summary) ]

  and jmespath_of_language_id_settings_map (x : language_id_settings_map) =
    Smaws_Lib.Jmespath.Object
      (List.map
         (fun (k, v) ->
           ( Smaws_Lib.Waiter.Convert.key (jmespath_of_language_code k),
             jmespath_of_language_id_settings v ))
         x)

  and jmespath_of_language_code (x : language_code) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ZU_ZA -> "zu-ZA"
      | ZH_HK -> "zh-HK"
      | WO_SN -> "wo-SN"
      | UZ_UZ -> "uz-UZ"
      | UK_UA -> "uk-UA"
      | UG_CN -> "ug-CN"
      | TT_RU -> "tt-RU"
      | TL_PH -> "tl-PH"
      | SW_UG -> "sw-UG"
      | SW_TZ -> "sw-TZ"
      | SW_RW -> "sw-RW"
      | SW_KE -> "sw-KE"
      | SW_BI -> "sw-BI"
      | SU_ID -> "su-ID"
      | SR_RS -> "sr-RS"
      | SQ_AL -> "sq-AL"
      | SO_SO -> "so-SO"
      | SL_SI -> "sl-SI"
      | SK_SK -> "sk-SK"
      | SI_LK -> "si-LK"
      | RW_RW -> "rw-RW"
      | RO_RO -> "ro-RO"
      | PS_AF -> "ps-AF"
      | PL_PL -> "pl-PL"
      | PA_IN -> "pa-IN"
      | OR_IN -> "or-IN"
      | NE_NP -> "ne-NP"
      | NO_NO -> "no-NO"
      | MT_MT -> "mt-MT"
      | MR_IN -> "mr-IN"
      | MN_MN -> "mn-MN"
      | ML_IN -> "ml-IN"
      | MK_MK -> "mk-MK"
      | MI_NZ -> "mi-NZ"
      | MHR_RU -> "mhr-RU"
      | LV_LV -> "lv-LV"
      | LT_LT -> "lt-LT"
      | LG_IN -> "lg-IN"
      | KY_KG -> "ky-KG"
      | KN_IN -> "kn-IN"
      | KK_KZ -> "kk-KZ"
      | KAB_DZ -> "kab-DZ"
      | KA_GE -> "ka-GE"
      | IS_IS -> "is-IS"
      | HY_AM -> "hy-AM"
      | HU_HU -> "hu-HU"
      | HR_HR -> "hr-HR"
      | HA_NG -> "ha-NG"
      | GU_IN -> "gu-IN"
      | GL_ES -> "gl-ES"
      | FI_FI -> "fi-FI"
      | EU_ES -> "eu-ES"
      | ET_ET -> "et-ET"
      | ET_EE -> "et-EE"
      | EL_GR -> "el-GR"
      | CY_WL -> "cy-WL"
      | CS_CZ -> "cs-CZ"
      | CKB_IR -> "ckb-IR"
      | CKB_IQ -> "ckb-IQ"
      | CA_ES -> "ca-ES"
      | BS_BA -> "bs-BA"
      | BN_IN -> "bn-IN"
      | BG_BG -> "bg-BG"
      | BE_BY -> "be-BY"
      | BA_RU -> "ba-RU"
      | AZ_AZ -> "az-AZ"
      | AST_ES -> "ast-ES"
      | AB_GE -> "ab-GE"
      | SV_SE -> "sv-SE"
      | VI_VN -> "vi-VN"
      | EN_NZ -> "en-NZ"
      | EN_ZA -> "en-ZA"
      | TH_TH -> "th-TH"
      | ZH_TW -> "zh-TW"
      | ZH_CN -> "zh-CN"
      | TR_TR -> "tr-TR"
      | TE_IN -> "te-IN"
      | TA_IN -> "ta-IN"
      | RU_RU -> "ru-RU"
      | PT_PT -> "pt-PT"
      | PT_BR -> "pt-BR"
      | NL_NL -> "nl-NL"
      | MS_MY -> "ms-MY"
      | MY_MM -> "my-MM"
      | KO_KR -> "ko-KR"
      | KM_KH -> "km-KH"
      | JV_ID -> "jv-ID"
      | JA_JP -> "ja-JP"
      | IT_IT -> "it-IT"
      | ID_ID -> "id-ID"
      | HT_HT -> "ht-HT"
      | HI_IN -> "hi-IN"
      | HE_IL -> "he-IL"
      | GD_GB -> "gd-GB"
      | GA_IE -> "ga-IE"
      | FR_FR -> "fr-FR"
      | FR_CA -> "fr-CA"
      | FA_IR -> "fa-IR"
      | FA_AF -> "fa-AF"
      | ES_US -> "es-US"
      | ES_MX -> "es-MX"
      | ES_ES -> "es-ES"
      | EN_WL -> "en-WL"
      | EN_US -> "en-US"
      | EN_IN -> "en-IN"
      | EN_IE -> "en-IE"
      | EN_GB -> "en-GB"
      | EN_AU -> "en-AU"
      | EN_AB -> "en-AB"
      | DE_DE -> "de-DE"
      | DE_CH -> "de-CH"
      | DA_DK -> "da-DK"
      | CY_GB -> "cy-GB"
      | AM_ET -> "am-ET"
      | AR_SA -> "ar-SA"
      | AR_AE -> "ar-AE"
      | AF_ZA -> "af-ZA"
      | Unknown_value v -> v)

  and jmespath_of_language_id_settings (x : language_id_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LanguageModelName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.language_model_name );
        ( "VocabularyFilterName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_filter_name );
        ( "VocabularyName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_name );
      ]

  and jmespath_of_language_options (x : language_options) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_language_code v) x)

  and jmespath_of_content_redaction (x : content_redaction) =
    Smaws_Lib.Jmespath.Object
      [
        ( "PiiEntityTypes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_pii_entity_types v)
            x.pii_entity_types );
        ("RedactionOutput", jmespath_of_redaction_output x.redaction_output);
        ("RedactionType", jmespath_of_redaction_type x.redaction_type);
      ]

  and jmespath_of_pii_entity_types (x : pii_entity_types) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_pii_entity_type v) x)

  and jmespath_of_pii_entity_type (x : pii_entity_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ALL -> "ALL"
      | SSN -> "SSN"
      | PHONE -> "PHONE"
      | NAME -> "NAME"
      | ADDRESS -> "ADDRESS"
      | EMAIL -> "EMAIL"
      | PIN -> "PIN"
      | CREDIT_DEBIT_EXPIRY -> "CREDIT_DEBIT_EXPIRY"
      | CREDIT_DEBIT_CVV -> "CREDIT_DEBIT_CVV"
      | CREDIT_DEBIT_NUMBER -> "CREDIT_DEBIT_NUMBER"
      | BANK_ROUTING -> "BANK_ROUTING"
      | BANK_ACCOUNT_NUMBER -> "BANK_ACCOUNT_NUMBER"
      | Unknown_value v -> v)

  and jmespath_of_redaction_output (x : redaction_output) =
    Smaws_Lib.Jmespath.String
      (match x with
      | REDACTED_AND_UNREDACTED -> "redacted_and_unredacted"
      | REDACTED -> "redacted"
      | Unknown_value v -> v)

  and jmespath_of_redaction_type (x : redaction_type) =
    Smaws_Lib.Jmespath.String (match x with PII -> "PII" | Unknown_value v -> v)

  and jmespath_of_vocabulary_filter_method (x : vocabulary_filter_method) =
    Smaws_Lib.Jmespath.String
      (match x with TAG -> "tag" | MASK -> "mask" | REMOVE -> "remove" | Unknown_value v -> v)

  and jmespath_of_transcript (x : transcript) =
    Smaws_Lib.Jmespath.Object
      [
        ( "RedactedTranscriptFileUri",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.redacted_transcript_file_uri );
        ( "TranscriptFileUri",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.transcript_file_uri );
      ]

  and jmespath_of_media (x : media) =
    Smaws_Lib.Jmespath.Object
      [
        ( "RedactedMediaFileUri",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.redacted_media_file_uri );
        ( "MediaFileUri",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.media_file_uri
        );
      ]

  and jmespath_of_media_format (x : media_format) =
    Smaws_Lib.Jmespath.String
      (match x with
      | M4A -> "m4a"
      | WEBM -> "webm"
      | AMR -> "amr"
      | OGG -> "ogg"
      | FLAC -> "flac"
      | WAV -> "wav"
      | MP4 -> "mp4"
      | MP3 -> "mp3"
      | Unknown_value v -> v)

  and jmespath_of_call_analytics_job_details (x : call_analytics_job_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Skipped",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_call_analytics_skipped_feature_list v)
            x.skipped );
      ]

  and jmespath_of_call_analytics_skipped_feature_list (x : call_analytics_skipped_feature_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_call_analytics_skipped_feature v) x)

  and jmespath_of_call_analytics_skipped_feature (x : call_analytics_skipped_feature) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "ReasonCode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_call_analytics_skipped_reason_code v)
            x.reason_code );
        ( "Feature",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_call_analytics_feature v)
            x.feature );
      ]

  and jmespath_of_call_analytics_skipped_reason_code (x : call_analytics_skipped_reason_code) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED_SAFETY_GUIDELINES -> "FAILED_SAFETY_GUIDELINES"
      | INSUFFICIENT_CONVERSATION_CONTENT -> "INSUFFICIENT_CONVERSATION_CONTENT"
      | Unknown_value v -> v)

  and jmespath_of_call_analytics_feature (x : call_analytics_feature) =
    Smaws_Lib.Jmespath.String
      (match x with GENERATIVE_SUMMARIZATION -> "GENERATIVE_SUMMARIZATION" | Unknown_value v -> v)

  and jmespath_of_call_analytics_job_status (x : call_analytics_job_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | COMPLETED -> "COMPLETED"
      | FAILED -> "FAILED"
      | IN_PROGRESS -> "IN_PROGRESS"
      | QUEUED -> "QUEUED"
      | Unknown_value v -> v)

  and jmespath_of_get_medical_scribe_job_response (x : get_medical_scribe_job_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "MedicalScribeJob",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_scribe_job v)
            x.medical_scribe_job );
      ]

  and jmespath_of_medical_scribe_job (x : medical_scribe_job) =
    Smaws_Lib.Jmespath.Object
      [
        ("Tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tags);
        ( "MedicalScribeContextProvided",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.medical_scribe_context_provided );
        ( "ChannelDefinitions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_scribe_channel_definitions v)
            x.channel_definitions );
        ( "DataAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.data_access_role_arn );
        ( "Settings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_scribe_settings v)
            x.settings );
        ( "FailureReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_reason
        );
        ( "CompletionTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.completion_time );
        ( "CreationTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.creation_time );
        ( "StartTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_time );
        ( "MedicalScribeOutput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_scribe_output v)
            x.medical_scribe_output );
        ("Media", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_media v) x.media);
        ( "LanguageCode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_scribe_language_code v)
            x.language_code );
        ( "MedicalScribeJobStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_scribe_job_status v)
            x.medical_scribe_job_status );
        ( "MedicalScribeJobName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.medical_scribe_job_name );
      ]

  and jmespath_of_medical_scribe_channel_definitions (x : medical_scribe_channel_definitions) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_medical_scribe_channel_definition v) x)

  and jmespath_of_medical_scribe_channel_definition (x : medical_scribe_channel_definition) =
    Smaws_Lib.Jmespath.Object
      [
        ("ParticipantRole", jmespath_of_medical_scribe_participant_role x.participant_role);
        ("ChannelId", Smaws_Lib.Waiter.Convert.of_int x.channel_id);
      ]

  and jmespath_of_medical_scribe_participant_role (x : medical_scribe_participant_role) =
    Smaws_Lib.Jmespath.String
      (match x with CLINICIAN -> "CLINICIAN" | PATIENT -> "PATIENT" | Unknown_value v -> v)

  and jmespath_of_medical_scribe_settings (x : medical_scribe_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ClinicalNoteGenerationSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_clinical_note_generation_settings v)
            x.clinical_note_generation_settings );
        ( "VocabularyFilterMethod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vocabulary_filter_method v)
            x.vocabulary_filter_method );
        ( "VocabularyFilterName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_filter_name );
        ( "VocabularyName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_name );
        ( "ChannelIdentification",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.channel_identification );
        ( "MaxSpeakerLabels",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_speaker_labels );
        ( "ShowSpeakerLabels",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.show_speaker_labels );
      ]

  and jmespath_of_clinical_note_generation_settings (x : clinical_note_generation_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NoteTemplate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_scribe_note_template v)
            x.note_template );
      ]

  and jmespath_of_medical_scribe_note_template (x : medical_scribe_note_template) =
    Smaws_Lib.Jmespath.String
      (match x with
      | PHYSICAL_SOAP -> "PHYSICAL_SOAP"
      | BEHAVIORAL_SOAP -> "BEHAVIORAL_SOAP"
      | DAP -> "DAP"
      | SIRP -> "SIRP"
      | BIRP -> "BIRP"
      | GIRPP -> "GIRPP"
      | HISTORY_AND_PHYSICAL -> "HISTORY_AND_PHYSICAL"
      | Unknown_value v -> v)

  and jmespath_of_medical_scribe_output (x : medical_scribe_output) =
    Smaws_Lib.Jmespath.Object
      [
        ("ClinicalDocumentUri", Smaws_Lib.Jmespath.String x.clinical_document_uri);
        ("TranscriptFileUri", Smaws_Lib.Jmespath.String x.transcript_file_uri);
      ]

  and jmespath_of_medical_scribe_language_code (x : medical_scribe_language_code) =
    Smaws_Lib.Jmespath.String (match x with EN_US -> "en-US" | Unknown_value v -> v)

  and jmespath_of_medical_scribe_job_status (x : medical_scribe_job_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | COMPLETED -> "COMPLETED"
      | FAILED -> "FAILED"
      | IN_PROGRESS -> "IN_PROGRESS"
      | QUEUED -> "QUEUED"
      | Unknown_value v -> v)

  and jmespath_of_get_medical_transcription_job_response
      (x : get_medical_transcription_job_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "MedicalTranscriptionJob",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_transcription_job v)
            x.medical_transcription_job );
      ]

  and jmespath_of_medical_transcription_job (x : medical_transcription_job) =
    Smaws_Lib.Jmespath.Object
      [
        ("Tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tags);
        ("Type", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_type_ v) x.type_);
        ( "Specialty",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_specialty v) x.specialty );
        ( "ContentIdentificationType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_content_identification_type v)
            x.content_identification_type );
        ( "Settings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_transcription_setting v)
            x.settings );
        ( "FailureReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_reason
        );
        ( "CompletionTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.completion_time );
        ( "CreationTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.creation_time );
        ( "StartTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_time );
        ( "Transcript",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_medical_transcript v)
            x.transcript );
        ("Media", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_media v) x.media);
        ( "MediaFormat",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_media_format v) x.media_format );
        ( "MediaSampleRateHertz",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.media_sample_rate_hertz );
        ( "LanguageCode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_language_code v) x.language_code
        );
        ( "TranscriptionJobStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_transcription_job_status v)
            x.transcription_job_status );
        ( "MedicalTranscriptionJobName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.medical_transcription_job_name );
      ]

  and jmespath_of_type_ (x : type_) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DICTATION -> "DICTATION"
      | CONVERSATION -> "CONVERSATION"
      | Unknown_value v -> v)

  and jmespath_of_specialty (x : specialty) =
    Smaws_Lib.Jmespath.String (match x with PRIMARYCARE -> "PRIMARYCARE" | Unknown_value v -> v)

  and jmespath_of_medical_content_identification_type (x : medical_content_identification_type) =
    Smaws_Lib.Jmespath.String (match x with PHI -> "PHI" | Unknown_value v -> v)

  and jmespath_of_medical_transcription_setting (x : medical_transcription_setting) =
    Smaws_Lib.Jmespath.Object
      [
        ( "VocabularyName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_name );
        ( "MaxAlternatives",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_alternatives );
        ( "ShowAlternatives",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.show_alternatives );
        ( "ChannelIdentification",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.channel_identification );
        ( "MaxSpeakerLabels",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_speaker_labels );
        ( "ShowSpeakerLabels",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.show_speaker_labels );
      ]

  and jmespath_of_medical_transcript (x : medical_transcript) =
    Smaws_Lib.Jmespath.Object
      [
        ( "TranscriptFileUri",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.transcript_file_uri );
      ]

  and jmespath_of_transcription_job_status (x : transcription_job_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | COMPLETED -> "COMPLETED"
      | FAILED -> "FAILED"
      | IN_PROGRESS -> "IN_PROGRESS"
      | QUEUED -> "QUEUED"
      | Unknown_value v -> v)

  and jmespath_of_get_medical_vocabulary_response (x : get_medical_vocabulary_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DownloadUri",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.download_uri
        );
        ( "FailureReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_reason
        );
        ( "LastModifiedTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_modified_time );
        ( "VocabularyState",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vocabulary_state v)
            x.vocabulary_state );
        ( "LanguageCode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_language_code v) x.language_code
        );
        ( "VocabularyName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_name );
      ]

  and jmespath_of_vocabulary_state (x : vocabulary_state) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "FAILED"
      | READY -> "READY"
      | PENDING -> "PENDING"
      | Unknown_value v -> v)

  and jmespath_of_get_transcription_job_response (x : get_transcription_job_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "TranscriptionJob",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_transcription_job v)
            x.transcription_job );
      ]

  and jmespath_of_transcription_job (x : transcription_job) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ToxicityDetection",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_toxicity_detection v)
            x.toxicity_detection );
        ( "LanguageIdSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_language_id_settings_map v)
            x.language_id_settings );
        ( "Subtitles",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_subtitles_output v) x.subtitles
        );
        ("Tags", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tags);
        ( "LanguageCodes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_language_code_list v)
            x.language_codes );
        ( "IdentifiedLanguageScore",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Number v)
            x.identified_language_score );
        ( "LanguageOptions",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_language_options v)
            x.language_options );
        ( "IdentifyMultipleLanguages",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.identify_multiple_languages );
        ( "IdentifyLanguage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.identify_language );
        ( "ContentRedaction",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_content_redaction v)
            x.content_redaction );
        ( "JobExecutionSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_job_execution_settings v)
            x.job_execution_settings );
        ( "ModelSettings",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_model_settings v)
            x.model_settings );
        ("Settings", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_settings v) x.settings);
        ( "FailureReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_reason
        );
        ( "CompletionTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.completion_time );
        ( "CreationTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.creation_time );
        ( "StartTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.start_time );
        ( "Transcript",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_transcript v) x.transcript );
        ("Media", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_media v) x.media);
        ( "MediaFormat",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_media_format v) x.media_format );
        ( "MediaSampleRateHertz",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.media_sample_rate_hertz );
        ( "LanguageCode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_language_code v) x.language_code
        );
        ( "TranscriptionJobStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_transcription_job_status v)
            x.transcription_job_status );
        ( "TranscriptionJobName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.transcription_job_name );
      ]

  and jmespath_of_toxicity_detection (x : toxicity_detection) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_toxicity_detection_settings v) x)

  and jmespath_of_toxicity_detection_settings (x : toxicity_detection_settings) =
    Smaws_Lib.Jmespath.Object
      [ ("ToxicityCategories", jmespath_of_toxicity_categories x.toxicity_categories) ]

  and jmespath_of_toxicity_categories (x : toxicity_categories) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_toxicity_category v) x)

  and jmespath_of_toxicity_category (x : toxicity_category) =
    Smaws_Lib.Jmespath.String (match x with ALL -> "ALL" | Unknown_value v -> v)

  and jmespath_of_subtitles_output (x : subtitles_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "OutputStartIndex",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.output_start_index );
        ( "SubtitleFileUris",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_subtitle_file_uris v)
            x.subtitle_file_uris );
        ( "Formats",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_subtitle_formats v) x.formats );
      ]

  and jmespath_of_subtitle_file_uris (x : subtitle_file_uris) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_subtitle_formats (x : subtitle_formats) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_subtitle_format v) x)

  and jmespath_of_subtitle_format (x : subtitle_format) =
    Smaws_Lib.Jmespath.String (match x with SRT -> "srt" | VTT -> "vtt" | Unknown_value v -> v)

  and jmespath_of_language_code_list (x : language_code_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_language_code_item v) x)

  and jmespath_of_language_code_item (x : language_code_item) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DurationInSeconds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Number v)
            x.duration_in_seconds );
        ( "LanguageCode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_language_code v) x.language_code
        );
      ]

  and jmespath_of_job_execution_settings (x : job_execution_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DataAccessRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.data_access_role_arn );
        ( "AllowDeferredExecution",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.allow_deferred_execution );
      ]

  and jmespath_of_model_settings (x : model_settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LanguageModelName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.language_model_name );
      ]

  and jmespath_of_settings (x : settings) =
    Smaws_Lib.Jmespath.Object
      [
        ( "VocabularyFilterMethod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vocabulary_filter_method v)
            x.vocabulary_filter_method );
        ( "VocabularyFilterName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_filter_name );
        ( "MaxAlternatives",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_alternatives );
        ( "ShowAlternatives",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.show_alternatives );
        ( "ChannelIdentification",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.channel_identification );
        ( "MaxSpeakerLabels",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_speaker_labels );
        ( "ShowSpeakerLabels",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.show_speaker_labels );
        ( "VocabularyName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_name );
      ]

  and jmespath_of_get_vocabulary_response (x : get_vocabulary_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DownloadUri",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.download_uri
        );
        ( "FailureReason",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.failure_reason
        );
        ( "LastModifiedTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.last_modified_time );
        ( "VocabularyState",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vocabulary_state v)
            x.vocabulary_state );
        ( "LanguageCode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_language_code v) x.language_code
        );
        ( "VocabularyName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vocabulary_name );
      ]

  let language_model_completed =
    {
      Smaws_Lib.Waiter.name = "LanguageModelCompleted";
      operation = DescribeLanguageModel.operation;
      to_jmespath = jmespath_of_describe_language_model_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "LanguageModel.ModelStatus";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "LanguageModel.ModelStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 120.;
      max_delay = 120.;
    }

  let wait_until_language_model_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait language_model_completed input

  let call_analytics_job_completed =
    {
      Smaws_Lib.Waiter.name = "CallAnalyticsJobCompleted";
      operation = GetCallAnalyticsJob.operation;
      to_jmespath = jmespath_of_get_call_analytics_job_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CallAnalyticsJob.CallAnalyticsJobStatus";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CallAnalyticsJob.CallAnalyticsJobStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_call_analytics_job_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait call_analytics_job_completed input

  let medical_scribe_job_completed =
    {
      Smaws_Lib.Waiter.name = "MedicalScribeJobCompleted";
      operation = GetMedicalScribeJob.operation;
      to_jmespath = jmespath_of_get_medical_scribe_job_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "MedicalScribeJob.MedicalScribeJobStatus";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "MedicalScribeJob.MedicalScribeJobStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_medical_scribe_job_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait medical_scribe_job_completed input

  let medical_transcription_job_completed =
    {
      Smaws_Lib.Waiter.name = "MedicalTranscriptionJobCompleted";
      operation = GetMedicalTranscriptionJob.operation;
      to_jmespath = jmespath_of_get_medical_transcription_job_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "MedicalTranscriptionJob.TranscriptionJobStatus";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "MedicalTranscriptionJob.TranscriptionJobStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_medical_transcription_job_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait medical_transcription_job_completed input

  let medical_vocabulary_ready =
    {
      Smaws_Lib.Waiter.name = "MedicalVocabularyReady";
      operation = GetMedicalVocabulary.operation;
      to_jmespath = jmespath_of_get_medical_vocabulary_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "VocabularyState";
                  expected = "READY";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "VocabularyState";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_medical_vocabulary_ready context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait medical_vocabulary_ready input

  let transcription_job_completed =
    {
      Smaws_Lib.Waiter.name = "TranscriptionJobCompleted";
      operation = GetTranscriptionJob.operation;
      to_jmespath = jmespath_of_get_transcription_job_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TranscriptionJob.TranscriptionJobStatus";
                  expected = "COMPLETED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TranscriptionJob.TranscriptionJobStatus";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_transcription_job_completed context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait transcription_job_completed input

  let vocabulary_ready =
    {
      Smaws_Lib.Waiter.name = "VocabularyReady";
      operation = GetVocabulary.operation;
      to_jmespath = jmespath_of_get_vocabulary_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "VocabularyState";
                  expected = "READY";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "VocabularyState";
                  expected = "FAILED";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_vocabulary_ready context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait vocabulary_ready input
end
