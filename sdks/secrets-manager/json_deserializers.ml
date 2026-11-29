open Smaws_Lib.Json.DeserializeHelpers
open Types

let error_message_of_yojson = string_of_yojson

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_not_found_exception)

let malformed_policy_document_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : malformed_policy_document_exception)

let invalid_request_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_request_exception)

let invalid_parameter_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_parameter_exception)

let internal_service_error_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : internal_service_error)

let boolean_type_of_yojson = bool_of_yojson
let name_type_of_yojson = string_of_yojson

let validation_errors_entry_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     error_message =
       option_of_yojson (value_for_key error_message_of_yojson "ErrorMessage") _list path;
     check_name = option_of_yojson (value_for_key name_type_of_yojson "CheckName") _list path;
   }
    : validation_errors_entry)

let validation_errors_type_of_yojson tree path =
  list_of_yojson validation_errors_entry_of_yojson tree path

let validate_resource_policy_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     validation_errors =
       option_of_yojson
         (value_for_key validation_errors_type_of_yojson "ValidationErrors")
         _list path;
     policy_validation_passed =
       Some
         (value_for_key_or ~default:false boolean_type_of_yojson "PolicyValidationPassed" _list path);
   }
    : validate_resource_policy_response)

let secret_id_type_of_yojson = string_of_yojson
let non_empty_resource_policy_type_of_yojson = string_of_yojson

let limit_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : limit_exceeded_exception)

let secret_arn_type_of_yojson = string_of_yojson
let secret_name_type_of_yojson = string_of_yojson

let update_secret_version_stage_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : update_secret_version_stage_response)

let secret_version_stage_type_of_yojson = string_of_yojson
let secret_version_id_type_of_yojson = string_of_yojson

let resource_exists_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_exists_exception)

let precondition_not_met_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : precondition_not_met_exception)

let encryption_failure_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : encryption_failure)

let decryption_failure_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : decryption_failure)

let update_secret_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     version_id =
       option_of_yojson (value_for_key secret_version_id_type_of_yojson "VersionId") _list path;
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : update_secret_response)

let description_type_of_yojson = string_of_yojson
let kms_key_id_type_of_yojson = string_of_yojson
let secret_binary_type_of_yojson = blob_of_yojson
let secret_string_type_of_yojson = string_of_yojson
let medea_type_type_of_yojson = string_of_yojson
let tag_key_type_of_yojson = string_of_yojson
let tag_value_type_of_yojson = string_of_yojson

let tag_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = option_of_yojson (value_for_key tag_value_type_of_yojson "Value") _list path;
     key = option_of_yojson (value_for_key tag_key_type_of_yojson "Key") _list path;
   }
    : tag)

let tag_list_type_of_yojson tree path = list_of_yojson tag_of_yojson tree path

let stop_replication_to_replica_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path }
    : stop_replication_to_replica_response)

let rotate_secret_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     version_id =
       option_of_yojson (value_for_key secret_version_id_type_of_yojson "VersionId") _list path;
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : rotate_secret_response)

let rotation_lambda_arn_type_of_yojson = string_of_yojson
let automatically_rotate_after_days_type_of_yojson = long_of_yojson
let duration_type_of_yojson = string_of_yojson
let schedule_expression_type_of_yojson = string_of_yojson

let rotation_rules_type_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     schedule_expression =
       option_of_yojson
         (value_for_key schedule_expression_type_of_yojson "ScheduleExpression")
         _list path;
     duration = option_of_yojson (value_for_key duration_type_of_yojson "Duration") _list path;
     automatically_after_days =
       option_of_yojson
         (value_for_key automatically_rotate_after_days_type_of_yojson "AutomaticallyAfterDays")
         _list path;
   }
    : rotation_rules_type)

let external_secret_rotation_metadata_item_key_type_of_yojson = string_of_yojson
let external_secret_rotation_metadata_item_value_type_of_yojson = string_of_yojson

let external_secret_rotation_metadata_item_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value =
       option_of_yojson
         (value_for_key external_secret_rotation_metadata_item_value_type_of_yojson "Value")
         _list path;
     key =
       option_of_yojson
         (value_for_key external_secret_rotation_metadata_item_key_type_of_yojson "Key")
         _list path;
   }
    : external_secret_rotation_metadata_item)

let external_secret_rotation_metadata_type_of_yojson tree path =
  list_of_yojson external_secret_rotation_metadata_item_of_yojson tree path

