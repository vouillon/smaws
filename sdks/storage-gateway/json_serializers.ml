open Smaws_Lib.Json.SerializeHelpers
open Types

let long_to_yojson = long_to_yojson
let target_ar_n_to_yojson = string_to_yojson
let network_interface_id_to_yojson = string_to_yojson
let positive_int_object_to_yojson = int_to_yojson
let boolean2_to_yojson = bool_to_yojson
let volume_ar_n_to_yojson = string_to_yojson
let gateway_ar_n_to_yojson = string_to_yojson
let volume_ar_ns_to_yojson tree = list_to_yojson volume_ar_n_to_yojson tree
let vtl_device_ar_n_to_yojson = string_to_yojson
let vtl_device_ar_ns_to_yojson tree = list_to_yojson vtl_device_ar_n_to_yojson tree
let user_list_user_to_yojson = string_to_yojson
let user_list_to_yojson tree = list_to_yojson user_list_user_to_yojson tree
let device_type_to_yojson = string_to_yojson

let update_vtl_device_type_input_to_yojson (x : update_vtl_device_type_input) =
  assoc_to_yojson
    [
      ("DeviceType", Some (device_type_to_yojson x.device_type));
      ("VTLDeviceARN", Some (vtl_device_ar_n_to_yojson x.vtl_device_ar_n));
    ]

let hour_of_day_to_yojson = int_to_yojson
let recurrence_in_hours_to_yojson = int_to_yojson
let description_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tags_to_yojson tree = list_to_yojson tag_to_yojson tree

let update_snapshot_schedule_input_to_yojson (x : update_snapshot_schedule_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Description", option_to_yojson description_to_yojson x.description);
      ("RecurrenceInHours", Some (recurrence_in_hours_to_yojson x.recurrence_in_hours));
      ("StartAt", Some (hour_of_day_to_yojson x.start_at));
      ("VolumeARN", Some (volume_ar_n_to_yojson x.volume_ar_n));
    ]

let smb_security_strategy_to_yojson (x : smb_security_strategy) =
  match x with
  | MandatoryEncryptionNoAes128 -> `String "MandatoryEncryptionNoAes128"
  | MandatoryEncryption -> `String "MandatoryEncryption"
  | MandatorySigning -> `String "MandatorySigning"
  | ClientSpecified -> `String "ClientSpecified"
  | Unknown_value v -> `String v

let update_smb_security_strategy_input_to_yojson (x : update_smb_security_strategy_input) =
  assoc_to_yojson
    [
      ("SMBSecurityStrategy", Some (smb_security_strategy_to_yojson x.smb_security_strategy));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let smb_local_groups_to_yojson (x : smb_local_groups) =
  assoc_to_yojson [ ("GatewayAdmins", option_to_yojson user_list_to_yojson x.gateway_admins) ]

let update_smb_local_groups_input_to_yojson (x : update_smb_local_groups_input) =
  assoc_to_yojson
    [
      ("SMBLocalGroups", Some (smb_local_groups_to_yojson x.smb_local_groups));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let boolean__to_yojson = bool_to_yojson

let update_smb_file_share_visibility_input_to_yojson (x : update_smb_file_share_visibility_input) =
  assoc_to_yojson
    [
      ("FileSharesVisible", Some (boolean__to_yojson x.file_shares_visible));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let file_share_ar_n_to_yojson = string_to_yojson

let encryption_type_to_yojson (x : encryption_type) =
  match x with
  | DsseKms -> `String "DsseKms"
  | SseKms -> `String "SseKms"
  | SseS3 -> `String "SseS3"
  | Unknown_value v -> `String v

let kms_key_to_yojson = string_to_yojson
let storage_class_to_yojson = string_to_yojson

let object_ac_l_to_yojson (x : object_ac_l) =
  match x with
  | Aws_exec_read -> `String "aws-exec-read"
  | Bucket_owner_full_control -> `String "bucket-owner-full-control"
  | Bucket_owner_read -> `String "bucket-owner-read"
  | Authenticated_read -> `String "authenticated-read"
  | Public_read_write -> `String "public-read-write"
  | Public_read -> `String "public-read"
  | Private -> `String "private"
  | Unknown_value v -> `String v

let audit_destination_ar_n_to_yojson = string_to_yojson

let case_sensitivity_to_yojson (x : case_sensitivity) =
  match x with
  | CaseSensitive -> `String "CaseSensitive"
  | ClientSpecified -> `String "ClientSpecified"
  | Unknown_value v -> `String v

let file_share_name_to_yojson = string_to_yojson
let cache_stale_timeout_in_seconds_to_yojson = int_to_yojson

let cache_attributes_to_yojson (x : cache_attributes) =
  assoc_to_yojson
    [
      ( "CacheStaleTimeoutInSeconds",
        option_to_yojson cache_stale_timeout_in_seconds_to_yojson x.cache_stale_timeout_in_seconds
      );
    ]

let notification_policy_to_yojson = string_to_yojson

