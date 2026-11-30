open Smaws_Lib.Json.SerializeHelpers
open Types

let workgroup_name_to_yojson = string_to_yojson
let parameter_key_to_yojson = string_to_yojson
let parameter_value_to_yojson = string_to_yojson

let config_parameter_to_yojson (x : config_parameter) =
  assoc_to_yojson
    [
      ("parameterValue", option_to_yojson parameter_value_to_yojson x.parameter_value);
      ("parameterKey", option_to_yojson parameter_key_to_yojson x.parameter_key);
    ]

let config_parameter_list_to_yojson tree = list_to_yojson config_parameter_to_yojson tree
let security_group_id_to_yojson = string_to_yojson
let security_group_id_list_to_yojson tree = list_to_yojson security_group_id_to_yojson tree
let subnet_id_to_yojson = string_to_yojson
let subnet_id_list_to_yojson tree = list_to_yojson subnet_id_to_yojson tree
let custom_domain_name_to_yojson = string_to_yojson
let custom_domain_certificate_arn_string_to_yojson = string_to_yojson
let ip_address_type_to_yojson = string_to_yojson

let performance_target_status_to_yojson (x : performance_target_status) =
  match x with
  | ENABLED -> `String "ENABLED"
  | DISABLED -> `String "DISABLED"
  | Unknown_value v -> `String v

let performance_target_to_yojson (x : performance_target) =
  assoc_to_yojson
    [
      ("level", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.level);
      ("status", option_to_yojson performance_target_status_to_yojson x.status);
    ]

let track_name_to_yojson = string_to_yojson
let owner_account_to_yojson = string_to_yojson

let list_workgroups_request_to_yojson (x : list_workgroups_request) =
  assoc_to_yojson
    [
      ("ownerAccount", option_to_yojson owner_account_to_yojson x.owner_account);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let amazon_resource_name_to_yojson = string_to_yojson

let delete_workgroup_request_to_yojson (x : delete_workgroup_request) =
  assoc_to_yojson [ ("workgroupName", Some (workgroup_name_to_yojson x.workgroup_name)) ]

let update_workgroup_request_to_yojson (x : update_workgroup_request) =
  assoc_to_yojson
    [
      ( "extraComputeForAutomaticOptimization",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.extra_compute_for_automatic_optimization );
      ("trackName", option_to_yojson track_name_to_yojson x.track_name);
      ( "pricePerformanceTarget",
        option_to_yojson performance_target_to_yojson x.price_performance_target );
      ("ipAddressType", option_to_yojson ip_address_type_to_yojson x.ip_address_type);
      ( "maxCapacity",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_capacity );
      ("port", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.port);
      ("securityGroupIds", option_to_yojson security_group_id_list_to_yojson x.security_group_ids);
      ("subnetIds", option_to_yojson subnet_id_list_to_yojson x.subnet_ids);
      ( "publiclyAccessible",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.publicly_accessible );
      ("configParameters", option_to_yojson config_parameter_list_to_yojson x.config_parameters);
      ( "enhancedVpcRouting",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.enhanced_vpc_routing );
      ( "baseCapacity",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.base_capacity );
      ("workgroupName", Some (workgroup_name_to_yojson x.workgroup_name));
    ]

let get_workgroup_request_to_yojson (x : get_workgroup_request) =
  assoc_to_yojson [ ("workgroupName", Some (workgroup_name_to_yojson x.workgroup_name)) ]

let namespace_name_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("value", Some (tag_value_to_yojson x.value)); ("key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let create_workgroup_request_to_yojson (x : create_workgroup_request) =
  assoc_to_yojson
    [
      ( "extraComputeForAutomaticOptimization",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.extra_compute_for_automatic_optimization );
      ("trackName", option_to_yojson track_name_to_yojson x.track_name);
      ("ipAddressType", option_to_yojson ip_address_type_to_yojson x.ip_address_type);
      ( "pricePerformanceTarget",
        option_to_yojson performance_target_to_yojson x.price_performance_target );
      ( "maxCapacity",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_capacity );
      ("port", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.port);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "publiclyAccessible",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.publicly_accessible );
      ("subnetIds", option_to_yojson subnet_id_list_to_yojson x.subnet_ids);
      ("securityGroupIds", option_to_yojson security_group_id_list_to_yojson x.security_group_ids);
      ("configParameters", option_to_yojson config_parameter_list_to_yojson x.config_parameters);
      ( "enhancedVpcRouting",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.enhanced_vpc_routing );
      ( "baseCapacity",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.base_capacity );
      ("namespaceName", Some (namespace_name_to_yojson x.namespace_name));
      ("workgroupName", Some (workgroup_name_to_yojson x.workgroup_name));
    ]

let workgroup_name_list_to_yojson tree = list_to_yojson workgroup_name_to_yojson tree
let vpc_security_group_id_to_yojson = string_to_yojson
let vpc_security_group_id_list_to_yojson tree = list_to_yojson vpc_security_group_id_to_yojson tree

let usage_limit_usage_type_to_yojson (x : usage_limit_usage_type) =
  match x with
  | SERVERLESS_COMPUTE -> `String "serverless-compute"
  | CROSS_REGION_DATASHARING -> `String "cross-region-datasharing"
  | Unknown_value v -> `String v

