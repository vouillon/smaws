open Smaws_Lib.Json.DeserializeHelpers
open Types

let error_message_type_of_yojson = string_of_yojson

let xks_proxy_vpc_endpoint_service_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_proxy_vpc_endpoint_service_not_found_exception)

let xks_proxy_vpc_endpoint_service_name_type_of_yojson = string_of_yojson

let xks_proxy_vpc_endpoint_service_invalid_configuration_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_proxy_vpc_endpoint_service_invalid_configuration_exception)

let xks_proxy_vpc_endpoint_service_in_use_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_proxy_vpc_endpoint_service_in_use_exception)

let xks_proxy_uri_unreachable_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_proxy_uri_unreachable_exception)

let xks_proxy_uri_path_type_of_yojson = string_of_yojson

let xks_proxy_uri_in_use_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_proxy_uri_in_use_exception)

let xks_proxy_uri_endpoint_type_of_yojson = string_of_yojson

let xks_proxy_uri_endpoint_in_use_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_proxy_uri_endpoint_in_use_exception)

let xks_proxy_invalid_response_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_proxy_invalid_response_exception)

let xks_proxy_invalid_configuration_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_proxy_invalid_configuration_exception)

let xks_proxy_incorrect_authentication_credential_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_proxy_incorrect_authentication_credential_exception)

let xks_proxy_connectivity_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "VPC_ENDPOINT_SERVICE" -> VPC_ENDPOINT_SERVICE
    | `String "PUBLIC_ENDPOINT" -> PUBLIC_ENDPOINT
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "XksProxyConnectivityType")
     : xks_proxy_connectivity_type)
    : xks_proxy_connectivity_type)

let xks_proxy_authentication_access_key_id_type_of_yojson = string_of_yojson
let account_id_type_of_yojson = string_of_yojson

let xks_proxy_configuration_type_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     vpc_endpoint_service_owner =
       option_of_yojson
         (value_for_key account_id_type_of_yojson "VpcEndpointServiceOwner")
         _list path;
     vpc_endpoint_service_name =
       option_of_yojson
         (value_for_key xks_proxy_vpc_endpoint_service_name_type_of_yojson "VpcEndpointServiceName")
         _list path;
     uri_path =
       option_of_yojson (value_for_key xks_proxy_uri_path_type_of_yojson "UriPath") _list path;
     uri_endpoint =
       option_of_yojson
         (value_for_key xks_proxy_uri_endpoint_type_of_yojson "UriEndpoint")
         _list path;
     access_key_id =
       option_of_yojson
         (value_for_key xks_proxy_authentication_access_key_id_type_of_yojson "AccessKeyId")
         _list path;
     connectivity =
       option_of_yojson
         (value_for_key xks_proxy_connectivity_type_of_yojson "Connectivity")
         _list path;
   }
    : xks_proxy_configuration_type)

let xks_key_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_key_not_found_exception)

let xks_key_invalid_configuration_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_key_invalid_configuration_exception)

let xks_key_id_type_of_yojson = string_of_yojson

let xks_key_configuration_type_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ id = option_of_yojson (value_for_key xks_key_id_type_of_yojson "Id") _list path }
    : xks_key_configuration_type)

let xks_key_already_in_use_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : xks_key_already_in_use_exception)

let key_id_type_of_yojson = string_of_yojson
let boolean_type_of_yojson = bool_of_yojson

let signing_algorithm_spec_of_yojson (tree : t) path =
  ((match tree with
    | `String "ED25519_PH_SHA_512" -> ED25519_PH_SHA_512
    | `String "ED25519_SHA_512" -> ED25519_SHA_512
    | `String "ML_DSA_SHAKE_256" -> ML_DSA_SHAKE_256
    | `String "SM2DSA" -> SM2DSA
    | `String "ECDSA_SHA_512" -> ECDSA_SHA_512
    | `String "ECDSA_SHA_384" -> ECDSA_SHA_384
    | `String "ECDSA_SHA_256" -> ECDSA_SHA_256
    | `String "RSASSA_PKCS1_V1_5_SHA_512" -> RSASSA_PKCS1_V1_5_SHA_512
    | `String "RSASSA_PKCS1_V1_5_SHA_384" -> RSASSA_PKCS1_V1_5_SHA_384
    | `String "RSASSA_PKCS1_V1_5_SHA_256" -> RSASSA_PKCS1_V1_5_SHA_256
    | `String "RSASSA_PSS_SHA_512" -> RSASSA_PSS_SHA_512
    | `String "RSASSA_PSS_SHA_384" -> RSASSA_PSS_SHA_384
    | `String "RSASSA_PSS_SHA_256" -> RSASSA_PSS_SHA_256
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "SigningAlgorithmSpec")
     : signing_algorithm_spec)
    : signing_algorithm_spec)

let verify_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     signing_algorithm =
       option_of_yojson
         (value_for_key signing_algorithm_spec_of_yojson "SigningAlgorithm")
         _list path;
     signature_valid =
       Some (value_for_key_or ~default:false boolean_type_of_yojson "SignatureValid" _list path);
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : verify_response)

let plaintext_type_of_yojson = blob_of_yojson
let ciphertext_type_of_yojson = blob_of_yojson
let grant_token_type_of_yojson = string_of_yojson
let nullable_boolean_type_of_yojson = bool_of_yojson

let mac_algorithm_spec_of_yojson (tree : t) path =
  ((match tree with
    | `String "HMAC_SHA_512" -> HMAC_SHA_512
    | `String "HMAC_SHA_384" -> HMAC_SHA_384
    | `String "HMAC_SHA_256" -> HMAC_SHA_256
    | `String "HMAC_SHA_224" -> HMAC_SHA_224
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "MacAlgorithmSpec")
     : mac_algorithm_spec)
    : mac_algorithm_spec)

