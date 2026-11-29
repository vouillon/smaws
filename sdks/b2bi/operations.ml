open Types
open Service_metadata

module CreateCapability = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.b2bi#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_capability_request) -> [])
         ~input_serializer:(fun (request : create_capability_request) ->
           Json_serializers.create_capability_request_to_yojson request)
         ~shape_name:"B2BI.CreateCapability" ~service
         ~output_deserializer:Json_deserializers.create_capability_response_of_yojson
         ~error_deserializer)

  let request context (request : create_capability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_capability_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePartnership = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.b2bi#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_partnership_request) -> [])
         ~input_serializer:(fun (request : create_partnership_request) ->
           Json_serializers.create_partnership_request_to_yojson request)
         ~shape_name:"B2BI.CreatePartnership" ~service
         ~output_deserializer:Json_deserializers.create_partnership_response_of_yojson
         ~error_deserializer)

  let request context (request : create_partnership_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_partnership_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateProfile = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.b2bi#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_profile_request) -> [])
         ~input_serializer:(fun (request : create_profile_request) ->
           Json_serializers.create_profile_request_to_yojson request)
         ~shape_name:"B2BI.CreateProfile" ~service
         ~output_deserializer:Json_deserializers.create_profile_response_of_yojson
         ~error_deserializer)

  let request context (request : create_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStarterMappingTemplate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_starter_mapping_template_request) -> [])
         ~input_serializer:(fun (request : create_starter_mapping_template_request) ->
           Json_serializers.create_starter_mapping_template_request_to_yojson request)
         ~shape_name:"B2BI.CreateStarterMappingTemplate" ~service
         ~output_deserializer:Json_deserializers.create_starter_mapping_template_response_of_yojson
         ~error_deserializer)

  let request context (request : create_starter_mapping_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_starter_mapping_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransformer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.b2bi#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_transformer_request) -> [])
         ~input_serializer:(fun (request : create_transformer_request) ->
           Json_serializers.create_transformer_request_to_yojson request)
         ~shape_name:"B2BI.CreateTransformer" ~service
         ~output_deserializer:Json_deserializers.create_transformer_response_of_yojson
         ~error_deserializer)

  let request context (request : create_transformer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transformer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCapability = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_capability_request) -> [])
         ~input_serializer:(fun (request : delete_capability_request) ->
           Json_serializers.delete_capability_request_to_yojson request)
         ~shape_name:"B2BI.DeleteCapability" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : delete_capability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_capability_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePartnership = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_partnership_request) -> [])
         ~input_serializer:(fun (request : delete_partnership_request) ->
           Json_serializers.delete_partnership_request_to_yojson request)
         ~shape_name:"B2BI.DeletePartnership" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : delete_partnership_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_partnership_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteProfile = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_profile_request) -> [])
         ~input_serializer:(fun (request : delete_profile_request) ->
           Json_serializers.delete_profile_request_to_yojson request)
         ~shape_name:"B2BI.DeleteProfile" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : delete_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransformer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_transformer_request) -> [])
         ~input_serializer:(fun (request : delete_transformer_request) ->
           Json_serializers.delete_transformer_request_to_yojson request)
         ~shape_name:"B2BI.DeleteTransformer" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : delete_transformer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transformer_request) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateMapping = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : generate_mapping_request) -> [])
         ~input_serializer:(fun (request : generate_mapping_request) ->
           Json_serializers.generate_mapping_request_to_yojson request)
         ~shape_name:"B2BI.GenerateMapping" ~service
         ~output_deserializer:Json_deserializers.generate_mapping_response_of_yojson
         ~error_deserializer)

  let request context (request : generate_mapping_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_mapping_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCapability = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_capability_request) -> [])
         ~input_serializer:(fun (request : get_capability_request) ->
           Json_serializers.get_capability_request_to_yojson request)
         ~shape_name:"B2BI.GetCapability" ~service
         ~output_deserializer:Json_deserializers.get_capability_response_of_yojson
         ~error_deserializer)

  let request context (request : get_capability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_capability_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPartnership = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_partnership_request) -> [])
         ~input_serializer:(fun (request : get_partnership_request) ->
           Json_serializers.get_partnership_request_to_yojson request)
         ~shape_name:"B2BI.GetPartnership" ~service
         ~output_deserializer:Json_deserializers.get_partnership_response_of_yojson
         ~error_deserializer)

  let request context (request : get_partnership_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_partnership_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetProfile = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_profile_request) -> [])
         ~input_serializer:(fun (request : get_profile_request) ->
           Json_serializers.get_profile_request_to_yojson request)
         ~shape_name:"B2BI.GetProfile" ~service
         ~output_deserializer:Json_deserializers.get_profile_response_of_yojson ~error_deserializer)

  let request context (request : get_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTransformer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_transformer_request) -> [])
         ~input_serializer:(fun (request : get_transformer_request) ->
           Json_serializers.get_transformer_request_to_yojson request)
         ~shape_name:"B2BI.GetTransformer" ~service
         ~output_deserializer:Json_deserializers.get_transformer_response_of_yojson
         ~error_deserializer)

  let request context (request : get_transformer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_transformer_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTransformerJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_transformer_job_request) -> [])
         ~input_serializer:(fun (request : get_transformer_job_request) ->
           Json_serializers.get_transformer_job_request_to_yojson request)
         ~shape_name:"B2BI.GetTransformerJob" ~service
         ~output_deserializer:Json_deserializers.get_transformer_job_response_of_yojson
         ~error_deserializer)

  let request context (request : get_transformer_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_transformer_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListCapabilities = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_capabilities_request) -> [])
         ~input_serializer:(fun (request : list_capabilities_request) ->
           Json_serializers.list_capabilities_request_to_yojson request)
         ~shape_name:"B2BI.ListCapabilities" ~service
         ~output_deserializer:Json_deserializers.list_capabilities_response_of_yojson
         ~error_deserializer)

  let request context (request : list_capabilities_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_capabilities_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_capabilities_request) (output : list_capabilities_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_capabilities_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_capabilities_response) =
    match Some output.capabilities with Some items -> items | None -> []
