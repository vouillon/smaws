open Types
open Service_metadata

module CancelKeyDeletion = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : cancel_key_deletion_request) -> [])
      ~input_serializer:(fun (request : cancel_key_deletion_request) ->
        Json_serializers.cancel_key_deletion_request_to_yojson request)
      ~shape_name:"TrentService.CancelKeyDeletion" ~service
      ~output_deserializer:Json_deserializers.cancel_key_deletion_response_of_yojson
      ~error_deserializer

  let request context (request : cancel_key_deletion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_key_deletion_request) =
    Smaws_Lib.Direct.call context operation request
end

module ConnectCustomKeyStore = struct
  let error_to_string = function
    | `CloudHsmClusterInvalidConfigurationException _ ->
        "com.amazonaws.kms#CloudHsmClusterInvalidConfigurationException"
    | `CloudHsmClusterNotActiveException _ -> "com.amazonaws.kms#CloudHsmClusterNotActiveException"
    | `CustomKeyStoreInvalidStateException _ ->
        "com.amazonaws.kms#CustomKeyStoreInvalidStateException"
    | `CustomKeyStoreNotFoundException _ -> "com.amazonaws.kms#CustomKeyStoreNotFoundException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmClusterInvalidConfigurationException" ->
          `CloudHsmClusterInvalidConfigurationException
            (Json_deserializers.cloud_hsm_cluster_invalid_configuration_exception_of_yojson tree
               path)
      | _, "CloudHsmClusterNotActiveException" ->
          `CloudHsmClusterNotActiveException
            (Json_deserializers.cloud_hsm_cluster_not_active_exception_of_yojson tree path)
      | _, "CustomKeyStoreInvalidStateException" ->
          `CustomKeyStoreInvalidStateException
            (Json_deserializers.custom_key_store_invalid_state_exception_of_yojson tree path)
      | _, "CustomKeyStoreNotFoundException" ->
          `CustomKeyStoreNotFoundException
            (Json_deserializers.custom_key_store_not_found_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : connect_custom_key_store_request) -> [])
      ~input_serializer:(fun (request : connect_custom_key_store_request) ->
        Json_serializers.connect_custom_key_store_request_to_yojson request)
      ~shape_name:"TrentService.ConnectCustomKeyStore" ~service
      ~output_deserializer:Json_deserializers.connect_custom_key_store_response_of_yojson
      ~error_deserializer

  let request context (request : connect_custom_key_store_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : connect_custom_key_store_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAlias = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.kms#AlreadyExistsException"
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidAliasNameException _ -> "com.amazonaws.kms#InvalidAliasNameException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.kms#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidAliasNameException" ->
          `InvalidAliasNameException
            (Json_deserializers.invalid_alias_name_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_alias_request) -> [])
      ~input_serializer:(fun (request : create_alias_request) ->
        Json_serializers.create_alias_request_to_yojson request)
      ~shape_name:"TrentService.CreateAlias" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : create_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCustomKeyStore = struct
  let error_to_string = function
    | `CloudHsmClusterInUseException _ -> "com.amazonaws.kms#CloudHsmClusterInUseException"
    | `CloudHsmClusterInvalidConfigurationException _ ->
        "com.amazonaws.kms#CloudHsmClusterInvalidConfigurationException"
    | `CloudHsmClusterNotActiveException _ -> "com.amazonaws.kms#CloudHsmClusterNotActiveException"
    | `CloudHsmClusterNotFoundException _ -> "com.amazonaws.kms#CloudHsmClusterNotFoundException"
    | `CustomKeyStoreNameInUseException _ -> "com.amazonaws.kms#CustomKeyStoreNameInUseException"
    | `IncorrectTrustAnchorException _ -> "com.amazonaws.kms#IncorrectTrustAnchorException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `LimitExceededException _ -> "com.amazonaws.kms#LimitExceededException"
    | `XksProxyIncorrectAuthenticationCredentialException _ ->
        "com.amazonaws.kms#XksProxyIncorrectAuthenticationCredentialException"
    | `XksProxyInvalidConfigurationException _ ->
        "com.amazonaws.kms#XksProxyInvalidConfigurationException"
    | `XksProxyInvalidResponseException _ -> "com.amazonaws.kms#XksProxyInvalidResponseException"
    | `XksProxyUriEndpointInUseException _ -> "com.amazonaws.kms#XksProxyUriEndpointInUseException"
    | `XksProxyUriInUseException _ -> "com.amazonaws.kms#XksProxyUriInUseException"
    | `XksProxyUriUnreachableException _ -> "com.amazonaws.kms#XksProxyUriUnreachableException"
    | `XksProxyVpcEndpointServiceInUseException _ ->
        "com.amazonaws.kms#XksProxyVpcEndpointServiceInUseException"
    | `XksProxyVpcEndpointServiceInvalidConfigurationException _ ->
        "com.amazonaws.kms#XksProxyVpcEndpointServiceInvalidConfigurationException"
    | `XksProxyVpcEndpointServiceNotFoundException _ ->
        "com.amazonaws.kms#XksProxyVpcEndpointServiceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmClusterInUseException" ->
          `CloudHsmClusterInUseException
            (Json_deserializers.cloud_hsm_cluster_in_use_exception_of_yojson tree path)
      | _, "CloudHsmClusterInvalidConfigurationException" ->
          `CloudHsmClusterInvalidConfigurationException
            (Json_deserializers.cloud_hsm_cluster_invalid_configuration_exception_of_yojson tree
               path)
      | _, "CloudHsmClusterNotActiveException" ->
          `CloudHsmClusterNotActiveException
            (Json_deserializers.cloud_hsm_cluster_not_active_exception_of_yojson tree path)
      | _, "CloudHsmClusterNotFoundException" ->
          `CloudHsmClusterNotFoundException
            (Json_deserializers.cloud_hsm_cluster_not_found_exception_of_yojson tree path)
      | _, "CustomKeyStoreNameInUseException" ->
          `CustomKeyStoreNameInUseException
            (Json_deserializers.custom_key_store_name_in_use_exception_of_yojson tree path)
      | _, "IncorrectTrustAnchorException" ->
          `IncorrectTrustAnchorException
            (Json_deserializers.incorrect_trust_anchor_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "XksProxyIncorrectAuthenticationCredentialException" ->
          `XksProxyIncorrectAuthenticationCredentialException
            (Json_deserializers.xks_proxy_incorrect_authentication_credential_exception_of_yojson
               tree path)
      | _, "XksProxyInvalidConfigurationException" ->
          `XksProxyInvalidConfigurationException
            (Json_deserializers.xks_proxy_invalid_configuration_exception_of_yojson tree path)
      | _, "XksProxyInvalidResponseException" ->
          `XksProxyInvalidResponseException
            (Json_deserializers.xks_proxy_invalid_response_exception_of_yojson tree path)
      | _, "XksProxyUriEndpointInUseException" ->
          `XksProxyUriEndpointInUseException
            (Json_deserializers.xks_proxy_uri_endpoint_in_use_exception_of_yojson tree path)
      | _, "XksProxyUriInUseException" ->
          `XksProxyUriInUseException
            (Json_deserializers.xks_proxy_uri_in_use_exception_of_yojson tree path)
      | _, "XksProxyUriUnreachableException" ->
          `XksProxyUriUnreachableException
            (Json_deserializers.xks_proxy_uri_unreachable_exception_of_yojson tree path)
      | _, "XksProxyVpcEndpointServiceInUseException" ->
          `XksProxyVpcEndpointServiceInUseException
            (Json_deserializers.xks_proxy_vpc_endpoint_service_in_use_exception_of_yojson tree path)
      | _, "XksProxyVpcEndpointServiceInvalidConfigurationException" ->
          `XksProxyVpcEndpointServiceInvalidConfigurationException
            (Json_deserializers
             .xks_proxy_vpc_endpoint_service_invalid_configuration_exception_of_yojson tree path)
      | _, "XksProxyVpcEndpointServiceNotFoundException" ->
          `XksProxyVpcEndpointServiceNotFoundException
            (Json_deserializers.xks_proxy_vpc_endpoint_service_not_found_exception_of_yojson tree
               path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_custom_key_store_request) -> [])
      ~input_serializer:(fun (request : create_custom_key_store_request) ->
        Json_serializers.create_custom_key_store_request_to_yojson request)
      ~shape_name:"TrentService.CreateCustomKeyStore" ~service
      ~output_deserializer:Json_deserializers.create_custom_key_store_response_of_yojson
      ~error_deserializer

  let request context (request : create_custom_key_store_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_custom_key_store_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGrant = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.kms#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : create_grant_request) -> [])
      ~input_serializer:(fun (request : create_grant_request) ->
        Json_serializers.create_grant_request_to_yojson request)
      ~shape_name:"TrentService.CreateGrant" ~service
      ~output_deserializer:Json_deserializers.create_grant_response_of_yojson ~error_deserializer

  let request context (request : create_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateKey = struct
  let error_to_string = function
    | `CloudHsmClusterInvalidConfigurationException _ ->
        "com.amazonaws.kms#CloudHsmClusterInvalidConfigurationException"
    | `CustomKeyStoreInvalidStateException _ ->
        "com.amazonaws.kms#CustomKeyStoreInvalidStateException"
    | `CustomKeyStoreNotFoundException _ -> "com.amazonaws.kms#CustomKeyStoreNotFoundException"
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `LimitExceededException _ -> "com.amazonaws.kms#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.kms#MalformedPolicyDocumentException"
    | `TagException _ -> "com.amazonaws.kms#TagException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | `XksKeyAlreadyInUseException _ -> "com.amazonaws.kms#XksKeyAlreadyInUseException"
    | `XksKeyInvalidConfigurationException _ ->
        "com.amazonaws.kms#XksKeyInvalidConfigurationException"
    | `XksKeyNotFoundException _ -> "com.amazonaws.kms#XksKeyNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmClusterInvalidConfigurationException" ->
          `CloudHsmClusterInvalidConfigurationException
            (Json_deserializers.cloud_hsm_cluster_invalid_configuration_exception_of_yojson tree
               path)
      | _, "CustomKeyStoreInvalidStateException" ->
          `CustomKeyStoreInvalidStateException
            (Json_deserializers.custom_key_store_invalid_state_exception_of_yojson tree path)
      | _, "CustomKeyStoreNotFoundException" ->
          `CustomKeyStoreNotFoundException
            (Json_deserializers.custom_key_store_not_found_exception_of_yojson tree path)
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MalformedPolicyDocumentException" ->
          `MalformedPolicyDocumentException
            (Json_deserializers.malformed_policy_document_exception_of_yojson tree path)
      | _, "TagException" -> `TagException (Json_deserializers.tag_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _, "XksKeyAlreadyInUseException" ->
          `XksKeyAlreadyInUseException
            (Json_deserializers.xks_key_already_in_use_exception_of_yojson tree path)
      | _, "XksKeyInvalidConfigurationException" ->
          `XksKeyInvalidConfigurationException
            (Json_deserializers.xks_key_invalid_configuration_exception_of_yojson tree path)
      | _, "XksKeyNotFoundException" ->
          `XksKeyNotFoundException
            (Json_deserializers.xks_key_not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_key_request) -> [])
      ~input_serializer:(fun (request : create_key_request) ->
        Json_serializers.create_key_request_to_yojson request)
      ~shape_name:"TrentService.CreateKey" ~service
      ~output_deserializer:Json_deserializers.create_key_response_of_yojson ~error_deserializer

  let request context (request : create_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module Decrypt = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `IncorrectKeyException _ -> "com.amazonaws.kms#IncorrectKeyException"
    | `InvalidCiphertextException _ -> "com.amazonaws.kms#InvalidCiphertextException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "IncorrectKeyException" ->
          `IncorrectKeyException (Json_deserializers.incorrect_key_exception_of_yojson tree path)
      | _, "InvalidCiphertextException" ->
          `InvalidCiphertextException
            (Json_deserializers.invalid_ciphertext_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : decrypt_request) -> [])
      ~input_serializer:(fun (request : decrypt_request) ->
        Json_serializers.decrypt_request_to_yojson request)
      ~shape_name:"TrentService.Decrypt" ~service
      ~output_deserializer:Json_deserializers.decrypt_response_of_yojson ~error_deserializer

  let request context (request : decrypt_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : decrypt_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAlias = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_alias_request) -> [])
      ~input_serializer:(fun (request : delete_alias_request) ->
        Json_serializers.delete_alias_request_to_yojson request)
      ~shape_name:"TrentService.DeleteAlias" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : delete_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCustomKeyStore = struct
  let error_to_string = function
    | `CustomKeyStoreHasCMKsException _ -> "com.amazonaws.kms#CustomKeyStoreHasCMKsException"
    | `CustomKeyStoreInvalidStateException _ ->
        "com.amazonaws.kms#CustomKeyStoreInvalidStateException"
    | `CustomKeyStoreNotFoundException _ -> "com.amazonaws.kms#CustomKeyStoreNotFoundException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CustomKeyStoreHasCMKsException" ->
          `CustomKeyStoreHasCMKsException
            (Json_deserializers.custom_key_store_has_cm_ks_exception_of_yojson tree path)
      | _, "CustomKeyStoreInvalidStateException" ->
          `CustomKeyStoreInvalidStateException
            (Json_deserializers.custom_key_store_invalid_state_exception_of_yojson tree path)
      | _, "CustomKeyStoreNotFoundException" ->
          `CustomKeyStoreNotFoundException
            (Json_deserializers.custom_key_store_not_found_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_custom_key_store_request) -> [])
      ~input_serializer:(fun (request : delete_custom_key_store_request) ->
        Json_serializers.delete_custom_key_store_request_to_yojson request)
      ~shape_name:"TrentService.DeleteCustomKeyStore" ~service
      ~output_deserializer:Json_deserializers.delete_custom_key_store_response_of_yojson
      ~error_deserializer

  let request context (request : delete_custom_key_store_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_custom_key_store_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteImportedKeyMaterial = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_imported_key_material_request) -> [])
      ~input_serializer:(fun (request : delete_imported_key_material_request) ->
        Json_serializers.delete_imported_key_material_request_to_yojson request)
      ~shape_name:"TrentService.DeleteImportedKeyMaterial" ~service
      ~output_deserializer:Json_deserializers.delete_imported_key_material_response_of_yojson
      ~error_deserializer

  let request context (request : delete_imported_key_material_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_imported_key_material_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeriveSharedSecret = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : derive_shared_secret_request) -> [])
      ~input_serializer:(fun (request : derive_shared_secret_request) ->
        Json_serializers.derive_shared_secret_request_to_yojson request)
      ~shape_name:"TrentService.DeriveSharedSecret" ~service
      ~output_deserializer:Json_deserializers.derive_shared_secret_response_of_yojson
      ~error_deserializer

  let request context (request : derive_shared_secret_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : derive_shared_secret_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCustomKeyStores = struct
  let error_to_string = function
    | `CustomKeyStoreNotFoundException _ -> "com.amazonaws.kms#CustomKeyStoreNotFoundException"
    | `InvalidMarkerException _ -> "com.amazonaws.kms#InvalidMarkerException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CustomKeyStoreNotFoundException" ->
          `CustomKeyStoreNotFoundException
            (Json_deserializers.custom_key_store_not_found_exception_of_yojson tree path)
      | _, "InvalidMarkerException" ->
          `InvalidMarkerException (Json_deserializers.invalid_marker_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_custom_key_stores_request) -> [])
      ~input_serializer:(fun (request : describe_custom_key_stores_request) ->
        Json_serializers.describe_custom_key_stores_request_to_yojson request)
      ~shape_name:"TrentService.DescribeCustomKeyStores" ~service
      ~output_deserializer:Json_deserializers.describe_custom_key_stores_response_of_yojson
      ~error_deserializer

  let request context (request : describe_custom_key_stores_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_custom_key_stores_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_custom_key_stores_request)
          (output : describe_custom_key_stores_response)
        ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_custom_key_stores_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_custom_key_stores_response) =
    match output.custom_key_stores with Some items -> items | None -> []