let verify_mac_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     mac_algorithm =
       option_of_yojson (value_for_key mac_algorithm_spec_of_yojson "MacAlgorithm") _list path;
     mac_valid = Some (value_for_key_or ~default:false boolean_type_of_yojson "MacValid" _list path);
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : verify_mac_response)

let not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : not_found_exception)

let kms_invalid_state_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : kms_invalid_state_exception)

let kms_invalid_mac_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : kms_invalid_mac_exception)

let kms_internal_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : kms_internal_exception)

let key_unavailable_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : key_unavailable_exception)

let invalid_key_usage_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : invalid_key_usage_exception)

let invalid_grant_token_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : invalid_grant_token_exception)

let dry_run_operation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : dry_run_operation_exception)

let disabled_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : disabled_exception)

let kms_invalid_signature_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : kms_invalid_signature_exception)

let dependency_timeout_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : dependency_timeout_exception)

let region_type_of_yojson = string_of_yojson

let unsupported_operation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : unsupported_operation_exception)

let invalid_arn_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : invalid_arn_exception)

let description_type_of_yojson = string_of_yojson

let update_custom_key_store_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let custom_key_store_id_type_of_yojson = string_of_yojson
let custom_key_store_name_type_of_yojson = string_of_yojson
let cloud_hsm_cluster_id_type_of_yojson = string_of_yojson

let custom_key_store_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : custom_key_store_not_found_exception)

let custom_key_store_name_in_use_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : custom_key_store_name_in_use_exception)

let custom_key_store_invalid_state_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : custom_key_store_invalid_state_exception)

let cloud_hsm_cluster_not_related_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : cloud_hsm_cluster_not_related_exception)

let cloud_hsm_cluster_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : cloud_hsm_cluster_not_found_exception)

let cloud_hsm_cluster_not_active_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : cloud_hsm_cluster_not_active_exception)

let cloud_hsm_cluster_invalid_configuration_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : cloud_hsm_cluster_invalid_configuration_exception)

let alias_name_type_of_yojson = string_of_yojson

let limit_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : limit_exceeded_exception)

let tag_key_type_of_yojson = string_of_yojson

let tag_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : tag_exception)

let trust_anchor_certificate_type_of_yojson = string_of_yojson
let tag_value_type_of_yojson = string_of_yojson

let tag_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     tag_value = value_for_key_or ~default:"" tag_value_type_of_yojson "TagValue" _list path;
     tag_key = value_for_key_or ~default:"" tag_key_type_of_yojson "TagKey" _list path;
   }
    : tag)

let tag_list_of_yojson tree path = list_of_yojson tag_of_yojson tree path

let sign_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     signing_algorithm =
       option_of_yojson
         (value_for_key signing_algorithm_spec_of_yojson "SigningAlgorithm")
         _list path;
     signature = option_of_yojson (value_for_key ciphertext_type_of_yojson "Signature") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : sign_response)

let date_type_of_yojson = timestamp_epoch_seconds_of_yojson

let key_state_of_yojson (tree : t) path =
  ((match tree with
    | `String "Updating" -> Updating
    | `String "Unavailable" -> Unavailable
    | `String "PendingReplicaDeletion" -> PendingReplicaDeletion
    | `String "PendingImport" -> PendingImport
    | `String "PendingDeletion" -> PendingDeletion
    | `String "Disabled" -> Disabled
    | `String "Enabled" -> Enabled
    | `String "Creating" -> Creating
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyState")
     : key_state)
    : key_state)

let pending_window_in_days_type_of_yojson = int_of_yojson

let schedule_key_deletion_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     pending_window_in_days =
       option_of_yojson
         (value_for_key pending_window_in_days_type_of_yojson "PendingWindowInDays")
         _list path;
     key_state = option_of_yojson (value_for_key key_state_of_yojson "KeyState") _list path;
     deletion_date = option_of_yojson (value_for_key date_type_of_yojson "DeletionDate") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : schedule_key_deletion_response)

let conflict_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : conflict_exception)

let rotate_key_on_demand_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path }
    : rotate_key_on_demand_response)

let invalid_grant_id_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : invalid_grant_id_exception)

let grant_id_type_of_yojson = string_of_yojson

let malformed_policy_document_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : malformed_policy_document_exception)

let already_exists_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : already_exists_exception)

let aws_account_id_type_of_yojson = string_of_yojson
let arn_type_of_yojson = string_of_yojson

let key_usage_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "KEY_AGREEMENT" -> KEY_AGREEMENT
    | `String "GENERATE_VERIFY_MAC" -> GENERATE_VERIFY_MAC
    | `String "ENCRYPT_DECRYPT" -> ENCRYPT_DECRYPT
    | `String "SIGN_VERIFY" -> SIGN_VERIFY
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyUsageType")
     : key_usage_type)
    : key_usage_type)

let origin_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "EXTERNAL_KEY_STORE" -> EXTERNAL_KEY_STORE
    | `String "AWS_CLOUDHSM" -> AWS_CLOUDHSM
    | `String "EXTERNAL" -> EXTERNAL
    | `String "AWS_KMS" -> AWS_KMS
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "OriginType")
     : origin_type)
    : origin_type)

let expiration_model_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "KEY_MATERIAL_DOES_NOT_EXPIRE" -> KEY_MATERIAL_DOES_NOT_EXPIRE
    | `String "KEY_MATERIAL_EXPIRES" -> KEY_MATERIAL_EXPIRES
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ExpirationModelType")
     : expiration_model_type)
    : expiration_model_type)

let key_manager_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "CUSTOMER" -> CUSTOMER
    | `String "AWS" -> AWS
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyManagerType")
     : key_manager_type)
    : key_manager_type)

