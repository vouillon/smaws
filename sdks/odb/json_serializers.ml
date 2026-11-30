open Smaws_Lib.Json.SerializeHelpers
open Types

let character_set_type_to_yojson (x : character_set_type) =
  match x with
  | NATIONAL -> `String "NATIONAL"
  | DATABASE -> `String "DATABASE"
  | Unknown_value v -> `String v

let weeks_of_month_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson tree

let wallet_type_to_yojson (x : wallet_type) =
  match x with
  | INSTANCE -> `String "INSTANCE"
  | REGIONAL -> `String "REGIONAL"
  | Unknown_value v -> `String v

let resource_id_or_arn_to_yojson = string_to_yojson
let resource_display_name_to_yojson = string_to_yojson
let peered_cidr_to_yojson = string_to_yojson
let peered_cidr_list_to_yojson tree = list_to_yojson peered_cidr_to_yojson tree

let update_odb_peering_connection_input_to_yojson (x : update_odb_peering_connection_input) =
  assoc_to_yojson
    [
      ( "peerNetworkCidrsToBeRemoved",
        option_to_yojson peered_cidr_list_to_yojson x.peer_network_cidrs_to_be_removed );
      ( "peerNetworkCidrsToBeAdded",
        option_to_yojson peered_cidr_list_to_yojson x.peer_network_cidrs_to_be_added );
      ("displayName", option_to_yojson resource_display_name_to_yojson x.display_name);
      ("odbPeeringConnectionId", Some (resource_id_or_arn_to_yojson x.odb_peering_connection_id));
    ]

let string_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let access_to_yojson (x : access) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let policy_document_to_yojson = string_to_yojson

let update_odb_network_input_to_yojson (x : update_odb_network_input) =
  assoc_to_yojson
    [
      ( "crossRegionS3RestoreSourcesToDisable",
        option_to_yojson string_list_to_yojson x.cross_region_s3_restore_sources_to_disable );
      ( "crossRegionS3RestoreSourcesToEnable",
        option_to_yojson string_list_to_yojson x.cross_region_s3_restore_sources_to_enable );
      ("kmsPolicyDocument", option_to_yojson policy_document_to_yojson x.kms_policy_document);
      ("stsPolicyDocument", option_to_yojson policy_document_to_yojson x.sts_policy_document);
      ("s3PolicyDocument", option_to_yojson policy_document_to_yojson x.s3_policy_document);
      ("kmsAccess", option_to_yojson access_to_yojson x.kms_access);
      ("stsAccess", option_to_yojson access_to_yojson x.sts_access);
      ("zeroEtlAccess", option_to_yojson access_to_yojson x.zero_etl_access);
      ("s3Access", option_to_yojson access_to_yojson x.s3_access);
      ("peeredCidrsToBeRemoved", option_to_yojson string_list_to_yojson x.peered_cidrs_to_be_removed);
      ("peeredCidrsToBeAdded", option_to_yojson string_list_to_yojson x.peered_cidrs_to_be_added);
      ("displayName", option_to_yojson resource_display_name_to_yojson x.display_name);
      ("odbNetworkId", Some (resource_id_or_arn_to_yojson x.odb_network_id));
    ]

let day_of_week_name_to_yojson (x : day_of_week_name) =
  match x with
  | SUNDAY -> `String "SUNDAY"
  | SATURDAY -> `String "SATURDAY"
  | FRIDAY -> `String "FRIDAY"
  | THURSDAY -> `String "THURSDAY"
  | WEDNESDAY -> `String "WEDNESDAY"
  | TUESDAY -> `String "TUESDAY"
  | MONDAY -> `String "MONDAY"
  | Unknown_value v -> `String v

let day_of_week_to_yojson (x : day_of_week) =
  assoc_to_yojson [ ("name", option_to_yojson day_of_week_name_to_yojson x.name) ]

let days_of_week_to_yojson tree = list_to_yojson day_of_week_to_yojson tree

let hours_of_day_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson tree

let month_name_to_yojson (x : month_name) =
  match x with
  | DECEMBER -> `String "DECEMBER"
  | NOVEMBER -> `String "NOVEMBER"
  | OCTOBER -> `String "OCTOBER"
  | SEPTEMBER -> `String "SEPTEMBER"
  | AUGUST -> `String "AUGUST"
  | JULY -> `String "JULY"
  | JUNE -> `String "JUNE"
  | MAY -> `String "MAY"
  | APRIL -> `String "APRIL"
  | MARCH -> `String "MARCH"
  | FEBRUARY -> `String "FEBRUARY"
  | JANUARY -> `String "JANUARY"
  | Unknown_value v -> `String v

let month_to_yojson (x : month) =
  assoc_to_yojson [ ("name", option_to_yojson month_name_to_yojson x.name) ]

let months_to_yojson tree = list_to_yojson month_to_yojson tree

let patching_mode_type_to_yojson (x : patching_mode_type) =
  match x with
  | NONROLLING -> `String "NONROLLING"
  | ROLLING -> `String "ROLLING"
  | Unknown_value v -> `String v