end

module DescribeKey = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_key_request) -> [])
      ~input_serializer:(fun (request : describe_key_request) ->
        Json_serializers.describe_key_request_to_yojson request)
      ~shape_name:"TrentService.DescribeKey" ~service
      ~output_deserializer:Json_deserializers.describe_key_response_of_yojson ~error_deserializer

  let request context (request : describe_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableKey = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_key_request) -> [])
      ~input_serializer:(fun (request : disable_key_request) ->
        Json_serializers.disable_key_request_to_yojson request)
      ~shape_name:"TrentService.DisableKey" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : disable_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableKeyRotation = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disable_key_rotation_request) -> [])
      ~input_serializer:(fun (request : disable_key_rotation_request) ->
        Json_serializers.disable_key_rotation_request_to_yojson request)
      ~shape_name:"TrentService.DisableKeyRotation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : disable_key_rotation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_key_rotation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisconnectCustomKeyStore = struct
  let error_to_string = function
    | `CustomKeyStoreInvalidStateException _ ->
        "com.amazonaws.kms#CustomKeyStoreInvalidStateException"
    | `CustomKeyStoreNotFoundException _ -> "com.amazonaws.kms#CustomKeyStoreNotFoundException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CustomKeyStoreInvalidStateException" ->
          `CustomKeyStoreInvalidStateException
            (Json_deserializers.custom_key_store_invalid_state_exception_of_yojson tree path)
      | _, "CustomKeyStoreNotFoundException" ->
          `CustomKeyStoreNotFoundException
            (Json_deserializers.custom_key_store_not_found_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : disconnect_custom_key_store_request) -> [])
      ~input_serializer:(fun (request : disconnect_custom_key_store_request) ->
        Json_serializers.disconnect_custom_key_store_request_to_yojson request)
      ~shape_name:"TrentService.DisconnectCustomKeyStore" ~service
      ~output_deserializer:Json_deserializers.disconnect_custom_key_store_response_of_yojson
      ~error_deserializer

  let request context (request : disconnect_custom_key_store_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disconnect_custom_key_store_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableKey = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.kms#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : enable_key_request) -> [])
      ~input_serializer:(fun (request : enable_key_request) ->
        Json_serializers.enable_key_request_to_yojson request)
      ~shape_name:"TrentService.EnableKey" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : enable_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableKeyRotation = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : enable_key_rotation_request) -> [])
      ~input_serializer:(fun (request : enable_key_rotation_request) ->
        Json_serializers.enable_key_rotation_request_to_yojson request)
      ~shape_name:"TrentService.EnableKeyRotation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : enable_key_rotation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_key_rotation_request) =
    Smaws_Lib.Direct.call context operation request
