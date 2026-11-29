open Smaws_Lib.Json.DeserializeHelpers
open Types

let wrapped_key_material_format_of_yojson (tree : t) path =
  ((match tree with
    | `String "KEY_CRYPTOGRAM" -> KEY_CRYPTOGRAM
    | `String "TR31_KEY_BLOCK" -> TR31_KEY_BLOCK
    | `String "TR34_KEY_BLOCK" -> TR34_KEY_BLOCK
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "WrappedKeyMaterialFormat")
     : wrapped_key_material_format)
    : wrapped_key_material_format)

let key_arn_of_yojson = string_of_yojson
let key_material_of_yojson = string_of_yojson
let key_check_value_of_yojson = string_of_yojson

let key_check_value_algorithm_of_yojson (tree : t) path =
  ((match tree with
    | `String "CMAC" -> CMAC
    | `String "ANSI_X9_24" -> ANSI_X9_24
    | `String "HMAC" -> HMAC
    | `String "SHA_1" -> SHA_1
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyCheckValueAlgorithm")
     : key_check_value_algorithm)
    : key_check_value_algorithm)

let wrapped_key_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_check_value_algorithm =
       option_of_yojson
         (value_for_key key_check_value_algorithm_of_yojson "KeyCheckValueAlgorithm")
         _list path;
     key_check_value =
       option_of_yojson (value_for_key key_check_value_of_yojson "KeyCheckValue") _list path;
     key_material = value_for_key_or ~default:"" key_material_of_yojson "KeyMaterial" _list path;
     wrapped_key_material_format =
       value_for_key_or
         ~default:(Unknown_value "" : wrapped_key_material_format)
         wrapped_key_material_format_of_yojson "WrappedKeyMaterialFormat" _list path;
     wrapping_key_arn = value_for_key_or ~default:"" key_arn_of_yojson "WrappingKeyArn" _list path;
   }
    : wrapped_key)

let validation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Message")
         _list path;
   }
    : validation_exception)

let alias_name_of_yojson = string_of_yojson

let alias_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_arn = option_of_yojson (value_for_key key_arn_of_yojson "KeyArn") _list path;
     alias_name = value_for_key_or ~default:"" alias_name_of_yojson "AliasName" _list path;
   }
    : alias)

let update_alias_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     alias =
       value_for_key_or
         ~default:({ key_arn = None; alias_name = "" } : alias)
         alias_of_yojson "Alias" _list path;
   }
    : update_alias_output)

let throttling_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Message")
         _list path;
   }
    : throttling_exception)

let service_unavailable_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Message")
         _list path;
   }
    : service_unavailable_exception)

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     resource_id =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "ResourceId")
         _list path;
   }
    : resource_not_found_exception)

let internal_server_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Message")
         _list path;
   }
    : internal_server_exception)

let conflict_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Message")
         _list path;
   }
    : conflict_exception)

let access_denied_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Message")
         _list path;
   }
    : access_denied_exception)

let untag_resource_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let resource_arn_of_yojson = string_of_yojson
let tag_key_of_yojson = string_of_yojson

let key_usage_of_yojson (tree : t) path =
  ((match tree with
    | `String "TR31_B0_BASE_DERIVATION_KEY" -> TR31_B0_BASE_DERIVATION_KEY
    | `String "TR31_C0_CARD_VERIFICATION_KEY" -> TR31_C0_CARD_VERIFICATION_KEY
    | `String "TR31_D0_SYMMETRIC_DATA_ENCRYPTION_KEY" -> TR31_D0_SYMMETRIC_DATA_ENCRYPTION_KEY
    | `String "TR31_D1_ASYMMETRIC_KEY_FOR_DATA_ENCRYPTION" ->
        TR31_D1_ASYMMETRIC_KEY_FOR_DATA_ENCRYPTION
    | `String "TR31_E0_EMV_MKEY_APP_CRYPTOGRAMS" -> TR31_E0_EMV_MKEY_APP_CRYPTOGRAMS
    | `String "TR31_E1_EMV_MKEY_CONFIDENTIALITY" -> TR31_E1_EMV_MKEY_CONFIDENTIALITY
    | `String "TR31_E2_EMV_MKEY_INTEGRITY" -> TR31_E2_EMV_MKEY_INTEGRITY
    | `String "TR31_E4_EMV_MKEY_DYNAMIC_NUMBERS" -> TR31_E4_EMV_MKEY_DYNAMIC_NUMBERS
    | `String "TR31_E5_EMV_MKEY_CARD_PERSONALIZATION" -> TR31_E5_EMV_MKEY_CARD_PERSONALIZATION
    | `String "TR31_E6_EMV_MKEY_OTHER" -> TR31_E6_EMV_MKEY_OTHER
    | `String "TR31_K0_KEY_ENCRYPTION_KEY" -> TR31_K0_KEY_ENCRYPTION_KEY
    | `String "TR31_K1_KEY_BLOCK_PROTECTION_KEY" -> TR31_K1_KEY_BLOCK_PROTECTION_KEY
    | `String "TR31_K3_ASYMMETRIC_KEY_FOR_KEY_AGREEMENT" -> TR31_K3_ASYMMETRIC_KEY_FOR_KEY_AGREEMENT
    | `String "TR31_M0_ISO_16609_MAC_KEY" -> TR31_M0_ISO_16609_MAC_KEY
    | `String "TR31_M3_ISO_9797_3_MAC_KEY" -> TR31_M3_ISO_9797_3_MAC_KEY
    | `String "TR31_M1_ISO_9797_1_MAC_KEY" -> TR31_M1_ISO_9797_1_MAC_KEY
    | `String "TR31_M6_ISO_9797_5_CMAC_KEY" -> TR31_M6_ISO_9797_5_CMAC_KEY
    | `String "TR31_M7_HMAC_KEY" -> TR31_M7_HMAC_KEY
    | `String "TR31_P0_PIN_ENCRYPTION_KEY" -> TR31_P0_PIN_ENCRYPTION_KEY
    | `String "TR31_P1_PIN_GENERATION_KEY" -> TR31_P1_PIN_GENERATION_KEY
    | `String "TR31_S0_ASYMMETRIC_KEY_FOR_DIGITAL_SIGNATURE" ->
        TR31_S0_ASYMMETRIC_KEY_FOR_DIGITAL_SIGNATURE
    | `String "TR31_V1_IBM3624_PIN_VERIFICATION_KEY" -> TR31_V1_IBM3624_PIN_VERIFICATION_KEY
    | `String "TR31_V2_VISA_PIN_VERIFICATION_KEY" -> TR31_V2_VISA_PIN_VERIFICATION_KEY
    | `String "TR31_K2_TR34_ASYMMETRIC_KEY" -> TR31_K2_TR34_ASYMMETRIC_KEY
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyUsage")
     : key_usage)
    : key_usage)

let key_class_of_yojson (tree : t) path =
  ((match tree with
    | `String "SYMMETRIC_KEY" -> SYMMETRIC_KEY
    | `String "ASYMMETRIC_KEY_PAIR" -> ASYMMETRIC_KEY_PAIR
    | `String "PRIVATE_KEY" -> PRIVATE_KEY
    | `String "PUBLIC_KEY" -> PUBLIC_KEY
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyClass")
     : key_class)
    : key_class)

let key_algorithm_of_yojson (tree : t) path =
  ((match tree with
    | `String "TDES_2KEY" -> TDES_2KEY
    | `String "TDES_3KEY" -> TDES_3KEY
    | `String "AES_128" -> AES_128
    | `String "AES_192" -> AES_192
    | `String "AES_256" -> AES_256
    | `String "HMAC_SHA256" -> HMAC_SHA256
    | `String "HMAC_SHA384" -> HMAC_SHA384
    | `String "HMAC_SHA512" -> HMAC_SHA512
    | `String "HMAC_SHA224" -> HMAC_SHA224
    | `String "RSA_2048" -> RSA_2048
    | `String "RSA_3072" -> RSA_3072
    | `String "RSA_4096" -> RSA_4096
    | `String "ECC_NIST_P256" -> ECC_NIST_P256
    | `String "ECC_NIST_P384" -> ECC_NIST_P384
    | `String "ECC_NIST_P521" -> ECC_NIST_P521
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyAlgorithm")
     : key_algorithm)
    : key_algorithm)