let preference_type_to_yojson (x : preference_type) =
  match x with
  | CUSTOM_PREFERENCE -> `String "CUSTOM_PREFERENCE"
  | NO_PREFERENCE -> `String "NO_PREFERENCE"
  | Unknown_value v -> `String v

let maintenance_window_to_yojson (x : maintenance_window) =
  assoc_to_yojson
    [
      ("weeksOfMonth", option_to_yojson weeks_of_month_to_yojson x.weeks_of_month);
      ("skipRu", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.skip_ru);
      ("preference", option_to_yojson preference_type_to_yojson x.preference);
      ("patchingMode", option_to_yojson patching_mode_type_to_yojson x.patching_mode);
      ("months", option_to_yojson months_to_yojson x.months);
      ( "leadTimeInWeeks",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.lead_time_in_weeks );
      ( "isCustomActionTimeoutEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_custom_action_timeout_enabled );
      ("hoursOfDay", option_to_yojson hours_of_day_to_yojson x.hours_of_day);
      ("daysOfWeek", option_to_yojson days_of_week_to_yojson x.days_of_week);
      ( "customActionTimeoutInMins",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.custom_action_timeout_in_mins );
    ]

let update_cloud_exadata_infrastructure_input_to_yojson
    (x : update_cloud_exadata_infrastructure_input) =
  assoc_to_yojson
    [
      ("maintenanceWindow", option_to_yojson maintenance_window_to_yojson x.maintenance_window);
      ( "cloudExadataInfrastructureId",
        Some (resource_id_or_arn_to_yojson x.cloud_exadata_infrastructure_id) );
    ]

let sensitive_string_to_yojson = string_to_yojson

let db_workload_to_yojson (x : db_workload) =
  match x with
  | LH -> `String "LH"
  | APEX -> `String "APEX"
  | AJD -> `String "AJD"
  | OLTP -> `String "OLTP"
  | Unknown_value v -> `String v

