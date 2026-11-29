open Types
open Service_metadata

module AcceptPage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : accept_page_request) -> [])
      ~input_serializer:(fun (request : accept_page_request) ->
        Json_serializers.accept_page_request_to_yojson request)
      ~shape_name:"SSMContacts.AcceptPage" ~service
      ~output_deserializer:Json_deserializers.accept_page_result_of_yojson ~error_deserializer

  let request context (request : accept_page_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_page_request) =
    Smaws_Lib.Direct.call context operation request
end

module ActivateContactChannel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : activate_contact_channel_request) -> [])
      ~input_serializer:(fun (request : activate_contact_channel_request) ->
        Json_serializers.activate_contact_channel_request_to_yojson request)
      ~shape_name:"SSMContacts.ActivateContactChannel" ~service
      ~output_deserializer:Json_deserializers.activate_contact_channel_result_of_yojson
      ~error_deserializer

  let request context (request : activate_contact_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : activate_contact_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateContact = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.ssmcontacts#ConflictException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.ssmcontacts#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_contact_request) -> [])
      ~input_serializer:(fun (request : create_contact_request) ->
        Json_serializers.create_contact_request_to_yojson request)
      ~shape_name:"SSMContacts.CreateContact" ~service
      ~output_deserializer:Json_deserializers.create_contact_result_of_yojson ~error_deserializer

  let request context (request : create_contact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_contact_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateContactChannel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.ssmcontacts#ConflictException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_contact_channel_request) -> [])
      ~input_serializer:(fun (request : create_contact_channel_request) ->
        Json_serializers.create_contact_channel_request_to_yojson request)
      ~shape_name:"SSMContacts.CreateContactChannel" ~service
      ~output_deserializer:Json_deserializers.create_contact_channel_result_of_yojson
      ~error_deserializer

  let request context (request : create_contact_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_contact_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRotation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.ssmcontacts#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : create_rotation_request) -> [])
      ~input_serializer:(fun (request : create_rotation_request) ->
        Json_serializers.create_rotation_request_to_yojson request)
      ~shape_name:"SSMContacts.CreateRotation" ~service
      ~output_deserializer:Json_deserializers.create_rotation_result_of_yojson ~error_deserializer

  let request context (request : create_rotation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rotation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRotationOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.ssmcontacts#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : create_rotation_override_request) -> [])
      ~input_serializer:(fun (request : create_rotation_override_request) ->
        Json_serializers.create_rotation_override_request_to_yojson request)
      ~shape_name:"SSMContacts.CreateRotationOverride" ~service
      ~output_deserializer:Json_deserializers.create_rotation_override_result_of_yojson
      ~error_deserializer

  let request context (request : create_rotation_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_rotation_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeactivateContactChannel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : deactivate_contact_channel_request) -> [])
      ~input_serializer:(fun (request : deactivate_contact_channel_request) ->
        Json_serializers.deactivate_contact_channel_request_to_yojson request)
      ~shape_name:"SSMContacts.DeactivateContactChannel" ~service
      ~output_deserializer:Json_deserializers.deactivate_contact_channel_result_of_yojson
      ~error_deserializer

  let request context (request : deactivate_contact_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deactivate_contact_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteContact = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.ssmcontacts#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_contact_request) -> [])
      ~input_serializer:(fun (request : delete_contact_request) ->
        Json_serializers.delete_contact_request_to_yojson request)
      ~shape_name:"SSMContacts.DeleteContact" ~service
      ~output_deserializer:Json_deserializers.delete_contact_result_of_yojson ~error_deserializer

  let request context (request : delete_contact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_contact_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteContactChannel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_contact_channel_request) -> [])
      ~input_serializer:(fun (request : delete_contact_channel_request) ->
        Json_serializers.delete_contact_channel_request_to_yojson request)
      ~shape_name:"SSMContacts.DeleteContactChannel" ~service
      ~output_deserializer:Json_deserializers.delete_contact_channel_result_of_yojson
      ~error_deserializer

  let request context (request : delete_contact_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_contact_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRotation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.ssmcontacts#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_rotation_request) -> [])
      ~input_serializer:(fun (request : delete_rotation_request) ->
        Json_serializers.delete_rotation_request_to_yojson request)
      ~shape_name:"SSMContacts.DeleteRotation" ~service
      ~output_deserializer:Json_deserializers.delete_rotation_result_of_yojson ~error_deserializer

  let request context (request : delete_rotation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rotation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRotationOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : delete_rotation_override_request) -> [])
      ~input_serializer:(fun (request : delete_rotation_override_request) ->
        Json_serializers.delete_rotation_override_request_to_yojson request)
      ~shape_name:"SSMContacts.DeleteRotationOverride" ~service
      ~output_deserializer:Json_deserializers.delete_rotation_override_result_of_yojson
      ~error_deserializer

  let request context (request : delete_rotation_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_rotation_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEngagement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : describe_engagement_request) -> [])
      ~input_serializer:(fun (request : describe_engagement_request) ->
        Json_serializers.describe_engagement_request_to_yojson request)
      ~shape_name:"SSMContacts.DescribeEngagement" ~service
      ~output_deserializer:Json_deserializers.describe_engagement_result_of_yojson
      ~error_deserializer

  let request context (request : describe_engagement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_engagement_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : describe_page_request) -> [])
      ~input_serializer:(fun (request : describe_page_request) ->
        Json_serializers.describe_page_request_to_yojson request)
      ~shape_name:"SSMContacts.DescribePage" ~service
      ~output_deserializer:Json_deserializers.describe_page_result_of_yojson ~error_deserializer

  let request context (request : describe_page_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_page_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContact = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_contact_request) -> [])
      ~input_serializer:(fun (request : get_contact_request) ->
        Json_serializers.get_contact_request_to_yojson request)
      ~shape_name:"SSMContacts.GetContact" ~service
      ~output_deserializer:Json_deserializers.get_contact_result_of_yojson ~error_deserializer

  let request context (request : get_contact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_contact_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContactChannel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_contact_channel_request) -> [])
      ~input_serializer:(fun (request : get_contact_channel_request) ->
        Json_serializers.get_contact_channel_request_to_yojson request)
      ~shape_name:"SSMContacts.GetContactChannel" ~service
      ~output_deserializer:Json_deserializers.get_contact_channel_result_of_yojson
      ~error_deserializer

  let request context (request : get_contact_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_contact_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetContactPolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : get_contact_policy_request) -> [])
      ~input_serializer:(fun (request : get_contact_policy_request) ->
        Json_serializers.get_contact_policy_request_to_yojson request)
      ~shape_name:"SSMContacts.GetContactPolicy" ~service
      ~output_deserializer:Json_deserializers.get_contact_policy_result_of_yojson
      ~error_deserializer

  let request context (request : get_contact_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_contact_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRotation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : get_rotation_request) -> [])
      ~input_serializer:(fun (request : get_rotation_request) ->
        Json_serializers.get_rotation_request_to_yojson request)
      ~shape_name:"SSMContacts.GetRotation" ~service
      ~output_deserializer:Json_deserializers.get_rotation_result_of_yojson ~error_deserializer

  let request context (request : get_rotation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rotation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRotationOverride = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : get_rotation_override_request) -> [])
      ~input_serializer:(fun (request : get_rotation_override_request) ->
        Json_serializers.get_rotation_override_request_to_yojson request)
      ~shape_name:"SSMContacts.GetRotationOverride" ~service
      ~output_deserializer:Json_deserializers.get_rotation_override_result_of_yojson
      ~error_deserializer

  let request context (request : get_rotation_override_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_rotation_override_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListContactChannels = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_contact_channels_request) -> [])
      ~input_serializer:(fun (request : list_contact_channels_request) ->
        Json_serializers.list_contact_channels_request_to_yojson request)
      ~shape_name:"SSMContacts.ListContactChannels" ~service
      ~output_deserializer:Json_deserializers.list_contact_channels_result_of_yojson
      ~error_deserializer

  let request context (request : list_contact_channels_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_contact_channels_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_contact_channels_request) (output : list_contact_channels_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_contact_channels_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_contact_channels_result) =
    match Some output.contact_channels with Some items -> items | None -> []