let key_modes_of_use_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     no_restrictions =
       Some
         (value_for_key_or ~default:false
            Smaws_Lib.Smithy_api.Json_deserializers.primitive_boolean_of_yojson "NoRestrictions"
            _list path);
     derive_key =
       Some
         (value_for_key_or ~default:false
            Smaws_Lib.Smithy_api.Json_deserializers.primitive_boolean_of_yojson "DeriveKey" _list
            path);
     verify =
       Some
         (value_for_key_or ~default:false
            Smaws_Lib.Smithy_api.Json_deserializers.primitive_boolean_of_yojson "Verify" _list path);
     sign =
       Some
         (value_for_key_or ~default:false
            Smaws_Lib.Smithy_api.Json_deserializers.primitive_boolean_of_yojson "Sign" _list path);
     generate =
       Some
         (value_for_key_or ~default:false
            Smaws_Lib.Smithy_api.Json_deserializers.primitive_boolean_of_yojson "Generate" _list
            path);
     unwrap =
       Some
         (value_for_key_or ~default:false
            Smaws_Lib.Smithy_api.Json_deserializers.primitive_boolean_of_yojson "Unwrap" _list path);
     wrap =
       Some
         (value_for_key_or ~default:false
            Smaws_Lib.Smithy_api.Json_deserializers.primitive_boolean_of_yojson "Wrap" _list path);
     decrypt =
       Some
         (value_for_key_or ~default:false
            Smaws_Lib.Smithy_api.Json_deserializers.primitive_boolean_of_yojson "Decrypt" _list path);
     encrypt =
       Some
         (value_for_key_or ~default:false
            Smaws_Lib.Smithy_api.Json_deserializers.primitive_boolean_of_yojson "Encrypt" _list path);
   }
    : key_modes_of_use)