let database_tool_to_yojson (x : database_tool) =
  assoc_to_yojson
    [
      ( "maxIdleTimeInMinutes",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.max_idle_time_in_minutes );
      ( "computeCount",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.compute_count );
      ("name", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.name);
      ( "isEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.is_enabled );
    ]

let database_tool_list_to_yojson tree = list_to_yojson database_tool_to_yojson tree

let database_edition_to_yojson (x : database_edition) =
  match x with
  | ENTERPRISE_EDITION -> `String "ENTERPRISE_EDITION"
  | STANDARD_EDITION -> `String "STANDARD_EDITION"
  | Unknown_value v -> `String v

let license_model_to_yojson (x : license_model) =
  match x with
  | LICENSE_INCLUDED -> `String "LICENSE_INCLUDED"
  | BRING_YOUR_OWN_LICENSE -> `String "BRING_YOUR_OWN_LICENSE"
  | Unknown_value v -> `String v

let autonomous_maintenance_schedule_type_to_yojson (x : autonomous_maintenance_schedule_type) =
  match x with
  | REGULAR -> `String "REGULAR"
  | EARLY -> `String "EARLY"
  | Unknown_value v -> `String v

let customer_contact_to_yojson (x : customer_contact) =
  assoc_to_yojson [ ("email", option_to_yojson sensitive_string_to_yojson x.email) ]

let customer_contacts_to_yojson tree = list_to_yojson customer_contact_to_yojson tree

let scheduled_operation_details_to_yojson (x : scheduled_operation_details) =
  assoc_to_yojson
    [
      ( "scheduledStopTime",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.scheduled_stop_time );
      ( "scheduledStartTime",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.scheduled_start_time );
      ("dayOfWeek", Some (day_of_week_to_yojson x.day_of_week));
    ]

let scheduled_operation_details_list_to_yojson tree =
  list_to_yojson scheduled_operation_details_to_yojson tree

let repeat_cadence_to_yojson (x : repeat_cadence) =
  match x with
  | YEARLY -> `String "YEARLY"
  | MONTHLY -> `String "MONTHLY"
  | WEEKLY -> `String "WEEKLY"
  | ONE_TIME -> `String "ONE_TIME"
  | Unknown_value v -> `String v

let long_term_backup_schedule_to_yojson (x : long_term_backup_schedule) =
  assoc_to_yojson
    [
      ( "timeOfBackup",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_iso_8601_to_yojson
          x.time_of_backup );
      ( "retentionPeriodInDays",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.retention_period_in_days );
      ("repeatCadence", option_to_yojson repeat_cadence_to_yojson x.repeat_cadence);
      ( "isDisabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.is_disabled );
    ]

let open_mode_to_yojson (x : open_mode) =
  match x with
  | READ_WRITE -> `String "READ_WRITE"
  | READ_ONLY -> `String "READ_ONLY"
  | Unknown_value v -> `String v

let permission_level_to_yojson (x : permission_level) =
  match x with
  | UNRESTRICTED -> `String "UNRESTRICTED"
  | RESTRICTED -> `String "RESTRICTED"
  | Unknown_value v -> `String v

let refreshable_mode_to_yojson (x : refreshable_mode) =
  match x with
  | MANUAL -> `String "MANUAL"
  | AUTOMATIC -> `String "AUTOMATIC"
  | Unknown_value v -> `String v

let resource_pool_summary_to_yojson (x : resource_pool_summary) =
  assoc_to_yojson
    [
      ( "availableComputeCapacity",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.available_compute_capacity );
      ( "totalComputeCapacity",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.total_compute_capacity );
      ( "availableStorageCapacityInTBs",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson
          x.available_storage_capacity_in_t_bs );
      ( "poolStorageSizeInTBs",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.pool_storage_size_in_t_bs );
      ( "poolSize",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.pool_size );
      ( "isDisabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.is_disabled );
    ]

let standby_allowlisted_ips_source_to_yojson (x : standby_allowlisted_ips_source) =
  match x with
  | NOT_APPLICABLE -> `String "NOT_APPLICABLE"
  | SEPARATE -> `String "SEPARATE"
  | PRIMARY -> `String "PRIMARY"
  | Unknown_value v -> `String v

let encryption_key_provider_input_to_yojson (x : encryption_key_provider_input) =
  match x with
  | AWS_KMS -> `String "AWS_KMS"
  | ORACLE_MANAGED -> `String "ORACLE_MANAGED"
  | Unknown_value v -> `String v

let role_arn_to_yojson = string_to_yojson

let external_id_type_to_yojson (x : external_id_type) =
  match x with
  | TENANT_OCID -> `String "tenant_ocid"
  | COMPARTMENT_OCID -> `String "compartment_ocid"
  | DATABASE_OCID -> `String "database_ocid"
  | Unknown_value v -> `String v

let kms_key_id_or_arn_to_yojson = string_to_yojson

let aws_encryption_key_configuration_input_to_yojson (x : aws_encryption_key_configuration_input) =
  assoc_to_yojson
    [
      ("kmsKeyId", option_to_yojson kms_key_id_or_arn_to_yojson x.kms_key_id);
      ("externalIdType", option_to_yojson external_id_type_to_yojson x.external_id_type);
      ("iamRoleArn", option_to_yojson role_arn_to_yojson x.iam_role_arn);
    ]

let encryption_key_configuration_input_to_yojson (x : encryption_key_configuration_input) =
  match x with
  | AwsEncryptionKey arg ->
      assoc_to_yojson
        [ ("awsEncryptionKey", Some (aws_encryption_key_configuration_input_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg
        "encryption_key_configuration_input: Unknown_value has no value to serialise"

let update_autonomous_database_input_to_yojson (x : update_autonomous_database_input) =
  assoc_to_yojson
    [
      ( "encryptionKeyConfiguration",
        option_to_yojson encryption_key_configuration_input_to_yojson x.encryption_key_configuration
      );
      ( "encryptionKeyProvider",
        option_to_yojson encryption_key_provider_input_to_yojson x.encryption_key_provider );
      ( "timeOfAutoRefreshStart",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_iso_8601_to_yojson
          x.time_of_auto_refresh_start );
      ( "autoRefreshPointLagInSeconds",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.auto_refresh_point_lag_in_seconds );
      ( "autoRefreshFrequencyInSeconds",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.auto_refresh_frequency_in_seconds );
      ("allowlistedIps", option_to_yojson string_list_to_yojson x.allowlisted_ips);
      ("standbyAllowlistedIps", option_to_yojson string_list_to_yojson x.standby_allowlisted_ips);
      ( "standbyAllowlistedIpsSource",
        option_to_yojson standby_allowlisted_ips_source_to_yojson x.standby_allowlisted_ips_source
      );
      ( "resourcePoolSummary",
        option_to_yojson resource_pool_summary_to_yojson x.resource_pool_summary );
      ( "resourcePoolLeaderId",
        option_to_yojson resource_id_or_arn_to_yojson x.resource_pool_leader_id );
      ("peerDbId", option_to_yojson resource_id_or_arn_to_yojson x.peer_db_id);
      ( "privateEndpointLabel",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.private_endpoint_label );
      ( "privateEndpointIp",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.private_endpoint_ip );
      ("refreshableMode", option_to_yojson refreshable_mode_to_yojson x.refreshable_mode);
      ("permissionLevel", option_to_yojson permission_level_to_yojson x.permission_level);
      ("openMode", option_to_yojson open_mode_to_yojson x.open_mode);
      ( "longTermBackupSchedule",
        option_to_yojson long_term_backup_schedule_to_yojson x.long_term_backup_schedule );
      ( "scheduledOperations",
        option_to_yojson scheduled_operation_details_list_to_yojson x.scheduled_operations );
      ( "customerContactsToSendToOCI",
        option_to_yojson customer_contacts_to_yojson x.customer_contacts_to_send_to_oc_i );
      ( "autonomousMaintenanceScheduleType",
        option_to_yojson autonomous_maintenance_schedule_type_to_yojson
          x.autonomous_maintenance_schedule_type );
      ( "localAdgAutoFailoverMaxDataLossLimit",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.local_adg_auto_failover_max_data_loss_limit );
      ( "byolComputeCountLimit",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson
          x.byol_compute_count_limit );
      ( "backupRetentionPeriodInDays",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.backup_retention_period_in_days );
      ( "isDisconnectPeer",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_disconnect_peer );
      ( "isRefreshableClone",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_refreshable_clone );
      ( "isMtlsConnectionRequired",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_mtls_connection_required );
      ( "isLocalDataGuardEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_local_data_guard_enabled );
      ( "isBackupRetentionLocked",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_backup_retention_locked );
      ( "isAutoScalingForStorageEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_auto_scaling_for_storage_enabled );
      ( "isAutoScalingEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_auto_scaling_enabled );
      ("licenseModel", option_to_yojson license_model_to_yojson x.license_model);
      ("databaseEdition", option_to_yojson database_edition_to_yojson x.database_edition);
      ("dbToolsDetails", option_to_yojson database_tool_list_to_yojson x.db_tools_details);
      ("dbWorkload", option_to_yojson db_workload_to_yojson x.db_workload);
      ( "dbVersion",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.db_version );
      ("dbName", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.db_name);
      ("displayName", option_to_yojson resource_display_name_to_yojson x.display_name);
      ( "dataStorageSizeInGBs",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.data_storage_size_in_g_bs );
      ( "dataStorageSizeInTBs",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.data_storage_size_in_t_bs );
      ( "cpuCoreCount",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.cpu_core_count );
      ( "computeCount",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.compute_count );
      ("adminPassword", option_to_yojson sensitive_string_to_yojson x.admin_password);
      ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id));
    ]

let resource_id_to_yojson = string_to_yojson

let update_autonomous_database_backup_input_to_yojson (x : update_autonomous_database_backup_input)
    =
  assoc_to_yojson
    [
      ( "retentionPeriodInDays",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.retention_period_in_days );
      ("autonomousDatabaseBackupId", Some (resource_id_to_yojson x.autonomous_database_backup_id));
    ]

let resource_arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_keys_to_yojson x.tag_keys));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let transportable_tablespace_to_yojson (x : transportable_tablespace) =
  assoc_to_yojson
    [
      ( "ttsBundleUrl",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.tts_bundle_url );
    ]

let tag_value_to_yojson = string_to_yojson
let request_tag_map_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (request_tag_map_to_yojson x.tags));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let switchover_autonomous_database_input_to_yojson (x : switchover_autonomous_database_input) =
  assoc_to_yojson
    [
      ("peerDbArn", option_to_yojson resource_arn_to_yojson x.peer_db_arn);
      ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id));
    ]

let supported_aws_integration_to_yojson (x : supported_aws_integration) =
  match x with KmsTde -> `String "KmsTde" | Unknown_value v -> `String v

let stop_db_node_input_to_yojson (x : stop_db_node_input) =
  assoc_to_yojson
    [
      ("dbNodeId", Some (resource_id_to_yojson x.db_node_id));
      ("cloudVmClusterId", Some (resource_id_to_yojson x.cloud_vm_cluster_id));
    ]

let stop_autonomous_database_input_to_yojson (x : stop_autonomous_database_input) =
  assoc_to_yojson
    [ ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id)) ]