end

module ListContacts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_contacts_request) -> [])
      ~input_serializer:(fun (request : list_contacts_request) ->
        Json_serializers.list_contacts_request_to_yojson request)
      ~shape_name:"SSMContacts.ListContacts" ~service
      ~output_deserializer:Json_deserializers.list_contacts_result_of_yojson ~error_deserializer

  let request context (request : list_contacts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_contacts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_contacts_request) (output : list_contacts_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_contacts_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_contacts_result) =
    match output.contacts with Some items -> items | None -> []
end

module ListEngagements = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_engagements_request) -> [])
      ~input_serializer:(fun (request : list_engagements_request) ->
        Json_serializers.list_engagements_request_to_yojson request)
      ~shape_name:"SSMContacts.ListEngagements" ~service
      ~output_deserializer:Json_deserializers.list_engagements_result_of_yojson ~error_deserializer

  let request context (request : list_engagements_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_engagements_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_engagements_request) (output : list_engagements_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_engagements_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_engagements_result) =
    match Some output.engagements with Some items -> items | None -> []
end

module ListPageReceipts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_page_receipts_request) -> [])
      ~input_serializer:(fun (request : list_page_receipts_request) ->
        Json_serializers.list_page_receipts_request_to_yojson request)
      ~shape_name:"SSMContacts.ListPageReceipts" ~service
      ~output_deserializer:Json_deserializers.list_page_receipts_result_of_yojson
      ~error_deserializer

  let request context (request : list_page_receipts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_page_receipts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_page_receipts_request) (output : list_page_receipts_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_page_receipts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_page_receipts_result) =
    match output.receipts with Some items -> items | None -> []