end

module Encrypt = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : encrypt_request) -> [])
      ~input_serializer:(fun (request : encrypt_request) ->
        Json_serializers.encrypt_request_to_yojson request)
      ~shape_name:"TrentService.Encrypt" ~service
      ~output_deserializer:Json_deserializers.encrypt_response_of_yojson ~error_deserializer

  let request context (request : encrypt_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : encrypt_request) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateDataKey = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : generate_data_key_request) -> [])
      ~input_serializer:(fun (request : generate_data_key_request) ->
        Json_serializers.generate_data_key_request_to_yojson request)
      ~shape_name:"TrentService.GenerateDataKey" ~service
      ~output_deserializer:Json_deserializers.generate_data_key_response_of_yojson
      ~error_deserializer

  let request context (request : generate_data_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_data_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateDataKeyPair = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : generate_data_key_pair_request) -> [])
      ~input_serializer:(fun (request : generate_data_key_pair_request) ->
        Json_serializers.generate_data_key_pair_request_to_yojson request)
      ~shape_name:"TrentService.GenerateDataKeyPair" ~service
      ~output_deserializer:Json_deserializers.generate_data_key_pair_response_of_yojson
      ~error_deserializer

  let request context (request : generate_data_key_pair_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_data_key_pair_request) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateDataKeyPairWithoutPlaintext = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : generate_data_key_pair_without_plaintext_request) -> [])
      ~input_serializer:(fun (request : generate_data_key_pair_without_plaintext_request) ->
        Json_serializers.generate_data_key_pair_without_plaintext_request_to_yojson request)
      ~shape_name:"TrentService.GenerateDataKeyPairWithoutPlaintext" ~service
      ~output_deserializer:
        Json_deserializers.generate_data_key_pair_without_plaintext_response_of_yojson
      ~error_deserializer

  let request context (request : generate_data_key_pair_without_plaintext_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_data_key_pair_without_plaintext_request) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateDataKeyWithoutPlaintext = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : generate_data_key_without_plaintext_request) -> [])
      ~input_serializer:(fun (request : generate_data_key_without_plaintext_request) ->
        Json_serializers.generate_data_key_without_plaintext_request_to_yojson request)
      ~shape_name:"TrentService.GenerateDataKeyWithoutPlaintext" ~service
      ~output_deserializer:Json_deserializers.generate_data_key_without_plaintext_response_of_yojson
      ~error_deserializer

  let request context (request : generate_data_key_without_plaintext_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_data_key_without_plaintext_request) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateMac = struct
  let error_to_string = function
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : generate_mac_request) -> [])
      ~input_serializer:(fun (request : generate_mac_request) ->
        Json_serializers.generate_mac_request_to_yojson request)
      ~shape_name:"TrentService.GenerateMac" ~service
      ~output_deserializer:Json_deserializers.generate_mac_response_of_yojson ~error_deserializer

  let request context (request : generate_mac_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_mac_request) =
    Smaws_Lib.Direct.call context operation request
