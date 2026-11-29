open Types
open Service_metadata

module BatchDetectDominantLanguage = struct
  let error_to_string = function
    | `BatchSizeLimitExceededException _ ->
        "com.amazonaws.comprehend#BatchSizeLimitExceededException"
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BatchSizeLimitExceededException" ->
          `BatchSizeLimitExceededException
            (Json_deserializers.batch_size_limit_exceeded_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_detect_dominant_language_request) -> [])
      ~input_serializer:(fun (request : batch_detect_dominant_language_request) ->
        Json_serializers.batch_detect_dominant_language_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.BatchDetectDominantLanguage" ~service
      ~output_deserializer:Json_deserializers.batch_detect_dominant_language_response_of_yojson
      ~error_deserializer

  let request context (request : batch_detect_dominant_language_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_detect_dominant_language_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDetectEntities = struct
  let error_to_string = function
    | `BatchSizeLimitExceededException _ ->
        "com.amazonaws.comprehend#BatchSizeLimitExceededException"
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BatchSizeLimitExceededException" ->
          `BatchSizeLimitExceededException
            (Json_deserializers.batch_size_limit_exceeded_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_detect_entities_request) -> [])
      ~input_serializer:(fun (request : batch_detect_entities_request) ->
        Json_serializers.batch_detect_entities_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.BatchDetectEntities" ~service
      ~output_deserializer:Json_deserializers.batch_detect_entities_response_of_yojson
      ~error_deserializer

  let request context (request : batch_detect_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_detect_entities_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDetectKeyPhrases = struct
  let error_to_string = function
    | `BatchSizeLimitExceededException _ ->
        "com.amazonaws.comprehend#BatchSizeLimitExceededException"
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BatchSizeLimitExceededException" ->
          `BatchSizeLimitExceededException
            (Json_deserializers.batch_size_limit_exceeded_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_detect_key_phrases_request) -> [])
      ~input_serializer:(fun (request : batch_detect_key_phrases_request) ->
        Json_serializers.batch_detect_key_phrases_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.BatchDetectKeyPhrases" ~service
      ~output_deserializer:Json_deserializers.batch_detect_key_phrases_response_of_yojson
      ~error_deserializer

  let request context (request : batch_detect_key_phrases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_detect_key_phrases_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDetectSentiment = struct
  let error_to_string = function
    | `BatchSizeLimitExceededException _ ->
        "com.amazonaws.comprehend#BatchSizeLimitExceededException"
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BatchSizeLimitExceededException" ->
          `BatchSizeLimitExceededException
            (Json_deserializers.batch_size_limit_exceeded_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_detect_sentiment_request) -> [])
      ~input_serializer:(fun (request : batch_detect_sentiment_request) ->
        Json_serializers.batch_detect_sentiment_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.BatchDetectSentiment" ~service
      ~output_deserializer:Json_deserializers.batch_detect_sentiment_response_of_yojson
      ~error_deserializer

  let request context (request : batch_detect_sentiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_detect_sentiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDetectSyntax = struct
  let error_to_string = function
    | `BatchSizeLimitExceededException _ ->
        "com.amazonaws.comprehend#BatchSizeLimitExceededException"
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BatchSizeLimitExceededException" ->
          `BatchSizeLimitExceededException
            (Json_deserializers.batch_size_limit_exceeded_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_detect_syntax_request) -> [])
      ~input_serializer:(fun (request : batch_detect_syntax_request) ->
        Json_serializers.batch_detect_syntax_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.BatchDetectSyntax" ~service
      ~output_deserializer:Json_deserializers.batch_detect_syntax_response_of_yojson
      ~error_deserializer

  let request context (request : batch_detect_syntax_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_detect_syntax_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDetectTargetedSentiment = struct
  let error_to_string = function
    | `BatchSizeLimitExceededException _ ->
        "com.amazonaws.comprehend#BatchSizeLimitExceededException"
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "BatchSizeLimitExceededException" ->
          `BatchSizeLimitExceededException
            (Json_deserializers.batch_size_limit_exceeded_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_detect_targeted_sentiment_request) -> [])
      ~input_serializer:(fun (request : batch_detect_targeted_sentiment_request) ->
        Json_serializers.batch_detect_targeted_sentiment_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.BatchDetectTargetedSentiment" ~service
      ~output_deserializer:Json_deserializers.batch_detect_targeted_sentiment_response_of_yojson
      ~error_deserializer

  let request context (request : batch_detect_targeted_sentiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_detect_targeted_sentiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module ClassifyDocument = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : classify_document_request) -> [])
      ~input_serializer:(fun (request : classify_document_request) ->
        Json_serializers.classify_document_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ClassifyDocument" ~service
      ~output_deserializer:Json_deserializers.classify_document_response_of_yojson
      ~error_deserializer

  let request context (request : classify_document_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : classify_document_request) =
    Smaws_Lib.Direct.call context operation request
end

module ContainsPiiEntities = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : contains_pii_entities_request) -> [])
      ~input_serializer:(fun (request : contains_pii_entities_request) ->
        Json_serializers.contains_pii_entities_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ContainsPiiEntities" ~service
      ~output_deserializer:Json_deserializers.contains_pii_entities_response_of_yojson
      ~error_deserializer

  let request context (request : contains_pii_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : contains_pii_entities_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataset = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.comprehend#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_dataset_request) -> [])
      ~input_serializer:(fun (request : create_dataset_request) ->
        Json_serializers.create_dataset_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.CreateDataset" ~service
      ~output_deserializer:Json_deserializers.create_dataset_response_of_yojson ~error_deserializer

  let request context (request : create_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDocumentClassifier = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.comprehend#ResourceLimitExceededException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_document_classifier_request) -> [])
      ~input_serializer:(fun (request : create_document_classifier_request) ->
        Json_serializers.create_document_classifier_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.CreateDocumentClassifier" ~service
      ~output_deserializer:Json_deserializers.create_document_classifier_response_of_yojson
      ~error_deserializer

  let request context (request : create_document_classifier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_document_classifier_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEndpoint = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.comprehend#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_endpoint_request) ->
        Json_serializers.create_endpoint_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.CreateEndpoint" ~service
      ~output_deserializer:Json_deserializers.create_endpoint_response_of_yojson ~error_deserializer

  let request context (request : create_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEntityRecognizer = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.comprehend#ResourceLimitExceededException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_entity_recognizer_request) -> [])
      ~input_serializer:(fun (request : create_entity_recognizer_request) ->
        Json_serializers.create_entity_recognizer_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.CreateEntityRecognizer" ~service
      ~output_deserializer:Json_deserializers.create_entity_recognizer_response_of_yojson
      ~error_deserializer

  let request context (request : create_entity_recognizer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_entity_recognizer_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFlywheel = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.comprehend#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_flywheel_request) -> [])
      ~input_serializer:(fun (request : create_flywheel_request) ->
        Json_serializers.create_flywheel_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.CreateFlywheel" ~service
      ~output_deserializer:Json_deserializers.create_flywheel_response_of_yojson ~error_deserializer

  let request context (request : create_flywheel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_flywheel_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDocumentClassifier = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_document_classifier_request) -> [])
      ~input_serializer:(fun (request : delete_document_classifier_request) ->
        Json_serializers.delete_document_classifier_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DeleteDocumentClassifier" ~service
      ~output_deserializer:Json_deserializers.delete_document_classifier_response_of_yojson
      ~error_deserializer

  let request context (request : delete_document_classifier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_document_classifier_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEndpoint = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_endpoint_request) -> [])
      ~input_serializer:(fun (request : delete_endpoint_request) ->
        Json_serializers.delete_endpoint_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DeleteEndpoint" ~service
      ~output_deserializer:Json_deserializers.delete_endpoint_response_of_yojson ~error_deserializer

  let request context (request : delete_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEntityRecognizer = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_entity_recognizer_request) -> [])
      ~input_serializer:(fun (request : delete_entity_recognizer_request) ->
        Json_serializers.delete_entity_recognizer_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DeleteEntityRecognizer" ~service
      ~output_deserializer:Json_deserializers.delete_entity_recognizer_response_of_yojson
      ~error_deserializer

  let request context (request : delete_entity_recognizer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_entity_recognizer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFlywheel = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_flywheel_request) -> [])
      ~input_serializer:(fun (request : delete_flywheel_request) ->
        Json_serializers.delete_flywheel_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DeleteFlywheel" ~service
      ~output_deserializer:Json_deserializers.delete_flywheel_response_of_yojson ~error_deserializer

  let request context (request : delete_flywheel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_flywheel_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_resource_policy_request) -> [])
      ~input_serializer:(fun (request : delete_resource_policy_request) ->
        Json_serializers.delete_resource_policy_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DeleteResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDataset = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_dataset_request) -> [])
      ~input_serializer:(fun (request : describe_dataset_request) ->
        Json_serializers.describe_dataset_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeDataset" ~service
      ~output_deserializer:Json_deserializers.describe_dataset_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dataset_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dataset_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDocumentClassificationJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_document_classification_job_request) -> [])
      ~input_serializer:(fun (request : describe_document_classification_job_request) ->
        Json_serializers.describe_document_classification_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeDocumentClassificationJob" ~service
      ~output_deserializer:
        Json_deserializers.describe_document_classification_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_document_classification_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_document_classification_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDocumentClassifier = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_document_classifier_request) -> [])
      ~input_serializer:(fun (request : describe_document_classifier_request) ->
        Json_serializers.describe_document_classifier_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeDocumentClassifier" ~service
      ~output_deserializer:Json_deserializers.describe_document_classifier_response_of_yojson
      ~error_deserializer

  let request context (request : describe_document_classifier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_document_classifier_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDominantLanguageDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_dominant_language_detection_job_request) -> [])
      ~input_serializer:(fun (request : describe_dominant_language_detection_job_request) ->
        Json_serializers.describe_dominant_language_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeDominantLanguageDetectionJob" ~service
      ~output_deserializer:
        Json_deserializers.describe_dominant_language_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_dominant_language_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dominant_language_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEndpoint = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_endpoint_request) -> [])
      ~input_serializer:(fun (request : describe_endpoint_request) ->
        Json_serializers.describe_endpoint_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeEndpoint" ~service
      ~output_deserializer:Json_deserializers.describe_endpoint_response_of_yojson
      ~error_deserializer

  let request context (request : describe_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEntitiesDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_entities_detection_job_request) -> [])
      ~input_serializer:(fun (request : describe_entities_detection_job_request) ->
        Json_serializers.describe_entities_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeEntitiesDetectionJob" ~service
      ~output_deserializer:Json_deserializers.describe_entities_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_entities_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_entities_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEntityRecognizer = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_entity_recognizer_request) -> [])
      ~input_serializer:(fun (request : describe_entity_recognizer_request) ->
        Json_serializers.describe_entity_recognizer_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeEntityRecognizer" ~service
      ~output_deserializer:Json_deserializers.describe_entity_recognizer_response_of_yojson
      ~error_deserializer

  let request context (request : describe_entity_recognizer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_entity_recognizer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEventsDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_events_detection_job_request) -> [])
      ~input_serializer:(fun (request : describe_events_detection_job_request) ->
        Json_serializers.describe_events_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeEventsDetectionJob" ~service
      ~output_deserializer:Json_deserializers.describe_events_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_events_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_events_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFlywheel = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_flywheel_request) -> [])
      ~input_serializer:(fun (request : describe_flywheel_request) ->
        Json_serializers.describe_flywheel_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeFlywheel" ~service
      ~output_deserializer:Json_deserializers.describe_flywheel_response_of_yojson
      ~error_deserializer

  let request context (request : describe_flywheel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_flywheel_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFlywheelIteration = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_flywheel_iteration_request) -> [])
      ~input_serializer:(fun (request : describe_flywheel_iteration_request) ->
        Json_serializers.describe_flywheel_iteration_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeFlywheelIteration" ~service
      ~output_deserializer:Json_deserializers.describe_flywheel_iteration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_flywheel_iteration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_flywheel_iteration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeKeyPhrasesDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_key_phrases_detection_job_request) -> [])
      ~input_serializer:(fun (request : describe_key_phrases_detection_job_request) ->
        Json_serializers.describe_key_phrases_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeKeyPhrasesDetectionJob" ~service
      ~output_deserializer:Json_deserializers.describe_key_phrases_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_key_phrases_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_key_phrases_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePiiEntitiesDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_pii_entities_detection_job_request) -> [])
      ~input_serializer:(fun (request : describe_pii_entities_detection_job_request) ->
        Json_serializers.describe_pii_entities_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribePiiEntitiesDetectionJob" ~service
      ~output_deserializer:Json_deserializers.describe_pii_entities_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_pii_entities_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_pii_entities_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeResourcePolicy = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_resource_policy_request) -> [])
      ~input_serializer:(fun (request : describe_resource_policy_request) ->
        Json_serializers.describe_resource_policy_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.describe_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : describe_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSentimentDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_sentiment_detection_job_request) -> [])
      ~input_serializer:(fun (request : describe_sentiment_detection_job_request) ->
        Json_serializers.describe_sentiment_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeSentimentDetectionJob" ~service
      ~output_deserializer:Json_deserializers.describe_sentiment_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_sentiment_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_sentiment_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTargetedSentimentDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_targeted_sentiment_detection_job_request) -> [])
      ~input_serializer:(fun (request : describe_targeted_sentiment_detection_job_request) ->
        Json_serializers.describe_targeted_sentiment_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeTargetedSentimentDetectionJob" ~service
      ~output_deserializer:
        Json_deserializers.describe_targeted_sentiment_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_targeted_sentiment_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_targeted_sentiment_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTopicsDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_topics_detection_job_request) -> [])
      ~input_serializer:(fun (request : describe_topics_detection_job_request) ->
        Json_serializers.describe_topics_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DescribeTopicsDetectionJob" ~service
      ~output_deserializer:Json_deserializers.describe_topics_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : describe_topics_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_topics_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectDominantLanguage = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_dominant_language_request) -> [])
      ~input_serializer:(fun (request : detect_dominant_language_request) ->
        Json_serializers.detect_dominant_language_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DetectDominantLanguage" ~service
      ~output_deserializer:Json_deserializers.detect_dominant_language_response_of_yojson
      ~error_deserializer

  let request context (request : detect_dominant_language_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_dominant_language_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectEntities = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_entities_request) -> [])
      ~input_serializer:(fun (request : detect_entities_request) ->
        Json_serializers.detect_entities_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DetectEntities" ~service
      ~output_deserializer:Json_deserializers.detect_entities_response_of_yojson ~error_deserializer

  let request context (request : detect_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_entities_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectKeyPhrases = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_key_phrases_request) -> [])
      ~input_serializer:(fun (request : detect_key_phrases_request) ->
        Json_serializers.detect_key_phrases_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DetectKeyPhrases" ~service
      ~output_deserializer:Json_deserializers.detect_key_phrases_response_of_yojson
      ~error_deserializer

  let request context (request : detect_key_phrases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_key_phrases_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectPiiEntities = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_pii_entities_request) -> [])
      ~input_serializer:(fun (request : detect_pii_entities_request) ->
        Json_serializers.detect_pii_entities_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DetectPiiEntities" ~service
      ~output_deserializer:Json_deserializers.detect_pii_entities_response_of_yojson
      ~error_deserializer

  let request context (request : detect_pii_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_pii_entities_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectSentiment = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_sentiment_request) -> [])
      ~input_serializer:(fun (request : detect_sentiment_request) ->
        Json_serializers.detect_sentiment_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DetectSentiment" ~service
      ~output_deserializer:Json_deserializers.detect_sentiment_response_of_yojson
      ~error_deserializer

  let request context (request : detect_sentiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_sentiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectSyntax = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_syntax_request) -> [])
      ~input_serializer:(fun (request : detect_syntax_request) ->
        Json_serializers.detect_syntax_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DetectSyntax" ~service
      ~output_deserializer:Json_deserializers.detect_syntax_response_of_yojson ~error_deserializer

  let request context (request : detect_syntax_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_syntax_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectTargetedSentiment = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_targeted_sentiment_request) -> [])
      ~input_serializer:(fun (request : detect_targeted_sentiment_request) ->
        Json_serializers.detect_targeted_sentiment_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DetectTargetedSentiment" ~service
      ~output_deserializer:Json_deserializers.detect_targeted_sentiment_response_of_yojson
      ~error_deserializer

  let request context (request : detect_targeted_sentiment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_targeted_sentiment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetectToxicContent = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TextSizeLimitExceededException _ -> "com.amazonaws.comprehend#TextSizeLimitExceededException"
    | `UnsupportedLanguageException _ -> "com.amazonaws.comprehend#UnsupportedLanguageException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TextSizeLimitExceededException" ->
          `TextSizeLimitExceededException
            (Json_deserializers.text_size_limit_exceeded_exception_of_yojson tree path)
      | _, "UnsupportedLanguageException" ->
          `UnsupportedLanguageException
            (Json_deserializers.unsupported_language_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : detect_toxic_content_request) -> [])
      ~input_serializer:(fun (request : detect_toxic_content_request) ->
        Json_serializers.detect_toxic_content_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.DetectToxicContent" ~service
      ~output_deserializer:Json_deserializers.detect_toxic_content_response_of_yojson
      ~error_deserializer

  let request context (request : detect_toxic_content_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detect_toxic_content_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportModel = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.comprehend#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_model_request) -> [])
      ~input_serializer:(fun (request : import_model_request) ->
        Json_serializers.import_model_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ImportModel" ~service
      ~output_deserializer:Json_deserializers.import_model_response_of_yojson ~error_deserializer

  let request context (request : import_model_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_model_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListDatasets = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_datasets_request) -> [])
      ~input_serializer:(fun (request : list_datasets_request) ->
        Json_serializers.list_datasets_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListDatasets" ~service
      ~output_deserializer:Json_deserializers.list_datasets_response_of_yojson ~error_deserializer

  let request context (request : list_datasets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_datasets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_datasets_request) (output : list_datasets_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_datasets_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListDocumentClassificationJobs = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_document_classification_jobs_request) -> [])
      ~input_serializer:(fun (request : list_document_classification_jobs_request) ->
        Json_serializers.list_document_classification_jobs_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListDocumentClassificationJobs" ~service
      ~output_deserializer:Json_deserializers.list_document_classification_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_document_classification_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_document_classification_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_document_classification_jobs_request)
          (output : list_document_classification_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_document_classification_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDocumentClassifierSummaries = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_document_classifier_summaries_request) -> [])
      ~input_serializer:(fun (request : list_document_classifier_summaries_request) ->
        Json_serializers.list_document_classifier_summaries_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListDocumentClassifierSummaries" ~service
      ~output_deserializer:Json_deserializers.list_document_classifier_summaries_response_of_yojson
      ~error_deserializer

  let request context (request : list_document_classifier_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_document_classifier_summaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_document_classifier_summaries_request)
          (output : list_document_classifier_summaries_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_document_classifier_summaries_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDocumentClassifiers = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_document_classifiers_request) -> [])
      ~input_serializer:(fun (request : list_document_classifiers_request) ->
        Json_serializers.list_document_classifiers_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListDocumentClassifiers" ~service
      ~output_deserializer:Json_deserializers.list_document_classifiers_response_of_yojson
      ~error_deserializer

  let request context (request : list_document_classifiers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_document_classifiers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_document_classifiers_request)
          (output : list_document_classifiers_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_document_classifiers_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDominantLanguageDetectionJobs = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_dominant_language_detection_jobs_request) -> [])
      ~input_serializer:(fun (request : list_dominant_language_detection_jobs_request) ->
        Json_serializers.list_dominant_language_detection_jobs_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListDominantLanguageDetectionJobs" ~service
      ~output_deserializer:
        Json_deserializers.list_dominant_language_detection_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_dominant_language_detection_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_dominant_language_detection_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_dominant_language_detection_jobs_request)
          (output : list_dominant_language_detection_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_dominant_language_detection_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListEndpoints = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_endpoints_request) -> [])
      ~input_serializer:(fun (request : list_endpoints_request) ->
        Json_serializers.list_endpoints_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListEndpoints" ~service
      ~output_deserializer:Json_deserializers.list_endpoints_response_of_yojson ~error_deserializer

  let request context (request : list_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_endpoints_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_endpoints_request) (output : list_endpoints_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_endpoints_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_endpoints_response) =
    match output.endpoint_properties_list with Some items -> items | None -> []
end

module ListEntitiesDetectionJobs = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_entities_detection_jobs_request) -> [])
      ~input_serializer:(fun (request : list_entities_detection_jobs_request) ->
        Json_serializers.list_entities_detection_jobs_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListEntitiesDetectionJobs" ~service
      ~output_deserializer:Json_deserializers.list_entities_detection_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_entities_detection_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_entities_detection_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_entities_detection_jobs_request)
          (output : list_entities_detection_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_entities_detection_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListEntityRecognizerSummaries = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_entity_recognizer_summaries_request) -> [])
      ~input_serializer:(fun (request : list_entity_recognizer_summaries_request) ->
        Json_serializers.list_entity_recognizer_summaries_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListEntityRecognizerSummaries" ~service
      ~output_deserializer:Json_deserializers.list_entity_recognizer_summaries_response_of_yojson
      ~error_deserializer

  let request context (request : list_entity_recognizer_summaries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_entity_recognizer_summaries_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_entity_recognizer_summaries_request)
          (output : list_entity_recognizer_summaries_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_entity_recognizer_summaries_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListEntityRecognizers = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_entity_recognizers_request) -> [])
      ~input_serializer:(fun (request : list_entity_recognizers_request) ->
        Json_serializers.list_entity_recognizers_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListEntityRecognizers" ~service
      ~output_deserializer:Json_deserializers.list_entity_recognizers_response_of_yojson
      ~error_deserializer

  let request context (request : list_entity_recognizers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_entity_recognizers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_entity_recognizers_request)
          (output : list_entity_recognizers_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_entity_recognizers_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListEventsDetectionJobs = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_events_detection_jobs_request) -> [])
      ~input_serializer:(fun (request : list_events_detection_jobs_request) ->
        Json_serializers.list_events_detection_jobs_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListEventsDetectionJobs" ~service
      ~output_deserializer:Json_deserializers.list_events_detection_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_events_detection_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_events_detection_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_events_detection_jobs_request)
          (output : list_events_detection_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_events_detection_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListFlywheelIterationHistory = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_flywheel_iteration_history_request) -> [])
      ~input_serializer:(fun (request : list_flywheel_iteration_history_request) ->
        Json_serializers.list_flywheel_iteration_history_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListFlywheelIterationHistory" ~service
      ~output_deserializer:Json_deserializers.list_flywheel_iteration_history_response_of_yojson
      ~error_deserializer

  let request context (request : list_flywheel_iteration_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_flywheel_iteration_history_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_flywheel_iteration_history_request)
          (output : list_flywheel_iteration_history_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_flywheel_iteration_history_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListFlywheels = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_flywheels_request) -> [])
      ~input_serializer:(fun (request : list_flywheels_request) ->
        Json_serializers.list_flywheels_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListFlywheels" ~service
      ~output_deserializer:Json_deserializers.list_flywheels_response_of_yojson ~error_deserializer

  let request context (request : list_flywheels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_flywheels_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_flywheels_request) (output : list_flywheels_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_flywheels_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListKeyPhrasesDetectionJobs = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_key_phrases_detection_jobs_request) -> [])
      ~input_serializer:(fun (request : list_key_phrases_detection_jobs_request) ->
        Json_serializers.list_key_phrases_detection_jobs_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListKeyPhrasesDetectionJobs" ~service
      ~output_deserializer:Json_deserializers.list_key_phrases_detection_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_key_phrases_detection_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_key_phrases_detection_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_key_phrases_detection_jobs_request)
          (output : list_key_phrases_detection_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_key_phrases_detection_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListPiiEntitiesDetectionJobs = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_pii_entities_detection_jobs_request) -> [])
      ~input_serializer:(fun (request : list_pii_entities_detection_jobs_request) ->
        Json_serializers.list_pii_entities_detection_jobs_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListPiiEntitiesDetectionJobs" ~service
      ~output_deserializer:Json_deserializers.list_pii_entities_detection_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_pii_entities_detection_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pii_entities_detection_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pii_entities_detection_jobs_request)
          (output : list_pii_entities_detection_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pii_entities_detection_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pii_entities_detection_jobs_response) =
    match output.pii_entities_detection_job_properties_list with Some items -> items | None -> []
end

module ListSentimentDetectionJobs = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_sentiment_detection_jobs_request) -> [])
      ~input_serializer:(fun (request : list_sentiment_detection_jobs_request) ->
        Json_serializers.list_sentiment_detection_jobs_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListSentimentDetectionJobs" ~service
      ~output_deserializer:Json_deserializers.list_sentiment_detection_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_sentiment_detection_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_sentiment_detection_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_sentiment_detection_jobs_request)
          (output : list_sentiment_detection_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_sentiment_detection_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~shape_name:"Comprehend_20171127.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTargetedSentimentDetectionJobs = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_targeted_sentiment_detection_jobs_request) -> [])
      ~input_serializer:(fun (request : list_targeted_sentiment_detection_jobs_request) ->
        Json_serializers.list_targeted_sentiment_detection_jobs_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListTargetedSentimentDetectionJobs" ~service
      ~output_deserializer:
        Json_deserializers.list_targeted_sentiment_detection_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_targeted_sentiment_detection_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_targeted_sentiment_detection_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_targeted_sentiment_detection_jobs_request)
          (output : list_targeted_sentiment_detection_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_targeted_sentiment_detection_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTopicsDetectionJobs = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidFilterException _ -> "com.amazonaws.comprehend#InvalidFilterException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidFilterException" ->
          `InvalidFilterException (Json_deserializers.invalid_filter_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_topics_detection_jobs_request) -> [])
      ~input_serializer:(fun (request : list_topics_detection_jobs_request) ->
        Json_serializers.list_topics_detection_jobs_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.ListTopicsDetectionJobs" ~service
      ~output_deserializer:Json_deserializers.list_topics_detection_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_topics_detection_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_topics_detection_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_topics_detection_jobs_request)
          (output : list_topics_detection_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_topics_detection_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_resource_policy_request) -> [])
      ~input_serializer:(fun (request : put_resource_policy_request) ->
        Json_serializers.put_resource_policy_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_response_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDocumentClassificationJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_document_classification_job_request) -> [])
      ~input_serializer:(fun (request : start_document_classification_job_request) ->
        Json_serializers.start_document_classification_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StartDocumentClassificationJob" ~service
      ~output_deserializer:Json_deserializers.start_document_classification_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_document_classification_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_document_classification_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDominantLanguageDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_dominant_language_detection_job_request) -> [])
      ~input_serializer:(fun (request : start_dominant_language_detection_job_request) ->
        Json_serializers.start_dominant_language_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StartDominantLanguageDetectionJob" ~service
      ~output_deserializer:
        Json_deserializers.start_dominant_language_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_dominant_language_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_dominant_language_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartEntitiesDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_entities_detection_job_request) -> [])
      ~input_serializer:(fun (request : start_entities_detection_job_request) ->
        Json_serializers.start_entities_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StartEntitiesDetectionJob" ~service
      ~output_deserializer:Json_deserializers.start_entities_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_entities_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_entities_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartEventsDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_events_detection_job_request) -> [])
      ~input_serializer:(fun (request : start_events_detection_job_request) ->
        Json_serializers.start_events_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StartEventsDetectionJob" ~service
      ~output_deserializer:Json_deserializers.start_events_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_events_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_events_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartFlywheelIteration = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_flywheel_iteration_request) -> [])
      ~input_serializer:(fun (request : start_flywheel_iteration_request) ->
        Json_serializers.start_flywheel_iteration_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StartFlywheelIteration" ~service
      ~output_deserializer:Json_deserializers.start_flywheel_iteration_response_of_yojson
      ~error_deserializer

  let request context (request : start_flywheel_iteration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_flywheel_iteration_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartKeyPhrasesDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_key_phrases_detection_job_request) -> [])
      ~input_serializer:(fun (request : start_key_phrases_detection_job_request) ->
        Json_serializers.start_key_phrases_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StartKeyPhrasesDetectionJob" ~service
      ~output_deserializer:Json_deserializers.start_key_phrases_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_key_phrases_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_key_phrases_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartPiiEntitiesDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_pii_entities_detection_job_request) -> [])
      ~input_serializer:(fun (request : start_pii_entities_detection_job_request) ->
        Json_serializers.start_pii_entities_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StartPiiEntitiesDetectionJob" ~service
      ~output_deserializer:Json_deserializers.start_pii_entities_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_pii_entities_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_pii_entities_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartSentimentDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_sentiment_detection_job_request) -> [])
      ~input_serializer:(fun (request : start_sentiment_detection_job_request) ->
        Json_serializers.start_sentiment_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StartSentimentDetectionJob" ~service
      ~output_deserializer:Json_deserializers.start_sentiment_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_sentiment_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_sentiment_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartTargetedSentimentDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_targeted_sentiment_detection_job_request) -> [])
      ~input_serializer:(fun (request : start_targeted_sentiment_detection_job_request) ->
        Json_serializers.start_targeted_sentiment_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StartTargetedSentimentDetectionJob" ~service
      ~output_deserializer:
        Json_deserializers.start_targeted_sentiment_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_targeted_sentiment_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_targeted_sentiment_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartTopicsDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : start_topics_detection_job_request) -> [])
      ~input_serializer:(fun (request : start_topics_detection_job_request) ->
        Json_serializers.start_topics_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StartTopicsDetectionJob" ~service
      ~output_deserializer:Json_deserializers.start_topics_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_topics_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_topics_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopDominantLanguageDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_dominant_language_detection_job_request) -> [])
      ~input_serializer:(fun (request : stop_dominant_language_detection_job_request) ->
        Json_serializers.stop_dominant_language_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StopDominantLanguageDetectionJob" ~service
      ~output_deserializer:
        Json_deserializers.stop_dominant_language_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_dominant_language_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_dominant_language_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopEntitiesDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_entities_detection_job_request) -> [])
      ~input_serializer:(fun (request : stop_entities_detection_job_request) ->
        Json_serializers.stop_entities_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StopEntitiesDetectionJob" ~service
      ~output_deserializer:Json_deserializers.stop_entities_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_entities_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_entities_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopEventsDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_events_detection_job_request) -> [])
      ~input_serializer:(fun (request : stop_events_detection_job_request) ->
        Json_serializers.stop_events_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StopEventsDetectionJob" ~service
      ~output_deserializer:Json_deserializers.stop_events_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_events_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_events_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopKeyPhrasesDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_key_phrases_detection_job_request) -> [])
      ~input_serializer:(fun (request : stop_key_phrases_detection_job_request) ->
        Json_serializers.stop_key_phrases_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StopKeyPhrasesDetectionJob" ~service
      ~output_deserializer:Json_deserializers.stop_key_phrases_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_key_phrases_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_key_phrases_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopPiiEntitiesDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_pii_entities_detection_job_request) -> [])
      ~input_serializer:(fun (request : stop_pii_entities_detection_job_request) ->
        Json_serializers.stop_pii_entities_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StopPiiEntitiesDetectionJob" ~service
      ~output_deserializer:Json_deserializers.stop_pii_entities_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_pii_entities_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_pii_entities_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopSentimentDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_sentiment_detection_job_request) -> [])
      ~input_serializer:(fun (request : stop_sentiment_detection_job_request) ->
        Json_serializers.stop_sentiment_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StopSentimentDetectionJob" ~service
      ~output_deserializer:Json_deserializers.stop_sentiment_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_sentiment_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_sentiment_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopTargetedSentimentDetectionJob = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `JobNotFoundException _ -> "com.amazonaws.comprehend#JobNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "JobNotFoundException" ->
          `JobNotFoundException (Json_deserializers.job_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_targeted_sentiment_detection_job_request) -> [])
      ~input_serializer:(fun (request : stop_targeted_sentiment_detection_job_request) ->
        Json_serializers.stop_targeted_sentiment_detection_job_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StopTargetedSentimentDetectionJob" ~service
      ~output_deserializer:
        Json_deserializers.stop_targeted_sentiment_detection_job_response_of_yojson
      ~error_deserializer

  let request context (request : stop_targeted_sentiment_detection_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_targeted_sentiment_detection_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopTrainingDocumentClassifier = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_training_document_classifier_request) -> [])
      ~input_serializer:(fun (request : stop_training_document_classifier_request) ->
        Json_serializers.stop_training_document_classifier_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StopTrainingDocumentClassifier" ~service
      ~output_deserializer:Json_deserializers.stop_training_document_classifier_response_of_yojson
      ~error_deserializer

  let request context (request : stop_training_document_classifier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_training_document_classifier_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopTrainingEntityRecognizer = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : stop_training_entity_recognizer_request) -> [])
      ~input_serializer:(fun (request : stop_training_entity_recognizer_request) ->
        Json_serializers.stop_training_entity_recognizer_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.StopTrainingEntityRecognizer" ~service
      ~output_deserializer:Json_deserializers.stop_training_entity_recognizer_response_of_yojson
      ~error_deserializer

  let request context (request : stop_training_entity_recognizer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_training_entity_recognizer_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.comprehend#ConcurrentModificationException"
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyTagsException _ -> "com.amazonaws.comprehend#TooManyTagsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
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
      ~shape_name:"Comprehend_20171127.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `ConcurrentModificationException _ ->
        "com.amazonaws.comprehend#ConcurrentModificationException"
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyTagKeysException _ -> "com.amazonaws.comprehend#TooManyTagKeysException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConcurrentModificationException" ->
          `ConcurrentModificationException
            (Json_deserializers.concurrent_modification_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyTagKeysException" ->
          `TooManyTagKeysException
            (Json_deserializers.too_many_tag_keys_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateEndpoint = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `ResourceInUseException _ -> "com.amazonaws.comprehend#ResourceInUseException"
    | `ResourceLimitExceededException _ -> "com.amazonaws.comprehend#ResourceLimitExceededException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.comprehend#ResourceUnavailableException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
      | _, "ResourceLimitExceededException" ->
          `ResourceLimitExceededException
            (Json_deserializers.resource_limit_exceeded_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ResourceUnavailableException" ->
          `ResourceUnavailableException
            (Json_deserializers.resource_unavailable_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_endpoint_request) -> [])
      ~input_serializer:(fun (request : update_endpoint_request) ->
        Json_serializers.update_endpoint_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.UpdateEndpoint" ~service
      ~output_deserializer:Json_deserializers.update_endpoint_response_of_yojson ~error_deserializer

  let request context (request : update_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFlywheel = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.comprehend#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.comprehend#InvalidRequestException"
    | `KmsKeyValidationException _ -> "com.amazonaws.comprehend#KmsKeyValidationException"
    | `ResourceNotFoundException _ -> "com.amazonaws.comprehend#ResourceNotFoundException"
    | `TooManyRequestsException _ -> "com.amazonaws.comprehend#TooManyRequestsException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "InvalidRequestException" ->
          `InvalidRequestException
            (Json_deserializers.invalid_request_exception_of_yojson tree path)
      | _, "KmsKeyValidationException" ->
          `KmsKeyValidationException
            (Json_deserializers.kms_key_validation_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "TooManyRequestsException" ->
          `TooManyRequestsException
            (Json_deserializers.too_many_requests_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_flywheel_request) -> [])
      ~input_serializer:(fun (request : update_flywheel_request) ->
        Json_serializers.update_flywheel_request_to_yojson request)
      ~shape_name:"Comprehend_20171127.UpdateFlywheel" ~service
      ~output_deserializer:Json_deserializers.update_flywheel_response_of_yojson ~error_deserializer

  let request context (request : update_flywheel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_flywheel_request) =
    Smaws_Lib.Direct.call context operation request
end
