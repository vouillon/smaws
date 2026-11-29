open Types
open Service_metadata

module BatchGetPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_get_policy_input) -> [])
      ~input_serializer:(fun (request : batch_get_policy_input) ->
        Json_serializers.batch_get_policy_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.BatchGetPolicy" ~service
      ~output_deserializer:Json_deserializers.batch_get_policy_output_of_yojson ~error_deserializer

  let request context (request : batch_get_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_get_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchIsAuthorized = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_is_authorized_input) -> [])
      ~input_serializer:(fun (request : batch_is_authorized_input) ->
        Json_serializers.batch_is_authorized_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.BatchIsAuthorized" ~service
      ~output_deserializer:Json_deserializers.batch_is_authorized_output_of_yojson
      ~error_deserializer

  let request context (request : batch_is_authorized_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_is_authorized_input) =
    Smaws_Lib.Direct.call context operation request
end

module BatchIsAuthorizedWithToken = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_is_authorized_with_token_input) -> [])
      ~input_serializer:(fun (request : batch_is_authorized_with_token_input) ->
        Json_serializers.batch_is_authorized_with_token_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.BatchIsAuthorizedWithToken" ~service
      ~output_deserializer:Json_deserializers.batch_is_authorized_with_token_output_of_yojson
      ~error_deserializer

  let request context (request : batch_is_authorized_with_token_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_is_authorized_with_token_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIdentitySource = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.verifiedpermissions#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_identity_source_input) -> [])
      ~input_serializer:(fun (request : create_identity_source_input) ->
        Json_serializers.create_identity_source_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.CreateIdentitySource" ~service
      ~output_deserializer:Json_deserializers.create_identity_source_output_of_yojson
      ~error_deserializer

  let request context (request : create_identity_source_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_identity_source_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePolicy = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.verifiedpermissions#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_policy_input) -> [])
      ~input_serializer:(fun (request : create_policy_input) ->
        Json_serializers.create_policy_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.CreatePolicy" ~service
      ~output_deserializer:Json_deserializers.create_policy_output_of_yojson ~error_deserializer

  let request context (request : create_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePolicyStore = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.verifiedpermissions#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_policy_store_input) -> [])
      ~input_serializer:(fun (request : create_policy_store_input) ->
        Json_serializers.create_policy_store_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.CreatePolicyStore" ~service
      ~output_deserializer:Json_deserializers.create_policy_store_output_of_yojson
      ~error_deserializer

  let request context (request : create_policy_store_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_policy_store_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePolicyStoreAlias = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.verifiedpermissions#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_policy_store_alias_input) -> [])
      ~input_serializer:(fun (request : create_policy_store_alias_input) ->
        Json_serializers.create_policy_store_alias_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.CreatePolicyStoreAlias" ~service
      ~output_deserializer:Json_deserializers.create_policy_store_alias_output_of_yojson
      ~error_deserializer

  let request context (request : create_policy_store_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_policy_store_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePolicyTemplate = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.verifiedpermissions#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_policy_template_input) -> [])
      ~input_serializer:(fun (request : create_policy_template_input) ->
        Json_serializers.create_policy_template_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.CreatePolicyTemplate" ~service
      ~output_deserializer:Json_deserializers.create_policy_template_output_of_yojson
      ~error_deserializer

  let request context (request : create_policy_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_policy_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIdentitySource = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_identity_source_input) -> [])
      ~input_serializer:(fun (request : delete_identity_source_input) ->
        Json_serializers.delete_identity_source_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.DeleteIdentitySource" ~service
      ~output_deserializer:Json_deserializers.delete_identity_source_output_of_yojson
      ~error_deserializer

  let request context (request : delete_identity_source_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_identity_source_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePolicy = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_policy_input) -> [])
      ~input_serializer:(fun (request : delete_policy_input) ->
        Json_serializers.delete_policy_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.DeletePolicy" ~service
      ~output_deserializer:Json_deserializers.delete_policy_output_of_yojson ~error_deserializer

  let request context (request : delete_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePolicyStore = struct
  let error_to_string = function
    | `InvalidStateException _ -> "com.amazonaws.verifiedpermissions#InvalidStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_policy_store_input) -> [])
      ~input_serializer:(fun (request : delete_policy_store_input) ->
        Json_serializers.delete_policy_store_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.DeletePolicyStore" ~service
      ~output_deserializer:Json_deserializers.delete_policy_store_output_of_yojson
      ~error_deserializer

  let request context (request : delete_policy_store_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_policy_store_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePolicyStoreAlias = struct
  let error_to_string = function
    | `InvalidStateException _ -> "com.amazonaws.verifiedpermissions#InvalidStateException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidStateException" ->
          `InvalidStateException (Json_deserializers.invalid_state_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_policy_store_alias_input) -> [])
      ~input_serializer:(fun (request : delete_policy_store_alias_input) ->
        Json_serializers.delete_policy_store_alias_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.DeletePolicyStoreAlias" ~service
      ~output_deserializer:Json_deserializers.delete_policy_store_alias_output_of_yojson
      ~error_deserializer

  let request context (request : delete_policy_store_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_policy_store_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePolicyTemplate = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_policy_template_input) -> [])
      ~input_serializer:(fun (request : delete_policy_template_input) ->
        Json_serializers.delete_policy_template_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.DeletePolicyTemplate" ~service
      ~output_deserializer:Json_deserializers.delete_policy_template_output_of_yojson
      ~error_deserializer

  let request context (request : delete_policy_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_policy_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetIdentitySource = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_identity_source_input) -> [])
      ~input_serializer:(fun (request : get_identity_source_input) ->
        Json_serializers.get_identity_source_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.GetIdentitySource" ~service
      ~output_deserializer:Json_deserializers.get_identity_source_output_of_yojson
      ~error_deserializer

  let request context (request : get_identity_source_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_identity_source_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPolicy = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_policy_input) -> [])
      ~input_serializer:(fun (request : get_policy_input) ->
        Json_serializers.get_policy_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.GetPolicy" ~service
      ~output_deserializer:Json_deserializers.get_policy_output_of_yojson ~error_deserializer

  let request context (request : get_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPolicyStore = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_policy_store_input) -> [])
      ~input_serializer:(fun (request : get_policy_store_input) ->
        Json_serializers.get_policy_store_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.GetPolicyStore" ~service
      ~output_deserializer:Json_deserializers.get_policy_store_output_of_yojson ~error_deserializer

  let request context (request : get_policy_store_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_policy_store_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPolicyStoreAlias = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_policy_store_alias_input) -> [])
      ~input_serializer:(fun (request : get_policy_store_alias_input) ->
        Json_serializers.get_policy_store_alias_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.GetPolicyStoreAlias" ~service
      ~output_deserializer:Json_deserializers.get_policy_store_alias_output_of_yojson
      ~error_deserializer

  let request context (request : get_policy_store_alias_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_policy_store_alias_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetPolicyTemplate = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_policy_template_input) -> [])
      ~input_serializer:(fun (request : get_policy_template_input) ->
        Json_serializers.get_policy_template_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.GetPolicyTemplate" ~service
      ~output_deserializer:Json_deserializers.get_policy_template_output_of_yojson
      ~error_deserializer

  let request context (request : get_policy_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_policy_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetSchema = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_schema_input) -> [])
      ~input_serializer:(fun (request : get_schema_input) ->
        Json_serializers.get_schema_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.GetSchema" ~service
      ~output_deserializer:Json_deserializers.get_schema_output_of_yojson ~error_deserializer

  let request context (request : get_schema_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_schema_input) =
    Smaws_Lib.Direct.call context operation request
end

module IsAuthorized = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : is_authorized_input) -> [])
      ~input_serializer:(fun (request : is_authorized_input) ->
        Json_serializers.is_authorized_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.IsAuthorized" ~service
      ~output_deserializer:Json_deserializers.is_authorized_output_of_yojson ~error_deserializer

  let request context (request : is_authorized_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : is_authorized_input) =
    Smaws_Lib.Direct.call context operation request
end

module IsAuthorizedWithToken = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : is_authorized_with_token_input) -> [])
      ~input_serializer:(fun (request : is_authorized_with_token_input) ->
        Json_serializers.is_authorized_with_token_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.IsAuthorizedWithToken" ~service
      ~output_deserializer:Json_deserializers.is_authorized_with_token_output_of_yojson
      ~error_deserializer

  let request context (request : is_authorized_with_token_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : is_authorized_with_token_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListIdentitySources = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_identity_sources_input) -> [])
      ~input_serializer:(fun (request : list_identity_sources_input) ->
        Json_serializers.list_identity_sources_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.ListIdentitySources" ~service
      ~output_deserializer:Json_deserializers.list_identity_sources_output_of_yojson
      ~error_deserializer

  let request context (request : list_identity_sources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_identity_sources_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_identity_sources_input) (output : list_identity_sources_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_identity_sources_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_identity_sources_output) =
    match Some output.identity_sources with Some items -> items | None -> []
end

module ListPolicies = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_policies_input) -> [])
      ~input_serializer:(fun (request : list_policies_input) ->
        Json_serializers.list_policies_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.ListPolicies" ~service
      ~output_deserializer:Json_deserializers.list_policies_output_of_yojson ~error_deserializer

  let request context (request : list_policies_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policies_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_policies_input) (output : list_policies_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_policies_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_policies_output) =
    match Some output.policies with Some items -> items | None -> []
end

module ListPolicyStoreAliases = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_policy_store_aliases_input) -> [])
      ~input_serializer:(fun (request : list_policy_store_aliases_input) ->
        Json_serializers.list_policy_store_aliases_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.ListPolicyStoreAliases" ~service
      ~output_deserializer:Json_deserializers.list_policy_store_aliases_output_of_yojson
      ~error_deserializer

  let request context (request : list_policy_store_aliases_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policy_store_aliases_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_policy_store_aliases_input)
          (output : list_policy_store_aliases_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_policy_store_aliases_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_policy_store_aliases_output) =
    match Some output.policy_store_aliases with Some items -> items | None -> []
end

module ListPolicyStores = struct
  let error_to_string = Smaws_Lib.Protocols.AwsJson.error_to_string

  let error_deserializer tree path =
    let handler a = a in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_policy_stores_input) -> [])
      ~input_serializer:(fun (request : list_policy_stores_input) ->
        Json_serializers.list_policy_stores_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.ListPolicyStores" ~service
      ~output_deserializer:Json_deserializers.list_policy_stores_output_of_yojson
      ~error_deserializer

  let request context (request : list_policy_stores_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policy_stores_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_policy_stores_input) (output : list_policy_stores_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_policy_stores_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_policy_stores_output) =
    match Some output.policy_stores with Some items -> items | None -> []
end

module ListPolicyTemplates = struct
  let error_to_string = function
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_policy_templates_input) -> [])
      ~input_serializer:(fun (request : list_policy_templates_input) ->
        Json_serializers.list_policy_templates_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.ListPolicyTemplates" ~service
      ~output_deserializer:Json_deserializers.list_policy_templates_output_of_yojson
      ~error_deserializer

  let request context (request : list_policy_templates_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_policy_templates_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_policy_templates_input) (output : list_policy_templates_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_policy_templates_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_policy_templates_output) =
    match Some output.policy_templates with Some items -> items | None -> []
end

module PutSchema = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.verifiedpermissions#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_schema_input) -> [])
      ~input_serializer:(fun (request : put_schema_input) ->
        Json_serializers.put_schema_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.PutSchema" ~service
      ~output_deserializer:Json_deserializers.put_schema_output_of_yojson ~error_deserializer

  let request context (request : put_schema_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_schema_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateIdentitySource = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_identity_source_input) -> [])
      ~input_serializer:(fun (request : update_identity_source_input) ->
        Json_serializers.update_identity_source_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.UpdateIdentitySource" ~service
      ~output_deserializer:Json_deserializers.update_identity_source_output_of_yojson
      ~error_deserializer

  let request context (request : update_identity_source_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_identity_source_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePolicy = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ ->
        "com.amazonaws.verifiedpermissions#ServiceQuotaExceededException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_policy_input) -> [])
      ~input_serializer:(fun (request : update_policy_input) ->
        Json_serializers.update_policy_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.UpdatePolicy" ~service
      ~output_deserializer:Json_deserializers.update_policy_output_of_yojson ~error_deserializer

  let request context (request : update_policy_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_policy_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePolicyStore = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_policy_store_input) -> [])
      ~input_serializer:(fun (request : update_policy_store_input) ->
        Json_serializers.update_policy_store_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.UpdatePolicyStore" ~service
      ~output_deserializer:Json_deserializers.update_policy_store_output_of_yojson
      ~error_deserializer

  let request context (request : update_policy_store_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_policy_store_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePolicyTemplate = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.verifiedpermissions#ConflictException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_policy_template_input) -> [])
      ~input_serializer:(fun (request : update_policy_template_input) ->
        Json_serializers.update_policy_template_input_to_yojson request)
      ~shape_name:"VerifiedPermissions.UpdatePolicyTemplate" ~service
      ~output_deserializer:Json_deserializers.update_policy_template_output_of_yojson
      ~error_deserializer

  let request context (request : update_policy_template_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_policy_template_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.verifiedpermissions#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.verifiedpermissions#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.verifiedpermissions#ThrottlingException"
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
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_tags_for_resource_input) -> [])
         ~input_serializer:(fun (request : list_tags_for_resource_input) ->
           Json_serializers.list_tags_for_resource_input_to_yojson request)
         ~shape_name:"VerifiedPermissions.ListTagsForResource" ~service
         ~output_deserializer:Json_deserializers.list_tags_for_resource_output_of_yojson
         ~error_deserializer)

  let request context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.verifiedpermissions#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.verifiedpermissions#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.verifiedpermissions#ThrottlingException"
    | `TooManyTagsException _ -> "com.amazonaws.verifiedpermissions#TooManyTagsException"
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
      | _, "TooManyTagsException" ->
          `TooManyTagsException (Json_deserializers.too_many_tags_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : tag_resource_input) -> [])
         ~input_serializer:(fun (request : tag_resource_input) ->
           Json_serializers.tag_resource_input_to_yojson request)
         ~shape_name:"VerifiedPermissions.TagResource" ~service
         ~output_deserializer:Json_deserializers.tag_resource_output_of_yojson ~error_deserializer)

  let request context (request : tag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.verifiedpermissions#AccessDeniedException"
    | `InternalServerException _ -> "com.amazonaws.verifiedpermissions#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.verifiedpermissions#ResourceNotFoundException"
    | `ThrottlingException _ -> "com.amazonaws.verifiedpermissions#ThrottlingException"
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
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false); ("ThrottlingException", true) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : untag_resource_input) -> [])
         ~input_serializer:(fun (request : untag_resource_input) ->
           Json_serializers.untag_resource_input_to_yojson request)
         ~shape_name:"VerifiedPermissions.UntagResource" ~service
         ~output_deserializer:Json_deserializers.untag_resource_output_of_yojson ~error_deserializer)

  let request context (request : untag_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_input) =
    Smaws_Lib.Direct.call context operation request
end