end

module ListPartnerships = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_partnerships_request) -> [])
         ~input_serializer:(fun (request : list_partnerships_request) ->
           Json_serializers.list_partnerships_request_to_yojson request)
         ~shape_name:"B2BI.ListPartnerships" ~service
         ~output_deserializer:Json_deserializers.list_partnerships_response_of_yojson
         ~error_deserializer)

  let request context (request : list_partnerships_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_partnerships_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_partnerships_request) (output : list_partnerships_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_partnerships_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_partnerships_response) =
    match Some output.partnerships with Some items -> items | None -> []
end

module ListProfiles = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_profiles_request) -> [])
         ~input_serializer:(fun (request : list_profiles_request) ->
           Json_serializers.list_profiles_request_to_yojson request)
         ~shape_name:"B2BI.ListProfiles" ~service
         ~output_deserializer:Json_deserializers.list_profiles_response_of_yojson
         ~error_deserializer)

  let request context (request : list_profiles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_profiles_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_profiles_request) (output : list_profiles_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_profiles_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_profiles_response) =
    match Some output.profiles with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
         ~input_serializer:(fun (request : list_tags_for_resource_request) ->
           Json_serializers.list_tags_for_resource_request_to_yojson request)
         ~shape_name:"B2BI.ListTagsForResource" ~service
         ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
         ~error_deserializer)

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTransformers = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_transformers_request) -> [])
         ~input_serializer:(fun (request : list_transformers_request) ->
           Json_serializers.list_transformers_request_to_yojson request)
         ~shape_name:"B2BI.ListTransformers" ~service
         ~output_deserializer:Json_deserializers.list_transformers_response_of_yojson
         ~error_deserializer)

  let request context (request : list_transformers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_transformers_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_transformers_request) (output : list_transformers_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_transformers_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_transformers_response) =
    match Some output.transformers with Some items -> items | None -> []
end