let role_arn_type_of_yojson = string_of_yojson

let restore_secret_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : restore_secret_response)

let region_type_of_yojson = string_of_yojson

let status_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "InProgress" -> InProgress
    | `String "Failed" -> Failed
    | `String "InSync" -> InSync
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "StatusType")
     : status_type)
    : status_type)

let status_message_type_of_yojson = string_of_yojson
let last_accessed_date_type_of_yojson = timestamp_epoch_seconds_of_yojson

let replication_status_type_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     last_accessed_date =
       option_of_yojson
         (value_for_key last_accessed_date_type_of_yojson "LastAccessedDate")
         _list path;
     status_message =
       option_of_yojson (value_for_key status_message_type_of_yojson "StatusMessage") _list path;
     status = option_of_yojson (value_for_key status_type_of_yojson "Status") _list path;
     kms_key_id = option_of_yojson (value_for_key kms_key_id_type_of_yojson "KmsKeyId") _list path;
     region = option_of_yojson (value_for_key region_type_of_yojson "Region") _list path;
   }
    : replication_status_type)

let replication_status_list_type_of_yojson tree path =
  list_of_yojson replication_status_type_of_yojson tree path

let replicate_secret_to_regions_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     replication_status =
       option_of_yojson
         (value_for_key replication_status_list_type_of_yojson "ReplicationStatus")
         _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : replicate_secret_to_regions_response)

let remove_regions_from_replication_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     replication_status =
       option_of_yojson
         (value_for_key replication_status_list_type_of_yojson "ReplicationStatus")
         _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : remove_regions_from_replication_response)

let secret_version_stages_type_of_yojson tree path =
  list_of_yojson secret_version_stage_type_of_yojson tree path

let put_secret_value_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     version_stages =
       option_of_yojson
         (value_for_key secret_version_stages_type_of_yojson "VersionStages")
         _list path;
     version_id =
       option_of_yojson (value_for_key secret_version_id_type_of_yojson "VersionId") _list path;
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : put_secret_value_response)

let public_policy_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : public_policy_exception)

let put_resource_policy_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     name = option_of_yojson (value_for_key name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : put_resource_policy_response)

let invalid_next_token_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_next_token_exception)

let created_date_type_of_yojson = timestamp_epoch_seconds_of_yojson
let kms_key_id_list_type_of_yojson tree path = list_of_yojson kms_key_id_type_of_yojson tree path

let secret_versions_list_entry_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     kms_key_ids =
       option_of_yojson (value_for_key kms_key_id_list_type_of_yojson "KmsKeyIds") _list path;
     created_date =
       option_of_yojson (value_for_key created_date_type_of_yojson "CreatedDate") _list path;
     last_accessed_date =
       option_of_yojson
         (value_for_key last_accessed_date_type_of_yojson "LastAccessedDate")
         _list path;
     version_stages =
       option_of_yojson
         (value_for_key secret_version_stages_type_of_yojson "VersionStages")
         _list path;
     version_id =
       option_of_yojson (value_for_key secret_version_id_type_of_yojson "VersionId") _list path;
   }
    : secret_versions_list_entry)

let secret_versions_list_type_of_yojson tree path =
  list_of_yojson secret_versions_list_entry_of_yojson tree path

let next_token_type_of_yojson = string_of_yojson

let list_secret_version_ids_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
     next_token = option_of_yojson (value_for_key next_token_type_of_yojson "NextToken") _list path;
     versions =
       option_of_yojson (value_for_key secret_versions_list_type_of_yojson "Versions") _list path;
   }
    : list_secret_version_ids_response)

let rotation_enabled_type_of_yojson = bool_of_yojson
let last_rotated_date_type_of_yojson = timestamp_epoch_seconds_of_yojson
let last_changed_date_type_of_yojson = timestamp_epoch_seconds_of_yojson
let deleted_date_type_of_yojson = timestamp_epoch_seconds_of_yojson
let next_rotation_date_type_of_yojson = timestamp_epoch_seconds_of_yojson

let secret_versions_to_stages_map_type_of_yojson tree path =
  map_of_yojson secret_version_id_type_of_yojson secret_version_stages_type_of_yojson tree path

let owning_service_type_of_yojson = string_of_yojson
let timestamp_type_of_yojson = timestamp_epoch_seconds_of_yojson