let customer_master_key_spec_of_yojson (tree : t) path =
  ((match tree with
    | `String "SM2" -> SM2
    | `String "HMAC_512" -> HMAC_512
    | `String "HMAC_384" -> HMAC_384
    | `String "HMAC_256" -> HMAC_256
    | `String "HMAC_224" -> HMAC_224
    | `String "SYMMETRIC_DEFAULT" -> SYMMETRIC_DEFAULT
    | `String "ECC_SECG_P256K1" -> ECC_SECG_P256K1
    | `String "ECC_NIST_P521" -> ECC_NIST_P521
    | `String "ECC_NIST_P384" -> ECC_NIST_P384
    | `String "ECC_NIST_P256" -> ECC_NIST_P256
    | `String "RSA_4096" -> RSA_4096
    | `String "RSA_3072" -> RSA_3072
    | `String "RSA_2048" -> RSA_2048
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "CustomerMasterKeySpec")
     : customer_master_key_spec)
    : customer_master_key_spec)

let key_spec_of_yojson (tree : t) path =
  ((match tree with
    | `String "ECC_NIST_EDWARDS25519" -> ECC_NIST_EDWARDS25519
    | `String "ML_DSA_87" -> ML_DSA_87
    | `String "ML_DSA_65" -> ML_DSA_65
    | `String "ML_DSA_44" -> ML_DSA_44
    | `String "SM2" -> SM2
    | `String "HMAC_512" -> HMAC_512
    | `String "HMAC_384" -> HMAC_384
    | `String "HMAC_256" -> HMAC_256
    | `String "HMAC_224" -> HMAC_224
    | `String "SYMMETRIC_DEFAULT" -> SYMMETRIC_DEFAULT
    | `String "ECC_SECG_P256K1" -> ECC_SECG_P256K1
    | `String "ECC_NIST_P521" -> ECC_NIST_P521
    | `String "ECC_NIST_P384" -> ECC_NIST_P384
    | `String "ECC_NIST_P256" -> ECC_NIST_P256
    | `String "RSA_4096" -> RSA_4096
    | `String "RSA_3072" -> RSA_3072
    | `String "RSA_2048" -> RSA_2048
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeySpec")
     : key_spec)
    : key_spec)

let encryption_algorithm_spec_of_yojson (tree : t) path =
  ((match tree with
    | `String "SM2PKE" -> SM2PKE
    | `String "RSAES_OAEP_SHA_256" -> RSAES_OAEP_SHA_256
    | `String "RSAES_OAEP_SHA_1" -> RSAES_OAEP_SHA_1
    | `String "SYMMETRIC_DEFAULT" -> SYMMETRIC_DEFAULT
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "EncryptionAlgorithmSpec")
     : encryption_algorithm_spec)
    : encryption_algorithm_spec)

let encryption_algorithm_spec_list_of_yojson tree path =
  list_of_yojson encryption_algorithm_spec_of_yojson tree path

let signing_algorithm_spec_list_of_yojson tree path =
  list_of_yojson signing_algorithm_spec_of_yojson tree path

let key_agreement_algorithm_spec_of_yojson (tree : t) path =
  ((match tree with
    | `String "ECDH" -> ECDH
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyAgreementAlgorithmSpec")
     : key_agreement_algorithm_spec)
    : key_agreement_algorithm_spec)

let key_agreement_algorithm_spec_list_of_yojson tree path =
  list_of_yojson key_agreement_algorithm_spec_of_yojson tree path

let multi_region_key_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "REPLICA" -> REPLICA
    | `String "PRIMARY" -> PRIMARY
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "MultiRegionKeyType")
     : multi_region_key_type)
    : multi_region_key_type)

let multi_region_key_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     region = option_of_yojson (value_for_key region_type_of_yojson "Region") _list path;
     arn = option_of_yojson (value_for_key arn_type_of_yojson "Arn") _list path;
   }
    : multi_region_key)

let multi_region_key_list_of_yojson tree path = list_of_yojson multi_region_key_of_yojson tree path

let multi_region_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     replica_keys =
       option_of_yojson (value_for_key multi_region_key_list_of_yojson "ReplicaKeys") _list path;
     primary_key =
       option_of_yojson (value_for_key multi_region_key_of_yojson "PrimaryKey") _list path;
     multi_region_key_type =
       option_of_yojson
         (value_for_key multi_region_key_type_of_yojson "MultiRegionKeyType")
         _list path;
   }
    : multi_region_configuration)

let mac_algorithm_spec_list_of_yojson tree path =
  list_of_yojson mac_algorithm_spec_of_yojson tree path

let backing_key_id_type_of_yojson = string_of_yojson