let start_db_node_input_to_yojson (x : start_db_node_input) =
  assoc_to_yojson
    [
      ("dbNodeId", Some (resource_id_to_yojson x.db_node_id));
      ("cloudVmClusterId", Some (resource_id_to_yojson x.cloud_vm_cluster_id));
    ]

let start_autonomous_database_input_to_yojson (x : start_autonomous_database_input) =
  assoc_to_yojson
    [ ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id)) ]

let source_type_to_yojson (x : source_type) =
  match x with
  | CLONE_TO_REFRESHABLE -> `String "CLONE_TO_REFRESHABLE"
  | CROSS_REGION_DISASTER_RECOVERY -> `String "CROSS_REGION_DISASTER_RECOVERY"
  | CROSS_REGION_DATAGUARD -> `String "CROSS_REGION_DATAGUARD"
  | BACKUP_FROM_TIMESTAMP -> `String "BACKUP_FROM_TIMESTAMP"
  | BACKUP_FROM_ID -> `String "BACKUP_FROM_ID"
  | DATABASE -> `String "DATABASE"
  | NONE -> `String "NONE"
  | Unknown_value v -> `String v

let clone_type_to_yojson (x : clone_type) =
  match x with
  | PARTIAL -> `String "PARTIAL"
  | METADATA -> `String "METADATA"
  | FULL -> `String "FULL"
  | Unknown_value v -> `String v

let database_clone_configuration_to_yojson (x : database_clone_configuration) =
  assoc_to_yojson
    [
      ("cloneType", Some (clone_type_to_yojson x.clone_type));
      ( "sourceAutonomousDatabaseId",
        Some (resource_id_or_arn_to_yojson x.source_autonomous_database_id) );
    ]

let integer_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson tree

let restore_from_backup_configuration_to_yojson (x : restore_from_backup_configuration) =
  assoc_to_yojson
    [
      ("cloneTableSpaceList", option_to_yojson integer_list_to_yojson x.clone_table_space_list);
      ("cloneType", Some (clone_type_to_yojson x.clone_type));
      ( "autonomousDatabaseBackupId",
        Some (resource_id_or_arn_to_yojson x.autonomous_database_backup_id) );
    ]

let point_in_time_restore_configuration_to_yojson (x : point_in_time_restore_configuration) =
  assoc_to_yojson
    [
      ("cloneTableSpaceList", option_to_yojson integer_list_to_yojson x.clone_table_space_list);
      ( "useLatestAvailableBackupTimestamp",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.use_latest_available_backup_timestamp );
      ( "timestamp",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_iso_8601_to_yojson
          x.timestamp );
      ("cloneType", Some (clone_type_to_yojson x.clone_type));
      ( "sourceAutonomousDatabaseId",
        Some (resource_id_or_arn_to_yojson x.source_autonomous_database_id) );
    ]

let arn_to_yojson = string_to_yojson

let cross_region_data_guard_configuration_to_yojson (x : cross_region_data_guard_configuration) =
  assoc_to_yojson
    [ ("sourceAutonomousDatabaseArn", Some (arn_to_yojson x.source_autonomous_database_arn)) ]