let key_attributes_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_modes_of_use =
       value_for_key_or
         ~default:
           ({
              no_restrictions = Some false;
              derive_key = Some false;
              verify = Some false;
              sign = Some false;
              generate = Some false;
              unwrap = Some false;
              wrap = Some false;
              decrypt = Some false;
              encrypt = Some false;
            }
             : key_modes_of_use)
         key_modes_of_use_of_yojson "KeyModesOfUse" _list path;
     key_algorithm =
       value_for_key_or
         ~default:(Unknown_value "" : key_algorithm)
         key_algorithm_of_yojson "KeyAlgorithm" _list path;
     key_class =
       value_for_key_or
         ~default:(Unknown_value "" : key_class)
         key_class_of_yojson "KeyClass" _list path;
     key_usage =
       value_for_key_or
         ~default:(Unknown_value "" : key_usage)
         key_usage_of_yojson "KeyUsage" _list path;
   }
    : key_attributes)

let certificate_type_of_yojson = string_of_yojson
let timestamp_of_yojson = timestamp_epoch_seconds_of_yojson
let tag_value_of_yojson = string_of_yojson

let tag_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = value_for_key_or ~default:"" tag_value_of_yojson "Value" _list path;
     key = value_for_key_or ~default:"" tag_key_of_yojson "Key" _list path;
   }
    : tag)

let tags_of_yojson tree path = list_of_yojson tag_of_yojson tree path

let tag_resource_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let service_quota_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Message")
         _list path;
   }
    : service_quota_exceeded_exception)

let key_state_of_yojson (tree : t) path =
  ((match tree with
    | `String "CREATE_IN_PROGRESS" -> CREATE_IN_PROGRESS
    | `String "CREATE_COMPLETE" -> CREATE_COMPLETE
    | `String "DELETE_PENDING" -> DELETE_PENDING
    | `String "DELETE_COMPLETE" -> DELETE_COMPLETE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyState")
     : key_state)
    : key_state)

let key_origin_of_yojson (tree : t) path =
  ((match tree with
    | `String "EXTERNAL" -> EXTERNAL
    | `String "AWS_PAYMENT_CRYPTOGRAPHY" -> AWS_PAYMENT_CRYPTOGRAPHY
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyOrigin")
     : key_origin)
    : key_origin)

let derive_key_usage_of_yojson (tree : t) path =
  ((match tree with
    | `String "TR31_B0_BASE_DERIVATION_KEY" -> TR31_B0_BASE_DERIVATION_KEY
    | `String "TR31_C0_CARD_VERIFICATION_KEY" -> TR31_C0_CARD_VERIFICATION_KEY
    | `String "TR31_D0_SYMMETRIC_DATA_ENCRYPTION_KEY" -> TR31_D0_SYMMETRIC_DATA_ENCRYPTION_KEY
    | `String "TR31_E0_EMV_MKEY_APP_CRYPTOGRAMS" -> TR31_E0_EMV_MKEY_APP_CRYPTOGRAMS
    | `String "TR31_E1_EMV_MKEY_CONFIDENTIALITY" -> TR31_E1_EMV_MKEY_CONFIDENTIALITY
    | `String "TR31_E2_EMV_MKEY_INTEGRITY" -> TR31_E2_EMV_MKEY_INTEGRITY
    | `String "TR31_E4_EMV_MKEY_DYNAMIC_NUMBERS" -> TR31_E4_EMV_MKEY_DYNAMIC_NUMBERS
    | `String "TR31_E5_EMV_MKEY_CARD_PERSONALIZATION" -> TR31_E5_EMV_MKEY_CARD_PERSONALIZATION
    | `String "TR31_E6_EMV_MKEY_OTHER" -> TR31_E6_EMV_MKEY_OTHER
    | `String "TR31_K0_KEY_ENCRYPTION_KEY" -> TR31_K0_KEY_ENCRYPTION_KEY
    | `String "TR31_K1_KEY_BLOCK_PROTECTION_KEY" -> TR31_K1_KEY_BLOCK_PROTECTION_KEY
    | `String "TR31_M3_ISO_9797_3_MAC_KEY" -> TR31_M3_ISO_9797_3_MAC_KEY
    | `String "TR31_M1_ISO_9797_1_MAC_KEY" -> TR31_M1_ISO_9797_1_MAC_KEY
    | `String "TR31_M6_ISO_9797_5_CMAC_KEY" -> TR31_M6_ISO_9797_5_CMAC_KEY
    | `String "TR31_M7_HMAC_KEY" -> TR31_M7_HMAC_KEY
    | `String "TR31_P0_PIN_ENCRYPTION_KEY" -> TR31_P0_PIN_ENCRYPTION_KEY
    | `String "TR31_P1_PIN_GENERATION_KEY" -> TR31_P1_PIN_GENERATION_KEY
    | `String "TR31_V1_IBM3624_PIN_VERIFICATION_KEY" -> TR31_V1_IBM3624_PIN_VERIFICATION_KEY
    | `String "TR31_V2_VISA_PIN_VERIFICATION_KEY" -> TR31_V2_VISA_PIN_VERIFICATION_KEY
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "DeriveKeyUsage")
     : derive_key_usage)
    : derive_key_usage)

let multi_region_key_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "PRIMARY" -> PRIMARY
    | `String "REPLICA" -> REPLICA
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "MultiRegionKeyType")
     : multi_region_key_type)
    : multi_region_key_type)