let update_smb_file_share_input_to_yojson (x : update_smb_file_share_input) =
  assoc_to_yojson
    [
      ("OplocksEnabled", option_to_yojson boolean__to_yojson x.oplocks_enabled);
      ("NotificationPolicy", option_to_yojson notification_policy_to_yojson x.notification_policy);
      ("CacheAttributes", option_to_yojson cache_attributes_to_yojson x.cache_attributes);
      ("FileShareName", option_to_yojson file_share_name_to_yojson x.file_share_name);
      ("CaseSensitivity", option_to_yojson case_sensitivity_to_yojson x.case_sensitivity);
      ( "AuditDestinationARN",
        option_to_yojson audit_destination_ar_n_to_yojson x.audit_destination_ar_n );
      ("InvalidUserList", option_to_yojson user_list_to_yojson x.invalid_user_list);
      ("ValidUserList", option_to_yojson user_list_to_yojson x.valid_user_list);
      ("AdminUserList", option_to_yojson user_list_to_yojson x.admin_user_list);
      ("AccessBasedEnumeration", option_to_yojson boolean__to_yojson x.access_based_enumeration);
      ("SMBACLEnabled", option_to_yojson boolean__to_yojson x.smbacl_enabled);
      ("RequesterPays", option_to_yojson boolean__to_yojson x.requester_pays);
      ("GuessMIMETypeEnabled", option_to_yojson boolean__to_yojson x.guess_mime_type_enabled);
      ("ReadOnly", option_to_yojson boolean__to_yojson x.read_only);
      ("ObjectACL", option_to_yojson object_ac_l_to_yojson x.object_ac_l);
      ("DefaultStorageClass", option_to_yojson storage_class_to_yojson x.default_storage_class);
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("KMSEncrypted", option_to_yojson boolean__to_yojson x.kms_encrypted);
      ("EncryptionType", option_to_yojson encryption_type_to_yojson x.encryption_type);
      ("FileShareARN", Some (file_share_ar_n_to_yojson x.file_share_ar_n));
    ]

let permission_mode_to_yojson = string_to_yojson
let permission_id_to_yojson = long_to_yojson

let nfs_file_share_defaults_to_yojson (x : nfs_file_share_defaults) =
  assoc_to_yojson
    [
      ("OwnerId", option_to_yojson permission_id_to_yojson x.owner_id);
      ("GroupId", option_to_yojson permission_id_to_yojson x.group_id);
      ("DirectoryMode", option_to_yojson permission_mode_to_yojson x.directory_mode);
      ("FileMode", option_to_yojson permission_mode_to_yojson x.file_mode);
    ]

let ipv4_or_ipv6_address_cid_r_to_yojson = string_to_yojson
let file_share_client_list_to_yojson tree = list_to_yojson ipv4_or_ipv6_address_cid_r_to_yojson tree
let squash_to_yojson = string_to_yojson

let update_nfs_file_share_input_to_yojson (x : update_nfs_file_share_input) =
  assoc_to_yojson
    [
      ( "AuditDestinationARN",
        option_to_yojson audit_destination_ar_n_to_yojson x.audit_destination_ar_n );
      ("NotificationPolicy", option_to_yojson notification_policy_to_yojson x.notification_policy);
      ("CacheAttributes", option_to_yojson cache_attributes_to_yojson x.cache_attributes);
      ("FileShareName", option_to_yojson file_share_name_to_yojson x.file_share_name);
      ("RequesterPays", option_to_yojson boolean__to_yojson x.requester_pays);
      ("GuessMIMETypeEnabled", option_to_yojson boolean__to_yojson x.guess_mime_type_enabled);
      ("ReadOnly", option_to_yojson boolean__to_yojson x.read_only);
      ("Squash", option_to_yojson squash_to_yojson x.squash);
      ("ClientList", option_to_yojson file_share_client_list_to_yojson x.client_list);
      ("ObjectACL", option_to_yojson object_ac_l_to_yojson x.object_ac_l);
      ("DefaultStorageClass", option_to_yojson storage_class_to_yojson x.default_storage_class);
      ( "NFSFileShareDefaults",
        option_to_yojson nfs_file_share_defaults_to_yojson x.nfs_file_share_defaults );
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("KMSEncrypted", option_to_yojson boolean__to_yojson x.kms_encrypted);
      ("EncryptionType", option_to_yojson encryption_type_to_yojson x.encryption_type);
      ("FileShareARN", Some (file_share_ar_n_to_yojson x.file_share_ar_n));
    ]

let minute_of_hour_to_yojson = int_to_yojson
let day_of_week_to_yojson = int_to_yojson
let day_of_month_to_yojson = int_to_yojson