let secret_list_entry_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     primary_region =
       option_of_yojson (value_for_key region_type_of_yojson "PrimaryRegion") _list path;
     created_date =
       option_of_yojson (value_for_key timestamp_type_of_yojson "CreatedDate") _list path;
     owning_service =
       option_of_yojson (value_for_key owning_service_type_of_yojson "OwningService") _list path;
     secret_versions_to_stages =
       option_of_yojson
         (value_for_key secret_versions_to_stages_map_type_of_yojson "SecretVersionsToStages")
         _list path;
     tags = option_of_yojson (value_for_key tag_list_type_of_yojson "Tags") _list path;
     next_rotation_date =
       option_of_yojson
         (value_for_key next_rotation_date_type_of_yojson "NextRotationDate")
         _list path;
     deleted_date =
       option_of_yojson (value_for_key deleted_date_type_of_yojson "DeletedDate") _list path;
     last_accessed_date =
       option_of_yojson
         (value_for_key last_accessed_date_type_of_yojson "LastAccessedDate")
         _list path;
     last_changed_date =
       option_of_yojson
         (value_for_key last_changed_date_type_of_yojson "LastChangedDate")
         _list path;
     last_rotated_date =
       option_of_yojson
         (value_for_key last_rotated_date_type_of_yojson "LastRotatedDate")
         _list path;
     external_secret_rotation_role_arn =
       option_of_yojson
         (value_for_key role_arn_type_of_yojson "ExternalSecretRotationRoleArn")
         _list path;
     external_secret_rotation_metadata =
       option_of_yojson
         (value_for_key external_secret_rotation_metadata_type_of_yojson
            "ExternalSecretRotationMetadata")
         _list path;
     rotation_rules =
       option_of_yojson (value_for_key rotation_rules_type_of_yojson "RotationRules") _list path;
     rotation_lambda_ar_n =
       option_of_yojson
         (value_for_key rotation_lambda_arn_type_of_yojson "RotationLambdaARN")
         _list path;
     rotation_enabled =
       option_of_yojson (value_for_key rotation_enabled_type_of_yojson "RotationEnabled") _list path;
     kms_key_id = option_of_yojson (value_for_key kms_key_id_type_of_yojson "KmsKeyId") _list path;
     description =
       option_of_yojson (value_for_key description_type_of_yojson "Description") _list path;
     type_ = option_of_yojson (value_for_key medea_type_type_of_yojson "Type") _list path;
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : secret_list_entry)

let secret_list_type_of_yojson tree path = list_of_yojson secret_list_entry_of_yojson tree path

let list_secrets_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_type_of_yojson "NextToken") _list path;
     secret_list =
       option_of_yojson (value_for_key secret_list_type_of_yojson "SecretList") _list path;
   }
    : list_secrets_response)

let get_secret_value_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     created_date =
       option_of_yojson (value_for_key created_date_type_of_yojson "CreatedDate") _list path;
     version_stages =
       option_of_yojson
         (value_for_key secret_version_stages_type_of_yojson "VersionStages")
         _list path;
     secret_string =
       option_of_yojson (value_for_key secret_string_type_of_yojson "SecretString") _list path;
     secret_binary =
       option_of_yojson (value_for_key secret_binary_type_of_yojson "SecretBinary") _list path;
     version_id =
       option_of_yojson (value_for_key secret_version_id_type_of_yojson "VersionId") _list path;
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : get_secret_value_response)

let get_resource_policy_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     resource_policy =
       option_of_yojson
         (value_for_key non_empty_resource_policy_type_of_yojson "ResourcePolicy")
         _list path;
     name = option_of_yojson (value_for_key name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : get_resource_policy_response)

let random_password_type_of_yojson = string_of_yojson

let get_random_password_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     random_password =
       option_of_yojson (value_for_key random_password_type_of_yojson "RandomPassword") _list path;
   }
    : get_random_password_response)