let region_of_yojson = string_of_yojson

let key_replication_state_of_yojson (tree : t) path =
  ((match tree with
    | `String "IN_PROGRESS" -> IN_PROGRESS
    | `String "DELETE_IN_PROGRESS" -> DELETE_IN_PROGRESS
    | `String "FAILED" -> FAILED
    | `String "SYNCHRONIZED" -> SYNCHRONIZED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyReplicationState")
     : key_replication_state)
    : key_replication_state)

let replication_status_type_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     status_message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "StatusMessage")
         _list path;
     status =
       value_for_key_or
         ~default:(Unknown_value "" : key_replication_state)
         key_replication_state_of_yojson "Status" _list path;
   }
    : replication_status_type)

let replication_status_of_yojson tree path =
  map_of_yojson region_of_yojson replication_status_type_of_yojson tree path

let mpa_session_arn_of_yojson = string_of_yojson

let session_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "PENDING" -> PENDING
    | `String "APPROVED" -> APPROVED
    | `String "FAILED" -> FAILED
    | `String "CANCELLED" -> CANCELLED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "SessionStatus")
     : session_status)
    : session_status)

let mpa_status_message_of_yojson = string_of_yojson

let mpa_status_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     status_message =
       option_of_yojson (value_for_key mpa_status_message_of_yojson "StatusMessage") _list path;
     initiation_date =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         timestamp_of_yojson "InitiationDate" _list path;
     status =
       value_for_key_or
         ~default:(Unknown_value "" : session_status)
         session_status_of_yojson "Status" _list path;
     mpa_session_arn =
       value_for_key_or ~default:"" mpa_session_arn_of_yojson "MpaSessionArn" _list path;
   }
    : mpa_status)

let key_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     mpa_status = option_of_yojson (value_for_key mpa_status_of_yojson "MpaStatus") _list path;
     using_default_replication_regions =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
            "UsingDefaultReplicationRegions")
         _list path;
     replication_status =
       option_of_yojson (value_for_key replication_status_of_yojson "ReplicationStatus") _list path;
     primary_region = option_of_yojson (value_for_key region_of_yojson "PrimaryRegion") _list path;
     multi_region_key_type =
       option_of_yojson
         (value_for_key multi_region_key_type_of_yojson "MultiRegionKeyType")
         _list path;
     derive_key_usage =
       option_of_yojson (value_for_key derive_key_usage_of_yojson "DeriveKeyUsage") _list path;
     delete_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "DeleteTimestamp") _list path;
     delete_pending_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "DeletePendingTimestamp") _list path;
     usage_stop_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "UsageStopTimestamp") _list path;
     usage_start_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "UsageStartTimestamp") _list path;
     create_timestamp =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         timestamp_of_yojson "CreateTimestamp" _list path;
     key_origin =
       value_for_key_or
         ~default:(Unknown_value "" : key_origin)
         key_origin_of_yojson "KeyOrigin" _list path;
     key_state =
       value_for_key_or
         ~default:(Unknown_value "" : key_state)
         key_state_of_yojson "KeyState" _list path;
     exportable =
       value_for_key_or ~default:false Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
         "Exportable" _list path;
     enabled =
       value_for_key_or ~default:false Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
         "Enabled" _list path;
     key_check_value_algorithm =
       value_for_key_or
         ~default:(Unknown_value "" : key_check_value_algorithm)
         key_check_value_algorithm_of_yojson "KeyCheckValueAlgorithm" _list path;
     key_check_value =
       value_for_key_or ~default:"" key_check_value_of_yojson "KeyCheckValue" _list path;
     key_attributes =
       value_for_key_or
         ~default:
           ({
              key_modes_of_use =
                ({
                   no_restrictions = Some false;
                   derive_key = Some false;
                   verify = Some false;
                   sign = Some false;
                   generate = Some false;
                   unwrap = Some false;
                   wrap = Some false;
                   decrypt = Some false;
                   encrypt = Some false;
                 }
                  : key_modes_of_use);
              key_algorithm = (Unknown_value "" : key_algorithm);
              key_class = (Unknown_value "" : key_class);
              key_usage = (Unknown_value "" : key_usage);
            }
             : key_attributes)
         key_attributes_of_yojson "KeyAttributes" _list path;
     key_arn = value_for_key_or ~default:"" key_arn_of_yojson "KeyArn" _list path;
   }
    : key)

let stop_key_usage_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              using_default_replication_regions = None;
              replication_status = None;
              primary_region = None;
              multi_region_key_type = None;
              derive_key_usage = None;
              delete_timestamp = None;
              delete_pending_timestamp = None;
              usage_stop_timestamp = None;
              usage_start_timestamp = None;
              create_timestamp = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              key_origin = (Unknown_value "" : key_origin);
              key_state = (Unknown_value "" : key_state);
              exportable = false;
              enabled = false;
              key_check_value_algorithm = (Unknown_value "" : key_check_value_algorithm);
              key_check_value = "";
              key_attributes =
                ({
                   key_modes_of_use =
                     ({
                        no_restrictions = Some false;
                        derive_key = Some false;
                        verify = Some false;
                        sign = Some false;
                        generate = Some false;
                        unwrap = Some false;
                        wrap = Some false;
                        decrypt = Some false;
                        encrypt = Some false;
                      }
                       : key_modes_of_use);
                   key_algorithm = (Unknown_value "" : key_algorithm);
                   key_class = (Unknown_value "" : key_class);
                   key_usage = (Unknown_value "" : key_usage);
                 }
                  : key_attributes);
              key_arn = "";
            }
             : key)
         key_of_yojson "Key" _list path;
   }
    : stop_key_usage_output)

let start_key_usage_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              using_default_replication_regions = None;
              replication_status = None;
              primary_region = None;
              multi_region_key_type = None;
              derive_key_usage = None;
              delete_timestamp = None;
              delete_pending_timestamp = None;
              usage_stop_timestamp = None;
              usage_start_timestamp = None;
              create_timestamp = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              key_origin = (Unknown_value "" : key_origin);
              key_state = (Unknown_value "" : key_state);
              exportable = false;
              enabled = false;
              key_check_value_algorithm = (Unknown_value "" : key_check_value_algorithm);
              key_check_value = "";
              key_attributes =
                ({
                   key_modes_of_use =
                     ({
                        no_restrictions = Some false;
                        derive_key = Some false;
                        verify = Some false;
                        sign = Some false;
                        generate = Some false;
                        unwrap = Some false;
                        wrap = Some false;
                        decrypt = Some false;
                        encrypt = Some false;
                      }
                       : key_modes_of_use);
                   key_algorithm = (Unknown_value "" : key_algorithm);
                   key_class = (Unknown_value "" : key_class);
                   key_usage = (Unknown_value "" : key_usage);
                 }
                  : key_attributes);
              key_arn = "";
            }
             : key)
         key_of_yojson "Key" _list path;
   }
    : start_key_usage_output)

let restore_key_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              using_default_replication_regions = None;
              replication_status = None;
              primary_region = None;
              multi_region_key_type = None;
              derive_key_usage = None;
              delete_timestamp = None;
              delete_pending_timestamp = None;
              usage_stop_timestamp = None;
              usage_start_timestamp = None;
              create_timestamp = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              key_origin = (Unknown_value "" : key_origin);
              key_state = (Unknown_value "" : key_state);
              exportable = false;
              enabled = false;
              key_check_value_algorithm = (Unknown_value "" : key_check_value_algorithm);
              key_check_value = "";
              key_attributes =
                ({
                   key_modes_of_use =
                     ({
                        no_restrictions = Some false;
                        derive_key = Some false;
                        verify = Some false;
                        sign = Some false;
                        generate = Some false;
                        unwrap = Some false;
                        wrap = Some false;
                        decrypt = Some false;
                        encrypt = Some false;
                      }
                       : key_modes_of_use);
                   key_algorithm = (Unknown_value "" : key_algorithm);
                   key_class = (Unknown_value "" : key_class);
                   key_usage = (Unknown_value "" : key_usage);
                 }
                  : key_attributes);
              key_arn = "";
            }
             : key)
         key_of_yojson "Key" _list path;
   }
    : restore_key_output)

let resource_policy_of_yojson = string_of_yojson

let remove_key_replication_regions_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              using_default_replication_regions = None;
              replication_status = None;
              primary_region = None;
              multi_region_key_type = None;
              derive_key_usage = None;
              delete_timestamp = None;
              delete_pending_timestamp = None;
              usage_stop_timestamp = None;
              usage_start_timestamp = None;
              create_timestamp = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              key_origin = (Unknown_value "" : key_origin);
              key_state = (Unknown_value "" : key_state);
              exportable = false;
              enabled = false;
              key_check_value_algorithm = (Unknown_value "" : key_check_value_algorithm);
              key_check_value = "";
              key_attributes =
                ({
                   key_modes_of_use =
                     ({
                        no_restrictions = Some false;
                        derive_key = Some false;
                        verify = Some false;
                        sign = Some false;
                        generate = Some false;
                        unwrap = Some false;
                        wrap = Some false;
                        decrypt = Some false;
                        encrypt = Some false;
                      }
                       : key_modes_of_use);
                   key_algorithm = (Unknown_value "" : key_algorithm);
                   key_class = (Unknown_value "" : key_class);
                   key_usage = (Unknown_value "" : key_usage);
                 }
                  : key_attributes);
              key_arn = "";
            }
             : key)
         key_of_yojson "Key" _list path;
   }
    : remove_key_replication_regions_output)

let regions_of_yojson tree path = list_of_yojson region_of_yojson tree path

let put_resource_policy_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     policy = value_for_key_or ~default:"" resource_policy_of_yojson "Policy" _list path;
     resource_arn = value_for_key_or ~default:"" resource_arn_of_yojson "ResourceArn" _list path;
   }
    : put_resource_policy_output)

let public_policy_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message =
       option_of_yojson
         (value_for_key Smaws_Lib.Smithy_api.Json_deserializers.string__of_yojson "Message")
         _list path;
   }
    : public_policy_exception)

let next_token_of_yojson = string_of_yojson

let list_tags_for_resource_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     tags = value_for_key_or ~default:[] tags_of_yojson "Tags" _list path;
   }
    : list_tags_for_resource_output)

let import_key_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              using_default_replication_regions = None;
              replication_status = None;
              primary_region = None;
              multi_region_key_type = None;
              derive_key_usage = None;
              delete_timestamp = None;
              delete_pending_timestamp = None;
              usage_stop_timestamp = None;
              usage_start_timestamp = None;
              create_timestamp = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              key_origin = (Unknown_value "" : key_origin);
              key_state = (Unknown_value "" : key_state);
              exportable = false;
              enabled = false;
              key_check_value_algorithm = (Unknown_value "" : key_check_value_algorithm);
              key_check_value = "";
              key_attributes =
                ({
                   key_modes_of_use =
                     ({
                        no_restrictions = Some false;
                        derive_key = Some false;
                        verify = Some false;
                        sign = Some false;
                        generate = Some false;
                        unwrap = Some false;
                        wrap = Some false;
                        decrypt = Some false;
                        encrypt = Some false;
                      }
                       : key_modes_of_use);
                   key_algorithm = (Unknown_value "" : key_algorithm);
                   key_class = (Unknown_value "" : key_class);
                   key_usage = (Unknown_value "" : key_usage);
                 }
                  : key_attributes);
              key_arn = "";
            }
             : key)
         key_of_yojson "Key" _list path;
   }
    : import_key_output)

let import_token_id_of_yojson = string_of_yojson

let get_resource_policy_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     policy = value_for_key_or ~default:"" resource_policy_of_yojson "Policy" _list path;
     resource_arn = value_for_key_or ~default:"" resource_arn_of_yojson "ResourceArn" _list path;
   }
    : get_resource_policy_output)

let get_public_key_certificate_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_certificate_chain =
       value_for_key_or ~default:"" certificate_type_of_yojson "KeyCertificateChain" _list path;
     key_certificate =
       value_for_key_or ~default:"" certificate_type_of_yojson "KeyCertificate" _list path;
   }
    : get_public_key_certificate_output)

let get_parameters_for_import_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     parameters_valid_until_timestamp =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         timestamp_of_yojson "ParametersValidUntilTimestamp" _list path;
     import_token = value_for_key_or ~default:"" import_token_id_of_yojson "ImportToken" _list path;
     wrapping_key_algorithm =
       value_for_key_or
         ~default:(Unknown_value "" : key_algorithm)
         key_algorithm_of_yojson "WrappingKeyAlgorithm" _list path;
     wrapping_key_certificate_chain =
       value_for_key_or ~default:"" certificate_type_of_yojson "WrappingKeyCertificateChain" _list
         path;
     wrapping_key_certificate =
       value_for_key_or ~default:"" certificate_type_of_yojson "WrappingKeyCertificate" _list path;
   }
    : get_parameters_for_import_output)

let export_token_id_of_yojson = string_of_yojson

let get_parameters_for_export_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     parameters_valid_until_timestamp =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         timestamp_of_yojson "ParametersValidUntilTimestamp" _list path;
     export_token = value_for_key_or ~default:"" export_token_id_of_yojson "ExportToken" _list path;
     signing_key_algorithm =
       value_for_key_or
         ~default:(Unknown_value "" : key_algorithm)
         key_algorithm_of_yojson "SigningKeyAlgorithm" _list path;
     signing_key_certificate_chain =
       value_for_key_or ~default:"" certificate_type_of_yojson "SigningKeyCertificateChain" _list
         path;
     signing_key_certificate =
       value_for_key_or ~default:"" certificate_type_of_yojson "SigningKeyCertificate" _list path;
   }
    : get_parameters_for_export_output)

let mpa_operation_of_yojson (tree : t) path =
  ((match tree with
    | `String "IMPORT_ROOT_PUBLIC_KEY_CERTIFICATE" -> IMPORT_ROOT_PUBLIC_KEY_CERTIFICATE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "MpaOperation")
     : mpa_operation)
    : mpa_operation)