end

module GenerateRandom = struct
  let error_to_string = function
    | `CustomKeyStoreInvalidStateException _ ->
        "com.amazonaws.kms#CustomKeyStoreInvalidStateException"
    | `CustomKeyStoreNotFoundException _ -> "com.amazonaws.kms#CustomKeyStoreNotFoundException"
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CustomKeyStoreInvalidStateException" ->
          `CustomKeyStoreInvalidStateException
            (Json_deserializers.custom_key_store_invalid_state_exception_of_yojson tree path)
      | _, "CustomKeyStoreNotFoundException" ->
          `CustomKeyStoreNotFoundException
            (Json_deserializers.custom_key_store_not_found_exception_of_yojson tree path)
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : generate_random_request) -> [])
      ~input_serializer:(fun (request : generate_random_request) ->
        Json_serializers.generate_random_request_to_yojson request)
      ~shape_name:"TrentService.GenerateRandom" ~service
      ~output_deserializer:Json_deserializers.generate_random_response_of_yojson ~error_deserializer

  let request context (request : generate_random_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : generate_random_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetKeyLastUsage = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_key_last_usage_request) -> [])
      ~input_serializer:(fun (request : get_key_last_usage_request) ->
        Json_serializers.get_key_last_usage_request_to_yojson request)
      ~shape_name:"TrentService.GetKeyLastUsage" ~service
      ~output_deserializer:Json_deserializers.get_key_last_usage_response_of_yojson
      ~error_deserializer

  let request context (request : get_key_last_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_key_last_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetKeyPolicy = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_key_policy_request) -> [])
      ~input_serializer:(fun (request : get_key_policy_request) ->
        Json_serializers.get_key_policy_request_to_yojson request)
      ~shape_name:"TrentService.GetKeyPolicy" ~service
      ~output_deserializer:Json_deserializers.get_key_policy_response_of_yojson ~error_deserializer

  let request context (request : get_key_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_key_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetKeyRotationStatus = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_key_rotation_status_request) -> [])
      ~input_serializer:(fun (request : get_key_rotation_status_request) ->
        Json_serializers.get_key_rotation_status_request_to_yojson request)
      ~shape_name:"TrentService.GetKeyRotationStatus" ~service
      ~output_deserializer:Json_deserializers.get_key_rotation_status_response_of_yojson
      ~error_deserializer

  let request context (request : get_key_rotation_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_key_rotation_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetParametersForImport = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_parameters_for_import_request) -> [])
      ~input_serializer:(fun (request : get_parameters_for_import_request) ->
        Json_serializers.get_parameters_for_import_request_to_yojson request)
      ~shape_name:"TrentService.GetParametersForImport" ~service
      ~output_deserializer:Json_deserializers.get_parameters_for_import_response_of_yojson
      ~error_deserializer

  let request context (request : get_parameters_for_import_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_parameters_for_import_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPublicKey = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : get_public_key_request) -> [])
      ~input_serializer:(fun (request : get_public_key_request) ->
        Json_serializers.get_public_key_request_to_yojson request)
      ~shape_name:"TrentService.GetPublicKey" ~service
      ~output_deserializer:Json_deserializers.get_public_key_response_of_yojson ~error_deserializer

  let request context (request : get_public_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_public_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportKeyMaterial = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `ExpiredImportTokenException _ -> "com.amazonaws.kms#ExpiredImportTokenException"
    | `IncorrectKeyMaterialException _ -> "com.amazonaws.kms#IncorrectKeyMaterialException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `InvalidCiphertextException _ -> "com.amazonaws.kms#InvalidCiphertextException"
    | `InvalidImportTokenException _ -> "com.amazonaws.kms#InvalidImportTokenException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "ExpiredImportTokenException" ->
          `ExpiredImportTokenException
            (Json_deserializers.expired_import_token_exception_of_yojson tree path)
      | _, "IncorrectKeyMaterialException" ->
          `IncorrectKeyMaterialException
            (Json_deserializers.incorrect_key_material_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidCiphertextException" ->
          `InvalidCiphertextException
            (Json_deserializers.invalid_ciphertext_exception_of_yojson tree path)
      | _, "InvalidImportTokenException" ->
          `InvalidImportTokenException
            (Json_deserializers.invalid_import_token_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : import_key_material_request) -> [])
      ~input_serializer:(fun (request : import_key_material_request) ->
        Json_serializers.import_key_material_request_to_yojson request)
      ~shape_name:"TrentService.ImportKeyMaterial" ~service
      ~output_deserializer:Json_deserializers.import_key_material_response_of_yojson
      ~error_deserializer

  let request context (request : import_key_material_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_key_material_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAliases = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `InvalidMarkerException _ -> "com.amazonaws.kms#InvalidMarkerException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidMarkerException" ->
          `InvalidMarkerException (Json_deserializers.invalid_marker_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_aliases_request) -> [])
      ~input_serializer:(fun (request : list_aliases_request) ->
        Json_serializers.list_aliases_request_to_yojson request)
      ~shape_name:"TrentService.ListAliases" ~service
      ~output_deserializer:Json_deserializers.list_aliases_response_of_yojson ~error_deserializer

  let request context (request : list_aliases_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_aliases_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_aliases_request) (output : list_aliases_response) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_aliases_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_aliases_response) =
    match output.aliases with Some items -> items | None -> []
end

module ListGrants = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `InvalidGrantIdException _ -> "com.amazonaws.kms#InvalidGrantIdException"
    | `InvalidMarkerException _ -> "com.amazonaws.kms#InvalidMarkerException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidGrantIdException" ->
          `InvalidGrantIdException
            (Json_deserializers.invalid_grant_id_exception_of_yojson tree path)
      | _, "InvalidMarkerException" ->
          `InvalidMarkerException (Json_deserializers.invalid_marker_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_grants_request) -> [])
      ~input_serializer:(fun (request : list_grants_request) ->
        Json_serializers.list_grants_request_to_yojson request)
      ~shape_name:"TrentService.ListGrants" ~service
      ~output_deserializer:Json_deserializers.list_grants_response_of_yojson ~error_deserializer

  let request context (request : list_grants_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_grants_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_grants_request) (output : list_grants_response) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_grants_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_grants_response) =
    match output.grants with Some items -> items | None -> []
end

module ListKeyPolicies = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_key_policies_request) -> [])
      ~input_serializer:(fun (request : list_key_policies_request) ->
        Json_serializers.list_key_policies_request_to_yojson request)
      ~shape_name:"TrentService.ListKeyPolicies" ~service
      ~output_deserializer:Json_deserializers.list_key_policies_response_of_yojson
      ~error_deserializer

  let request context (request : list_key_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_key_policies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_key_policies_request) (output : list_key_policies_response) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_key_policies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_key_policies_response) =
    match output.policy_names with Some items -> items | None -> []
end

module ListKeyRotations = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `InvalidMarkerException _ -> "com.amazonaws.kms#InvalidMarkerException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidMarkerException" ->
          `InvalidMarkerException (Json_deserializers.invalid_marker_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_key_rotations_request) -> [])
      ~input_serializer:(fun (request : list_key_rotations_request) ->
        Json_serializers.list_key_rotations_request_to_yojson request)
      ~shape_name:"TrentService.ListKeyRotations" ~service
      ~output_deserializer:Json_deserializers.list_key_rotations_response_of_yojson
      ~error_deserializer

  let request context (request : list_key_rotations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_key_rotations_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_key_rotations_request) (output : list_key_rotations_response) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_key_rotations_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_key_rotations_response) =
    match output.rotations with Some items -> items | None -> []
end

module ListKeys = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidMarkerException _ -> "com.amazonaws.kms#InvalidMarkerException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidMarkerException" ->
          `InvalidMarkerException (Json_deserializers.invalid_marker_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_keys_request) -> [])
      ~input_serializer:(fun (request : list_keys_request) ->
        Json_serializers.list_keys_request_to_yojson request)
      ~shape_name:"TrentService.ListKeys" ~service
      ~output_deserializer:Json_deserializers.list_keys_response_of_yojson ~error_deserializer

  let request context (request : list_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_keys_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_keys_request) (output : list_keys_response) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_keys_request) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_keys_response) =
    match output.keys with Some items -> items | None -> []