let usage_limit_period_to_yojson (x : usage_limit_period) =
  match x with
  | DAILY -> `String "daily"
  | WEEKLY -> `String "weekly"
  | MONTHLY -> `String "monthly"
  | Unknown_value v -> `String v

let usage_limit_breach_action_to_yojson (x : usage_limit_breach_action) =
  match x with
  | LOG -> `String "log"
  | EMIT_METRIC -> `String "emit-metric"
  | DEACTIVATE -> `String "deactivate"
  | Unknown_value v -> `String v

let update_usage_limit_request_to_yojson (x : update_usage_limit_request) =
  assoc_to_yojson
    [
      ("breachAction", option_to_yojson usage_limit_breach_action_to_yojson x.breach_action);
      ("amount", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.amount);
      ( "usageLimitId",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.usage_limit_id) );
    ]

let pagination_token_to_yojson = string_to_yojson

let list_usage_limits_request_to_yojson (x : list_usage_limits_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("usageType", option_to_yojson usage_limit_usage_type_to_yojson x.usage_type);
      ( "resourceArn",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.resource_arn );
    ]

let get_usage_limit_request_to_yojson (x : get_usage_limit_request) =
  assoc_to_yojson
    [
      ( "usageLimitId",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.usage_limit_id) );
    ]

let delete_usage_limit_request_to_yojson (x : delete_usage_limit_request) =
  assoc_to_yojson
    [
      ( "usageLimitId",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.usage_limit_id) );
    ]

let create_usage_limit_request_to_yojson (x : create_usage_limit_request) =
  assoc_to_yojson
    [
      ("breachAction", option_to_yojson usage_limit_breach_action_to_yojson x.breach_action);
      ("period", option_to_yojson usage_limit_period_to_yojson x.period);
      ("amount", Some (Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.amount));
      ("usageType", Some (usage_limit_usage_type_to_yojson x.usage_type));
      ("resourceArn", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.resource_arn));
    ]

let kms_key_id_to_yojson = string_to_yojson

let update_snapshot_request_to_yojson (x : update_snapshot_request) =
  assoc_to_yojson
    [
      ( "retentionPeriod",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.retention_period
      );
      ( "snapshotName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_name) );
    ]

let update_snapshot_copy_configuration_request_to_yojson
    (x : update_snapshot_copy_configuration_request) =
  assoc_to_yojson
    [
      ( "snapshotRetentionPeriod",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.snapshot_retention_period );
      ( "snapshotCopyConfigurationId",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_copy_configuration_id)
      );
    ]