let mpa_team_arn_of_yojson = string_of_yojson

let association_state_of_yojson (tree : t) path =
  ((match tree with
    | `String "ACTIVE" -> ACTIVE
    | `String "UPDATE_PENDING" -> UPDATE_PENDING
    | `String "DELETE_PENDING" -> DELETE_PENDING
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "AssociationState")
     : association_state)
    : association_state)

let mpa_team_association_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     mpa_status = option_of_yojson (value_for_key mpa_status_of_yojson "MpaStatus") _list path;
     association_state =
       value_for_key_or
         ~default:(Unknown_value "" : association_state)
         association_state_of_yojson "AssociationState" _list path;
     mpa_team_arn = value_for_key_or ~default:"" mpa_team_arn_of_yojson "MpaTeamArn" _list path;
     action =
       value_for_key_or
         ~default:(Unknown_value "" : mpa_operation)
         mpa_operation_of_yojson "Action" _list path;
   }
    : mpa_team_association)

let get_mpa_team_association_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     mpa_team_association =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              association_state = (Unknown_value "" : association_state);
              mpa_team_arn = "";
              action = (Unknown_value "" : mpa_operation);
            }
             : mpa_team_association)
         mpa_team_association_of_yojson "MpaTeamAssociation" _list path;
   }
    : get_mpa_team_association_output)

let get_default_key_replication_regions_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     enabled_replication_regions =
       value_for_key_or ~default:[] regions_of_yojson "EnabledReplicationRegions" _list path;
   }
    : get_default_key_replication_regions_output)

let certificate_signing_request_type_of_yojson = string_of_yojson

let get_certificate_signing_request_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     certificate_signing_request =
       value_for_key_or ~default:"" certificate_signing_request_type_of_yojson
         "CertificateSigningRequest" _list path;
   }
    : get_certificate_signing_request_output)

let export_key_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ wrapped_key = option_of_yojson (value_for_key wrapped_key_of_yojson "WrappedKey") _list path }
    : export_key_output)

let enable_default_key_replication_regions_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     enabled_replication_regions =
       value_for_key_or ~default:[] regions_of_yojson "EnabledReplicationRegions" _list path;
   }
    : enable_default_key_replication_regions_output)

let disassociate_mpa_team_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     mpa_team_association =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              association_state = (Unknown_value "" : association_state);
              mpa_team_arn = "";
              action = (Unknown_value "" : mpa_operation);
            }
             : mpa_team_association)
         mpa_team_association_of_yojson "MpaTeamAssociation" _list path;
   }
    : disassociate_mpa_team_output)

let disable_default_key_replication_regions_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     enabled_replication_regions =
       value_for_key_or ~default:[] regions_of_yojson "EnabledReplicationRegions" _list path;
   }
    : disable_default_key_replication_regions_output)

let delete_resource_policy_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let associate_mpa_team_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     mpa_team_association =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              association_state = (Unknown_value "" : association_state);
              mpa_team_arn = "";
              action = (Unknown_value "" : mpa_operation);
            }
             : mpa_team_association)
         mpa_team_association_of_yojson "MpaTeamAssociation" _list path;
   }
    : associate_mpa_team_output)

let key_summary_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     primary_region = option_of_yojson (value_for_key region_of_yojson "PrimaryRegion") _list path;
     multi_region_key_type =
       option_of_yojson
         (value_for_key multi_region_key_type_of_yojson "MultiRegionKeyType")
         _list path;
     enabled =
       value_for_key_or ~default:false Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
         "Enabled" _list path;
     exportable =
       value_for_key_or ~default:false Smaws_Lib.Smithy_api.Json_deserializers.boolean__of_yojson
         "Exportable" _list path;
     key_check_value =
       value_for_key_or ~default:"" key_check_value_of_yojson "KeyCheckValue" _list path;
     key_attributes =
       value_for_key_or
         ~default:
           ({
              key_modes_of_use =
                ({
                   no_restrictions = Some false;
                   derive_key = Some false;
                   verify = Some false;
                   sign = Some false;
                   generate = Some false;
                   unwrap = Some false;
                   wrap = Some false;
                   decrypt = Some false;
                   encrypt = Some false;
                 }
                  : key_modes_of_use);
              key_algorithm = (Unknown_value "" : key_algorithm);
              key_class = (Unknown_value "" : key_class);
              key_usage = (Unknown_value "" : key_usage);
            }
             : key_attributes)
         key_attributes_of_yojson "KeyAttributes" _list path;
     key_state =
       value_for_key_or
         ~default:(Unknown_value "" : key_state)
         key_state_of_yojson "KeyState" _list path;
     key_arn = value_for_key_or ~default:"" key_arn_of_yojson "KeyArn" _list path;
   }
    : key_summary)

let key_summary_list_of_yojson tree path = list_of_yojson key_summary_of_yojson tree path

let list_keys_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     keys = value_for_key_or ~default:[] key_summary_list_of_yojson "Keys" _list path;
   }
    : list_keys_output)

let aliases_of_yojson tree path = list_of_yojson alias_of_yojson tree path

let list_aliases_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     aliases = value_for_key_or ~default:[] aliases_of_yojson "Aliases" _list path;
   }
    : list_aliases_output)

let get_key_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              using_default_replication_regions = None;
              replication_status = None;
              primary_region = None;
              multi_region_key_type = None;
              derive_key_usage = None;
              delete_timestamp = None;
              delete_pending_timestamp = None;
              usage_stop_timestamp = None;
              usage_start_timestamp = None;
              create_timestamp = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              key_origin = (Unknown_value "" : key_origin);
              key_state = (Unknown_value "" : key_state);
              exportable = false;
              enabled = false;
              key_check_value_algorithm = (Unknown_value "" : key_check_value_algorithm);
              key_check_value = "";
              key_attributes =
                ({
                   key_modes_of_use =
                     ({
                        no_restrictions = Some false;
                        derive_key = Some false;
                        verify = Some false;
                        sign = Some false;
                        generate = Some false;
                        unwrap = Some false;
                        wrap = Some false;
                        decrypt = Some false;
                        encrypt = Some false;
                      }
                       : key_modes_of_use);
                   key_algorithm = (Unknown_value "" : key_algorithm);
                   key_class = (Unknown_value "" : key_class);
                   key_usage = (Unknown_value "" : key_usage);
                 }
                  : key_attributes);
              key_arn = "";
            }
             : key)
         key_of_yojson "Key" _list path;
   }
    : get_key_output)

let get_alias_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     alias =
       value_for_key_or
         ~default:({ key_arn = None; alias_name = "" } : alias)
         alias_of_yojson "Alias" _list path;
   }
    : get_alias_output)

let delete_key_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              using_default_replication_regions = None;
              replication_status = None;
              primary_region = None;
              multi_region_key_type = None;
              derive_key_usage = None;
              delete_timestamp = None;
              delete_pending_timestamp = None;
              usage_stop_timestamp = None;
              usage_start_timestamp = None;
              create_timestamp = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              key_origin = (Unknown_value "" : key_origin);
              key_state = (Unknown_value "" : key_state);
              exportable = false;
              enabled = false;
              key_check_value_algorithm = (Unknown_value "" : key_check_value_algorithm);
              key_check_value = "";
              key_attributes =
                ({
                   key_modes_of_use =
                     ({
                        no_restrictions = Some false;
                        derive_key = Some false;
                        verify = Some false;
                        sign = Some false;
                        generate = Some false;
                        unwrap = Some false;
                        wrap = Some false;
                        decrypt = Some false;
                        encrypt = Some false;
                      }
                       : key_modes_of_use);
                   key_algorithm = (Unknown_value "" : key_algorithm);
                   key_class = (Unknown_value "" : key_class);
                   key_usage = (Unknown_value "" : key_usage);
                 }
                  : key_attributes);
              key_arn = "";
            }
             : key)
         key_of_yojson "Key" _list path;
   }
    : delete_key_output)

let delete_alias_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let create_key_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              using_default_replication_regions = None;
              replication_status = None;
              primary_region = None;
              multi_region_key_type = None;
              derive_key_usage = None;
              delete_timestamp = None;
              delete_pending_timestamp = None;
              usage_stop_timestamp = None;
              usage_start_timestamp = None;
              create_timestamp = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              key_origin = (Unknown_value "" : key_origin);
              key_state = (Unknown_value "" : key_state);
              exportable = false;
              enabled = false;
              key_check_value_algorithm = (Unknown_value "" : key_check_value_algorithm);
              key_check_value = "";
              key_attributes =
                ({
                   key_modes_of_use =
                     ({
                        no_restrictions = Some false;
                        derive_key = Some false;
                        verify = Some false;
                        sign = Some false;
                        generate = Some false;
                        unwrap = Some false;
                        wrap = Some false;
                        decrypt = Some false;
                        encrypt = Some false;
                      }
                       : key_modes_of_use);
                   key_algorithm = (Unknown_value "" : key_algorithm);
                   key_class = (Unknown_value "" : key_class);
                   key_usage = (Unknown_value "" : key_usage);
                 }
                  : key_attributes);
              key_arn = "";
            }
             : key)
         key_of_yojson "Key" _list path;
   }
    : create_key_output)

let create_alias_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     alias =
       value_for_key_or
         ~default:({ key_arn = None; alias_name = "" } : alias)
         alias_of_yojson "Alias" _list path;
   }
    : create_alias_output)

let add_key_replication_regions_output_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key =
       value_for_key_or
         ~default:
           ({
              mpa_status = None;
              using_default_replication_regions = None;
              replication_status = None;
              primary_region = None;
              multi_region_key_type = None;
              derive_key_usage = None;
              delete_timestamp = None;
              delete_pending_timestamp = None;
              usage_stop_timestamp = None;
              usage_start_timestamp = None;
              create_timestamp = Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.);
              key_origin = (Unknown_value "" : key_origin);
              key_state = (Unknown_value "" : key_state);
              exportable = false;
              enabled = false;
              key_check_value_algorithm = (Unknown_value "" : key_check_value_algorithm);
              key_check_value = "";
              key_attributes =
                ({
                   key_modes_of_use =
                     ({
                        no_restrictions = Some false;
                        derive_key = Some false;
                        verify = Some false;
                        sign = Some false;
                        generate = Some false;
                        unwrap = Some false;
                        wrap = Some false;
                        decrypt = Some false;
                        encrypt = Some false;
                      }
                       : key_modes_of_use);
                   key_algorithm = (Unknown_value "" : key_algorithm);
                   key_class = (Unknown_value "" : key_class);
                   key_usage = (Unknown_value "" : key_usage);
                 }
                  : key_attributes);
              key_arn = "";
            }
             : key)
         key_of_yojson "Key" _list path;
   }
    : add_key_replication_regions_output)