let disaster_recovery_type_to_yojson (x : disaster_recovery_type) =
  match x with
  | BACKUP_BASED -> `String "BACKUP_BASED"
  | ADG -> `String "ADG"
  | Unknown_value v -> `String v

let cross_region_disaster_recovery_configuration_to_yojson
    (x : cross_region_disaster_recovery_configuration) =
  assoc_to_yojson
    [
      ( "isReplicateAutomaticBackups",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_replicate_automatic_backups );
      ( "remoteDisasterRecoveryType",
        Some (disaster_recovery_type_to_yojson x.remote_disaster_recovery_type) );
      ("sourceAutonomousDatabaseArn", Some (arn_to_yojson x.source_autonomous_database_arn));
    ]

let clone_to_refreshable_configuration_to_yojson (x : clone_to_refreshable_configuration) =
  assoc_to_yojson
    [
      ("cloneType", option_to_yojson clone_type_to_yojson x.clone_type);
      ("openMode", option_to_yojson open_mode_to_yojson x.open_mode);
      ( "timeOfAutoRefreshStart",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_iso_8601_to_yojson
          x.time_of_auto_refresh_start );
      ( "autoRefreshPointLagInSeconds",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.auto_refresh_point_lag_in_seconds );
      ( "autoRefreshFrequencyInSeconds",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.auto_refresh_frequency_in_seconds );
      ("refreshableMode", option_to_yojson refreshable_mode_to_yojson x.refreshable_mode);
      ( "sourceAutonomousDatabaseId",
        Some (resource_id_or_arn_to_yojson x.source_autonomous_database_id) );
    ]

let source_configuration_to_yojson (x : source_configuration) =
  match x with
  | CloneToRefreshable arg ->
      assoc_to_yojson
        [ ("cloneToRefreshable", Some (clone_to_refreshable_configuration_to_yojson arg)) ]
  | CrossRegionDisasterRecovery arg ->
      assoc_to_yojson
        [
          ( "crossRegionDisasterRecovery",
            Some (cross_region_disaster_recovery_configuration_to_yojson arg) );
        ]
  | CrossRegionDataGuard arg ->
      assoc_to_yojson
        [ ("crossRegionDataGuard", Some (cross_region_data_guard_configuration_to_yojson arg)) ]
  | PointInTimeRestore arg ->
      assoc_to_yojson
        [ ("pointInTimeRestore", Some (point_in_time_restore_configuration_to_yojson arg)) ]
  | RestoreFromBackup arg ->
      assoc_to_yojson
        [ ("restoreFromBackup", Some (restore_from_backup_configuration_to_yojson arg)) ]
  | DatabaseClone arg ->
      assoc_to_yojson [ ("databaseClone", Some (database_clone_configuration_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "source_configuration: Unknown_value has no value to serialise"

let shrink_autonomous_database_input_to_yojson (x : shrink_autonomous_database_input) =
  assoc_to_yojson
    [ ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id)) ]

let restore_autonomous_database_input_to_yojson (x : restore_autonomous_database_input) =
  assoc_to_yojson
    [
      ( "timestamp",
        Some (Smaws_Lib.Smithy_api.Json_serializers.timestamp_iso_8601_to_yojson x.timestamp) );
      ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id));
    ]

let reboot_db_node_input_to_yojson (x : reboot_db_node_input) =
  assoc_to_yojson
    [
      ("dbNodeId", Some (resource_id_to_yojson x.db_node_id));
      ("cloudVmClusterId", Some (resource_id_to_yojson x.cloud_vm_cluster_id));
    ]

let reboot_autonomous_database_input_to_yojson (x : reboot_autonomous_database_input) =
  assoc_to_yojson
    [
      ( "isOnlineReboot",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.is_online_reboot
      );
      ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id));
    ]

let peer_network_route_table_id_to_yojson = string_to_yojson

let peer_network_route_table_id_list_to_yojson tree =
  list_to_yojson peer_network_route_table_id_to_yojson tree

let list_odb_peering_connections_input_to_yojson (x : list_odb_peering_connections_input) =
  assoc_to_yojson
    [
      ("odbNetworkId", option_to_yojson resource_id_or_arn_to_yojson x.odb_network_id);
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let delete_odb_peering_connection_input_to_yojson (x : delete_odb_peering_connection_input) =
  assoc_to_yojson
    [ ("odbPeeringConnectionId", Some (resource_id_or_arn_to_yojson x.odb_peering_connection_id)) ]

let get_odb_peering_connection_input_to_yojson (x : get_odb_peering_connection_input) =
  assoc_to_yojson
    [ ("odbPeeringConnectionId", Some (resource_id_or_arn_to_yojson x.odb_peering_connection_id)) ]

let general_input_string_to_yojson = string_to_yojson

let create_odb_peering_connection_input_to_yojson (x : create_odb_peering_connection_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ( "clientToken",
        Some
          (general_input_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "peerNetworkRouteTableIds",
        option_to_yojson peer_network_route_table_id_list_to_yojson x.peer_network_route_table_ids
      );
      ( "peerNetworkCidrsToBeAdded",
        option_to_yojson peered_cidr_list_to_yojson x.peer_network_cidrs_to_be_added );
      ("displayName", option_to_yojson resource_display_name_to_yojson x.display_name);
      ("peerNetworkId", Some (resource_id_or_arn_to_yojson x.peer_network_id));
      ("odbNetworkId", Some (resource_id_or_arn_to_yojson x.odb_network_id));
    ]

let list_odb_networks_input_to_yojson (x : list_odb_networks_input) =
  assoc_to_yojson
    [
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let delete_odb_network_input_to_yojson (x : delete_odb_network_input) =
  assoc_to_yojson
    [
      ( "deleteAssociatedResources",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.delete_associated_resources)
      );
      ("odbNetworkId", Some (resource_id_or_arn_to_yojson x.odb_network_id));
    ]

let get_odb_network_input_to_yojson (x : get_odb_network_input) =
  assoc_to_yojson [ ("odbNetworkId", Some (resource_id_or_arn_to_yojson x.odb_network_id)) ]

let create_odb_network_input_to_yojson (x : create_odb_network_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ( "crossRegionS3RestoreSourcesToEnable",
        option_to_yojson string_list_to_yojson x.cross_region_s3_restore_sources_to_enable );
      ("kmsPolicyDocument", option_to_yojson policy_document_to_yojson x.kms_policy_document);
      ("stsPolicyDocument", option_to_yojson policy_document_to_yojson x.sts_policy_document);
      ("s3PolicyDocument", option_to_yojson policy_document_to_yojson x.s3_policy_document);
      ("kmsAccess", option_to_yojson access_to_yojson x.kms_access);
      ("stsAccess", option_to_yojson access_to_yojson x.sts_access);
      ("zeroEtlAccess", option_to_yojson access_to_yojson x.zero_etl_access);
      ("s3Access", option_to_yojson access_to_yojson x.s3_access);
      ( "clientToken",
        Some
          (general_input_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "defaultDnsPrefix",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.default_dns_prefix );
      ( "customDomainName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.custom_domain_name );
      ( "backupSubnetCidr",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.backup_subnet_cidr );
      ( "clientSubnetCidr",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.client_subnet_cidr) );
      ( "availabilityZoneId",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.availability_zone_id );
      ( "availabilityZone",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.availability_zone
      );
      ("displayName", Some (resource_display_name_to_yojson x.display_name));
    ]

let list_db_nodes_input_to_yojson (x : list_db_nodes_input) =
  assoc_to_yojson
    [
      ("cloudVmClusterId", Some (resource_id_to_yojson x.cloud_vm_cluster_id));
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let get_db_node_input_to_yojson (x : get_db_node_input) =
  assoc_to_yojson
    [
      ("dbNodeId", Some (resource_id_to_yojson x.db_node_id));
      ("cloudVmClusterId", Some (resource_id_to_yojson x.cloud_vm_cluster_id));
    ]

let data_collection_options_to_yojson (x : data_collection_options) =
  assoc_to_yojson
    [
      ( "isIncidentLogsEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_incident_logs_enabled );
      ( "isHealthMonitoringEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_health_monitoring_enabled );
      ( "isDiagnosticsEventsEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_diagnostics_events_enabled );
    ]

let list_cloud_vm_clusters_input_to_yojson (x : list_cloud_vm_clusters_input) =
  assoc_to_yojson
    [
      ( "cloudExadataInfrastructureId",
        option_to_yojson resource_id_or_arn_to_yojson x.cloud_exadata_infrastructure_id );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let delete_cloud_vm_cluster_input_to_yojson (x : delete_cloud_vm_cluster_input) =
  assoc_to_yojson [ ("cloudVmClusterId", Some (resource_id_to_yojson x.cloud_vm_cluster_id)) ]

let get_cloud_vm_cluster_input_to_yojson (x : get_cloud_vm_cluster_input) =
  assoc_to_yojson [ ("cloudVmClusterId", Some (resource_id_to_yojson x.cloud_vm_cluster_id)) ]

let hostname_to_yojson = string_to_yojson
let cluster_name_to_yojson = string_to_yojson

let create_cloud_vm_cluster_input_to_yojson (x : create_cloud_vm_cluster_input) =
  assoc_to_yojson
    [
      ( "scanListenerPortTcp",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.scan_listener_port_tcp );
      ( "clientToken",
        Some
          (general_input_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "timeZone",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.time_zone );
      ( "systemVersion",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.system_version );
      ( "memorySizeInGBs",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.memory_size_in_g_bs );
      ("licenseModel", option_to_yojson license_model_to_yojson x.license_model);
      ( "isSparseDiskgroupEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_sparse_diskgroup_enabled );
      ( "isLocalBackupEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_local_backup_enabled );
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ("dbServers", option_to_yojson string_list_to_yojson x.db_servers);
      ( "dbNodeStorageSizeInGBs",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.db_node_storage_size_in_g_bs );
      ( "dataStorageSizeInTBs",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson
          x.data_storage_size_in_t_bs );
      ( "dataCollectionOptions",
        option_to_yojson data_collection_options_to_yojson x.data_collection_options );
      ("clusterName", option_to_yojson cluster_name_to_yojson x.cluster_name);
      ("odbNetworkId", Some (resource_id_or_arn_to_yojson x.odb_network_id));
      ("sshPublicKeys", Some (string_list_to_yojson x.ssh_public_keys));
      ("hostname", Some (hostname_to_yojson x.hostname));
      ("giVersion", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.gi_version));
      ("displayName", Some (resource_display_name_to_yojson x.display_name));
      ( "cpuCoreCount",
        Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.cpu_core_count) );
      ( "cloudExadataInfrastructureId",
        Some (resource_id_or_arn_to_yojson x.cloud_exadata_infrastructure_id) );
    ]

let list_db_servers_input_to_yojson (x : list_db_servers_input) =
  assoc_to_yojson
    [
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "cloudExadataInfrastructureId",
        Some (resource_id_or_arn_to_yojson x.cloud_exadata_infrastructure_id) );
    ]

let get_db_server_input_to_yojson (x : get_db_server_input) =
  assoc_to_yojson
    [
      ("dbServerId", Some (resource_id_to_yojson x.db_server_id));
      ( "cloudExadataInfrastructureId",
        Some (resource_id_or_arn_to_yojson x.cloud_exadata_infrastructure_id) );
    ]

let get_cloud_exadata_infrastructure_unallocated_resources_input_to_yojson
    (x : get_cloud_exadata_infrastructure_unallocated_resources_input) =
  assoc_to_yojson
    [
      ("dbServers", option_to_yojson string_list_to_yojson x.db_servers);
      ( "cloudExadataInfrastructureId",
        Some (resource_id_or_arn_to_yojson x.cloud_exadata_infrastructure_id) );
    ]

let list_cloud_exadata_infrastructures_input_to_yojson
    (x : list_cloud_exadata_infrastructures_input) =
  assoc_to_yojson
    [
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let delete_cloud_exadata_infrastructure_input_to_yojson
    (x : delete_cloud_exadata_infrastructure_input) =
  assoc_to_yojson
    [
      ( "cloudExadataInfrastructureId",
        Some (resource_id_or_arn_to_yojson x.cloud_exadata_infrastructure_id) );
    ]

let get_cloud_exadata_infrastructure_input_to_yojson (x : get_cloud_exadata_infrastructure_input) =
  assoc_to_yojson
    [
      ( "cloudExadataInfrastructureId",
        Some (resource_id_or_arn_to_yojson x.cloud_exadata_infrastructure_id) );
    ]

let create_cloud_exadata_infrastructure_input_to_yojson
    (x : create_cloud_exadata_infrastructure_input) =
  assoc_to_yojson
    [
      ("storageServerType", option_to_yojson general_input_string_to_yojson x.storage_server_type);
      ("databaseServerType", option_to_yojson general_input_string_to_yojson x.database_server_type);
      ( "clientToken",
        Some
          (general_input_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "storageCount",
        Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.storage_count) );
      ("maintenanceWindow", option_to_yojson maintenance_window_to_yojson x.maintenance_window);
      ( "customerContactsToSendToOCI",
        option_to_yojson customer_contacts_to_yojson x.customer_contacts_to_send_to_oc_i );
      ( "computeCount",
        Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.compute_count) );
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ( "availabilityZoneId",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.availability_zone_id );
      ( "availabilityZone",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.availability_zone
      );
      ("shape", Some (general_input_string_to_yojson x.shape));
      ("displayName", Some (resource_display_name_to_yojson x.display_name));
    ]

let list_autonomous_virtual_machines_input_to_yojson (x : list_autonomous_virtual_machines_input) =
  assoc_to_yojson
    [
      ("cloudAutonomousVmClusterId", Some (resource_id_to_yojson x.cloud_autonomous_vm_cluster_id));
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let list_cloud_autonomous_vm_clusters_input_to_yojson (x : list_cloud_autonomous_vm_clusters_input)
    =
  assoc_to_yojson
    [
      ( "cloudExadataInfrastructureId",
        option_to_yojson resource_id_or_arn_to_yojson x.cloud_exadata_infrastructure_id );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let delete_cloud_autonomous_vm_cluster_input_to_yojson
    (x : delete_cloud_autonomous_vm_cluster_input) =
  assoc_to_yojson
    [
      ("cloudAutonomousVmClusterId", Some (resource_id_to_yojson x.cloud_autonomous_vm_cluster_id));
    ]

let get_cloud_autonomous_vm_cluster_input_to_yojson (x : get_cloud_autonomous_vm_cluster_input) =
  assoc_to_yojson
    [
      ("cloudAutonomousVmClusterId", Some (resource_id_to_yojson x.cloud_autonomous_vm_cluster_id));
    ]

let create_cloud_autonomous_vm_cluster_input_to_yojson
    (x : create_cloud_autonomous_vm_cluster_input) =
  assoc_to_yojson
    [
      ( "totalContainerDatabases",
        Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.total_container_databases)
      );
      ( "timeZone",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.time_zone );
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ( "scanListenerPortTls",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.scan_listener_port_tls );
      ( "scanListenerPortNonTls",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.scan_listener_port_non_tls );
      ( "memoryPerOracleComputeUnitInGBs",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
             x.memory_per_oracle_compute_unit_in_g_bs) );
      ("maintenanceWindow", option_to_yojson maintenance_window_to_yojson x.maintenance_window);
      ("licenseModel", option_to_yojson license_model_to_yojson x.license_model);
      ( "isMtlsEnabledVmCluster",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_mtls_enabled_vm_cluster );
      ( "description",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.description );
      ("dbServers", option_to_yojson string_list_to_yojson x.db_servers);
      ( "cpuCoreCountPerNode",
        Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.cpu_core_count_per_node) );
      ( "autonomousDataStorageSizeInTBs",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson
             x.autonomous_data_storage_size_in_t_bs) );
      ( "clientToken",
        Some
          (general_input_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("displayName", Some (resource_display_name_to_yojson x.display_name));
      ("odbNetworkId", Some (resource_id_or_arn_to_yojson x.odb_network_id));
      ( "cloudExadataInfrastructureId",
        Some (resource_id_or_arn_to_yojson x.cloud_exadata_infrastructure_id) );
    ]

let list_autonomous_database_peers_input_to_yojson (x : list_autonomous_database_peers_input) =
  assoc_to_yojson
    [
      ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id));
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let list_autonomous_database_clones_input_to_yojson (x : list_autonomous_database_clones_input) =
  assoc_to_yojson
    [
      ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id));
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let get_autonomous_database_wallet_details_input_to_yojson
    (x : get_autonomous_database_wallet_details_input) =
  assoc_to_yojson
    [ ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id)) ]

let failover_autonomous_database_input_to_yojson (x : failover_autonomous_database_input) =
  assoc_to_yojson
    [
      ("peerDbArn", option_to_yojson resource_arn_to_yojson x.peer_db_arn);
      ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id));
    ]

let create_autonomous_database_wallet_input_to_yojson (x : create_autonomous_database_wallet_input)
    =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (general_input_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("password", Some (sensitive_string_to_yojson x.password));
      ("walletType", option_to_yojson wallet_type_to_yojson x.wallet_type);
      ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id));
    ]

let list_autonomous_databases_input_to_yojson (x : list_autonomous_databases_input) =
  assoc_to_yojson
    [
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let delete_autonomous_database_input_to_yojson (x : delete_autonomous_database_input) =
  assoc_to_yojson
    [ ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id)) ]

let get_autonomous_database_input_to_yojson (x : get_autonomous_database_input) =
  assoc_to_yojson
    [ ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id)) ]

let create_autonomous_database_input_to_yojson (x : create_autonomous_database_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ( "clientToken",
        Some
          (general_input_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "encryptionKeyConfiguration",
        option_to_yojson encryption_key_configuration_input_to_yojson x.encryption_key_configuration
      );
      ( "encryptionKeyProvider",
        option_to_yojson encryption_key_provider_input_to_yojson x.encryption_key_provider );
      ("sourceConfiguration", option_to_yojson source_configuration_to_yojson x.source_configuration);
      ("source", option_to_yojson source_type_to_yojson x.source);
      ("dbToolsDetails", option_to_yojson database_tool_list_to_yojson x.db_tools_details);
      ( "isMtlsConnectionRequired",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_mtls_connection_required );
      ( "isLocalDataGuardEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_local_data_guard_enabled );
      ( "isBackupRetentionLocked",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_backup_retention_locked );
      ( "transportableTablespace",
        option_to_yojson transportable_tablespace_to_yojson x.transportable_tablespace );
      ("allowlistedIps", option_to_yojson string_list_to_yojson x.allowlisted_ips);
      ("standbyAllowlistedIps", option_to_yojson string_list_to_yojson x.standby_allowlisted_ips);
      ( "scheduledOperations",
        option_to_yojson scheduled_operation_details_list_to_yojson x.scheduled_operations );
      ( "resourcePoolSummary",
        option_to_yojson resource_pool_summary_to_yojson x.resource_pool_summary );
      ( "resourcePoolLeaderId",
        option_to_yojson resource_id_or_arn_to_yojson x.resource_pool_leader_id );
      ( "privateEndpointLabel",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.private_endpoint_label );
      ( "privateEndpointIp",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.private_endpoint_ip );
      ( "customerContactsToSendToOCI",
        option_to_yojson customer_contacts_to_yojson x.customer_contacts_to_send_to_oc_i );
      ( "cpuCoreCount",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.cpu_core_count );
      ( "byolComputeCountLimit",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson
          x.byol_compute_count_limit );
      ( "backupRetentionPeriodInDays",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.backup_retention_period_in_days );
      ( "autonomousMaintenanceScheduleType",
        option_to_yojson autonomous_maintenance_schedule_type_to_yojson
          x.autonomous_maintenance_schedule_type );
      ( "standbyAllowlistedIpsSource",
        option_to_yojson standby_allowlisted_ips_source_to_yojson x.standby_allowlisted_ips_source
      );
      ("databaseEdition", option_to_yojson database_edition_to_yojson x.database_edition);
      ( "dbVersion",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.db_version );
      ( "ncharacterSet",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.ncharacter_set );
      ( "characterSet",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.character_set );
      ("licenseModel", option_to_yojson license_model_to_yojson x.license_model);
      ( "isAutoScalingForStorageEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_auto_scaling_for_storage_enabled );
      ( "isAutoScalingEnabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.is_auto_scaling_enabled );
      ("dbWorkload", option_to_yojson db_workload_to_yojson x.db_workload);
      ( "dataStorageSizeInGBs",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.data_storage_size_in_g_bs );
      ( "dataStorageSizeInTBs",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.data_storage_size_in_t_bs );
      ( "computeCount",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.compute_count );
      ("adminPassword", option_to_yojson sensitive_string_to_yojson x.admin_password);
      ("dbName", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.db_name);
      ("displayName", option_to_yojson resource_display_name_to_yojson x.display_name);
      ("odbNetworkId", option_to_yojson resource_id_or_arn_to_yojson x.odb_network_id);
    ]

let autonomous_database_backup_status_to_yojson (x : autonomous_database_backup_status) =
  match x with
  | FAILED -> `String "FAILED"
  | DELETING -> `String "DELETING"
  | UPDATING -> `String "UPDATING"
  | CREATING -> `String "CREATING"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let autonomous_database_backup_type_to_yojson (x : autonomous_database_backup_type) =
  match x with
  | ROLL_FORWARD_IMAGE_COPY -> `String "ROLL_FORWARD_IMAGE_COPY"
  | CUMULATIVE_INCREMENTAL -> `String "CUMULATIVE_INCREMENTAL"
  | VIRTUAL_FULL -> `String "VIRTUAL_FULL"
  | LONGTERM -> `String "LONGTERM"
  | FULL -> `String "FULL"
  | INCREMENTAL -> `String "INCREMENTAL"
  | Unknown_value v -> `String v