let key_metadata_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     current_key_material_id =
       option_of_yojson
         (value_for_key backing_key_id_type_of_yojson "CurrentKeyMaterialId")
         _list path;
     xks_key_configuration =
       option_of_yojson
         (value_for_key xks_key_configuration_type_of_yojson "XksKeyConfiguration")
         _list path;
     mac_algorithms =
       option_of_yojson (value_for_key mac_algorithm_spec_list_of_yojson "MacAlgorithms") _list path;
     pending_deletion_window_in_days =
       option_of_yojson
         (value_for_key pending_window_in_days_type_of_yojson "PendingDeletionWindowInDays")
         _list path;
     multi_region_configuration =
       option_of_yojson
         (value_for_key multi_region_configuration_of_yojson "MultiRegionConfiguration")
         _list path;
     multi_region =
       option_of_yojson (value_for_key nullable_boolean_type_of_yojson "MultiRegion") _list path;
     key_agreement_algorithms =
       option_of_yojson
         (value_for_key key_agreement_algorithm_spec_list_of_yojson "KeyAgreementAlgorithms")
         _list path;
     signing_algorithms =
       option_of_yojson
         (value_for_key signing_algorithm_spec_list_of_yojson "SigningAlgorithms")
         _list path;
     encryption_algorithms =
       option_of_yojson
         (value_for_key encryption_algorithm_spec_list_of_yojson "EncryptionAlgorithms")
         _list path;
     key_spec = option_of_yojson (value_for_key key_spec_of_yojson "KeySpec") _list path;
     customer_master_key_spec =
       option_of_yojson
         (value_for_key customer_master_key_spec_of_yojson "CustomerMasterKeySpec")
         _list path;
     key_manager =
       option_of_yojson (value_for_key key_manager_type_of_yojson "KeyManager") _list path;
     expiration_model =
       option_of_yojson (value_for_key expiration_model_type_of_yojson "ExpirationModel") _list path;
     cloud_hsm_cluster_id =
       option_of_yojson
         (value_for_key cloud_hsm_cluster_id_type_of_yojson "CloudHsmClusterId")
         _list path;
     custom_key_store_id =
       option_of_yojson
         (value_for_key custom_key_store_id_type_of_yojson "CustomKeyStoreId")
         _list path;
     origin = option_of_yojson (value_for_key origin_type_of_yojson "Origin") _list path;
     valid_to = option_of_yojson (value_for_key date_type_of_yojson "ValidTo") _list path;
     deletion_date = option_of_yojson (value_for_key date_type_of_yojson "DeletionDate") _list path;
     key_state = option_of_yojson (value_for_key key_state_of_yojson "KeyState") _list path;
     key_usage = option_of_yojson (value_for_key key_usage_type_of_yojson "KeyUsage") _list path;
     description =
       option_of_yojson (value_for_key description_type_of_yojson "Description") _list path;
     enabled = Some (value_for_key_or ~default:false boolean_type_of_yojson "Enabled" _list path);
     creation_date = option_of_yojson (value_for_key date_type_of_yojson "CreationDate") _list path;
     arn = option_of_yojson (value_for_key arn_type_of_yojson "Arn") _list path;
     key_id = value_for_key_or ~default:"" key_id_type_of_yojson "KeyId" _list path;
     aws_account_id =
       option_of_yojson (value_for_key aws_account_id_type_of_yojson "AWSAccountId") _list path;
   }
    : key_metadata)

let policy_type_of_yojson = string_of_yojson

let replicate_key_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     replica_tags = option_of_yojson (value_for_key tag_list_of_yojson "ReplicaTags") _list path;
     replica_policy =
       option_of_yojson (value_for_key policy_type_of_yojson "ReplicaPolicy") _list path;
     replica_key_metadata =
       option_of_yojson (value_for_key key_metadata_of_yojson "ReplicaKeyMetadata") _list path;
   }
    : replicate_key_response)

let invalid_ciphertext_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : invalid_ciphertext_exception)

let incorrect_key_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : incorrect_key_exception)

let re_encrypt_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     destination_key_material_id =
       option_of_yojson
         (value_for_key backing_key_id_type_of_yojson "DestinationKeyMaterialId")
         _list path;
     source_key_material_id =
       option_of_yojson
         (value_for_key backing_key_id_type_of_yojson "SourceKeyMaterialId")
         _list path;
     destination_encryption_algorithm =
       option_of_yojson
         (value_for_key encryption_algorithm_spec_of_yojson "DestinationEncryptionAlgorithm")
         _list path;
     source_encryption_algorithm =
       option_of_yojson
         (value_for_key encryption_algorithm_spec_of_yojson "SourceEncryptionAlgorithm")
         _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
     source_key_id = option_of_yojson (value_for_key key_id_type_of_yojson "SourceKeyId") _list path;
     ciphertext_blob =
       option_of_yojson (value_for_key ciphertext_type_of_yojson "CiphertextBlob") _list path;
   }
    : re_encrypt_response)

let encryption_context_value_of_yojson = string_of_yojson
let encryption_context_key_of_yojson = string_of_yojson

let encryption_context_type_of_yojson tree path =
  map_of_yojson encryption_context_key_of_yojson encryption_context_value_of_yojson tree path

let policy_name_type_of_yojson = string_of_yojson

let invalid_marker_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : invalid_marker_exception)

let grant_name_type_of_yojson = string_of_yojson
let principal_id_type_of_yojson = string_of_yojson