let describe_secret_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     replication_status =
       option_of_yojson
         (value_for_key replication_status_list_type_of_yojson "ReplicationStatus")
         _list path;
     primary_region =
       option_of_yojson (value_for_key region_type_of_yojson "PrimaryRegion") _list path;
     created_date =
       option_of_yojson (value_for_key timestamp_type_of_yojson "CreatedDate") _list path;
     owning_service =
       option_of_yojson (value_for_key owning_service_type_of_yojson "OwningService") _list path;
     version_ids_to_stages =
       option_of_yojson
         (value_for_key secret_versions_to_stages_map_type_of_yojson "VersionIdsToStages")
         _list path;
     tags = option_of_yojson (value_for_key tag_list_type_of_yojson "Tags") _list path;
     next_rotation_date =
       option_of_yojson
         (value_for_key next_rotation_date_type_of_yojson "NextRotationDate")
         _list path;
     deleted_date =
       option_of_yojson (value_for_key deleted_date_type_of_yojson "DeletedDate") _list path;
     last_accessed_date =
       option_of_yojson
         (value_for_key last_accessed_date_type_of_yojson "LastAccessedDate")
         _list path;
     last_changed_date =
       option_of_yojson
         (value_for_key last_changed_date_type_of_yojson "LastChangedDate")
         _list path;
     last_rotated_date =
       option_of_yojson
         (value_for_key last_rotated_date_type_of_yojson "LastRotatedDate")
         _list path;
     external_secret_rotation_role_arn =
       option_of_yojson
         (value_for_key role_arn_type_of_yojson "ExternalSecretRotationRoleArn")
         _list path;
     external_secret_rotation_metadata =
       option_of_yojson
         (value_for_key external_secret_rotation_metadata_type_of_yojson
            "ExternalSecretRotationMetadata")
         _list path;
     rotation_rules =
       option_of_yojson (value_for_key rotation_rules_type_of_yojson "RotationRules") _list path;
     rotation_lambda_ar_n =
       option_of_yojson
         (value_for_key rotation_lambda_arn_type_of_yojson "RotationLambdaARN")
         _list path;
     rotation_enabled =
       option_of_yojson (value_for_key rotation_enabled_type_of_yojson "RotationEnabled") _list path;
     kms_key_id = option_of_yojson (value_for_key kms_key_id_type_of_yojson "KmsKeyId") _list path;
     description =
       option_of_yojson (value_for_key description_type_of_yojson "Description") _list path;
     type_ = option_of_yojson (value_for_key medea_type_type_of_yojson "Type") _list path;
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : describe_secret_response)

let deletion_date_type_of_yojson = timestamp_epoch_seconds_of_yojson

let delete_secret_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     deletion_date =
       option_of_yojson (value_for_key deletion_date_type_of_yojson "DeletionDate") _list path;
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : delete_secret_response)

let delete_resource_policy_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     name = option_of_yojson (value_for_key name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : delete_resource_policy_response)

let create_secret_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     replication_status =
       option_of_yojson
         (value_for_key replication_status_list_type_of_yojson "ReplicationStatus")
         _list path;
     version_id =
       option_of_yojson (value_for_key secret_version_id_type_of_yojson "VersionId") _list path;
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : create_secret_response)

let cancel_rotate_secret_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     version_id =
       option_of_yojson (value_for_key secret_version_id_type_of_yojson "VersionId") _list path;
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : cancel_rotate_secret_response)

let secret_value_entry_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     created_date =
       option_of_yojson (value_for_key created_date_type_of_yojson "CreatedDate") _list path;
     version_stages =
       option_of_yojson
         (value_for_key secret_version_stages_type_of_yojson "VersionStages")
         _list path;
     secret_string =
       option_of_yojson (value_for_key secret_string_type_of_yojson "SecretString") _list path;
     secret_binary =
       option_of_yojson (value_for_key secret_binary_type_of_yojson "SecretBinary") _list path;
     version_id =
       option_of_yojson (value_for_key secret_version_id_type_of_yojson "VersionId") _list path;
     name = option_of_yojson (value_for_key secret_name_type_of_yojson "Name") _list path;
     ar_n = option_of_yojson (value_for_key secret_arn_type_of_yojson "ARN") _list path;
   }
    : secret_value_entry)

let secret_values_type_of_yojson tree path = list_of_yojson secret_value_entry_of_yojson tree path
let error_code_of_yojson = string_of_yojson

let api_error_type_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path;
     error_code = option_of_yojson (value_for_key error_code_of_yojson "ErrorCode") _list path;
     secret_id = option_of_yojson (value_for_key secret_id_type_of_yojson "SecretId") _list path;
   }
    : api_error_type)

let api_error_list_type_of_yojson tree path = list_of_yojson api_error_type_of_yojson tree path

let batch_get_secret_value_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     errors = option_of_yojson (value_for_key api_error_list_type_of_yojson "Errors") _list path;
     next_token = option_of_yojson (value_for_key next_token_type_of_yojson "NextToken") _list path;
     secret_values =
       option_of_yojson (value_for_key secret_values_type_of_yojson "SecretValues") _list path;
   }
    : batch_get_secret_value_response)