module StartTransformerJob = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : start_transformer_job_request) -> [])
         ~input_serializer:(fun (request : start_transformer_job_request) ->
           Json_serializers.start_transformer_job_request_to_yojson request)
         ~shape_name:"B2BI.StartTransformerJob" ~service
         ~output_deserializer:Json_deserializers.start_transformer_job_response_of_yojson
         ~error_deserializer)

  let request context (request : start_transformer_job_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_transformer_job_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : tag_resource_request) -> [])
         ~input_serializer:(fun (request : tag_resource_request) ->
           Json_serializers.tag_resource_request_to_yojson request)
         ~shape_name:"B2BI.TagResource" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestConversion = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : test_conversion_request) -> [])
         ~input_serializer:(fun (request : test_conversion_request) ->
           Json_serializers.test_conversion_request_to_yojson request)
         ~shape_name:"B2BI.TestConversion" ~service
         ~output_deserializer:Json_deserializers.test_conversion_response_of_yojson
         ~error_deserializer)

  let request context (request : test_conversion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_conversion_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestMapping = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : test_mapping_request) -> [])
         ~input_serializer:(fun (request : test_mapping_request) ->
           Json_serializers.test_mapping_request_to_yojson request)
         ~shape_name:"B2BI.TestMapping" ~service
         ~output_deserializer:Json_deserializers.test_mapping_response_of_yojson ~error_deserializer)

  let request context (request : test_mapping_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_mapping_request) =
    Smaws_Lib.Direct.call context operation request
end

module TestParsing = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : test_parsing_request) -> [])
         ~input_serializer:(fun (request : test_parsing_request) ->
           Json_serializers.test_parsing_request_to_yojson request)
         ~shape_name:"B2BI.TestParsing" ~service
         ~output_deserializer:Json_deserializers.test_parsing_response_of_yojson ~error_deserializer)

  let request context (request : test_parsing_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_parsing_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : untag_resource_request) -> [])
         ~input_serializer:(fun (request : untag_resource_request) ->
           Json_serializers.untag_resource_request_to_yojson request)
         ~shape_name:"B2BI.UntagResource" ~service
         ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
         ~error_deserializer)

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCapability = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.b2bi#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_capability_request) -> [])
         ~input_serializer:(fun (request : update_capability_request) ->
           Json_serializers.update_capability_request_to_yojson request)
         ~shape_name:"B2BI.UpdateCapability" ~service
         ~output_deserializer:Json_deserializers.update_capability_response_of_yojson
         ~error_deserializer)

  let request context (request : update_capability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_capability_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePartnership = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.b2bi#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_partnership_request) -> [])
         ~input_serializer:(fun (request : update_partnership_request) ->
           Json_serializers.update_partnership_request_to_yojson request)
         ~shape_name:"B2BI.UpdatePartnership" ~service
         ~output_deserializer:Json_deserializers.update_partnership_response_of_yojson
         ~error_deserializer)

  let request context (request : update_partnership_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_partnership_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateProfile = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.b2bi#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_profile_request) -> [])
         ~input_serializer:(fun (request : update_profile_request) ->
           Json_serializers.update_profile_request_to_yojson request)
         ~shape_name:"B2BI.UpdateProfile" ~service
         ~output_deserializer:Json_deserializers.update_profile_response_of_yojson
         ~error_deserializer)

  let request context (request : update_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateTransformer = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.b2bi#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.b2bi#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.b2bi#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.b2bi#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.b2bi#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.b2bi#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.b2bi#ValidationException"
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
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_transformer_request) -> [])
         ~input_serializer:(fun (request : update_transformer_request) ->
           Json_serializers.update_transformer_request_to_yojson request)
         ~shape_name:"B2BI.UpdateTransformer" ~service
         ~output_deserializer:Json_deserializers.update_transformer_response_of_yojson
         ~error_deserializer)

  let request context (request : update_transformer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_transformer_request) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_get_transformer_job_response (x : get_transformer_job_response) =
    Smaws_Lib.Jmespath.Object
      [
        ( "message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "outputFiles",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_s3_location_list v)
            x.output_files );
        ("status", jmespath_of_transformer_job_status x.status);
      ]

  and jmespath_of_s3_location_list (x : s3_location_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_s3_location v) x)

  and jmespath_of_s3_location (x : s3_location) =
    Smaws_Lib.Jmespath.Object
      [
        ("key", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.key);
        ( "bucketName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.bucket_name );
      ]

  and jmespath_of_transformer_job_status (x : transformer_job_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | FAILED -> "failed"
      | SUCCEEDED -> "succeeded"
      | RUNNING -> "running"
      | Unknown_value v -> v)

  let transformer_job_succeeded =
    {
      Smaws_Lib.Waiter.name = "TransformerJobSucceeded";
      operation = GetTransformerJob.operation;
      to_jmespath = jmespath_of_get_transformer_job_response;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "status";
                  expected = "succeeded";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "status";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.String_equals;
                };
          };
        ];
      min_delay = 10.;
      max_delay = 120.;
    }

  let wait_until_transformer_job_succeeded context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait transformer_job_succeeded input
end
