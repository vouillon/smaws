open Types
open Service_metadata

module AssociateEntitiesToExperience = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceAlreadyExistException _ -> "com.amazonaws.kendra#ResourceAlreadyExistException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistException" ->
          `ResourceAlreadyExistException
            (Json_deserializers.resource_already_exist_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : associate_entities_to_experience_request) -> [])
      ~input_serializer:(fun (request : associate_entities_to_experience_request) ->
        Json_serializers.associate_entities_to_experience_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.AssociateEntitiesToExperience" ~service
      ~output_deserializer:Json_deserializers.associate_entities_to_experience_response_of_yojson
      ~error_deserializer

  let request context (request : associate_entities_to_experience_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_entities_to_experience_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociatePersonasToEntities = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceAlreadyExistException _ -> "com.amazonaws.kendra#ResourceAlreadyExistException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceAlreadyExistException" ->
          `ResourceAlreadyExistException
            (Json_deserializers.resource_already_exist_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : associate_personas_to_entities_request) -> [])
      ~input_serializer:(fun (request : associate_personas_to_entities_request) ->
        Json_serializers.associate_personas_to_entities_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.AssociatePersonasToEntities" ~service
      ~output_deserializer:Json_deserializers.associate_personas_to_entities_response_of_yojson
      ~error_deserializer

  let request context (request : associate_personas_to_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_personas_to_entities_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteDocument = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : batch_delete_document_request) -> [])
      ~input_serializer:(fun (request : batch_delete_document_request) ->
        Json_serializers.batch_delete_document_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.BatchDeleteDocument" ~service
      ~output_deserializer:Json_deserializers.batch_delete_document_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_document_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_document_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchDeleteFeaturedResultsSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : batch_delete_featured_results_set_request) -> [])
      ~input_serializer:(fun (request : batch_delete_featured_results_set_request) ->
        Json_serializers.batch_delete_featured_results_set_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.BatchDeleteFeaturedResultsSet" ~service
      ~output_deserializer:Json_deserializers.batch_delete_featured_results_set_response_of_yojson
      ~error_deserializer

  let request context (request : batch_delete_featured_results_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_delete_featured_results_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchGetDocumentStatus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : batch_get_document_status_request) -> [])
      ~input_serializer:(fun (request : batch_get_document_status_request) ->
        Json_serializers.batch_get_document_status_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.BatchGetDocumentStatus" ~service
      ~output_deserializer:Json_deserializers.batch_get_document_status_response_of_yojson
      ~error_deserializer

  let request context (request : batch_get_document_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_document_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module BatchPutDocument = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : batch_put_document_request) -> [])
      ~input_serializer:(fun (request : batch_put_document_request) ->
        Json_serializers.batch_put_document_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.BatchPutDocument" ~service
      ~output_deserializer:Json_deserializers.batch_put_document_response_of_yojson
      ~error_deserializer

  let request context (request : batch_put_document_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_put_document_request) =
    Smaws_Lib.Direct.call context operation request
end

module ClearQuerySuggestions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : clear_query_suggestions_request) -> [])
      ~input_serializer:(fun (request : clear_query_suggestions_request) ->
        Json_serializers.clear_query_suggestions_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ClearQuerySuggestions" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : clear_query_suggestions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : clear_query_suggestions_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAccessControlConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : create_access_control_configuration_request) -> [])
      ~input_serializer:(fun (request : create_access_control_configuration_request) ->
        Json_serializers.create_access_control_configuration_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.CreateAccessControlConfiguration" ~service
      ~output_deserializer:Json_deserializers.create_access_control_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : create_access_control_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_access_control_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDataSource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceAlreadyExistException _ -> "com.amazonaws.kendra#ResourceAlreadyExistException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      | _, "ResourceAlreadyExistException" ->
          `ResourceAlreadyExistException
            (Json_deserializers.resource_already_exist_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_data_source_request) -> [])
      ~input_serializer:(fun (request : create_data_source_request) ->
        Json_serializers.create_data_source_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.CreateDataSource" ~service
      ~output_deserializer:Json_deserializers.create_data_source_response_of_yojson
      ~error_deserializer

  let request context (request : create_data_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_data_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateExperience = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : create_experience_request) -> [])
      ~input_serializer:(fun (request : create_experience_request) ->
        Json_serializers.create_experience_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.CreateExperience" ~service
      ~output_deserializer:Json_deserializers.create_experience_response_of_yojson
      ~error_deserializer

  let request context (request : create_experience_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_experience_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFaq = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : create_faq_request) -> [])
      ~input_serializer:(fun (request : create_faq_request) ->
        Json_serializers.create_faq_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.CreateFaq" ~service
      ~output_deserializer:Json_deserializers.create_faq_response_of_yojson ~error_deserializer

  let request context (request : create_faq_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_faq_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFeaturedResultsSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `FeaturedResultsConflictException _ -> "com.amazonaws.kendra#FeaturedResultsConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "FeaturedResultsConflictException" ->
          `FeaturedResultsConflictException
            (Json_deserializers.featured_results_conflict_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_featured_results_set_request) -> [])
      ~input_serializer:(fun (request : create_featured_results_set_request) ->
        Json_serializers.create_featured_results_set_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.CreateFeaturedResultsSet" ~service
      ~output_deserializer:Json_deserializers.create_featured_results_set_response_of_yojson
      ~error_deserializer

  let request context (request : create_featured_results_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_featured_results_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIndex = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceAlreadyExistException _ -> "com.amazonaws.kendra#ResourceAlreadyExistException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      | _, "ResourceAlreadyExistException" ->
          `ResourceAlreadyExistException
            (Json_deserializers.resource_already_exist_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_index_request) -> [])
      ~input_serializer:(fun (request : create_index_request) ->
        Json_serializers.create_index_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.CreateIndex" ~service
      ~output_deserializer:Json_deserializers.create_index_response_of_yojson ~error_deserializer

  let request context (request : create_index_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_index_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateQuerySuggestionsBlockList = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : create_query_suggestions_block_list_request) -> [])
      ~input_serializer:(fun (request : create_query_suggestions_block_list_request) ->
        Json_serializers.create_query_suggestions_block_list_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.CreateQuerySuggestionsBlockList" ~service
      ~output_deserializer:Json_deserializers.create_query_suggestions_block_list_response_of_yojson
      ~error_deserializer

  let request context (request : create_query_suggestions_block_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_query_suggestions_block_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateThesaurus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : create_thesaurus_request) -> [])
      ~input_serializer:(fun (request : create_thesaurus_request) ->
        Json_serializers.create_thesaurus_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.CreateThesaurus" ~service
      ~output_deserializer:Json_deserializers.create_thesaurus_response_of_yojson
      ~error_deserializer

  let request context (request : create_thesaurus_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_thesaurus_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAccessControlConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_access_control_configuration_request) -> [])
      ~input_serializer:(fun (request : delete_access_control_configuration_request) ->
        Json_serializers.delete_access_control_configuration_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DeleteAccessControlConfiguration" ~service
      ~output_deserializer:Json_deserializers.delete_access_control_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : delete_access_control_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_access_control_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDataSource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_data_source_request) -> [])
      ~input_serializer:(fun (request : delete_data_source_request) ->
        Json_serializers.delete_data_source_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DeleteDataSource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_data_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_data_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteExperience = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_experience_request) -> [])
      ~input_serializer:(fun (request : delete_experience_request) ->
        Json_serializers.delete_experience_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DeleteExperience" ~service
      ~output_deserializer:Json_deserializers.delete_experience_response_of_yojson
      ~error_deserializer

  let request context (request : delete_experience_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_experience_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFaq = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_faq_request) -> [])
      ~input_serializer:(fun (request : delete_faq_request) ->
        Json_serializers.delete_faq_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DeleteFaq" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_faq_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_faq_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIndex = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_index_request) -> [])
      ~input_serializer:(fun (request : delete_index_request) ->
        Json_serializers.delete_index_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DeleteIndex" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_index_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_index_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePrincipalMapping = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_principal_mapping_request) -> [])
      ~input_serializer:(fun (request : delete_principal_mapping_request) ->
        Json_serializers.delete_principal_mapping_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DeletePrincipalMapping" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_principal_mapping_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_principal_mapping_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteQuerySuggestionsBlockList = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_query_suggestions_block_list_request) -> [])
      ~input_serializer:(fun (request : delete_query_suggestions_block_list_request) ->
        Json_serializers.delete_query_suggestions_block_list_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DeleteQuerySuggestionsBlockList" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_query_suggestions_block_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_query_suggestions_block_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteThesaurus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_thesaurus_request) -> [])
      ~input_serializer:(fun (request : delete_thesaurus_request) ->
        Json_serializers.delete_thesaurus_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DeleteThesaurus" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_thesaurus_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_thesaurus_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccessControlConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_access_control_configuration_request) -> [])
      ~input_serializer:(fun (request : describe_access_control_configuration_request) ->
        Json_serializers.describe_access_control_configuration_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DescribeAccessControlConfiguration" ~service
      ~output_deserializer:
        Json_deserializers.describe_access_control_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : describe_access_control_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_access_control_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDataSource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_data_source_request) -> [])
      ~input_serializer:(fun (request : describe_data_source_request) ->
        Json_serializers.describe_data_source_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DescribeDataSource" ~service
      ~output_deserializer:Json_deserializers.describe_data_source_response_of_yojson
      ~error_deserializer

  let request context (request : describe_data_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_data_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExperience = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_experience_request) -> [])
      ~input_serializer:(fun (request : describe_experience_request) ->
        Json_serializers.describe_experience_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DescribeExperience" ~service
      ~output_deserializer:Json_deserializers.describe_experience_response_of_yojson
      ~error_deserializer

  let request context (request : describe_experience_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_experience_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFaq = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_faq_request) -> [])
      ~input_serializer:(fun (request : describe_faq_request) ->
        Json_serializers.describe_faq_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DescribeFaq" ~service
      ~output_deserializer:Json_deserializers.describe_faq_response_of_yojson ~error_deserializer

  let request context (request : describe_faq_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_faq_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFeaturedResultsSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_featured_results_set_request) -> [])
      ~input_serializer:(fun (request : describe_featured_results_set_request) ->
        Json_serializers.describe_featured_results_set_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DescribeFeaturedResultsSet" ~service
      ~output_deserializer:Json_deserializers.describe_featured_results_set_response_of_yojson
      ~error_deserializer

  let request context (request : describe_featured_results_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_featured_results_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIndex = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_index_request) -> [])
      ~input_serializer:(fun (request : describe_index_request) ->
        Json_serializers.describe_index_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DescribeIndex" ~service
      ~output_deserializer:Json_deserializers.describe_index_response_of_yojson ~error_deserializer

  let request context (request : describe_index_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_index_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePrincipalMapping = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_principal_mapping_request) -> [])
      ~input_serializer:(fun (request : describe_principal_mapping_request) ->
        Json_serializers.describe_principal_mapping_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DescribePrincipalMapping" ~service
      ~output_deserializer:Json_deserializers.describe_principal_mapping_response_of_yojson
      ~error_deserializer

  let request context (request : describe_principal_mapping_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_principal_mapping_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeQuerySuggestionsBlockList = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_query_suggestions_block_list_request) -> [])
      ~input_serializer:(fun (request : describe_query_suggestions_block_list_request) ->
        Json_serializers.describe_query_suggestions_block_list_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DescribeQuerySuggestionsBlockList" ~service
      ~output_deserializer:
        Json_deserializers.describe_query_suggestions_block_list_response_of_yojson
      ~error_deserializer

  let request context (request : describe_query_suggestions_block_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_query_suggestions_block_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeQuerySuggestionsConfig = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_query_suggestions_config_request) -> [])
      ~input_serializer:(fun (request : describe_query_suggestions_config_request) ->
        Json_serializers.describe_query_suggestions_config_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DescribeQuerySuggestionsConfig" ~service
      ~output_deserializer:Json_deserializers.describe_query_suggestions_config_response_of_yojson
      ~error_deserializer

  let request context (request : describe_query_suggestions_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_query_suggestions_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeThesaurus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : describe_thesaurus_request) -> [])
      ~input_serializer:(fun (request : describe_thesaurus_request) ->
        Json_serializers.describe_thesaurus_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DescribeThesaurus" ~service
      ~output_deserializer:Json_deserializers.describe_thesaurus_response_of_yojson
      ~error_deserializer

  let request context (request : describe_thesaurus_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_thesaurus_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateEntitiesFromExperience = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : disassociate_entities_from_experience_request) -> [])
      ~input_serializer:(fun (request : disassociate_entities_from_experience_request) ->
        Json_serializers.disassociate_entities_from_experience_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DisassociateEntitiesFromExperience" ~service
      ~output_deserializer:
        Json_deserializers.disassociate_entities_from_experience_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_entities_from_experience_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_entities_from_experience_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociatePersonasFromEntities = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : disassociate_personas_from_entities_request) -> [])
      ~input_serializer:(fun (request : disassociate_personas_from_entities_request) ->
        Json_serializers.disassociate_personas_from_entities_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.DisassociatePersonasFromEntities" ~service
      ~output_deserializer:Json_deserializers.disassociate_personas_from_entities_response_of_yojson
      ~error_deserializer

  let request context (request : disassociate_personas_from_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_personas_from_entities_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetQuerySuggestions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : get_query_suggestions_request) -> [])
      ~input_serializer:(fun (request : get_query_suggestions_request) ->
        Json_serializers.get_query_suggestions_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.GetQuerySuggestions" ~service
      ~output_deserializer:Json_deserializers.get_query_suggestions_response_of_yojson
      ~error_deserializer

  let request context (request : get_query_suggestions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_query_suggestions_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSnapshots = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `InvalidRequestException _ -> "com.amazonaws.kendra#InvalidRequestException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_snapshots_request) -> [])
      ~input_serializer:(fun (request : get_snapshots_request) ->
        Json_serializers.get_snapshots_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.GetSnapshots" ~service
      ~output_deserializer:Json_deserializers.get_snapshots_response_of_yojson ~error_deserializer

  let request context (request : get_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_snapshots_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : get_snapshots_request) (output : get_snapshots_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : get_snapshots_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListAccessControlConfigurations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_access_control_configurations_request) -> [])
      ~input_serializer:(fun (request : list_access_control_configurations_request) ->
        Json_serializers.list_access_control_configurations_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListAccessControlConfigurations" ~service
      ~output_deserializer:Json_deserializers.list_access_control_configurations_response_of_yojson
      ~error_deserializer

  let request context (request : list_access_control_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_access_control_configurations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_access_control_configurations_request)
          (output : list_access_control_configurations_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_access_control_configurations_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDataSourceSyncJobs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_data_source_sync_jobs_request) -> [])
      ~input_serializer:(fun (request : list_data_source_sync_jobs_request) ->
        Json_serializers.list_data_source_sync_jobs_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListDataSourceSyncJobs" ~service
      ~output_deserializer:Json_deserializers.list_data_source_sync_jobs_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_source_sync_jobs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_source_sync_jobs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_data_source_sync_jobs_request)
          (output : list_data_source_sync_jobs_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_data_source_sync_jobs_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListDataSources = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_data_sources_request) -> [])
      ~input_serializer:(fun (request : list_data_sources_request) ->
        Json_serializers.list_data_sources_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListDataSources" ~service
      ~output_deserializer:Json_deserializers.list_data_sources_response_of_yojson
      ~error_deserializer

  let request context (request : list_data_sources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_data_sources_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_data_sources_request) (output : list_data_sources_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_data_sources_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListEntityPersonas = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_entity_personas_request) -> [])
      ~input_serializer:(fun (request : list_entity_personas_request) ->
        Json_serializers.list_entity_personas_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListEntityPersonas" ~service
      ~output_deserializer:Json_deserializers.list_entity_personas_response_of_yojson
      ~error_deserializer

  let request context (request : list_entity_personas_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_entity_personas_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_entity_personas_request) (output : list_entity_personas_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_entity_personas_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListExperienceEntities = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_experience_entities_request) -> [])
      ~input_serializer:(fun (request : list_experience_entities_request) ->
        Json_serializers.list_experience_entities_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListExperienceEntities" ~service
      ~output_deserializer:Json_deserializers.list_experience_entities_response_of_yojson
      ~error_deserializer

  let request context (request : list_experience_entities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_experience_entities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_experience_entities_request)
          (output : list_experience_entities_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_experience_entities_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListExperiences = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_experiences_request) -> [])
      ~input_serializer:(fun (request : list_experiences_request) ->
        Json_serializers.list_experiences_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListExperiences" ~service
      ~output_deserializer:Json_deserializers.list_experiences_response_of_yojson
      ~error_deserializer

  let request context (request : list_experiences_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_experiences_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_experiences_request) (output : list_experiences_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_experiences_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListFaqs = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_faqs_request) -> [])
      ~input_serializer:(fun (request : list_faqs_request) ->
        Json_serializers.list_faqs_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListFaqs" ~service
      ~output_deserializer:Json_deserializers.list_faqs_response_of_yojson ~error_deserializer

  let request context (request : list_faqs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_faqs_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_faqs_request) (output : list_faqs_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_faqs_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListFeaturedResultsSets = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_featured_results_sets_request) -> [])
      ~input_serializer:(fun (request : list_featured_results_sets_request) ->
        Json_serializers.list_featured_results_sets_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListFeaturedResultsSets" ~service
      ~output_deserializer:Json_deserializers.list_featured_results_sets_response_of_yojson
      ~error_deserializer

  let request context (request : list_featured_results_sets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_featured_results_sets_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListGroupsOlderThanOrderingId = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_groups_older_than_ordering_id_request) -> [])
      ~input_serializer:(fun (request : list_groups_older_than_ordering_id_request) ->
        Json_serializers.list_groups_older_than_ordering_id_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListGroupsOlderThanOrderingId" ~service
      ~output_deserializer:Json_deserializers.list_groups_older_than_ordering_id_response_of_yojson
      ~error_deserializer

  let request context (request : list_groups_older_than_ordering_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_groups_older_than_ordering_id_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_groups_older_than_ordering_id_request)
          (output : list_groups_older_than_ordering_id_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_groups_older_than_ordering_id_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListIndices = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_indices_request) -> [])
      ~input_serializer:(fun (request : list_indices_request) ->
        Json_serializers.list_indices_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListIndices" ~service
      ~output_deserializer:Json_deserializers.list_indices_response_of_yojson ~error_deserializer

  let request context (request : list_indices_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_indices_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_indices_request) (output : list_indices_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_indices_request) = Smaws_Lib.Direct.pages context paginator input
end

module ListQuerySuggestionsBlockLists = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_query_suggestions_block_lists_request) -> [])
      ~input_serializer:(fun (request : list_query_suggestions_block_lists_request) ->
        Json_serializers.list_query_suggestions_block_lists_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListQuerySuggestionsBlockLists" ~service
      ~output_deserializer:Json_deserializers.list_query_suggestions_block_lists_response_of_yojson
      ~error_deserializer

  let request context (request : list_query_suggestions_block_lists_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_query_suggestions_block_lists_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_query_suggestions_block_lists_request)
          (output : list_query_suggestions_block_lists_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_query_suggestions_block_lists_request) =
    Smaws_Lib.Direct.pages context paginator input
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceUnavailableException _ -> "com.amazonaws.kendra#ResourceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~shape_name:"AWSKendraFrontendService.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListThesauri = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : list_thesauri_request) -> [])
      ~input_serializer:(fun (request : list_thesauri_request) ->
        Json_serializers.list_thesauri_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.ListThesauri" ~service
      ~output_deserializer:Json_deserializers.list_thesauri_response_of_yojson ~error_deserializer

  let request context (request : list_thesauri_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_thesauri_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_thesauri_request) (output : list_thesauri_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_thesauri_request) = Smaws_Lib.Direct.pages context paginator input
end

module PutPrincipalMapping = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : put_principal_mapping_request) -> [])
      ~input_serializer:(fun (request : put_principal_mapping_request) ->
        Json_serializers.put_principal_mapping_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.PutPrincipalMapping" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_principal_mapping_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_principal_mapping_request) =
    Smaws_Lib.Direct.call context operation request
end

module Query = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : query_request) -> [])
      ~input_serializer:(fun (request : query_request) ->
        Json_serializers.query_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.Query" ~service
      ~output_deserializer:Json_deserializers.query_result_of_yojson ~error_deserializer

  let request context (request : query_request) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : query_request) =
    Smaws_Lib.Direct.call context operation request
end

module Retrieve = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : retrieve_request) -> [])
      ~input_serializer:(fun (request : retrieve_request) ->
        Json_serializers.retrieve_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.Retrieve" ~service
      ~output_deserializer:Json_deserializers.retrieve_result_of_yojson ~error_deserializer

  let request context (request : retrieve_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : retrieve_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDataSourceSyncJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceInUseException _ -> "com.amazonaws.kendra#ResourceInUseException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      | _, "ResourceInUseException" ->
          `ResourceInUseException (Json_deserializers.resource_in_use_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : start_data_source_sync_job_request) -> [])
      ~input_serializer:(fun (request : start_data_source_sync_job_request) ->
        Json_serializers.start_data_source_sync_job_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.StartDataSourceSyncJob" ~service
      ~output_deserializer:Json_deserializers.start_data_source_sync_job_response_of_yojson
      ~error_deserializer

  let request context (request : start_data_source_sync_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_data_source_sync_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopDataSourceSyncJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : stop_data_source_sync_job_request) -> [])
      ~input_serializer:(fun (request : stop_data_source_sync_job_request) ->
        Json_serializers.stop_data_source_sync_job_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.StopDataSourceSyncJob" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : stop_data_source_sync_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_data_source_sync_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module SubmitFeedback = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ResourceUnavailableException _ -> "com.amazonaws.kendra#ResourceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : submit_feedback_request) -> [])
      ~input_serializer:(fun (request : submit_feedback_request) ->
        Json_serializers.submit_feedback_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.SubmitFeedback" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : submit_feedback_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : submit_feedback_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceUnavailableException _ -> "com.amazonaws.kendra#ResourceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~shape_name:"AWSKendraFrontendService.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceUnavailableException _ -> "com.amazonaws.kendra#ResourceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~shape_name:"AWSKendraFrontendService.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAccessControlConfiguration = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : update_access_control_configuration_request) -> [])
      ~input_serializer:(fun (request : update_access_control_configuration_request) ->
        Json_serializers.update_access_control_configuration_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.UpdateAccessControlConfiguration" ~service
      ~output_deserializer:Json_deserializers.update_access_control_configuration_response_of_yojson
      ~error_deserializer

  let request context (request : update_access_control_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_access_control_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateDataSource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : update_data_source_request) -> [])
      ~input_serializer:(fun (request : update_data_source_request) ->
        Json_serializers.update_data_source_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.UpdateDataSource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_data_source_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_data_source_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateExperience = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : update_experience_request) -> [])
      ~input_serializer:(fun (request : update_experience_request) ->
        Json_serializers.update_experience_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.UpdateExperience" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_experience_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_experience_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateFeaturedResultsSet = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `FeaturedResultsConflictException _ -> "com.amazonaws.kendra#FeaturedResultsConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "FeaturedResultsConflictException" ->
          `FeaturedResultsConflictException
            (Json_deserializers.featured_results_conflict_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_featured_results_set_request) -> [])
      ~input_serializer:(fun (request : update_featured_results_set_request) ->
        Json_serializers.update_featured_results_set_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.UpdateFeaturedResultsSet" ~service
      ~output_deserializer:Json_deserializers.update_featured_results_set_response_of_yojson
      ~error_deserializer

  let request context (request : update_featured_results_set_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_featured_results_set_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateIndex = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.kendra#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : update_index_request) -> [])
      ~input_serializer:(fun (request : update_index_request) ->
        Json_serializers.update_index_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.UpdateIndex" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_index_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_index_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateQuerySuggestionsBlockList = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : update_query_suggestions_block_list_request) -> [])
      ~input_serializer:(fun (request : update_query_suggestions_block_list_request) ->
        Json_serializers.update_query_suggestions_block_list_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.UpdateQuerySuggestionsBlockList" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_query_suggestions_block_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_query_suggestions_block_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateQuerySuggestionsConfig = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : update_query_suggestions_config_request) -> [])
      ~input_serializer:(fun (request : update_query_suggestions_config_request) ->
        Json_serializers.update_query_suggestions_config_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.UpdateQuerySuggestionsConfig" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_query_suggestions_config_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_query_suggestions_config_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateThesaurus = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.kendra#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.kendra#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.kendra#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.kendra#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.kendra#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.kendra#ValidationException"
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
      ~endpoint_params:(fun (_ : update_thesaurus_request) -> [])
      ~input_serializer:(fun (request : update_thesaurus_request) ->
        Json_serializers.update_thesaurus_request_to_yojson request)
      ~shape_name:"AWSKendraFrontendService.UpdateThesaurus" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_thesaurus_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_thesaurus_request) =
    Smaws_Lib.Direct.call context operation request
end