let automatic_update_policy_to_yojson (x : automatic_update_policy) =
  match x with
  | EMERGENCY_VERSIONS_ONLY -> `String "EMERGENCY_VERSIONS_ONLY"
  | ALL_VERSIONS -> `String "ALL_VERSIONS"
  | Unknown_value v -> `String v

let software_update_preferences_to_yojson (x : software_update_preferences) =
  assoc_to_yojson
    [
      ( "AutomaticUpdatePolicy",
        option_to_yojson automatic_update_policy_to_yojson x.automatic_update_policy );
    ]

let update_maintenance_start_time_input_to_yojson (x : update_maintenance_start_time_input) =
  assoc_to_yojson
    [
      ( "SoftwareUpdatePreferences",
        option_to_yojson software_update_preferences_to_yojson x.software_update_preferences );
      ("DayOfMonth", option_to_yojson day_of_month_to_yojson x.day_of_month);
      ("DayOfWeek", option_to_yojson day_of_week_to_yojson x.day_of_week);
      ("MinuteOfHour", option_to_yojson minute_of_hour_to_yojson x.minute_of_hour);
      ("HourOfDay", option_to_yojson hour_of_day_to_yojson x.hour_of_day);
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let update_gateway_software_now_input_to_yojson (x : update_gateway_software_now_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let gateway_name_to_yojson = string_to_yojson
let gateway_timezone_to_yojson = string_to_yojson
let cloud_watch_log_group_ar_n_to_yojson = string_to_yojson

let gateway_capacity_to_yojson (x : gateway_capacity) =
  match x with
  | Large -> `String "Large"
  | Medium -> `String "Medium"
  | Small -> `String "Small"
  | Unknown_value v -> `String v

let update_gateway_information_input_to_yojson (x : update_gateway_information_input) =
  assoc_to_yojson
    [
      ("GatewayCapacity", option_to_yojson gateway_capacity_to_yojson x.gateway_capacity);
      ( "CloudWatchLogGroupARN",
        option_to_yojson cloud_watch_log_group_ar_n_to_yojson x.cloud_watch_log_group_ar_n );
      ("GatewayTimezone", option_to_yojson gateway_timezone_to_yojson x.gateway_timezone);
      ("GatewayName", option_to_yojson gateway_name_to_yojson x.gateway_name);
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let file_system_association_ar_n_to_yojson = string_to_yojson
let domain_user_name_to_yojson = string_to_yojson
let domain_user_password_to_yojson = string_to_yojson

let update_file_system_association_input_to_yojson (x : update_file_system_association_input) =
  assoc_to_yojson
    [
      ("CacheAttributes", option_to_yojson cache_attributes_to_yojson x.cache_attributes);
      ( "AuditDestinationARN",
        option_to_yojson audit_destination_ar_n_to_yojson x.audit_destination_ar_n );
      ("Password", option_to_yojson domain_user_password_to_yojson x.password);
      ("UserName", option_to_yojson domain_user_name_to_yojson x.user_name);
      ( "FileSystemAssociationARN",
        Some (file_system_association_ar_n_to_yojson x.file_system_association_ar_n) );
    ]

let iqn_name_to_yojson = string_to_yojson
let chap_secret_to_yojson = string_to_yojson

let update_chap_credentials_input_to_yojson (x : update_chap_credentials_input) =
  assoc_to_yojson
    [
      ( "SecretToAuthenticateTarget",
        option_to_yojson chap_secret_to_yojson x.secret_to_authenticate_target );
      ("InitiatorName", Some (iqn_name_to_yojson x.initiator_name));
      ( "SecretToAuthenticateInitiator",
        Some (chap_secret_to_yojson x.secret_to_authenticate_initiator) );
      ("TargetARN", Some (target_ar_n_to_yojson x.target_ar_n));
    ]

let days_of_week_to_yojson tree = list_to_yojson day_of_week_to_yojson tree
let bandwidth_upload_rate_limit_to_yojson = long_to_yojson
let bandwidth_download_rate_limit_to_yojson = long_to_yojson

let bandwidth_rate_limit_interval_to_yojson (x : bandwidth_rate_limit_interval) =
  assoc_to_yojson
    [
      ( "AverageDownloadRateLimitInBitsPerSec",
        option_to_yojson bandwidth_download_rate_limit_to_yojson
          x.average_download_rate_limit_in_bits_per_sec );
      ( "AverageUploadRateLimitInBitsPerSec",
        option_to_yojson bandwidth_upload_rate_limit_to_yojson
          x.average_upload_rate_limit_in_bits_per_sec );
      ("DaysOfWeek", Some (days_of_week_to_yojson x.days_of_week));
      ("EndMinuteOfHour", Some (minute_of_hour_to_yojson x.end_minute_of_hour));
      ("EndHourOfDay", Some (hour_of_day_to_yojson x.end_hour_of_day));
      ("StartMinuteOfHour", Some (minute_of_hour_to_yojson x.start_minute_of_hour));
      ("StartHourOfDay", Some (hour_of_day_to_yojson x.start_hour_of_day));
    ]

let bandwidth_rate_limit_intervals_to_yojson tree =
  list_to_yojson bandwidth_rate_limit_interval_to_yojson tree

let update_bandwidth_rate_limit_schedule_input_to_yojson
    (x : update_bandwidth_rate_limit_schedule_input) =
  assoc_to_yojson
    [
      ( "BandwidthRateLimitIntervals",
        Some (bandwidth_rate_limit_intervals_to_yojson x.bandwidth_rate_limit_intervals) );
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let update_bandwidth_rate_limit_input_to_yojson (x : update_bandwidth_rate_limit_input) =
  assoc_to_yojson
    [
      ( "AverageDownloadRateLimitInBitsPerSec",
        option_to_yojson bandwidth_download_rate_limit_to_yojson
          x.average_download_rate_limit_in_bits_per_sec );
      ( "AverageUploadRateLimitInBitsPerSec",
        option_to_yojson bandwidth_upload_rate_limit_to_yojson
          x.average_upload_rate_limit_in_bits_per_sec );
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let tape_barcode_prefix_to_yojson = string_to_yojson
let pool_id_to_yojson = string_to_yojson
let tape_size_to_yojson = long_to_yojson
let minimum_num_tapes_to_yojson = int_to_yojson

let automatic_tape_creation_rule_to_yojson (x : automatic_tape_creation_rule) =
  assoc_to_yojson
    [
      ("Worm", option_to_yojson boolean2_to_yojson x.worm);
      ("MinimumNumTapes", Some (minimum_num_tapes_to_yojson x.minimum_num_tapes));
      ("TapeSizeInBytes", Some (tape_size_to_yojson x.tape_size_in_bytes));
      ("PoolId", Some (pool_id_to_yojson x.pool_id));
      ("TapeBarcodePrefix", Some (tape_barcode_prefix_to_yojson x.tape_barcode_prefix));
    ]

let automatic_tape_creation_rules_to_yojson tree =
  list_to_yojson automatic_tape_creation_rule_to_yojson tree

let update_automatic_tape_creation_policy_input_to_yojson
    (x : update_automatic_tape_creation_policy_input) =
  assoc_to_yojson
    [
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
      ( "AutomaticTapeCreationRules",
        Some (automatic_tape_creation_rules_to_yojson x.automatic_tape_creation_rules) );
    ]

let timeout_in_seconds_to_yojson = int_to_yojson
let target_name_to_yojson = string_to_yojson
let tape_ar_n_to_yojson = string_to_yojson
let tape_barcode_to_yojson = string_to_yojson

let tape_storage_class_to_yojson (x : tape_storage_class) =
  match x with
  | GLACIER -> `String "GLACIER"
  | DEEP_ARCHIVE -> `String "DEEP_ARCHIVE"
  | Unknown_value v -> `String v