let grant_operation_of_yojson (tree : t) path =
  ((match tree with
    | `String "DeriveSharedSecret" -> DeriveSharedSecret
    | `String "VerifyMac" -> VerifyMac
    | `String "GenerateMac" -> GenerateMac
    | `String "GenerateDataKeyPairWithoutPlaintext" -> GenerateDataKeyPairWithoutPlaintext
    | `String "GenerateDataKeyPair" -> GenerateDataKeyPair
    | `String "DescribeKey" -> DescribeKey
    | `String "RetireGrant" -> RetireGrant
    | `String "CreateGrant" -> CreateGrant
    | `String "GetPublicKey" -> GetPublicKey
    | `String "Verify" -> Verify
    | `String "Sign" -> Sign
    | `String "ReEncryptTo" -> ReEncryptTo
    | `String "ReEncryptFrom" -> ReEncryptFrom
    | `String "GenerateDataKeyWithoutPlaintext" -> GenerateDataKeyWithoutPlaintext
    | `String "GenerateDataKey" -> GenerateDataKey
    | `String "Encrypt" -> Encrypt
    | `String "Decrypt" -> Decrypt
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "GrantOperation")
     : grant_operation)
    : grant_operation)

let grant_operation_list_of_yojson tree path = list_of_yojson grant_operation_of_yojson tree path
let grant_constraint_source_arn_type_of_yojson = string_of_yojson

let grant_constraints_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     source_arn =
       option_of_yojson
         (value_for_key grant_constraint_source_arn_type_of_yojson "SourceArn")
         _list path;
     encryption_context_equals =
       option_of_yojson
         (value_for_key encryption_context_type_of_yojson "EncryptionContextEquals")
         _list path;
     encryption_context_subset =
       option_of_yojson
         (value_for_key encryption_context_type_of_yojson "EncryptionContextSubset")
         _list path;
   }
    : grant_constraints)

let service_principal_type_of_yojson = string_of_yojson

let grant_list_entry_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     retiring_service_principal =
       option_of_yojson
         (value_for_key service_principal_type_of_yojson "RetiringServicePrincipal")
         _list path;
     grantee_service_principal =
       option_of_yojson
         (value_for_key service_principal_type_of_yojson "GranteeServicePrincipal")
         _list path;
     constraints =
       option_of_yojson (value_for_key grant_constraints_of_yojson "Constraints") _list path;
     operations =
       option_of_yojson (value_for_key grant_operation_list_of_yojson "Operations") _list path;
     issuing_account =
       option_of_yojson (value_for_key principal_id_type_of_yojson "IssuingAccount") _list path;
     retiring_principal =
       option_of_yojson (value_for_key principal_id_type_of_yojson "RetiringPrincipal") _list path;
     grantee_principal =
       option_of_yojson (value_for_key principal_id_type_of_yojson "GranteePrincipal") _list path;
     creation_date = option_of_yojson (value_for_key date_type_of_yojson "CreationDate") _list path;
     name = option_of_yojson (value_for_key grant_name_type_of_yojson "Name") _list path;
     grant_id = option_of_yojson (value_for_key grant_id_type_of_yojson "GrantId") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : grant_list_entry)

let grant_list_of_yojson tree path = list_of_yojson grant_list_entry_of_yojson tree path
let marker_type_of_yojson = string_of_yojson

let list_grants_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     truncated =
       Some (value_for_key_or ~default:false boolean_type_of_yojson "Truncated" _list path);
     next_marker = option_of_yojson (value_for_key marker_type_of_yojson "NextMarker") _list path;
     grants = option_of_yojson (value_for_key grant_list_of_yojson "Grants") _list path;
   }
    : list_grants_response)

let list_resource_tags_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     truncated =
       Some (value_for_key_or ~default:false boolean_type_of_yojson "Truncated" _list path);
     next_marker = option_of_yojson (value_for_key marker_type_of_yojson "NextMarker") _list path;
     tags = option_of_yojson (value_for_key tag_list_of_yojson "Tags") _list path;
   }
    : list_resource_tags_response)

let key_list_entry_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_arn = option_of_yojson (value_for_key arn_type_of_yojson "KeyArn") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : key_list_entry)

let key_list_of_yojson tree path = list_of_yojson key_list_entry_of_yojson tree path

let list_keys_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     truncated =
       Some (value_for_key_or ~default:false boolean_type_of_yojson "Truncated" _list path);
     next_marker = option_of_yojson (value_for_key marker_type_of_yojson "NextMarker") _list path;
     keys = option_of_yojson (value_for_key key_list_of_yojson "Keys") _list path;
   }
    : list_keys_response)

let key_material_description_type_of_yojson = string_of_yojson

let import_state_of_yojson (tree : t) path =
  ((match tree with
    | `String "PENDING_IMPORT" -> PENDING_IMPORT
    | `String "IMPORTED" -> IMPORTED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ImportState")
     : import_state)
    : import_state)

let key_material_state_of_yojson (tree : t) path =
  ((match tree with
    | `String "PENDING_MULTI_REGION_IMPORT_AND_ROTATION" -> PENDING_MULTI_REGION_IMPORT_AND_ROTATION
    | `String "PENDING_ROTATION" -> PENDING_ROTATION
    | `String "CURRENT" -> CURRENT
    | `String "NON_CURRENT" -> NON_CURRENT
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyMaterialState")
     : key_material_state)
    : key_material_state)

let rotation_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "ON_DEMAND" -> ON_DEMAND
    | `String "AUTOMATIC" -> AUTOMATIC
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "RotationType")
     : rotation_type)
    : rotation_type)

let rotations_list_entry_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     rotation_type =
       option_of_yojson (value_for_key rotation_type_of_yojson "RotationType") _list path;
     rotation_date = option_of_yojson (value_for_key date_type_of_yojson "RotationDate") _list path;
     valid_to = option_of_yojson (value_for_key date_type_of_yojson "ValidTo") _list path;
     expiration_model =
       option_of_yojson (value_for_key expiration_model_type_of_yojson "ExpirationModel") _list path;
     key_material_state =
       option_of_yojson (value_for_key key_material_state_of_yojson "KeyMaterialState") _list path;
     import_state = option_of_yojson (value_for_key import_state_of_yojson "ImportState") _list path;
     key_material_description =
       option_of_yojson
         (value_for_key key_material_description_type_of_yojson "KeyMaterialDescription")
         _list path;
     key_material_id =
       option_of_yojson (value_for_key backing_key_id_type_of_yojson "KeyMaterialId") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : rotations_list_entry)

let rotations_list_of_yojson tree path = list_of_yojson rotations_list_entry_of_yojson tree path

let list_key_rotations_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     truncated =
       Some (value_for_key_or ~default:false boolean_type_of_yojson "Truncated" _list path);
     next_marker = option_of_yojson (value_for_key marker_type_of_yojson "NextMarker") _list path;
     rotations = option_of_yojson (value_for_key rotations_list_of_yojson "Rotations") _list path;
   }
    : list_key_rotations_response)

let policy_name_list_of_yojson tree path = list_of_yojson policy_name_type_of_yojson tree path

let list_key_policies_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     truncated =
       Some (value_for_key_or ~default:false boolean_type_of_yojson "Truncated" _list path);
     next_marker = option_of_yojson (value_for_key marker_type_of_yojson "NextMarker") _list path;
     policy_names =
       option_of_yojson (value_for_key policy_name_list_of_yojson "PolicyNames") _list path;
   }
    : list_key_policies_response)