end

module ListPageResolutions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_page_resolutions_request) -> [])
      ~input_serializer:(fun (request : list_page_resolutions_request) ->
        Json_serializers.list_page_resolutions_request_to_yojson request)
      ~shape_name:"SSMContacts.ListPageResolutions" ~service
      ~output_deserializer:Json_deserializers.list_page_resolutions_result_of_yojson
      ~error_deserializer

  let request context (request : list_page_resolutions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_page_resolutions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_page_resolutions_request) (output : list_page_resolutions_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_page_resolutions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_page_resolutions_result) =
    match Some output.page_resolutions with Some items -> items | None -> []
end

module ListPagesByContact = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_pages_by_contact_request) -> [])
      ~input_serializer:(fun (request : list_pages_by_contact_request) ->
        Json_serializers.list_pages_by_contact_request_to_yojson request)
      ~shape_name:"SSMContacts.ListPagesByContact" ~service
      ~output_deserializer:Json_deserializers.list_pages_by_contact_result_of_yojson
      ~error_deserializer

  let request context (request : list_pages_by_contact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pages_by_contact_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pages_by_contact_request) (output : list_pages_by_contact_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pages_by_contact_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pages_by_contact_result) =
    match Some output.pages with Some items -> items | None -> []
end

module ListPagesByEngagement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_pages_by_engagement_request) -> [])
      ~input_serializer:(fun (request : list_pages_by_engagement_request) ->
        Json_serializers.list_pages_by_engagement_request_to_yojson request)
      ~shape_name:"SSMContacts.ListPagesByEngagement" ~service
      ~output_deserializer:Json_deserializers.list_pages_by_engagement_result_of_yojson
      ~error_deserializer

  let request context (request : list_pages_by_engagement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_pages_by_engagement_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_pages_by_engagement_request)
          (output : list_pages_by_engagement_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_pages_by_engagement_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_pages_by_engagement_result) =
    match Some output.pages with Some items -> items | None -> []
end

module ListPreviewRotationShifts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_preview_rotation_shifts_request) -> [])
      ~input_serializer:(fun (request : list_preview_rotation_shifts_request) ->
        Json_serializers.list_preview_rotation_shifts_request_to_yojson request)
      ~shape_name:"SSMContacts.ListPreviewRotationShifts" ~service
      ~output_deserializer:Json_deserializers.list_preview_rotation_shifts_result_of_yojson
      ~error_deserializer

  let request context (request : list_preview_rotation_shifts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_preview_rotation_shifts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_preview_rotation_shifts_request)
          (output : list_preview_rotation_shifts_result)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_preview_rotation_shifts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_preview_rotation_shifts_result) =
    match output.rotation_shifts with Some items -> items | None -> []
end

module ListRotationOverrides = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_rotation_overrides_request) -> [])
      ~input_serializer:(fun (request : list_rotation_overrides_request) ->
        Json_serializers.list_rotation_overrides_request_to_yojson request)
      ~shape_name:"SSMContacts.ListRotationOverrides" ~service
      ~output_deserializer:Json_deserializers.list_rotation_overrides_result_of_yojson
      ~error_deserializer

  let request context (request : list_rotation_overrides_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rotation_overrides_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_rotation_overrides_request) (output : list_rotation_overrides_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_rotation_overrides_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_rotation_overrides_result) =
    match output.rotation_overrides with Some items -> items | None -> []
end