let scheduled_action_name_to_yojson = string_to_yojson

let schedule_to_yojson (x : schedule) =
  match x with
  | Cron arg ->
      assoc_to_yojson
        [ ("cron", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson arg)) ]
  | At arg ->
      assoc_to_yojson
        [
          ("at", Some (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson arg));
        ]
  | Unknown_value _ -> Stdlib.invalid_arg "schedule: Unknown_value has no value to serialise"

let iam_role_arn_to_yojson = string_to_yojson
let snapshot_name_prefix_to_yojson = string_to_yojson

let create_snapshot_schedule_action_parameters_to_yojson
    (x : create_snapshot_schedule_action_parameters) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "retentionPeriod",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.retention_period
      );
      ("snapshotNamePrefix", Some (snapshot_name_prefix_to_yojson x.snapshot_name_prefix));
      ("namespaceName", Some (namespace_name_to_yojson x.namespace_name));
    ]

let target_action_to_yojson (x : target_action) =
  match x with
  | CreateSnapshot arg ->
      assoc_to_yojson
        [ ("createSnapshot", Some (create_snapshot_schedule_action_parameters_to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "target_action: Unknown_value has no value to serialise"

let update_scheduled_action_request_to_yojson (x : update_scheduled_action_request) =
  assoc_to_yojson
    [
      ( "endTime",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.end_time );
      ( "startTime",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.start_time );
      ( "scheduledActionDescription",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.scheduled_action_description );
      ( "enabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.enabled );
      ("roleArn", option_to_yojson iam_role_arn_to_yojson x.role_arn);
      ("schedule", option_to_yojson schedule_to_yojson x.schedule);
      ("targetAction", option_to_yojson target_action_to_yojson x.target_action);
      ("scheduledActionName", Some (scheduled_action_name_to_yojson x.scheduled_action_name));
    ]

let db_user_to_yojson = string_to_yojson
let iam_role_arn_list_to_yojson tree = list_to_yojson iam_role_arn_to_yojson tree

let log_export_to_yojson (x : log_export) =
  match x with
  | USER_ACTIVITY_LOG -> `String "useractivitylog"
  | USER_LOG -> `String "userlog"
  | CONNECTION_LOG -> `String "connectionlog"
  | Unknown_value v -> `String v

let log_export_list_to_yojson tree = list_to_yojson log_export_to_yojson tree
let db_password_to_yojson = string_to_yojson

let update_namespace_request_to_yojson (x : update_namespace_request) =
  assoc_to_yojson
    [
      ( "adminPasswordSecretKmsKeyId",
        option_to_yojson kms_key_id_to_yojson x.admin_password_secret_kms_key_id );
      ( "manageAdminPassword",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.manage_admin_password );
      ("logExports", option_to_yojson log_export_list_to_yojson x.log_exports);
      ("iamRoles", option_to_yojson iam_role_arn_list_to_yojson x.iam_roles);
      ( "defaultIamRoleArn",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.default_iam_role_arn );
      ( "kmsKeyId",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.kms_key_id );
      ("adminUsername", option_to_yojson db_user_to_yojson x.admin_username);
      ("adminUserPassword", option_to_yojson db_password_to_yojson x.admin_user_password);
      ("namespaceName", Some (namespace_name_to_yojson x.namespace_name));
    ]

let lakehouse_registration_to_yojson (x : lakehouse_registration) =
  match x with
  | REGISTER -> `String "Register"
  | DEREGISTER -> `String "Deregister"
  | Unknown_value v -> `String v

let catalog_name_string_to_yojson = string_to_yojson

let lakehouse_idc_registration_to_yojson (x : lakehouse_idc_registration) =
  match x with
  | ASSOCIATE -> `String "Associate"
  | DISASSOCIATE -> `String "Disassociate"
  | Unknown_value v -> `String v

let update_lakehouse_configuration_request_to_yojson (x : update_lakehouse_configuration_request) =
  assoc_to_yojson
    [
      ("dryRun", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.dry_run);
      ( "lakehouseIdcApplicationArn",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.lakehouse_idc_application_arn );
      ( "lakehouseIdcRegistration",
        option_to_yojson lakehouse_idc_registration_to_yojson x.lakehouse_idc_registration );
      ("catalogName", option_to_yojson catalog_name_string_to_yojson x.catalog_name);
      ( "lakehouseRegistration",
        option_to_yojson lakehouse_registration_to_yojson x.lakehouse_registration );
      ("namespaceName", Some (namespace_name_to_yojson x.namespace_name));
    ]

let update_endpoint_access_request_to_yojson (x : update_endpoint_access_request) =
  assoc_to_yojson
    [
      ( "vpcSecurityGroupIds",
        option_to_yojson vpc_security_group_id_list_to_yojson x.vpc_security_group_ids );
      ( "endpointName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.endpoint_name) );
    ]

let update_custom_domain_association_request_to_yojson
    (x : update_custom_domain_association_request) =
  assoc_to_yojson
    [
      ( "customDomainCertificateArn",
        Some (custom_domain_certificate_arn_string_to_yojson x.custom_domain_certificate_arn) );
      ("customDomainName", Some (custom_domain_name_to_yojson x.custom_domain_name));
      ("workgroupName", Some (workgroup_name_to_yojson x.workgroup_name));
    ]

let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (amazon_resource_name_to_yojson x.resource_arn));
    ]

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceArn", Some (amazon_resource_name_to_yojson x.resource_arn));
    ]

let source_arn_to_yojson = string_to_yojson

let restore_table_from_snapshot_request_to_yojson (x : restore_table_from_snapshot_request) =
  assoc_to_yojson
    [
      ( "activateCaseSensitiveIdentifier",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.activate_case_sensitive_identifier );
      ( "newTableName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.new_table_name) );
      ( "targetSchemaName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.target_schema_name );
      ( "targetDatabaseName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.target_database_name );
      ( "sourceTableName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.source_table_name) );
      ( "sourceSchemaName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.source_schema_name );
      ( "sourceDatabaseName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.source_database_name) );
      ( "snapshotName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_name) );
      ( "workgroupName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.workgroup_name) );
      ( "namespaceName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.namespace_name) );
    ]

let restore_from_snapshot_request_to_yojson (x : restore_from_snapshot_request) =
  assoc_to_yojson
    [
      ( "adminPasswordSecretKmsKeyId",
        option_to_yojson kms_key_id_to_yojson x.admin_password_secret_kms_key_id );
      ( "manageAdminPassword",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.manage_admin_password );
      ( "ownerAccount",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.owner_account );
      ( "snapshotArn",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_arn );
      ( "snapshotName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_name );
      ("workgroupName", Some (workgroup_name_to_yojson x.workgroup_name));
      ("namespaceName", Some (namespace_name_to_yojson x.namespace_name));
    ]

let list_table_restore_status_request_to_yojson (x : list_table_restore_status_request) =
  assoc_to_yojson
    [
      ( "workgroupName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.workgroup_name );
      ( "namespaceName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.namespace_name );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_snapshots_request_to_yojson (x : list_snapshots_request) =
  assoc_to_yojson
    [
      ( "endTime",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.end_time );
      ( "startTime",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.start_time );
      ( "ownerAccount",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.owner_account );
      ( "namespaceArn",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.namespace_arn );
      ( "namespaceName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.namespace_name );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let list_snapshot_copy_configurations_request_to_yojson
    (x : list_snapshot_copy_configurations_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("namespaceName", option_to_yojson namespace_name_to_yojson x.namespace_name);
    ]

let get_table_restore_status_request_to_yojson (x : get_table_restore_status_request) =
  assoc_to_yojson
    [
      ( "tableRestoreRequestId",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.table_restore_request_id) );
    ]

let get_snapshot_request_to_yojson (x : get_snapshot_request) =
  assoc_to_yojson
    [
      ( "snapshotArn",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_arn );
      ( "ownerAccount",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.owner_account );
      ( "snapshotName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_name );
    ]

let delete_snapshot_copy_configuration_request_to_yojson
    (x : delete_snapshot_copy_configuration_request) =
  assoc_to_yojson
    [
      ( "snapshotCopyConfigurationId",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_copy_configuration_id)
      );
    ]

let delete_snapshot_request_to_yojson (x : delete_snapshot_request) =
  assoc_to_yojson
    [
      ( "snapshotName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_name) );
    ]

let create_snapshot_copy_configuration_request_to_yojson
    (x : create_snapshot_copy_configuration_request) =
  assoc_to_yojson
    [
      ("destinationKmsKeyId", option_to_yojson kms_key_id_to_yojson x.destination_kms_key_id);
      ( "snapshotRetentionPeriod",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.snapshot_retention_period );
      ( "destinationRegion",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.destination_region) );
      ("namespaceName", Some (namespace_name_to_yojson x.namespace_name));
    ]

let create_snapshot_request_to_yojson (x : create_snapshot_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "retentionPeriod",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.retention_period
      );
      ( "snapshotName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_name) );
      ( "namespaceName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.namespace_name) );
    ]

let list_scheduled_actions_request_to_yojson (x : list_scheduled_actions_request) =
  assoc_to_yojson
    [
      ("namespaceName", option_to_yojson namespace_name_to_yojson x.namespace_name);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let get_scheduled_action_request_to_yojson (x : get_scheduled_action_request) =
  assoc_to_yojson
    [ ("scheduledActionName", Some (scheduled_action_name_to_yojson x.scheduled_action_name)) ]

let delete_scheduled_action_request_to_yojson (x : delete_scheduled_action_request) =
  assoc_to_yojson
    [ ("scheduledActionName", Some (scheduled_action_name_to_yojson x.scheduled_action_name)) ]

let create_scheduled_action_request_to_yojson (x : create_scheduled_action_request) =
  assoc_to_yojson
    [
      ( "endTime",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.end_time );
      ( "startTime",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.start_time );
      ( "scheduledActionDescription",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.scheduled_action_description );
      ( "enabled",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.enabled );
      ("namespaceName", Some (namespace_name_to_yojson x.namespace_name));
      ("roleArn", Some (iam_role_arn_to_yojson x.role_arn));
      ("schedule", Some (schedule_to_yojson x.schedule));
      ("targetAction", Some (target_action_to_yojson x.target_action));
      ("scheduledActionName", Some (scheduled_action_name_to_yojson x.scheduled_action_name));
    ]

let restore_table_from_recovery_point_request_to_yojson
    (x : restore_table_from_recovery_point_request) =
  assoc_to_yojson
    [
      ( "activateCaseSensitiveIdentifier",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.activate_case_sensitive_identifier );
      ( "newTableName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.new_table_name) );
      ( "targetSchemaName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.target_schema_name );
      ( "targetDatabaseName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.target_database_name );
      ( "sourceTableName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.source_table_name) );
      ( "sourceSchemaName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.source_schema_name );
      ( "sourceDatabaseName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.source_database_name) );
      ( "recoveryPointId",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.recovery_point_id) );
      ( "workgroupName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.workgroup_name) );
      ( "namespaceName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.namespace_name) );
    ]

let restore_from_recovery_point_request_to_yojson (x : restore_from_recovery_point_request) =
  assoc_to_yojson
    [
      ("workgroupName", Some (workgroup_name_to_yojson x.workgroup_name));
      ("namespaceName", Some (namespace_name_to_yojson x.namespace_name));
      ( "recoveryPointId",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.recovery_point_id) );
    ]

let reservation_id_to_yojson = string_to_yojson
let capacity_to_yojson = int_to_yojson
let offering_id_to_yojson = string_to_yojson

let list_reservations_request_to_yojson (x : list_reservations_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_reservation_offerings_request_to_yojson (x : list_reservation_offerings_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let get_reservation_offering_request_to_yojson (x : get_reservation_offering_request) =
  assoc_to_yojson [ ("offeringId", Some (offering_id_to_yojson x.offering_id)) ]

let get_reservation_request_to_yojson (x : get_reservation_request) =
  assoc_to_yojson [ ("reservationId", Some (reservation_id_to_yojson x.reservation_id)) ]

let create_reservation_request_to_yojson (x : create_reservation_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("offeringId", Some (offering_id_to_yojson x.offering_id));
      ("capacity", Some (capacity_to_yojson x.capacity));
    ]

let list_recovery_points_request_to_yojson (x : list_recovery_points_request) =
  assoc_to_yojson
    [
      ( "namespaceArn",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.namespace_arn );
      ("namespaceName", option_to_yojson namespace_name_to_yojson x.namespace_name);
      ( "endTime",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.end_time );
      ( "startTime",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.start_time );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let get_recovery_point_request_to_yojson (x : get_recovery_point_request) =
  assoc_to_yojson
    [
      ( "recoveryPointId",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.recovery_point_id) );
    ]

let convert_recovery_point_to_snapshot_request_to_yojson
    (x : convert_recovery_point_to_snapshot_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "retentionPeriod",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.retention_period
      );
      ( "snapshotName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.snapshot_name) );
      ( "recoveryPointId",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.recovery_point_id) );
    ]

let list_namespaces_request_to_yojson (x : list_namespaces_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let delete_namespace_request_to_yojson (x : delete_namespace_request) =
  assoc_to_yojson
    [
      ( "finalSnapshotRetentionPeriod",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.final_snapshot_retention_period );
      ( "finalSnapshotName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.final_snapshot_name );
      ("namespaceName", Some (namespace_name_to_yojson x.namespace_name));
    ]

let get_namespace_request_to_yojson (x : get_namespace_request) =
  assoc_to_yojson [ ("namespaceName", Some (namespace_name_to_yojson x.namespace_name)) ]

let redshift_idc_application_arn_to_yojson = string_to_yojson

let create_namespace_request_to_yojson (x : create_namespace_request) =
  assoc_to_yojson
    [
      ( "redshiftIdcApplicationArn",
        option_to_yojson redshift_idc_application_arn_to_yojson x.redshift_idc_application_arn );
      ( "adminPasswordSecretKmsKeyId",
        option_to_yojson kms_key_id_to_yojson x.admin_password_secret_kms_key_id );
      ( "manageAdminPassword",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson
          x.manage_admin_password );
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("logExports", option_to_yojson log_export_list_to_yojson x.log_exports);
      ("iamRoles", option_to_yojson iam_role_arn_list_to_yojson x.iam_roles);
      ( "defaultIamRoleArn",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.default_iam_role_arn );
      ( "kmsKeyId",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.kms_key_id );
      ("dbName", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.db_name);
      ("adminUserPassword", option_to_yojson db_password_to_yojson x.admin_user_password);
      ("adminUsername", option_to_yojson db_user_to_yojson x.admin_username);
      ("namespaceName", Some (namespace_name_to_yojson x.namespace_name));
    ]

let list_managed_workgroups_request_to_yojson (x : list_managed_workgroups_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("sourceArn", option_to_yojson source_arn_to_yojson x.source_arn);
    ]

let list_endpoint_access_request_to_yojson (x : list_endpoint_access_request) =
  assoc_to_yojson
    [
      ("ownerAccount", option_to_yojson owner_account_to_yojson x.owner_account);
      ("vpcId", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.vpc_id);
      ( "workgroupName",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.workgroup_name );
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let get_endpoint_access_request_to_yojson (x : get_endpoint_access_request) =
  assoc_to_yojson
    [
      ( "endpointName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.endpoint_name) );
    ]

let delete_endpoint_access_request_to_yojson (x : delete_endpoint_access_request) =
  assoc_to_yojson
    [
      ( "endpointName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.endpoint_name) );
    ]

let create_endpoint_access_request_to_yojson (x : create_endpoint_access_request) =
  assoc_to_yojson
    [
      ("ownerAccount", option_to_yojson owner_account_to_yojson x.owner_account);
      ( "vpcSecurityGroupIds",
        option_to_yojson vpc_security_group_id_list_to_yojson x.vpc_security_group_ids );
      ( "workgroupName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.workgroup_name) );
      ("subnetIds", Some (subnet_id_list_to_yojson x.subnet_ids));
      ( "endpointName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.endpoint_name) );
    ]

let put_resource_policy_request_to_yojson (x : put_resource_policy_request) =
  assoc_to_yojson
    [
      ("policy", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.policy));
      ("resourceArn", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.resource_arn));
    ]

let list_tracks_request_to_yojson (x : list_tracks_request) =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (amazon_resource_name_to_yojson x.resource_arn)) ]

let list_custom_domain_associations_request_to_yojson (x : list_custom_domain_associations_request)
    =
  assoc_to_yojson
    [
      ( "customDomainCertificateArn",
        option_to_yojson custom_domain_certificate_arn_string_to_yojson
          x.custom_domain_certificate_arn );
      ("customDomainName", option_to_yojson custom_domain_name_to_yojson x.custom_domain_name);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let get_track_request_to_yojson (x : get_track_request) =
  assoc_to_yojson [ ("trackName", Some (track_name_to_yojson x.track_name)) ]

let get_resource_policy_request_to_yojson (x : get_resource_policy_request) =
  assoc_to_yojson
    [
      ("resourceArn", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.resource_arn));
    ]

let get_identity_center_auth_token_request_to_yojson (x : get_identity_center_auth_token_request) =
  assoc_to_yojson [ ("workgroupNames", Some (workgroup_name_list_to_yojson x.workgroup_names)) ]

let get_custom_domain_association_request_to_yojson (x : get_custom_domain_association_request) =
  assoc_to_yojson
    [
      ("workgroupName", Some (workgroup_name_to_yojson x.workgroup_name));
      ("customDomainName", Some (custom_domain_name_to_yojson x.custom_domain_name));
    ]

let db_name_to_yojson = string_to_yojson

let get_credentials_request_to_yojson (x : get_credentials_request) =
  assoc_to_yojson
    [
      ("customDomainName", option_to_yojson custom_domain_name_to_yojson x.custom_domain_name);
      ("workgroupName", option_to_yojson workgroup_name_to_yojson x.workgroup_name);
      ( "durationSeconds",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.duration_seconds
      );
      ("dbName", option_to_yojson db_name_to_yojson x.db_name);
    ]

let delete_resource_policy_request_to_yojson (x : delete_resource_policy_request) =
  assoc_to_yojson
    [
      ("resourceArn", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.resource_arn));
    ]

let delete_custom_domain_association_request_to_yojson
    (x : delete_custom_domain_association_request) =
  assoc_to_yojson
    [
      ("customDomainName", Some (custom_domain_name_to_yojson x.custom_domain_name));
      ("workgroupName", Some (workgroup_name_to_yojson x.workgroup_name));
    ]

let create_custom_domain_association_request_to_yojson
    (x : create_custom_domain_association_request) =
  assoc_to_yojson
    [
      ( "customDomainCertificateArn",
        Some (custom_domain_certificate_arn_string_to_yojson x.custom_domain_certificate_arn) );
      ("customDomainName", Some (custom_domain_name_to_yojson x.custom_domain_name));
      ("workgroupName", Some (workgroup_name_to_yojson x.workgroup_name));
    ]