end

module ListResourceTags = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `InvalidMarkerException _ -> "com.amazonaws.kms#InvalidMarkerException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidMarkerException" ->
          `InvalidMarkerException (Json_deserializers.invalid_marker_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_resource_tags_request) -> [])
      ~input_serializer:(fun (request : list_resource_tags_request) ->
        Json_serializers.list_resource_tags_request_to_yojson request)
      ~shape_name:"TrentService.ListResourceTags" ~service
      ~output_deserializer:Json_deserializers.list_resource_tags_response_of_yojson
      ~error_deserializer

  let request context (request : list_resource_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_resource_tags_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_resource_tags_request) (output : list_resource_tags_response) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_resource_tags_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_resource_tags_response) =
    match output.tags with Some items -> items | None -> []
end

module ListRetirableGrants = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `InvalidMarkerException _ -> "com.amazonaws.kms#InvalidMarkerException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidMarkerException" ->
          `InvalidMarkerException (Json_deserializers.invalid_marker_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_retirable_grants_request) -> [])
      ~input_serializer:(fun (request : list_retirable_grants_request) ->
        Json_serializers.list_retirable_grants_request_to_yojson request)
      ~shape_name:"TrentService.ListRetirableGrants" ~service
      ~output_deserializer:Json_deserializers.list_grants_response_of_yojson ~error_deserializer

  let request context (request : list_retirable_grants_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_retirable_grants_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_retirable_grants_request) (output : list_grants_response) ->
          match output.next_marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : list_retirable_grants_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_grants_response) =
    match output.grants with Some items -> items | None -> []