let alias_list_entry_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     last_updated_date =
       option_of_yojson (value_for_key date_type_of_yojson "LastUpdatedDate") _list path;
     creation_date = option_of_yojson (value_for_key date_type_of_yojson "CreationDate") _list path;
     target_key_id = option_of_yojson (value_for_key key_id_type_of_yojson "TargetKeyId") _list path;
     alias_arn = option_of_yojson (value_for_key arn_type_of_yojson "AliasArn") _list path;
     alias_name = option_of_yojson (value_for_key alias_name_type_of_yojson "AliasName") _list path;
   }
    : alias_list_entry)

let alias_list_of_yojson tree path = list_of_yojson alias_list_entry_of_yojson tree path

let list_aliases_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     truncated =
       Some (value_for_key_or ~default:false boolean_type_of_yojson "Truncated" _list path);
     next_marker = option_of_yojson (value_for_key marker_type_of_yojson "NextMarker") _list path;
     aliases = option_of_yojson (value_for_key alias_list_of_yojson "Aliases") _list path;
   }
    : list_aliases_response)

let invalid_import_token_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : invalid_import_token_exception)

let incorrect_key_material_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : incorrect_key_material_exception)

let expired_import_token_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : expired_import_token_exception)

let import_key_material_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_material_id =
       option_of_yojson (value_for_key backing_key_id_type_of_yojson "KeyMaterialId") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : import_key_material_response)

let public_key_type_of_yojson = blob_of_yojson

let get_public_key_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_agreement_algorithms =
       option_of_yojson
         (value_for_key key_agreement_algorithm_spec_list_of_yojson "KeyAgreementAlgorithms")
         _list path;
     signing_algorithms =
       option_of_yojson
         (value_for_key signing_algorithm_spec_list_of_yojson "SigningAlgorithms")
         _list path;
     encryption_algorithms =
       option_of_yojson
         (value_for_key encryption_algorithm_spec_list_of_yojson "EncryptionAlgorithms")
         _list path;
     key_usage = option_of_yojson (value_for_key key_usage_type_of_yojson "KeyUsage") _list path;
     key_spec = option_of_yojson (value_for_key key_spec_of_yojson "KeySpec") _list path;
     customer_master_key_spec =
       option_of_yojson
         (value_for_key customer_master_key_spec_of_yojson "CustomerMasterKeySpec")
         _list path;
     public_key = option_of_yojson (value_for_key public_key_type_of_yojson "PublicKey") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : get_public_key_response)

let get_parameters_for_import_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     parameters_valid_to =
       option_of_yojson (value_for_key date_type_of_yojson "ParametersValidTo") _list path;
     public_key = option_of_yojson (value_for_key plaintext_type_of_yojson "PublicKey") _list path;
     import_token =
       option_of_yojson (value_for_key ciphertext_type_of_yojson "ImportToken") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : get_parameters_for_import_response)

let rotation_period_in_days_type_of_yojson = int_of_yojson

let get_key_rotation_status_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     on_demand_rotation_start_date =
       option_of_yojson (value_for_key date_type_of_yojson "OnDemandRotationStartDate") _list path;
     next_rotation_date =
       option_of_yojson (value_for_key date_type_of_yojson "NextRotationDate") _list path;
     rotation_period_in_days =
       option_of_yojson
         (value_for_key rotation_period_in_days_type_of_yojson "RotationPeriodInDays")
         _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
     key_rotation_enabled =
       Some (value_for_key_or ~default:false boolean_type_of_yojson "KeyRotationEnabled" _list path);
   }
    : get_key_rotation_status_response)

let get_key_policy_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     policy_name =
       option_of_yojson (value_for_key policy_name_type_of_yojson "PolicyName") _list path;
     policy = option_of_yojson (value_for_key policy_type_of_yojson "Policy") _list path;
   }
    : get_key_policy_response)

let key_last_usage_tracking_operation_of_yojson (tree : t) path =
  ((match tree with
    | `String "VerifyMac" -> VerifyMac
    | `String "Verify" -> Verify
    | `String "Sign" -> Sign
    | `String "ReEncrypt" -> ReEncrypt
    | `String "GenerateMac" -> GenerateMac
    | `String "GenerateDataKeyWithoutPlaintext" -> GenerateDataKeyWithoutPlaintext
    | `String "GenerateDataKeyPairWithoutPlaintext" -> GenerateDataKeyPairWithoutPlaintext
    | `String "GenerateDataKeyPair" -> GenerateDataKeyPair
    | `String "GenerateDataKey" -> GenerateDataKey
    | `String "Encrypt" -> Encrypt
    | `String "DeriveSharedSecret" -> DeriveSharedSecret
    | `String "Decrypt" -> Decrypt
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyLastUsageTrackingOperation")
     : key_last_usage_tracking_operation)
    : key_last_usage_tracking_operation)

let cloud_trail_event_id_type_of_yojson = string_of_yojson
let kms_request_id_type_of_yojson = string_of_yojson

let key_last_usage_data_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     kms_request_id =
       option_of_yojson (value_for_key kms_request_id_type_of_yojson "KmsRequestId") _list path;
     cloud_trail_event_id =
       option_of_yojson
         (value_for_key cloud_trail_event_id_type_of_yojson "CloudTrailEventId")
         _list path;
     timestamp = option_of_yojson (value_for_key date_type_of_yojson "Timestamp") _list path;
     operation =
       option_of_yojson
         (value_for_key key_last_usage_tracking_operation_of_yojson "Operation")
         _list path;
   }
    : key_last_usage_data)

let get_key_last_usage_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_creation_date =
       option_of_yojson (value_for_key date_type_of_yojson "KeyCreationDate") _list path;
     tracking_start_date =
       option_of_yojson (value_for_key date_type_of_yojson "TrackingStartDate") _list path;
     key_last_usage =
       option_of_yojson (value_for_key key_last_usage_data_of_yojson "KeyLastUsage") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : get_key_last_usage_response)

let generate_random_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     ciphertext_for_recipient =
       option_of_yojson
         (value_for_key ciphertext_type_of_yojson "CiphertextForRecipient")
         _list path;
     plaintext = option_of_yojson (value_for_key plaintext_type_of_yojson "Plaintext") _list path;
   }
    : generate_random_response)

