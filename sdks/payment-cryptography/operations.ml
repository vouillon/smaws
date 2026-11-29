open Types
open Service_metadata

module AddKeyReplicationRegions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      ~endpoint_params:(fun (_ : add_key_replication_regions_input) -> [])
      ~input_serializer:(fun (request : add_key_replication_regions_input) ->
        Json_serializers.add_key_replication_regions_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.AddKeyReplicationRegions" ~service
      ~output_deserializer:Json_deserializers.add_key_replication_regions_output_of_yojson
      ~error_deserializer

  let request context (request : add_key_replication_regions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_key_replication_regions_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAlias = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_alias_input) -> [])
      ~input_serializer:(fun (request : create_alias_input) ->
        Json_serializers.create_alias_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.CreateAlias" ~service
      ~output_deserializer:Json_deserializers.create_alias_output_of_yojson ~error_deserializer

  let request context (request : create_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateKey = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_key_input) -> [])
      ~input_serializer:(fun (request : create_key_input) ->
        Json_serializers.create_key_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.CreateKey" ~service
      ~output_deserializer:Json_deserializers.create_key_output_of_yojson ~error_deserializer

  let request context (request : create_key_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_key_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAlias = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_alias_input) -> [])
      ~input_serializer:(fun (request : delete_alias_input) ->
        Json_serializers.delete_alias_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.DeleteAlias" ~service
      ~output_deserializer:Json_deserializers.delete_alias_output_of_yojson ~error_deserializer

  let request context (request : delete_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteKey = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_key_input) -> [])
      ~input_serializer:(fun (request : delete_key_input) ->
        Json_serializers.delete_key_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.DeleteKey" ~service
      ~output_deserializer:Json_deserializers.delete_key_output_of_yojson ~error_deserializer

  let request context (request : delete_key_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_key_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAlias = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_alias_input) -> [])
      ~input_serializer:(fun (request : get_alias_input) ->
        Json_serializers.get_alias_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.GetAlias" ~service
      ~output_deserializer:Json_deserializers.get_alias_output_of_yojson ~error_deserializer

  let request context (request : get_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetKey = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_key_input) -> [])
      ~input_serializer:(fun (request : get_key_input) ->
        Json_serializers.get_key_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.GetKey" ~service
      ~output_deserializer:Json_deserializers.get_key_output_of_yojson ~error_deserializer

  let request context (request : get_key_input) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_key_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListAliases = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_aliases_input) -> [])
      ~input_serializer:(fun (request : list_aliases_input) ->
        Json_serializers.list_aliases_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.ListAliases" ~service
      ~output_deserializer:Json_deserializers.list_aliases_output_of_yojson ~error_deserializer

  let request context (request : list_aliases_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_aliases_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_aliases_input) (output : list_aliases_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_aliases_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_aliases_output) =
    match Some output.aliases with Some items -> items | None -> []
end

module ListKeys = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_keys_input) -> [])
      ~input_serializer:(fun (request : list_keys_input) ->
        Json_serializers.list_keys_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.ListKeys" ~service
      ~output_deserializer:Json_deserializers.list_keys_output_of_yojson ~error_deserializer

  let request context (request : list_keys_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_keys_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_keys_input) (output : list_keys_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_keys_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_keys_output) =
    match Some output.keys with Some items -> items | None -> []
end

module AssociateMpaTeam = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : associate_mpa_team_input) -> [])
      ~input_serializer:(fun (request : associate_mpa_team_input) ->
        Json_serializers.associate_mpa_team_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.AssociateMpaTeam" ~service
      ~output_deserializer:Json_deserializers.associate_mpa_team_output_of_yojson
      ~error_deserializer

  let request context (request : associate_mpa_team_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_mpa_team_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : delete_resource_policy_input) -> [])
      ~input_serializer:(fun (request : delete_resource_policy_input) ->
        Json_serializers.delete_resource_policy_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.DeleteResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_resource_policy_output_of_yojson
      ~error_deserializer

  let request context (request : delete_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisableDefaultKeyReplicationRegions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      ~endpoint_params:(fun (_ : disable_default_key_replication_regions_input) -> [])
      ~input_serializer:(fun (request : disable_default_key_replication_regions_input) ->
        Json_serializers.disable_default_key_replication_regions_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.DisableDefaultKeyReplicationRegions" ~service
      ~output_deserializer:
        Json_deserializers.disable_default_key_replication_regions_output_of_yojson
      ~error_deserializer

  let request context (request : disable_default_key_replication_regions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_default_key_replication_regions_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateMpaTeam = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : disassociate_mpa_team_input) -> [])
      ~input_serializer:(fun (request : disassociate_mpa_team_input) ->
        Json_serializers.disassociate_mpa_team_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.DisassociateMpaTeam" ~service
      ~output_deserializer:Json_deserializers.disassociate_mpa_team_output_of_yojson
      ~error_deserializer

  let request context (request : disassociate_mpa_team_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_mpa_team_input) =
    Smaws_Lib.Direct.call context operation request
end

module EnableDefaultKeyReplicationRegions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      ~endpoint_params:(fun (_ : enable_default_key_replication_regions_input) -> [])
      ~input_serializer:(fun (request : enable_default_key_replication_regions_input) ->
        Json_serializers.enable_default_key_replication_regions_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.EnableDefaultKeyReplicationRegions" ~service
      ~output_deserializer:
        Json_deserializers.enable_default_key_replication_regions_output_of_yojson
      ~error_deserializer

  let request context (request : enable_default_key_replication_regions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_default_key_replication_regions_input) =
    Smaws_Lib.Direct.call context operation request
end

module ExportKey = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : export_key_input) -> [])
      ~input_serializer:(fun (request : export_key_input) ->
        Json_serializers.export_key_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.ExportKey" ~service
      ~output_deserializer:Json_deserializers.export_key_output_of_yojson ~error_deserializer

  let request context (request : export_key_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_key_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetCertificateSigningRequest = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_certificate_signing_request_input) -> [])
      ~input_serializer:(fun (request : get_certificate_signing_request_input) ->
        Json_serializers.get_certificate_signing_request_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.GetCertificateSigningRequest" ~service
      ~output_deserializer:Json_deserializers.get_certificate_signing_request_output_of_yojson
      ~error_deserializer

  let request context (request : get_certificate_signing_request_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_certificate_signing_request_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDefaultKeyReplicationRegions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      ~endpoint_params:(fun (_ : get_default_key_replication_regions_input) -> [])
      ~input_serializer:(fun (request : get_default_key_replication_regions_input) ->
        Json_serializers.get_default_key_replication_regions_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.GetDefaultKeyReplicationRegions" ~service
      ~output_deserializer:Json_deserializers.get_default_key_replication_regions_output_of_yojson
      ~error_deserializer

  let request context (request : get_default_key_replication_regions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_default_key_replication_regions_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetMpaTeamAssociation = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_mpa_team_association_input) -> [])
      ~input_serializer:(fun (request : get_mpa_team_association_input) ->
        Json_serializers.get_mpa_team_association_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.GetMpaTeamAssociation" ~service
      ~output_deserializer:Json_deserializers.get_mpa_team_association_output_of_yojson
      ~error_deserializer

  let request context (request : get_mpa_team_association_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_mpa_team_association_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetParametersForExport = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_parameters_for_export_input) -> [])
      ~input_serializer:(fun (request : get_parameters_for_export_input) ->
        Json_serializers.get_parameters_for_export_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.GetParametersForExport" ~service
      ~output_deserializer:Json_deserializers.get_parameters_for_export_output_of_yojson
      ~error_deserializer

  let request context (request : get_parameters_for_export_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_parameters_for_export_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetParametersForImport = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_parameters_for_import_input) -> [])
      ~input_serializer:(fun (request : get_parameters_for_import_input) ->
        Json_serializers.get_parameters_for_import_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.GetParametersForImport" ~service
      ~output_deserializer:Json_deserializers.get_parameters_for_import_output_of_yojson
      ~error_deserializer

  let request context (request : get_parameters_for_import_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_parameters_for_import_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPublicKeyCertificate = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_public_key_certificate_input) -> [])
      ~input_serializer:(fun (request : get_public_key_certificate_input) ->
        Json_serializers.get_public_key_certificate_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.GetPublicKeyCertificate" ~service
      ~output_deserializer:Json_deserializers.get_public_key_certificate_output_of_yojson
      ~error_deserializer

  let request context (request : get_public_key_certificate_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_public_key_certificate_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : get_resource_policy_input) -> [])
      ~input_serializer:(fun (request : get_resource_policy_input) ->
        Json_serializers.get_resource_policy_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.GetResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.get_resource_policy_output_of_yojson
      ~error_deserializer

  let request context (request : get_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module ImportKey = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : import_key_input) -> [])
      ~input_serializer:(fun (request : import_key_input) ->
        Json_serializers.import_key_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.ImportKey" ~service
      ~output_deserializer:Json_deserializers.import_key_output_of_yojson ~error_deserializer

  let request context (request : import_key_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_key_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_input) ->
        Json_serializers.list_tags_for_resource_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_tags_for_resource_input) (output : list_tags_for_resource_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_tags_for_resource_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_tags_for_resource_output) =
    match Some output.tags with Some items -> items | None -> []
end

module PutResourcePolicy = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `PublicPolicyException _ -> "com.amazonaws.paymentcryptography#PublicPolicyException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "PublicPolicyException" ->
          `PublicPolicyException (Json_deserializers.public_policy_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : put_resource_policy_input) -> [])
      ~input_serializer:(fun (request : put_resource_policy_input) ->
        Json_serializers.put_resource_policy_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.PutResourcePolicy" ~service
      ~output_deserializer:Json_deserializers.put_resource_policy_output_of_yojson
      ~error_deserializer

  let request context (request : put_resource_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_resource_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveKeyReplicationRegions = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      ~endpoint_params:(fun (_ : remove_key_replication_regions_input) -> [])
      ~input_serializer:(fun (request : remove_key_replication_regions_input) ->
        Json_serializers.remove_key_replication_regions_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.RemoveKeyReplicationRegions" ~service
      ~output_deserializer:Json_deserializers.remove_key_replication_regions_output_of_yojson
      ~error_deserializer

  let request context (request : remove_key_replication_regions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_key_replication_regions_input) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreKey = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : restore_key_input) -> [])
      ~input_serializer:(fun (request : restore_key_input) ->
        Json_serializers.restore_key_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.RestoreKey" ~service
      ~output_deserializer:Json_deserializers.restore_key_output_of_yojson ~error_deserializer

  let request context (request : restore_key_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_key_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartKeyUsage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : start_key_usage_input) -> [])
      ~input_serializer:(fun (request : start_key_usage_input) ->
        Json_serializers.start_key_usage_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.StartKeyUsage" ~service
      ~output_deserializer:Json_deserializers.start_key_usage_output_of_yojson ~error_deserializer

  let request context (request : start_key_usage_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_key_usage_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopKeyUsage = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : stop_key_usage_input) -> [])
      ~input_serializer:(fun (request : stop_key_usage_input) ->
        Json_serializers.stop_key_usage_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.StopKeyUsage" ~service
      ~output_deserializer:Json_deserializers.stop_key_usage_output_of_yojson ~error_deserializer

  let request context (request : stop_key_usage_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_key_usage_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.paymentcryptography#ServiceQuotaExceededException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : tag_resource_input) -> [])
      ~input_serializer:(fun (request : tag_resource_input) ->
        Json_serializers.tag_resource_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : untag_resource_input) -> [])
      ~input_serializer:(fun (request : untag_resource_input) ->
        Json_serializers.untag_resource_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAlias = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.paymentcryptography#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.paymentcryptography#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.paymentcryptography#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.paymentcryptography#ResourceNotFoundException"
    | `ServiceUnavailableException _ ->
        "com.amazonaws.paymentcryptography#ServiceUnavailableException"
    | `ThrottlingException _ -> "com.amazonaws.paymentcryptography#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.paymentcryptography#ValidationException"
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
      | _, "ServiceUnavailableException" ->
          `ServiceUnavailableException
            (Json_deserializers.service_unavailable_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_alias_input) -> [])
      ~input_serializer:(fun (request : update_alias_input) ->
        Json_serializers.update_alias_input_to_yojson request)
      ~shape_name:"PaymentCryptographyControlPlane.UpdateAlias" ~service
      ~output_deserializer:Json_deserializers.update_alias_output_of_yojson ~error_deserializer

  let request context (request : update_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_alias_input) =
    Smaws_Lib.Direct.call context operation request
end