end

module PutKeyPolicy = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.kms#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.kms#MalformedPolicyDocumentException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MalformedPolicyDocumentException" ->
          `MalformedPolicyDocumentException
            (Json_deserializers.malformed_policy_document_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : put_key_policy_request) -> [])
      ~input_serializer:(fun (request : put_key_policy_request) ->
        Json_serializers.put_key_policy_request_to_yojson request)
      ~shape_name:"TrentService.PutKeyPolicy" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : put_key_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : put_key_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReEncrypt = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `IncorrectKeyException _ -> "com.amazonaws.kms#IncorrectKeyException"
    | `InvalidCiphertextException _ -> "com.amazonaws.kms#InvalidCiphertextException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "IncorrectKeyException" ->
          `IncorrectKeyException (Json_deserializers.incorrect_key_exception_of_yojson tree path)
      | _, "InvalidCiphertextException" ->
          `InvalidCiphertextException
            (Json_deserializers.invalid_ciphertext_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : re_encrypt_request) -> [])
      ~input_serializer:(fun (request : re_encrypt_request) ->
        Json_serializers.re_encrypt_request_to_yojson request)
      ~shape_name:"TrentService.ReEncrypt" ~service
      ~output_deserializer:Json_deserializers.re_encrypt_response_of_yojson ~error_deserializer

  let request context (request : re_encrypt_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : re_encrypt_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReplicateKey = struct
  let error_to_string = function
    | `AlreadyExistsException _ -> "com.amazonaws.kms#AlreadyExistsException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.kms#LimitExceededException"
    | `MalformedPolicyDocumentException _ -> "com.amazonaws.kms#MalformedPolicyDocumentException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `TagException _ -> "com.amazonaws.kms#TagException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AlreadyExistsException" ->
          `AlreadyExistsException (Json_deserializers.already_exists_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "MalformedPolicyDocumentException" ->
          `MalformedPolicyDocumentException
            (Json_deserializers.malformed_policy_document_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "TagException" -> `TagException (Json_deserializers.tag_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : replicate_key_request) -> [])
      ~input_serializer:(fun (request : replicate_key_request) ->
        Json_serializers.replicate_key_request_to_yojson request)
      ~shape_name:"TrentService.ReplicateKey" ~service
      ~output_deserializer:Json_deserializers.replicate_key_response_of_yojson ~error_deserializer

  let request context (request : replicate_key_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : replicate_key_request) =
    Smaws_Lib.Direct.call context operation request
end

module RetireGrant = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `InvalidGrantIdException _ -> "com.amazonaws.kms#InvalidGrantIdException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidGrantIdException" ->
          `InvalidGrantIdException
            (Json_deserializers.invalid_grant_id_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : retire_grant_request) -> [])
      ~input_serializer:(fun (request : retire_grant_request) ->
        Json_serializers.retire_grant_request_to_yojson request)
      ~shape_name:"TrentService.RetireGrant" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : retire_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : retire_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeGrant = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `InvalidGrantIdException _ -> "com.amazonaws.kms#InvalidGrantIdException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "InvalidGrantIdException" ->
          `InvalidGrantIdException
            (Json_deserializers.invalid_grant_id_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : revoke_grant_request) -> [])
      ~input_serializer:(fun (request : revoke_grant_request) ->
        Json_serializers.revoke_grant_request_to_yojson request)
      ~shape_name:"TrentService.RevokeGrant" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : revoke_grant_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_grant_request) =
    Smaws_Lib.Direct.call context operation request
end

module RotateKeyOnDemand = struct
  let error_to_string = function
    | `ConflictException _ -> "com.amazonaws.kms#ConflictException"
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.kms#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : rotate_key_on_demand_request) -> [])
      ~input_serializer:(fun (request : rotate_key_on_demand_request) ->
        Json_serializers.rotate_key_on_demand_request_to_yojson request)
      ~shape_name:"TrentService.RotateKeyOnDemand" ~service
      ~output_deserializer:Json_deserializers.rotate_key_on_demand_response_of_yojson
      ~error_deserializer

  let request context (request : rotate_key_on_demand_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rotate_key_on_demand_request) =
    Smaws_Lib.Direct.call context operation request
end

module ScheduleKeyDeletion = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : schedule_key_deletion_request) -> [])
      ~input_serializer:(fun (request : schedule_key_deletion_request) ->
        Json_serializers.schedule_key_deletion_request_to_yojson request)
      ~shape_name:"TrentService.ScheduleKeyDeletion" ~service
      ~output_deserializer:Json_deserializers.schedule_key_deletion_response_of_yojson
      ~error_deserializer

  let request context (request : schedule_key_deletion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : schedule_key_deletion_request) =
    Smaws_Lib.Direct.call context operation request
