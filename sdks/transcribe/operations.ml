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