let generate_mac_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
     mac_algorithm =
       option_of_yojson (value_for_key mac_algorithm_spec_of_yojson "MacAlgorithm") _list path;
     mac = option_of_yojson (value_for_key ciphertext_type_of_yojson "Mac") _list path;
   }
    : generate_mac_response)

let generate_data_key_without_plaintext_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_material_id =
       option_of_yojson (value_for_key backing_key_id_type_of_yojson "KeyMaterialId") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
     ciphertext_blob =
       option_of_yojson (value_for_key ciphertext_type_of_yojson "CiphertextBlob") _list path;
   }
    : generate_data_key_without_plaintext_response)

let data_key_pair_spec_of_yojson (tree : t) path =
  ((match tree with
    | `String "ECC_NIST_EDWARDS25519" -> ECC_NIST_EDWARDS25519
    | `String "SM2" -> SM2
    | `String "ECC_SECG_P256K1" -> ECC_SECG_P256K1
    | `String "ECC_NIST_P521" -> ECC_NIST_P521
    | `String "ECC_NIST_P384" -> ECC_NIST_P384
    | `String "ECC_NIST_P256" -> ECC_NIST_P256
    | `String "RSA_4096" -> RSA_4096
    | `String "RSA_3072" -> RSA_3072
    | `String "RSA_2048" -> RSA_2048
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "DataKeyPairSpec")
     : data_key_pair_spec)
    : data_key_pair_spec)

let generate_data_key_pair_without_plaintext_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_material_id =
       option_of_yojson (value_for_key backing_key_id_type_of_yojson "KeyMaterialId") _list path;
     key_pair_spec =
       option_of_yojson (value_for_key data_key_pair_spec_of_yojson "KeyPairSpec") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
     public_key = option_of_yojson (value_for_key public_key_type_of_yojson "PublicKey") _list path;
     private_key_ciphertext_blob =
       option_of_yojson
         (value_for_key ciphertext_type_of_yojson "PrivateKeyCiphertextBlob")
         _list path;
   }
    : generate_data_key_pair_without_plaintext_response)

let generate_data_key_pair_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_material_id =
       option_of_yojson (value_for_key backing_key_id_type_of_yojson "KeyMaterialId") _list path;
     ciphertext_for_recipient =
       option_of_yojson
         (value_for_key ciphertext_type_of_yojson "CiphertextForRecipient")
         _list path;
     key_pair_spec =
       option_of_yojson (value_for_key data_key_pair_spec_of_yojson "KeyPairSpec") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
     public_key = option_of_yojson (value_for_key public_key_type_of_yojson "PublicKey") _list path;
     private_key_plaintext =
       option_of_yojson (value_for_key plaintext_type_of_yojson "PrivateKeyPlaintext") _list path;
     private_key_ciphertext_blob =
       option_of_yojson
         (value_for_key ciphertext_type_of_yojson "PrivateKeyCiphertextBlob")
         _list path;
   }
    : generate_data_key_pair_response)

let generate_data_key_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_material_id =
       option_of_yojson (value_for_key backing_key_id_type_of_yojson "KeyMaterialId") _list path;
     ciphertext_for_recipient =
       option_of_yojson
         (value_for_key ciphertext_type_of_yojson "CiphertextForRecipient")
         _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
     plaintext = option_of_yojson (value_for_key plaintext_type_of_yojson "Plaintext") _list path;
     ciphertext_blob =
       option_of_yojson (value_for_key ciphertext_type_of_yojson "CiphertextBlob") _list path;
   }
    : generate_data_key_response)

let encrypt_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     encryption_algorithm =
       option_of_yojson
         (value_for_key encryption_algorithm_spec_of_yojson "EncryptionAlgorithm")
         _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
     ciphertext_blob =
       option_of_yojson (value_for_key ciphertext_type_of_yojson "CiphertextBlob") _list path;
   }
    : encrypt_response)

let disconnect_custom_key_store_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let describe_key_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_metadata = option_of_yojson (value_for_key key_metadata_of_yojson "KeyMetadata") _list path;
   }
    : describe_key_response)

let connection_state_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "DISCONNECTING" -> DISCONNECTING
    | `String "DISCONNECTED" -> DISCONNECTED
    | `String "FAILED" -> FAILED
    | `String "CONNECTING" -> CONNECTING
    | `String "CONNECTED" -> CONNECTED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ConnectionStateType")
     : connection_state_type)
    : connection_state_type)

let connection_error_code_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "XKS_PROXY_INVALID_TLS_CONFIGURATION" -> XKS_PROXY_INVALID_TLS_CONFIGURATION
    | `String "XKS_PROXY_TIMED_OUT" -> XKS_PROXY_TIMED_OUT
    | `String "XKS_VPC_ENDPOINT_SERVICE_INVALID_CONFIGURATION" ->
        XKS_VPC_ENDPOINT_SERVICE_INVALID_CONFIGURATION
    | `String "XKS_PROXY_INVALID_CONFIGURATION" -> XKS_PROXY_INVALID_CONFIGURATION
    | `String "XKS_PROXY_INVALID_RESPONSE" -> XKS_PROXY_INVALID_RESPONSE
    | `String "XKS_VPC_ENDPOINT_SERVICE_NOT_FOUND" -> XKS_VPC_ENDPOINT_SERVICE_NOT_FOUND
    | `String "XKS_PROXY_NOT_REACHABLE" -> XKS_PROXY_NOT_REACHABLE
    | `String "XKS_PROXY_ACCESS_DENIED" -> XKS_PROXY_ACCESS_DENIED
    | `String "INSUFFICIENT_FREE_ADDRESSES_IN_SUBNET" -> INSUFFICIENT_FREE_ADDRESSES_IN_SUBNET
    | `String "SUBNET_NOT_FOUND" -> SUBNET_NOT_FOUND
    | `String "USER_LOGGED_IN" -> USER_LOGGED_IN
    | `String "USER_NOT_FOUND" -> USER_NOT_FOUND
    | `String "USER_LOCKED_OUT" -> USER_LOCKED_OUT
    | `String "INSUFFICIENT_CLOUDHSM_HSMS" -> INSUFFICIENT_CLOUDHSM_HSMS
    | `String "INTERNAL_ERROR" -> INTERNAL_ERROR
    | `String "NETWORK_ERRORS" -> NETWORK_ERRORS
    | `String "CLUSTER_NOT_FOUND" -> CLUSTER_NOT_FOUND
    | `String "INVALID_CREDENTIALS" -> INVALID_CREDENTIALS
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ConnectionErrorCodeType")
     : connection_error_code_type)
    : connection_error_code_type)