end

module Sign = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : sign_request) -> [])
      ~input_serializer:(fun (request : sign_request) ->
        Json_serializers.sign_request_to_yojson request)
      ~shape_name:"TrentService.Sign" ~service
      ~output_deserializer:Json_deserializers.sign_response_of_yojson ~error_deserializer

  let request context (request : sign_request) = Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : sign_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.kms#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `TagException _ -> "com.amazonaws.kms#TagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "LimitExceededException" ->
          `LimitExceededException (Json_deserializers.limit_exceeded_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "TagException" -> `TagException (Json_deserializers.tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"TrentService.TagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  let error_to_string = function
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `TagException _ -> "com.amazonaws.kms#TagException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "TagException" -> `TagException (Json_deserializers.tag_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"TrentService.UntagResource" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAlias = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `LimitExceededException _ -> "com.amazonaws.kms#LimitExceededException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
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
      ~endpoint_params:(fun (_ : update_alias_request) -> [])
      ~input_serializer:(fun (request : update_alias_request) ->
        Json_serializers.update_alias_request_to_yojson request)
      ~shape_name:"TrentService.UpdateAlias" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_alias_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_alias_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCustomKeyStore = struct
  let error_to_string = function
    | `CloudHsmClusterInvalidConfigurationException _ ->
        "com.amazonaws.kms#CloudHsmClusterInvalidConfigurationException"
    | `CloudHsmClusterNotActiveException _ -> "com.amazonaws.kms#CloudHsmClusterNotActiveException"
    | `CloudHsmClusterNotFoundException _ -> "com.amazonaws.kms#CloudHsmClusterNotFoundException"
    | `CloudHsmClusterNotRelatedException _ ->
        "com.amazonaws.kms#CloudHsmClusterNotRelatedException"
    | `CustomKeyStoreInvalidStateException _ ->
        "com.amazonaws.kms#CustomKeyStoreInvalidStateException"
    | `CustomKeyStoreNameInUseException _ -> "com.amazonaws.kms#CustomKeyStoreNameInUseException"
    | `CustomKeyStoreNotFoundException _ -> "com.amazonaws.kms#CustomKeyStoreNotFoundException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `XksProxyIncorrectAuthenticationCredentialException _ ->
        "com.amazonaws.kms#XksProxyIncorrectAuthenticationCredentialException"
    | `XksProxyInvalidConfigurationException _ ->
        "com.amazonaws.kms#XksProxyInvalidConfigurationException"
    | `XksProxyInvalidResponseException _ -> "com.amazonaws.kms#XksProxyInvalidResponseException"
    | `XksProxyUriEndpointInUseException _ -> "com.amazonaws.kms#XksProxyUriEndpointInUseException"
    | `XksProxyUriInUseException _ -> "com.amazonaws.kms#XksProxyUriInUseException"
    | `XksProxyUriUnreachableException _ -> "com.amazonaws.kms#XksProxyUriUnreachableException"
    | `XksProxyVpcEndpointServiceInUseException _ ->
        "com.amazonaws.kms#XksProxyVpcEndpointServiceInUseException"
    | `XksProxyVpcEndpointServiceInvalidConfigurationException _ ->
        "com.amazonaws.kms#XksProxyVpcEndpointServiceInvalidConfigurationException"
    | `XksProxyVpcEndpointServiceNotFoundException _ ->
        "com.amazonaws.kms#XksProxyVpcEndpointServiceNotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "CloudHsmClusterInvalidConfigurationException" ->
          `CloudHsmClusterInvalidConfigurationException
            (Json_deserializers.cloud_hsm_cluster_invalid_configuration_exception_of_yojson tree
               path)
      | _, "CloudHsmClusterNotActiveException" ->
          `CloudHsmClusterNotActiveException
            (Json_deserializers.cloud_hsm_cluster_not_active_exception_of_yojson tree path)
      | _, "CloudHsmClusterNotFoundException" ->
          `CloudHsmClusterNotFoundException
            (Json_deserializers.cloud_hsm_cluster_not_found_exception_of_yojson tree path)
      | _, "CloudHsmClusterNotRelatedException" ->
          `CloudHsmClusterNotRelatedException
            (Json_deserializers.cloud_hsm_cluster_not_related_exception_of_yojson tree path)
      | _, "CustomKeyStoreInvalidStateException" ->
          `CustomKeyStoreInvalidStateException
            (Json_deserializers.custom_key_store_invalid_state_exception_of_yojson tree path)
      | _, "CustomKeyStoreNameInUseException" ->
          `CustomKeyStoreNameInUseException
            (Json_deserializers.custom_key_store_name_in_use_exception_of_yojson tree path)
      | _, "CustomKeyStoreNotFoundException" ->
          `CustomKeyStoreNotFoundException
            (Json_deserializers.custom_key_store_not_found_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "XksProxyIncorrectAuthenticationCredentialException" ->
          `XksProxyIncorrectAuthenticationCredentialException
            (Json_deserializers.xks_proxy_incorrect_authentication_credential_exception_of_yojson
               tree path)
      | _, "XksProxyInvalidConfigurationException" ->
          `XksProxyInvalidConfigurationException
            (Json_deserializers.xks_proxy_invalid_configuration_exception_of_yojson tree path)
      | _, "XksProxyInvalidResponseException" ->
          `XksProxyInvalidResponseException
            (Json_deserializers.xks_proxy_invalid_response_exception_of_yojson tree path)
      | _, "XksProxyUriEndpointInUseException" ->
          `XksProxyUriEndpointInUseException
            (Json_deserializers.xks_proxy_uri_endpoint_in_use_exception_of_yojson tree path)
      | _, "XksProxyUriInUseException" ->
          `XksProxyUriInUseException
            (Json_deserializers.xks_proxy_uri_in_use_exception_of_yojson tree path)
      | _, "XksProxyUriUnreachableException" ->
          `XksProxyUriUnreachableException
            (Json_deserializers.xks_proxy_uri_unreachable_exception_of_yojson tree path)
      | _, "XksProxyVpcEndpointServiceInUseException" ->
          `XksProxyVpcEndpointServiceInUseException
            (Json_deserializers.xks_proxy_vpc_endpoint_service_in_use_exception_of_yojson tree path)
      | _, "XksProxyVpcEndpointServiceInvalidConfigurationException" ->
          `XksProxyVpcEndpointServiceInvalidConfigurationException
            (Json_deserializers
             .xks_proxy_vpc_endpoint_service_invalid_configuration_exception_of_yojson tree path)
      | _, "XksProxyVpcEndpointServiceNotFoundException" ->
          `XksProxyVpcEndpointServiceNotFoundException
            (Json_deserializers.xks_proxy_vpc_endpoint_service_not_found_exception_of_yojson tree
               path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_custom_key_store_request) -> [])
      ~input_serializer:(fun (request : update_custom_key_store_request) ->
        Json_serializers.update_custom_key_store_request_to_yojson request)
      ~shape_name:"TrentService.UpdateCustomKeyStore" ~service
      ~output_deserializer:Json_deserializers.update_custom_key_store_response_of_yojson
      ~error_deserializer

  let request context (request : update_custom_key_store_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_custom_key_store_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateKeyDescription = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_key_description_request) -> [])
      ~input_serializer:(fun (request : update_key_description_request) ->
        Json_serializers.update_key_description_request_to_yojson request)
      ~shape_name:"TrentService.UpdateKeyDescription" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_key_description_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_key_description_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdatePrimaryRegion = struct
  let error_to_string = function
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `InvalidArnException _ -> "com.amazonaws.kms#InvalidArnException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | `UnsupportedOperationException _ -> "com.amazonaws.kms#UnsupportedOperationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "InvalidArnException" ->
          `InvalidArnException (Json_deserializers.invalid_arn_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _, "UnsupportedOperationException" ->
          `UnsupportedOperationException
            (Json_deserializers.unsupported_operation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_primary_region_request) -> [])
      ~input_serializer:(fun (request : update_primary_region_request) ->
        Json_serializers.update_primary_region_request_to_yojson request)
      ~shape_name:"TrentService.UpdatePrimaryRegion" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Json_deserializers.unit__of_yojson
      ~error_deserializer

  let request context (request : update_primary_region_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_primary_region_request) =
    Smaws_Lib.Direct.call context operation request