let tape_drive_type_to_yojson = string_to_yojson
let tape_ar_ns_to_yojson tree = list_to_yojson tape_ar_n_to_yojson tree
let tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree
let disk_id_to_yojson = string_to_yojson
let snapshot_id_to_yojson = string_to_yojson

let start_gateway_input_to_yojson (x : start_gateway_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let cache_report_ar_n_to_yojson = string_to_yojson
let role_to_yojson = string_to_yojson
let location_ar_n_to_yojson = string_to_yojson
let region_id_to_yojson = string_to_yojson
let dns_host_name_to_yojson = string_to_yojson

let cache_report_filter_name_to_yojson (x : cache_report_filter_name) =
  match x with
  | UploadFailureReason -> `String "UploadFailureReason"
  | UploadState -> `String "UploadState"
  | Unknown_value v -> `String v

let cache_report_filter_value_to_yojson = string_to_yojson

let cache_report_filter_values_to_yojson tree =
  list_to_yojson cache_report_filter_value_to_yojson tree

let cache_report_filter_to_yojson (x : cache_report_filter) =
  assoc_to_yojson
    [
      ("Values", Some (cache_report_filter_values_to_yojson x.values));
      ("Name", Some (cache_report_filter_name_to_yojson x.name));
    ]

let cache_report_filter_list_to_yojson tree = list_to_yojson cache_report_filter_to_yojson tree
let client_token_to_yojson = string_to_yojson

let start_cache_report_input_to_yojson (x : start_cache_report_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("ClientToken", Some (client_token_to_yojson x.client_token));
      ("ExclusionFilters", option_to_yojson cache_report_filter_list_to_yojson x.exclusion_filters);
      ("InclusionFilters", option_to_yojson cache_report_filter_list_to_yojson x.inclusion_filters);
      ("VPCEndpointDNSName", option_to_yojson dns_host_name_to_yojson x.vpc_endpoint_dns_name);
      ("BucketRegion", Some (region_id_to_yojson x.bucket_region));
      ("LocationARN", Some (location_ar_n_to_yojson x.location_ar_n));
      ("Role", Some (role_to_yojson x.role));
      ("FileShareARN", Some (file_share_ar_n_to_yojson x.file_share_ar_n));
    ]

let start_availability_monitor_test_input_to_yojson (x : start_availability_monitor_test_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let shutdown_gateway_input_to_yojson (x : shutdown_gateway_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let smb_guest_password_to_yojson = string_to_yojson

let set_smb_guest_password_input_to_yojson (x : set_smb_guest_password_input) =
  assoc_to_yojson
    [
      ("Password", Some (smb_guest_password_to_yojson x.password));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let local_console_password_to_yojson = string_to_yojson

let set_local_console_password_input_to_yojson (x : set_local_console_password_input) =
  assoc_to_yojson
    [
      ("LocalConsolePassword", Some (local_console_password_to_yojson x.local_console_password));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let retrieve_tape_recovery_point_input_to_yojson (x : retrieve_tape_recovery_point_input) =
  assoc_to_yojson
    [
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
      ("TapeARN", Some (tape_ar_n_to_yojson x.tape_ar_n));
    ]

let retrieve_tape_archive_input_to_yojson (x : retrieve_tape_archive_input) =
  assoc_to_yojson
    [
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
      ("TapeARN", Some (tape_ar_n_to_yojson x.tape_ar_n));
    ]

let reset_cache_input_to_yojson (x : reset_cache_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let resource_ar_n_to_yojson = string_to_yojson

let remove_tags_from_resource_input_to_yojson (x : remove_tags_from_resource_input) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_keys_to_yojson x.tag_keys));
      ("ResourceARN", Some (resource_ar_n_to_yojson x.resource_ar_n));
    ]

let folder_to_yojson = string_to_yojson
let folder_list_to_yojson tree = list_to_yojson folder_to_yojson tree

let refresh_cache_input_to_yojson (x : refresh_cache_input) =
  assoc_to_yojson
    [
      ("Recursive", option_to_yojson boolean__to_yojson x.recursive);
      ("FolderList", option_to_yojson folder_list_to_yojson x.folder_list);
      ("FileShareARN", Some (file_share_ar_n_to_yojson x.file_share_ar_n));
    ]

let notify_when_uploaded_input_to_yojson (x : notify_when_uploaded_input) =
  assoc_to_yojson [ ("FileShareARN", Some (file_share_ar_n_to_yojson x.file_share_ar_n)) ]

let marker_to_yojson = string_to_yojson

let list_volumes_input_to_yojson (x : list_volumes_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("GatewayARN", option_to_yojson gateway_ar_n_to_yojson x.gateway_ar_n);
    ]

let list_volume_recovery_points_input_to_yojson (x : list_volume_recovery_points_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let list_volume_initiators_input_to_yojson (x : list_volume_initiators_input) =
  assoc_to_yojson [ ("VolumeARN", Some (volume_ar_n_to_yojson x.volume_ar_n)) ]

let list_tapes_input_to_yojson (x : list_tapes_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("TapeARNs", option_to_yojson tape_ar_ns_to_yojson x.tape_ar_ns);
    ]

let pool_ar_n_to_yojson = string_to_yojson
let pool_name_to_yojson = string_to_yojson

let retention_lock_type_to_yojson (x : retention_lock_type) =
  match x with
  | NONE -> `String "NONE"
  | GOVERNANCE -> `String "GOVERNANCE"
  | COMPLIANCE -> `String "COMPLIANCE"
  | Unknown_value v -> `String v

let retention_lock_time_in_days_to_yojson = int_to_yojson
let pool_ar_ns_to_yojson tree = list_to_yojson pool_ar_n_to_yojson tree

let list_tape_pools_input_to_yojson (x : list_tape_pools_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("PoolARNs", option_to_yojson pool_ar_ns_to_yojson x.pool_ar_ns);
    ]

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("ResourceARN", Some (resource_ar_n_to_yojson x.resource_ar_n));
    ]

let list_local_disks_input_to_yojson (x : list_local_disks_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let gateway_type_to_yojson = string_to_yojson

let list_gateways_input_to_yojson (x : list_gateways_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("Marker", option_to_yojson marker_to_yojson x.marker);
    ]

let list_file_system_associations_input_to_yojson (x : list_file_system_associations_input) =
  assoc_to_yojson
    [
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("GatewayARN", option_to_yojson gateway_ar_n_to_yojson x.gateway_ar_n);
    ]

let list_file_shares_input_to_yojson (x : list_file_shares_input) =
  assoc_to_yojson
    [
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("GatewayARN", option_to_yojson gateway_ar_n_to_yojson x.gateway_ar_n);
    ]

let list_cache_reports_input_to_yojson (x : list_cache_reports_input) =
  assoc_to_yojson [ ("Marker", option_to_yojson marker_to_yojson x.marker) ]

let list_automatic_tape_creation_policies_input_to_yojson
    (x : list_automatic_tape_creation_policies_input) =
  assoc_to_yojson [ ("GatewayARN", option_to_yojson gateway_ar_n_to_yojson x.gateway_ar_n) ]

let domain_name_to_yojson = string_to_yojson
let organizational_unit_to_yojson = string_to_yojson
let host_to_yojson = string_to_yojson
let hosts_to_yojson tree = list_to_yojson host_to_yojson tree

let join_domain_input_to_yojson (x : join_domain_input) =
  assoc_to_yojson
    [
      ("Password", Some (domain_user_password_to_yojson x.password));
      ("UserName", Some (domain_user_name_to_yojson x.user_name));
      ("TimeoutInSeconds", option_to_yojson timeout_in_seconds_to_yojson x.timeout_in_seconds);
      ("DomainControllers", option_to_yojson hosts_to_yojson x.domain_controllers);
      ("OrganizationalUnit", option_to_yojson organizational_unit_to_yojson x.organizational_unit);
      ("DomainName", Some (domain_name_to_yojson x.domain_name));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let evict_files_failing_upload_input_to_yojson (x : evict_files_failing_upload_input) =
  assoc_to_yojson
    [
      ("ForceRemove", option_to_yojson boolean2_to_yojson x.force_remove);
      ("FileShareARN", Some (file_share_ar_n_to_yojson x.file_share_ar_n));
    ]

let disassociate_file_system_input_to_yojson (x : disassociate_file_system_input) =
  assoc_to_yojson
    [
      ("ForceDelete", option_to_yojson boolean2_to_yojson x.force_delete);
      ( "FileSystemAssociationARN",
        Some (file_system_association_ar_n_to_yojson x.file_system_association_ar_n) );
    ]

let disable_gateway_input_to_yojson (x : disable_gateway_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let detach_volume_input_to_yojson (x : detach_volume_input) =
  assoc_to_yojson
    [
      ("ForceDetach", option_to_yojson boolean__to_yojson x.force_detach);
      ("VolumeARN", Some (volume_ar_n_to_yojson x.volume_ar_n));
    ]

let disk_ids_to_yojson tree = list_to_yojson disk_id_to_yojson tree

let describe_working_storage_input_to_yojson (x : describe_working_storage_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let describe_vtl_devices_input_to_yojson (x : describe_vtl_devices_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("VTLDeviceARNs", option_to_yojson vtl_device_ar_ns_to_yojson x.vtl_device_ar_ns);
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let describe_upload_buffer_input_to_yojson (x : describe_upload_buffer_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let describe_tapes_input_to_yojson (x : describe_tapes_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("TapeARNs", option_to_yojson tape_ar_ns_to_yojson x.tape_ar_ns);
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let describe_tape_recovery_points_input_to_yojson (x : describe_tape_recovery_points_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let describe_tape_archives_input_to_yojson (x : describe_tape_archives_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson positive_int_object_to_yojson x.limit);
      ("Marker", option_to_yojson marker_to_yojson x.marker);
      ("TapeARNs", option_to_yojson tape_ar_ns_to_yojson x.tape_ar_ns);
    ]

let describe_storedi_scsi_volumes_input_to_yojson (x : describe_storedi_scsi_volumes_input) =
  assoc_to_yojson [ ("VolumeARNs", Some (volume_ar_ns_to_yojson x.volume_ar_ns)) ]

let describe_snapshot_schedule_input_to_yojson (x : describe_snapshot_schedule_input) =
  assoc_to_yojson [ ("VolumeARN", Some (volume_ar_n_to_yojson x.volume_ar_n)) ]

let describe_smb_settings_input_to_yojson (x : describe_smb_settings_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let authentication_to_yojson = string_to_yojson
let file_share_arn_list_to_yojson tree = list_to_yojson file_share_ar_n_to_yojson tree

let describe_smb_file_shares_input_to_yojson (x : describe_smb_file_shares_input) =
  assoc_to_yojson
    [ ("FileShareARNList", Some (file_share_arn_list_to_yojson x.file_share_arn_list)) ]

let describe_nfs_file_shares_input_to_yojson (x : describe_nfs_file_shares_input) =
  assoc_to_yojson
    [ ("FileShareARNList", Some (file_share_arn_list_to_yojson x.file_share_arn_list)) ]

let describe_maintenance_start_time_input_to_yojson (x : describe_maintenance_start_time_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let describe_gateway_information_input_to_yojson (x : describe_gateway_information_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let file_system_location_ar_n_to_yojson = string_to_yojson
let ipv4_address_to_yojson = string_to_yojson
let ip_address_list_to_yojson tree = list_to_yojson ipv4_address_to_yojson tree

let endpoint_network_configuration_to_yojson (x : endpoint_network_configuration) =
  assoc_to_yojson [ ("IpAddresses", option_to_yojson ip_address_list_to_yojson x.ip_addresses) ]

let file_system_association_arn_list_to_yojson tree =
  list_to_yojson file_system_association_ar_n_to_yojson tree

let describe_file_system_associations_input_to_yojson (x : describe_file_system_associations_input)
    =
  assoc_to_yojson
    [
      ( "FileSystemAssociationARNList",
        Some (file_system_association_arn_list_to_yojson x.file_system_association_arn_list) );
    ]

let describe_chap_credentials_input_to_yojson (x : describe_chap_credentials_input) =
  assoc_to_yojson [ ("TargetARN", Some (target_ar_n_to_yojson x.target_ar_n)) ]

let describe_cache_report_input_to_yojson (x : describe_cache_report_input) =
  assoc_to_yojson [ ("CacheReportARN", Some (cache_report_ar_n_to_yojson x.cache_report_ar_n)) ]

let describe_cachedi_scsi_volumes_input_to_yojson (x : describe_cachedi_scsi_volumes_input) =
  assoc_to_yojson [ ("VolumeARNs", Some (volume_ar_ns_to_yojson x.volume_ar_ns)) ]

let describe_cache_input_to_yojson (x : describe_cache_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let describe_bandwidth_rate_limit_schedule_input_to_yojson
    (x : describe_bandwidth_rate_limit_schedule_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let describe_bandwidth_rate_limit_input_to_yojson (x : describe_bandwidth_rate_limit_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let describe_availability_monitor_test_input_to_yojson
    (x : describe_availability_monitor_test_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let delete_volume_input_to_yojson (x : delete_volume_input) =
  assoc_to_yojson [ ("VolumeARN", Some (volume_ar_n_to_yojson x.volume_ar_n)) ]

let delete_tape_pool_input_to_yojson (x : delete_tape_pool_input) =
  assoc_to_yojson [ ("PoolARN", Some (pool_ar_n_to_yojson x.pool_ar_n)) ]

let delete_tape_archive_input_to_yojson (x : delete_tape_archive_input) =
  assoc_to_yojson
    [
      ( "BypassGovernanceRetention",
        option_to_yojson boolean2_to_yojson x.bypass_governance_retention );
      ("TapeARN", Some (tape_ar_n_to_yojson x.tape_ar_n));
    ]

let delete_tape_input_to_yojson (x : delete_tape_input) =
  assoc_to_yojson
    [
      ( "BypassGovernanceRetention",
        option_to_yojson boolean2_to_yojson x.bypass_governance_retention );
      ("TapeARN", Some (tape_ar_n_to_yojson x.tape_ar_n));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let delete_snapshot_schedule_input_to_yojson (x : delete_snapshot_schedule_input) =
  assoc_to_yojson [ ("VolumeARN", Some (volume_ar_n_to_yojson x.volume_ar_n)) ]

let delete_gateway_input_to_yojson (x : delete_gateway_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let delete_file_share_input_to_yojson (x : delete_file_share_input) =
  assoc_to_yojson
    [
      ("ForceDelete", option_to_yojson boolean2_to_yojson x.force_delete);
      ("FileShareARN", Some (file_share_ar_n_to_yojson x.file_share_ar_n));
    ]

let delete_chap_credentials_input_to_yojson (x : delete_chap_credentials_input) =
  assoc_to_yojson
    [
      ("InitiatorName", Some (iqn_name_to_yojson x.initiator_name));
      ("TargetARN", Some (target_ar_n_to_yojson x.target_ar_n));
    ]

let delete_cache_report_input_to_yojson (x : delete_cache_report_input) =
  assoc_to_yojson [ ("CacheReportARN", Some (cache_report_ar_n_to_yojson x.cache_report_ar_n)) ]

let bandwidth_type_to_yojson = string_to_yojson

let delete_bandwidth_rate_limit_input_to_yojson (x : delete_bandwidth_rate_limit_input) =
  assoc_to_yojson
    [
      ("BandwidthType", Some (bandwidth_type_to_yojson x.bandwidth_type));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let delete_automatic_tape_creation_policy_input_to_yojson
    (x : delete_automatic_tape_creation_policy_input) =
  assoc_to_yojson [ ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n)) ]

let create_tape_with_barcode_input_to_yojson (x : create_tape_with_barcode_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Worm", option_to_yojson boolean2_to_yojson x.worm);
      ("PoolId", option_to_yojson pool_id_to_yojson x.pool_id);
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("KMSEncrypted", option_to_yojson boolean__to_yojson x.kms_encrypted);
      ("TapeBarcode", Some (tape_barcode_to_yojson x.tape_barcode));
      ("TapeSizeInBytes", Some (tape_size_to_yojson x.tape_size_in_bytes));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let num_tapes_to_create_to_yojson = int_to_yojson

let create_tapes_input_to_yojson (x : create_tapes_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Worm", option_to_yojson boolean2_to_yojson x.worm);
      ("PoolId", option_to_yojson pool_id_to_yojson x.pool_id);
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("KMSEncrypted", option_to_yojson boolean__to_yojson x.kms_encrypted);
      ("TapeBarcodePrefix", Some (tape_barcode_prefix_to_yojson x.tape_barcode_prefix));
      ("NumTapesToCreate", Some (num_tapes_to_create_to_yojson x.num_tapes_to_create));
      ("ClientToken", Some (client_token_to_yojson x.client_token));
      ("TapeSizeInBytes", Some (tape_size_to_yojson x.tape_size_in_bytes));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let create_tape_pool_input_to_yojson (x : create_tape_pool_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ( "RetentionLockTimeInDays",
        option_to_yojson retention_lock_time_in_days_to_yojson x.retention_lock_time_in_days );
      ("RetentionLockType", option_to_yojson retention_lock_type_to_yojson x.retention_lock_type);
      ("StorageClass", Some (tape_storage_class_to_yojson x.storage_class));
      ("PoolName", Some (pool_name_to_yojson x.pool_name));
    ]

let create_storedi_scsi_volume_input_to_yojson (x : create_storedi_scsi_volume_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("KMSEncrypted", option_to_yojson boolean__to_yojson x.kms_encrypted);
      ("NetworkInterfaceId", Some (network_interface_id_to_yojson x.network_interface_id));
      ("TargetName", Some (target_name_to_yojson x.target_name));
      ("PreserveExistingData", Some (boolean2_to_yojson x.preserve_existing_data));
      ("SnapshotId", option_to_yojson snapshot_id_to_yojson x.snapshot_id);
      ("DiskId", Some (disk_id_to_yojson x.disk_id));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let snapshot_description_to_yojson = string_to_yojson

let create_snapshot_from_volume_recovery_point_input_to_yojson
    (x : create_snapshot_from_volume_recovery_point_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("SnapshotDescription", Some (snapshot_description_to_yojson x.snapshot_description));
      ("VolumeARN", Some (volume_ar_n_to_yojson x.volume_ar_n));
    ]

let create_snapshot_input_to_yojson (x : create_snapshot_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("SnapshotDescription", Some (snapshot_description_to_yojson x.snapshot_description));
      ("VolumeARN", Some (volume_ar_n_to_yojson x.volume_ar_n));
    ]

let create_smb_file_share_input_to_yojson (x : create_smb_file_share_input) =
  assoc_to_yojson
    [
      ("OplocksEnabled", option_to_yojson boolean__to_yojson x.oplocks_enabled);
      ("BucketRegion", option_to_yojson region_id_to_yojson x.bucket_region);
      ("VPCEndpointDNSName", option_to_yojson dns_host_name_to_yojson x.vpc_endpoint_dns_name);
      ("NotificationPolicy", option_to_yojson notification_policy_to_yojson x.notification_policy);
      ("CacheAttributes", option_to_yojson cache_attributes_to_yojson x.cache_attributes);
      ("FileShareName", option_to_yojson file_share_name_to_yojson x.file_share_name);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("CaseSensitivity", option_to_yojson case_sensitivity_to_yojson x.case_sensitivity);
      ("Authentication", option_to_yojson authentication_to_yojson x.authentication);
      ( "AuditDestinationARN",
        option_to_yojson audit_destination_ar_n_to_yojson x.audit_destination_ar_n );
      ("InvalidUserList", option_to_yojson user_list_to_yojson x.invalid_user_list);
      ("ValidUserList", option_to_yojson user_list_to_yojson x.valid_user_list);
      ("AdminUserList", option_to_yojson user_list_to_yojson x.admin_user_list);
      ("AccessBasedEnumeration", option_to_yojson boolean__to_yojson x.access_based_enumeration);
      ("SMBACLEnabled", option_to_yojson boolean__to_yojson x.smbacl_enabled);
      ("RequesterPays", option_to_yojson boolean__to_yojson x.requester_pays);
      ("GuessMIMETypeEnabled", option_to_yojson boolean__to_yojson x.guess_mime_type_enabled);
      ("ReadOnly", option_to_yojson boolean__to_yojson x.read_only);
      ("ObjectACL", option_to_yojson object_ac_l_to_yojson x.object_ac_l);
      ("DefaultStorageClass", option_to_yojson storage_class_to_yojson x.default_storage_class);
      ("LocationARN", Some (location_ar_n_to_yojson x.location_ar_n));
      ("Role", Some (role_to_yojson x.role));
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("KMSEncrypted", option_to_yojson boolean__to_yojson x.kms_encrypted);
      ("EncryptionType", option_to_yojson encryption_type_to_yojson x.encryption_type);
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
      ("ClientToken", Some (client_token_to_yojson x.client_token));
    ]

let create_nfs_file_share_input_to_yojson (x : create_nfs_file_share_input) =
  assoc_to_yojson
    [
      ( "AuditDestinationARN",
        option_to_yojson audit_destination_ar_n_to_yojson x.audit_destination_ar_n );
      ("BucketRegion", option_to_yojson region_id_to_yojson x.bucket_region);
      ("VPCEndpointDNSName", option_to_yojson dns_host_name_to_yojson x.vpc_endpoint_dns_name);
      ("NotificationPolicy", option_to_yojson notification_policy_to_yojson x.notification_policy);
      ("CacheAttributes", option_to_yojson cache_attributes_to_yojson x.cache_attributes);
      ("FileShareName", option_to_yojson file_share_name_to_yojson x.file_share_name);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("RequesterPays", option_to_yojson boolean__to_yojson x.requester_pays);
      ("GuessMIMETypeEnabled", option_to_yojson boolean__to_yojson x.guess_mime_type_enabled);
      ("ReadOnly", option_to_yojson boolean__to_yojson x.read_only);
      ("Squash", option_to_yojson squash_to_yojson x.squash);
      ("ClientList", option_to_yojson file_share_client_list_to_yojson x.client_list);
      ("ObjectACL", option_to_yojson object_ac_l_to_yojson x.object_ac_l);
      ("DefaultStorageClass", option_to_yojson storage_class_to_yojson x.default_storage_class);
      ("LocationARN", Some (location_ar_n_to_yojson x.location_ar_n));
      ("Role", Some (role_to_yojson x.role));
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("KMSEncrypted", option_to_yojson boolean__to_yojson x.kms_encrypted);
      ("EncryptionType", option_to_yojson encryption_type_to_yojson x.encryption_type);
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
      ( "NFSFileShareDefaults",
        option_to_yojson nfs_file_share_defaults_to_yojson x.nfs_file_share_defaults );
      ("ClientToken", Some (client_token_to_yojson x.client_token));
    ]

let create_cachedi_scsi_volume_input_to_yojson (x : create_cachedi_scsi_volume_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("KMSKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("KMSEncrypted", option_to_yojson boolean__to_yojson x.kms_encrypted);
      ("ClientToken", Some (client_token_to_yojson x.client_token));
      ("NetworkInterfaceId", Some (network_interface_id_to_yojson x.network_interface_id));
      ("SourceVolumeARN", option_to_yojson volume_ar_n_to_yojson x.source_volume_ar_n);
      ("TargetName", Some (target_name_to_yojson x.target_name));
      ("SnapshotId", option_to_yojson snapshot_id_to_yojson x.snapshot_id);
      ("VolumeSizeInBytes", Some (long_to_yojson x.volume_size_in_bytes));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let cancel_retrieval_input_to_yojson (x : cancel_retrieval_input) =
  assoc_to_yojson
    [
      ("TapeARN", Some (tape_ar_n_to_yojson x.tape_ar_n));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let cancel_cache_report_input_to_yojson (x : cancel_cache_report_input) =
  assoc_to_yojson [ ("CacheReportARN", Some (cache_report_ar_n_to_yojson x.cache_report_ar_n)) ]

let cancel_archival_input_to_yojson (x : cancel_archival_input) =
  assoc_to_yojson
    [
      ("TapeARN", Some (tape_ar_n_to_yojson x.tape_ar_n));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let attach_volume_input_to_yojson (x : attach_volume_input) =
  assoc_to_yojson
    [
      ("DiskId", option_to_yojson disk_id_to_yojson x.disk_id);
      ("NetworkInterfaceId", Some (network_interface_id_to_yojson x.network_interface_id));
      ("VolumeARN", Some (volume_ar_n_to_yojson x.volume_ar_n));
      ("TargetName", option_to_yojson target_name_to_yojson x.target_name);
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let associate_file_system_input_to_yojson (x : associate_file_system_input) =
  assoc_to_yojson
    [
      ( "EndpointNetworkConfiguration",
        option_to_yojson endpoint_network_configuration_to_yojson x.endpoint_network_configuration
      );
      ("CacheAttributes", option_to_yojson cache_attributes_to_yojson x.cache_attributes);
      ( "AuditDestinationARN",
        option_to_yojson audit_destination_ar_n_to_yojson x.audit_destination_ar_n );
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("LocationARN", Some (file_system_location_ar_n_to_yojson x.location_ar_n));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
      ("ClientToken", Some (client_token_to_yojson x.client_token));
      ("Password", Some (domain_user_password_to_yojson x.password));
      ("UserName", Some (domain_user_name_to_yojson x.user_name));
    ]

let assign_tape_pool_input_to_yojson (x : assign_tape_pool_input) =
  assoc_to_yojson
    [
      ( "BypassGovernanceRetention",
        option_to_yojson boolean2_to_yojson x.bypass_governance_retention );
      ("PoolId", Some (pool_id_to_yojson x.pool_id));
      ("TapeARN", Some (tape_ar_n_to_yojson x.tape_ar_n));
    ]

let add_working_storage_input_to_yojson (x : add_working_storage_input) =
  assoc_to_yojson
    [
      ("DiskIds", Some (disk_ids_to_yojson x.disk_ids));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let add_upload_buffer_input_to_yojson (x : add_upload_buffer_input) =
  assoc_to_yojson
    [
      ("DiskIds", Some (disk_ids_to_yojson x.disk_ids));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let add_tags_to_resource_input_to_yojson (x : add_tags_to_resource_input) =
  assoc_to_yojson
    [
      ("Tags", Some (tags_to_yojson x.tags));
      ("ResourceARN", Some (resource_ar_n_to_yojson x.resource_ar_n));
    ]

let add_cache_input_to_yojson (x : add_cache_input) =
  assoc_to_yojson
    [
      ("DiskIds", Some (disk_ids_to_yojson x.disk_ids));
      ("GatewayARN", Some (gateway_ar_n_to_yojson x.gateway_ar_n));
    ]

let activation_key_to_yojson = string_to_yojson
let medium_changer_type_to_yojson = string_to_yojson

let activate_gateway_input_to_yojson (x : activate_gateway_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("MediumChangerType", option_to_yojson medium_changer_type_to_yojson x.medium_changer_type);
      ("TapeDriveType", option_to_yojson tape_drive_type_to_yojson x.tape_drive_type);
      ("GatewayType", option_to_yojson gateway_type_to_yojson x.gateway_type);
      ("GatewayRegion", Some (region_id_to_yojson x.gateway_region));
      ("GatewayTimezone", Some (gateway_timezone_to_yojson x.gateway_timezone));
      ("GatewayName", Some (gateway_name_to_yojson x.gateway_name));
      ("ActivationKey", Some (activation_key_to_yojson x.activation_key));
    ]