let list_autonomous_database_backups_input_to_yojson (x : list_autonomous_database_backups_input) =
  assoc_to_yojson
    [
      ("type", option_to_yojson autonomous_database_backup_type_to_yojson x.type_);
      ("status", option_to_yojson autonomous_database_backup_status_to_yojson x.status);
      ("autonomousDatabaseId", Some (resource_id_to_yojson x.autonomous_database_id));
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let delete_autonomous_database_backup_input_to_yojson (x : delete_autonomous_database_backup_input)
    =
  assoc_to_yojson
    [ ("autonomousDatabaseBackupId", Some (resource_id_to_yojson x.autonomous_database_backup_id)) ]

let get_autonomous_database_backup_input_to_yojson (x : get_autonomous_database_backup_input) =
  assoc_to_yojson
    [ ("autonomousDatabaseBackupId", Some (resource_id_to_yojson x.autonomous_database_backup_id)) ]

let create_autonomous_database_backup_input_to_yojson (x : create_autonomous_database_backup_input)
    =
  assoc_to_yojson
    [
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ( "clientToken",
        Some
          (general_input_string_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "retentionPeriodInDays",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.retention_period_in_days );
      ("displayName", option_to_yojson resource_display_name_to_yojson x.display_name);
      ("autonomousDatabaseId", Some (resource_id_or_arn_to_yojson x.autonomous_database_id));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let list_system_versions_input_to_yojson (x : list_system_versions_input) =
  assoc_to_yojson
    [
      ("shape", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.shape));
      ("giVersion", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.gi_version));
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let list_gi_versions_input_to_yojson (x : list_gi_versions_input) =
  assoc_to_yojson
    [
      ("shape", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.shape);
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let list_db_system_shapes_input_to_yojson (x : list_db_system_shapes_input) =
  assoc_to_yojson
    [
      ( "availabilityZoneId",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.availability_zone_id );
      ( "availabilityZone",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.availability_zone
      );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let list_autonomous_database_versions_input_to_yojson (x : list_autonomous_database_versions_input)
    =
  assoc_to_yojson
    [
      ("dbWorkload", option_to_yojson db_workload_to_yojson x.db_workload);
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let list_autonomous_database_character_sets_input_to_yojson
    (x : list_autonomous_database_character_sets_input) =
  assoc_to_yojson
    [
      ("characterSetType", option_to_yojson character_set_type_to_yojson x.character_set_type);
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let initialize_service_input_to_yojson (x : initialize_service_input) =
  assoc_to_yojson
    [
      ( "ociIdentityDomain",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.oci_identity_domain );
    ]

let get_oci_onboarding_status_input_to_yojson = unit_to_yojson

let disassociate_iam_role_from_resource_input_to_yojson
    (x : disassociate_iam_role_from_resource_input) =
  assoc_to_yojson
    [
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
      ("awsIntegration", Some (supported_aws_integration_to_yojson x.aws_integration));
      ("iamRoleArn", Some (role_arn_to_yojson x.iam_role_arn));
    ]

let associate_iam_role_to_resource_input_to_yojson (x : associate_iam_role_to_resource_input) =
  assoc_to_yojson
    [
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
      ("awsIntegration", Some (supported_aws_integration_to_yojson x.aws_integration));
      ("iamRoleArn", Some (role_arn_to_yojson x.iam_role_arn));
    ]

let accept_marketplace_registration_input_to_yojson (x : accept_marketplace_registration_input) =
  assoc_to_yojson
    [
      ( "marketplaceRegistrationToken",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.marketplace_registration_token)
      );
    ]