end

module Verify = struct
  let error_to_string = function
    | `DependencyTimeoutException _ -> "com.amazonaws.kms#DependencyTimeoutException"
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidSignatureException _ -> "com.amazonaws.kms#KMSInvalidSignatureException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DependencyTimeoutException" ->
          `DependencyTimeoutException
            (Json_deserializers.dependency_timeout_exception_of_yojson tree path)
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidSignatureException" ->
          `KMSInvalidSignatureException
            (Json_deserializers.kms_invalid_signature_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : verify_request) -> [])
      ~input_serializer:(fun (request : verify_request) ->
        Json_serializers.verify_request_to_yojson request)
      ~shape_name:"TrentService.Verify" ~service
      ~output_deserializer:Json_deserializers.verify_response_of_yojson ~error_deserializer

  let request context (request : verify_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_request) =
    Smaws_Lib.Direct.call context operation request
end

module VerifyMac = struct
  let error_to_string = function
    | `DisabledException _ -> "com.amazonaws.kms#DisabledException"
    | `DryRunOperationException _ -> "com.amazonaws.kms#DryRunOperationException"
    | `InvalidGrantTokenException _ -> "com.amazonaws.kms#InvalidGrantTokenException"
    | `InvalidKeyUsageException _ -> "com.amazonaws.kms#InvalidKeyUsageException"
    | `KeyUnavailableException _ -> "com.amazonaws.kms#KeyUnavailableException"
    | `KMSInternalException _ -> "com.amazonaws.kms#KMSInternalException"
    | `KMSInvalidMacException _ -> "com.amazonaws.kms#KMSInvalidMacException"
    | `KMSInvalidStateException _ -> "com.amazonaws.kms#KMSInvalidStateException"
    | `NotFoundException _ -> "com.amazonaws.kms#NotFoundException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "DisabledException" ->
          `DisabledException (Json_deserializers.disabled_exception_of_yojson tree path)
      | _, "DryRunOperationException" ->
          `DryRunOperationException
            (Json_deserializers.dry_run_operation_exception_of_yojson tree path)
      | _, "InvalidGrantTokenException" ->
          `InvalidGrantTokenException
            (Json_deserializers.invalid_grant_token_exception_of_yojson tree path)
      | _, "InvalidKeyUsageException" ->
          `InvalidKeyUsageException
            (Json_deserializers.invalid_key_usage_exception_of_yojson tree path)
      | _, "KeyUnavailableException" ->
          `KeyUnavailableException
            (Json_deserializers.key_unavailable_exception_of_yojson tree path)
      | _, "KMSInternalException" ->
          `KMSInternalException (Json_deserializers.kms_internal_exception_of_yojson tree path)
      | _, "KMSInvalidMacException" ->
          `KMSInvalidMacException (Json_deserializers.kms_invalid_mac_exception_of_yojson tree path)
      | _, "KMSInvalidStateException" ->
          `KMSInvalidStateException
            (Json_deserializers.kms_invalid_state_exception_of_yojson tree path)
      | _, "NotFoundException" ->
          `NotFoundException (Json_deserializers.not_found_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : verify_mac_request) -> [])
      ~input_serializer:(fun (request : verify_mac_request) ->
        Json_serializers.verify_mac_request_to_yojson request)
      ~shape_name:"TrentService.VerifyMac" ~service
      ~output_deserializer:Json_deserializers.verify_mac_response_of_yojson ~error_deserializer

  let request context (request : verify_mac_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : verify_mac_request) =
    Smaws_Lib.Direct.call context operation request
end