let custom_key_store_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "EXTERNAL_KEY_STORE" -> EXTERNAL_KEY_STORE
    | `String "AWS_CLOUDHSM" -> AWS_CLOUDHSM
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "CustomKeyStoreType")
     : custom_key_store_type)
    : custom_key_store_type)

let custom_key_stores_list_entry_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     xks_proxy_configuration =
       option_of_yojson
         (value_for_key xks_proxy_configuration_type_of_yojson "XksProxyConfiguration")
         _list path;
     custom_key_store_type =
       option_of_yojson
         (value_for_key custom_key_store_type_of_yojson "CustomKeyStoreType")
         _list path;
     creation_date = option_of_yojson (value_for_key date_type_of_yojson "CreationDate") _list path;
     connection_error_code =
       option_of_yojson
         (value_for_key connection_error_code_type_of_yojson "ConnectionErrorCode")
         _list path;
     connection_state =
       option_of_yojson (value_for_key connection_state_type_of_yojson "ConnectionState") _list path;
     trust_anchor_certificate =
       option_of_yojson
         (value_for_key trust_anchor_certificate_type_of_yojson "TrustAnchorCertificate")
         _list path;
     cloud_hsm_cluster_id =
       option_of_yojson
         (value_for_key cloud_hsm_cluster_id_type_of_yojson "CloudHsmClusterId")
         _list path;
     custom_key_store_name =
       option_of_yojson
         (value_for_key custom_key_store_name_type_of_yojson "CustomKeyStoreName")
         _list path;
     custom_key_store_id =
       option_of_yojson
         (value_for_key custom_key_store_id_type_of_yojson "CustomKeyStoreId")
         _list path;
   }
    : custom_key_stores_list_entry)

let custom_key_stores_list_of_yojson tree path =
  list_of_yojson custom_key_stores_list_entry_of_yojson tree path

let describe_custom_key_stores_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     truncated =
       Some (value_for_key_or ~default:false boolean_type_of_yojson "Truncated" _list path);
     next_marker = option_of_yojson (value_for_key marker_type_of_yojson "NextMarker") _list path;
     custom_key_stores =
       option_of_yojson
         (value_for_key custom_key_stores_list_of_yojson "CustomKeyStores")
         _list path;
   }
    : describe_custom_key_stores_response)

let derive_shared_secret_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_origin = option_of_yojson (value_for_key origin_type_of_yojson "KeyOrigin") _list path;
     key_agreement_algorithm =
       option_of_yojson
         (value_for_key key_agreement_algorithm_spec_of_yojson "KeyAgreementAlgorithm")
         _list path;
     ciphertext_for_recipient =
       option_of_yojson
         (value_for_key ciphertext_type_of_yojson "CiphertextForRecipient")
         _list path;
     shared_secret =
       option_of_yojson (value_for_key plaintext_type_of_yojson "SharedSecret") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : derive_shared_secret_response)

let backing_key_id_response_type_of_yojson = string_of_yojson

let delete_imported_key_material_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_material_id =
       option_of_yojson
         (value_for_key backing_key_id_response_type_of_yojson "KeyMaterialId")
         _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : delete_imported_key_material_response)

let custom_key_store_has_cm_ks_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : custom_key_store_has_cm_ks_exception)

let delete_custom_key_store_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let decrypt_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_material_id =
       option_of_yojson (value_for_key backing_key_id_type_of_yojson "KeyMaterialId") _list path;
     ciphertext_for_recipient =
       option_of_yojson
         (value_for_key ciphertext_type_of_yojson "CiphertextForRecipient")
         _list path;
     encryption_algorithm =
       option_of_yojson
         (value_for_key encryption_algorithm_spec_of_yojson "EncryptionAlgorithm")
         _list path;
     plaintext = option_of_yojson (value_for_key plaintext_type_of_yojson "Plaintext") _list path;
     key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path;
   }
    : decrypt_response)

let create_key_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_metadata = option_of_yojson (value_for_key key_metadata_of_yojson "KeyMetadata") _list path;
   }
    : create_key_response)

let create_grant_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     grant_id = option_of_yojson (value_for_key grant_id_type_of_yojson "GrantId") _list path;
     grant_token =
       option_of_yojson (value_for_key grant_token_type_of_yojson "GrantToken") _list path;
   }
    : create_grant_response)

let incorrect_trust_anchor_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : incorrect_trust_anchor_exception)

let cloud_hsm_cluster_in_use_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : cloud_hsm_cluster_in_use_exception)

let create_custom_key_store_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     custom_key_store_id =
       option_of_yojson
         (value_for_key custom_key_store_id_type_of_yojson "CustomKeyStoreId")
         _list path;
   }
    : create_custom_key_store_response)

let invalid_alias_name_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_type_of_yojson "message") _list path }
    : invalid_alias_name_exception)

let connect_custom_key_store_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let cancel_key_deletion_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ key_id = option_of_yojson (value_for_key key_id_type_of_yojson "KeyId") _list path }
    : cancel_key_deletion_response)