module ListRotations = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_rotations_request) -> [])
      ~input_serializer:(fun (request : list_rotations_request) ->
        Json_serializers.list_rotations_request_to_yojson request)
      ~shape_name:"SSMContacts.ListRotations" ~service
      ~output_deserializer:Json_deserializers.list_rotations_result_of_yojson ~error_deserializer

  let request context (request : list_rotations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rotations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_rotations_request) (output : list_rotations_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_rotations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_rotations_result) =
    match Some output.rotations with Some items -> items | None -> []
end

module ListRotationShifts = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.ssmcontacts#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_rotation_shifts_request) -> [])
      ~input_serializer:(fun (request : list_rotation_shifts_request) ->
        Json_serializers.list_rotation_shifts_request_to_yojson request)
      ~shape_name:"SSMContacts.ListRotationShifts" ~service
      ~output_deserializer:Json_deserializers.list_rotation_shifts_result_of_yojson
      ~error_deserializer

  let request context (request : list_rotation_shifts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_rotation_shifts_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_rotation_shifts_request) (output : list_rotation_shifts_result) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_rotation_shifts_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_rotation_shifts_result) =
    match output.rotation_shifts with Some items -> items | None -> []
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"SSMContacts.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_result_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module PutContactPolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.ssmcontacts#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : put_contact_policy_request) -> [])
      ~input_serializer:(fun (request : put_contact_policy_request) ->
        Json_serializers.put_contact_policy_request_to_yojson request)
      ~shape_name:"SSMContacts.PutContactPolicy" ~service
      ~output_deserializer:Json_deserializers.put_contact_policy_result_of_yojson
      ~error_deserializer

  let request context (request : put_contact_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_contact_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendActivationCode = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.ssmcontacts#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : send_activation_code_request) -> [])
      ~input_serializer:(fun (request : send_activation_code_request) ->
        Json_serializers.send_activation_code_request_to_yojson request)
      ~shape_name:"SSMContacts.SendActivationCode" ~service
      ~output_deserializer:Json_deserializers.send_activation_code_result_of_yojson
      ~error_deserializer

  let request context (request : send_activation_code_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_activation_code_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartEngagement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : start_engagement_request) -> [])
      ~input_serializer:(fun (request : start_engagement_request) ->
        Json_serializers.start_engagement_request_to_yojson request)
      ~shape_name:"SSMContacts.StartEngagement" ~service
      ~output_deserializer:Json_deserializers.start_engagement_result_of_yojson ~error_deserializer

  let request context (request : start_engagement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_engagement_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopEngagement = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : stop_engagement_request) -> [])
      ~input_serializer:(fun (request : stop_engagement_request) ->
        Json_serializers.stop_engagement_request_to_yojson request)
      ~shape_name:"SSMContacts.StopEngagement" ~service
      ~output_deserializer:Json_deserializers.stop_engagement_result_of_yojson ~error_deserializer

  let request context (request : stop_engagement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_engagement_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.ssmcontacts#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"SSMContacts.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_result_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"SSMContacts.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_result_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContact = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.ssmcontacts#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_contact_request) -> [])
      ~input_serializer:(fun (request : update_contact_request) ->
        Json_serializers.update_contact_request_to_yojson request)
      ~shape_name:"SSMContacts.UpdateContact" ~service
      ~output_deserializer:Json_deserializers.update_contact_result_of_yojson ~error_deserializer

  let request context (request : update_contact_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_contact_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateContactChannel = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.ssmcontacts#ConflictException"
    | `DataEncryptionException _ -> "com.amazonaws.ssmcontacts#DataEncryptionException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DataEncryptionException" ->
          `DataEncryptionException
            (Json_deserializers.data_encryption_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_contact_channel_request) -> [])
      ~input_serializer:(fun (request : update_contact_channel_request) ->
        Json_serializers.update_contact_channel_request_to_yojson request)
      ~shape_name:"SSMContacts.UpdateContactChannel" ~service
      ~output_deserializer:Json_deserializers.update_contact_channel_result_of_yojson
      ~error_deserializer

  let request context (request : update_contact_channel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_contact_channel_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateRotation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.ssmcontacts#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.ssmcontacts#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.ssmcontacts#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.ssmcontacts#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.ssmcontacts#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.ssmcontacts#ValidationException"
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
      ~endpoint_params:(fun (_ : update_rotation_request) -> [])
      ~input_serializer:(fun (request : update_rotation_request) ->
        Json_serializers.update_rotation_request_to_yojson request)
      ~shape_name:"SSMContacts.UpdateRotation" ~service
      ~output_deserializer:Json_deserializers.update_rotation_result_of_yojson ~error_deserializer

  let request context (request : update_rotation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_rotation_request) =
    Smaws_Lib.Direct.call context operation request
end
