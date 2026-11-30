open Smaws_Lib.Json.SerializeHelpers
open Types

let string__to_yojson = string_to_yojson
let service_setting_id_to_yojson = string_to_yojson
let service_setting_value_to_yojson = string_to_yojson

let update_service_setting_request_to_yojson (x : update_service_setting_request) =
  assoc_to_yojson
    [
      ("SettingValue", Some (service_setting_value_to_yojson x.setting_value));
      ("SettingId", Some (service_setting_id_to_yojson x.setting_id));
    ]

let resource_data_sync_name_to_yojson = string_to_yojson
let resource_data_sync_type_to_yojson = string_to_yojson
let resource_data_sync_source_type_to_yojson = string_to_yojson
let resource_data_sync_organization_source_type_to_yojson = string_to_yojson
let resource_data_sync_organizational_unit_id_to_yojson = string_to_yojson

let resource_data_sync_organizational_unit_to_yojson (x : resource_data_sync_organizational_unit) =
  assoc_to_yojson
    [
      ( "OrganizationalUnitId",
        option_to_yojson resource_data_sync_organizational_unit_id_to_yojson
          x.organizational_unit_id );
    ]

let resource_data_sync_organizational_unit_list_to_yojson tree =
  list_to_yojson resource_data_sync_organizational_unit_to_yojson tree

let resource_data_sync_aws_organizations_source_to_yojson
    (x : resource_data_sync_aws_organizations_source) =
  assoc_to_yojson
    [
      ( "OrganizationalUnits",
        option_to_yojson resource_data_sync_organizational_unit_list_to_yojson
          x.organizational_units );
      ( "OrganizationSourceType",
        Some (resource_data_sync_organization_source_type_to_yojson x.organization_source_type) );
    ]

let resource_data_sync_source_region_to_yojson = string_to_yojson

let resource_data_sync_source_region_list_to_yojson tree =
  list_to_yojson resource_data_sync_source_region_to_yojson tree

let resource_data_sync_include_future_regions_to_yojson = bool_to_yojson
let resource_data_sync_enable_all_ops_data_sources_to_yojson = bool_to_yojson

let resource_data_sync_source_to_yojson (x : resource_data_sync_source) =
  assoc_to_yojson
    [
      ( "EnableAllOpsDataSources",
        option_to_yojson resource_data_sync_enable_all_ops_data_sources_to_yojson
          x.enable_all_ops_data_sources );
      ( "IncludeFutureRegions",
        option_to_yojson resource_data_sync_include_future_regions_to_yojson
          x.include_future_regions );
      ("SourceRegions", Some (resource_data_sync_source_region_list_to_yojson x.source_regions));
      ( "AwsOrganizationsSource",
        option_to_yojson resource_data_sync_aws_organizations_source_to_yojson
          x.aws_organizations_source );
      ("SourceType", Some (resource_data_sync_source_type_to_yojson x.source_type));
    ]

let update_resource_data_sync_request_to_yojson (x : update_resource_data_sync_request) =
  assoc_to_yojson
    [
      ("SyncSource", Some (resource_data_sync_source_to_yojson x.sync_source));
      ("SyncType", Some (resource_data_sync_type_to_yojson x.sync_type));
      ("SyncName", Some (resource_data_sync_name_to_yojson x.sync_name));
    ]

let baseline_id_to_yojson = string_to_yojson
let baseline_name_to_yojson = string_to_yojson

let operating_system_to_yojson (x : operating_system) =
  match x with
  | AmazonLinux2023 -> `String "AMAZON_LINUX_2023"
  | AlmaLinux -> `String "ALMA_LINUX"
  | Rocky_Linux -> `String "ROCKY_LINUX"
  | Raspbian -> `String "RASPBIAN"
  | MacOS -> `String "MACOS"
  | Debian -> `String "DEBIAN"
  | OracleLinux -> `String "ORACLE_LINUX"
  | CentOS -> `String "CENTOS"
  | Suse -> `String "SUSE"
  | RedhatEnterpriseLinux -> `String "REDHAT_ENTERPRISE_LINUX"
  | Ubuntu -> `String "UBUNTU"
  | AmazonLinux2022 -> `String "AMAZON_LINUX_2022"
  | AmazonLinux2 -> `String "AMAZON_LINUX_2"
  | AmazonLinux -> `String "AMAZON_LINUX"
  | Windows -> `String "WINDOWS"
  | Unknown_value v -> `String v

let patch_filter_key_to_yojson (x : patch_filter_key) =
  match x with
  | Version -> `String "VERSION"
  | Security -> `String "SECURITY"
  | Severity -> `String "SEVERITY"
  | Release -> `String "RELEASE"
  | Repository -> `String "REPOSITORY"
  | Priority -> `String "PRIORITY"
  | Section -> `String "SECTION"
  | PatchId -> `String "PATCH_ID"
  | Name -> `String "NAME"
  | MsrcSeverity -> `String "MSRC_SEVERITY"
  | Epoch -> `String "EPOCH"
  | CVEId -> `String "CVE_ID"
  | Classification -> `String "CLASSIFICATION"
  | ProductFamily -> `String "PRODUCT_FAMILY"
  | Product -> `String "PRODUCT"
  | PatchSet -> `String "PATCH_SET"
  | BugzillaId -> `String "BUGZILLA_ID"
  | AdvisoryId -> `String "ADVISORY_ID"
  | Arch -> `String "ARCH"
  | Unknown_value v -> `String v

let patch_filter_value_to_yojson = string_to_yojson
let patch_filter_value_list_to_yojson tree = list_to_yojson patch_filter_value_to_yojson tree

let patch_filter_to_yojson (x : patch_filter) =
  assoc_to_yojson
    [
      ("Values", Some (patch_filter_value_list_to_yojson x.values));
      ("Key", Some (patch_filter_key_to_yojson x.key));
    ]

let patch_filter_list_to_yojson tree = list_to_yojson patch_filter_to_yojson tree

let patch_filter_group_to_yojson (x : patch_filter_group) =
  assoc_to_yojson [ ("PatchFilters", Some (patch_filter_list_to_yojson x.patch_filters)) ]

let patch_compliance_level_to_yojson (x : patch_compliance_level) =
  match x with
  | Unspecified -> `String "UNSPECIFIED"
  | Informational -> `String "INFORMATIONAL"
  | Low -> `String "LOW"
  | Medium -> `String "MEDIUM"
  | High -> `String "HIGH"
  | Critical -> `String "CRITICAL"
  | Unknown_value v -> `String v

let approve_after_days_to_yojson = int_to_yojson
let patch_string_date_time_to_yojson = string_to_yojson
let boolean__to_yojson = bool_to_yojson

let patch_rule_to_yojson (x : patch_rule) =
  assoc_to_yojson
    [
      ("EnableNonSecurity", option_to_yojson boolean__to_yojson x.enable_non_security);
      ("ApproveUntilDate", option_to_yojson patch_string_date_time_to_yojson x.approve_until_date);
      ("ApproveAfterDays", option_to_yojson approve_after_days_to_yojson x.approve_after_days);
      ("ComplianceLevel", option_to_yojson patch_compliance_level_to_yojson x.compliance_level);
      ("PatchFilterGroup", Some (patch_filter_group_to_yojson x.patch_filter_group));
    ]

let patch_rule_list_to_yojson tree = list_to_yojson patch_rule_to_yojson tree

let patch_rule_group_to_yojson (x : patch_rule_group) =
  assoc_to_yojson [ ("PatchRules", Some (patch_rule_list_to_yojson x.patch_rules)) ]

let patch_id_to_yojson = string_to_yojson
let patch_id_list_to_yojson tree = list_to_yojson patch_id_to_yojson tree

let patch_action_to_yojson (x : patch_action) =
  match x with
  | Block -> `String "BLOCK"
  | AllowAsDependency -> `String "ALLOW_AS_DEPENDENCY"
  | Unknown_value v -> `String v

let date_time_to_yojson = timestamp_epoch_seconds_to_yojson
let baseline_description_to_yojson = string_to_yojson
let patch_source_name_to_yojson = string_to_yojson
let patch_source_product_to_yojson = string_to_yojson
let patch_source_product_list_to_yojson tree = list_to_yojson patch_source_product_to_yojson tree
let patch_source_configuration_to_yojson = string_to_yojson

let patch_source_to_yojson (x : patch_source) =
  assoc_to_yojson
    [
      ("Configuration", Some (patch_source_configuration_to_yojson x.configuration));
      ("Products", Some (patch_source_product_list_to_yojson x.products));
      ("Name", Some (patch_source_name_to_yojson x.name));
    ]

let patch_source_list_to_yojson tree = list_to_yojson patch_source_to_yojson tree

let patch_compliance_status_to_yojson (x : patch_compliance_status) =
  match x with
  | NonCompliant -> `String "NON_COMPLIANT"
  | Compliant -> `String "COMPLIANT"
  | Unknown_value v -> `String v

let update_patch_baseline_request_to_yojson (x : update_patch_baseline_request) =
  assoc_to_yojson
    [
      ("Replace", option_to_yojson boolean__to_yojson x.replace);
      ( "AvailableSecurityUpdatesComplianceStatus",
        option_to_yojson patch_compliance_status_to_yojson
          x.available_security_updates_compliance_status );
      ("Sources", option_to_yojson patch_source_list_to_yojson x.sources);
      ("Description", option_to_yojson baseline_description_to_yojson x.description);
      ("RejectedPatchesAction", option_to_yojson patch_action_to_yojson x.rejected_patches_action);
      ("RejectedPatches", option_to_yojson patch_id_list_to_yojson x.rejected_patches);
      ( "ApprovedPatchesEnableNonSecurity",
        option_to_yojson boolean__to_yojson x.approved_patches_enable_non_security );
      ( "ApprovedPatchesComplianceLevel",
        option_to_yojson patch_compliance_level_to_yojson x.approved_patches_compliance_level );
      ("ApprovedPatches", option_to_yojson patch_id_list_to_yojson x.approved_patches);
      ("ApprovalRules", option_to_yojson patch_rule_group_to_yojson x.approval_rules);
      ("GlobalFilters", option_to_yojson patch_filter_group_to_yojson x.global_filters);
      ("Name", option_to_yojson baseline_name_to_yojson x.name);
      ("BaselineId", Some (baseline_id_to_yojson x.baseline_id));
    ]

let ops_metadata_arn_to_yojson = string_to_yojson
let metadata_value_string_to_yojson = string_to_yojson

let metadata_value_to_yojson (x : metadata_value) =
  assoc_to_yojson [ ("Value", option_to_yojson metadata_value_string_to_yojson x.value) ]

let metadata_key_to_yojson = string_to_yojson
let metadata_map_to_yojson tree = map_to_yojson metadata_key_to_yojson metadata_value_to_yojson tree
let metadata_keys_to_delete_list_to_yojson tree = list_to_yojson metadata_key_to_yojson tree

let update_ops_metadata_request_to_yojson (x : update_ops_metadata_request) =
  assoc_to_yojson
    [
      ("KeysToDelete", option_to_yojson metadata_keys_to_delete_list_to_yojson x.keys_to_delete);
      ("MetadataToUpdate", option_to_yojson metadata_map_to_yojson x.metadata_to_update);
      ("OpsMetadataArn", Some (ops_metadata_arn_to_yojson x.ops_metadata_arn));
    ]

let ops_item_description_to_yojson = string_to_yojson
let ops_item_data_value_string_to_yojson = string_to_yojson

let ops_item_data_type_to_yojson (x : ops_item_data_type) =
  match x with
  | STRING -> `String "String"
  | SEARCHABLE_STRING -> `String "SearchableString"
  | Unknown_value v -> `String v

let ops_item_data_value_to_yojson (x : ops_item_data_value) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson ops_item_data_type_to_yojson x.type_);
      ("Value", option_to_yojson ops_item_data_value_string_to_yojson x.value);
    ]

let ops_item_data_key_to_yojson = string_to_yojson

let ops_item_operational_data_to_yojson tree =
  map_to_yojson ops_item_data_key_to_yojson ops_item_data_value_to_yojson tree

let ops_item_ops_data_keys_list_to_yojson tree = list_to_yojson string__to_yojson tree

let ops_item_notification_to_yojson (x : ops_item_notification) =
  assoc_to_yojson [ ("Arn", option_to_yojson string__to_yojson x.arn) ]

let ops_item_notifications_to_yojson tree = list_to_yojson ops_item_notification_to_yojson tree
let ops_item_priority_to_yojson = int_to_yojson

let related_ops_item_to_yojson (x : related_ops_item) =
  assoc_to_yojson [ ("OpsItemId", Some (string__to_yojson x.ops_item_id)) ]

let related_ops_items_to_yojson tree = list_to_yojson related_ops_item_to_yojson tree

let ops_item_status_to_yojson (x : ops_item_status) =
  match x with
  | CLOSED -> `String "Closed"
  | REJECTED -> `String "Rejected"
  | REVOKED -> `String "Revoked"
  | APPROVED -> `String "Approved"
  | PENDING_APPROVAL -> `String "PendingApproval"
  | CHANGE_CALENDAR_OVERRIDE_REJECTED -> `String "ChangeCalendarOverrideRejected"
  | CHANGE_CALENDAR_OVERRIDE_APPROVED -> `String "ChangeCalendarOverrideApproved"
  | PENDING_CHANGE_CALENDAR_OVERRIDE -> `String "PendingChangeCalendarOverride"
  | RUNBOOK_IN_PROGRESS -> `String "RunbookInProgress"
  | SCHEDULED -> `String "Scheduled"
  | COMPLETED_WITH_FAILURE -> `String "CompletedWithFailure"
  | COMPLETED_WITH_SUCCESS -> `String "CompletedWithSuccess"
  | FAILED -> `String "Failed"
  | CANCELLED -> `String "Cancelled"
  | CANCELLING -> `String "Cancelling"
  | TIMED_OUT -> `String "TimedOut"
  | PENDING -> `String "Pending"
  | RESOLVED -> `String "Resolved"
  | IN_PROGRESS -> `String "InProgress"
  | OPEN -> `String "Open"
  | Unknown_value v -> `String v

let ops_item_id_to_yojson = string_to_yojson
let ops_item_title_to_yojson = string_to_yojson
let ops_item_category_to_yojson = string_to_yojson
let ops_item_severity_to_yojson = string_to_yojson
let ops_item_arn_to_yojson = string_to_yojson

let update_ops_item_request_to_yojson (x : update_ops_item_request) =
  assoc_to_yojson
    [
      ("OpsItemArn", option_to_yojson ops_item_arn_to_yojson x.ops_item_arn);
      ("PlannedEndTime", option_to_yojson date_time_to_yojson x.planned_end_time);
      ("PlannedStartTime", option_to_yojson date_time_to_yojson x.planned_start_time);
      ("ActualEndTime", option_to_yojson date_time_to_yojson x.actual_end_time);
      ("ActualStartTime", option_to_yojson date_time_to_yojson x.actual_start_time);
      ("Severity", option_to_yojson ops_item_severity_to_yojson x.severity);
      ("Category", option_to_yojson ops_item_category_to_yojson x.category);
      ("Title", option_to_yojson ops_item_title_to_yojson x.title);
      ("OpsItemId", Some (ops_item_id_to_yojson x.ops_item_id));
      ("Status", option_to_yojson ops_item_status_to_yojson x.status);
      ("RelatedOpsItems", option_to_yojson related_ops_items_to_yojson x.related_ops_items);
      ("Priority", option_to_yojson ops_item_priority_to_yojson x.priority);
      ("Notifications", option_to_yojson ops_item_notifications_to_yojson x.notifications);
      ( "OperationalDataToDelete",
        option_to_yojson ops_item_ops_data_keys_list_to_yojson x.operational_data_to_delete );
      ("OperationalData", option_to_yojson ops_item_operational_data_to_yojson x.operational_data);
      ("Description", option_to_yojson ops_item_description_to_yojson x.description);
    ]

let managed_instance_id_to_yojson = string_to_yojson
let iam_role_to_yojson = string_to_yojson

let update_managed_instance_role_request_to_yojson (x : update_managed_instance_role_request) =
  assoc_to_yojson
    [
      ("IamRole", Some (iam_role_to_yojson x.iam_role));
      ("InstanceId", Some (managed_instance_id_to_yojson x.instance_id));
    ]

let maintenance_window_id_to_yojson = string_to_yojson
let maintenance_window_task_id_to_yojson = string_to_yojson
let target_key_to_yojson = string_to_yojson
let target_value_to_yojson = string_to_yojson
let target_values_to_yojson tree = list_to_yojson target_value_to_yojson tree

let target_to_yojson (x : target) =
  assoc_to_yojson
    [
      ("Values", option_to_yojson target_values_to_yojson x.values);
      ("Key", option_to_yojson target_key_to_yojson x.key);
    ]

let targets_to_yojson tree = list_to_yojson target_to_yojson tree
let maintenance_window_task_arn_to_yojson = string_to_yojson
let service_role_to_yojson = string_to_yojson
let maintenance_window_task_parameter_value_to_yojson = string_to_yojson

let maintenance_window_task_parameter_value_list_to_yojson tree =
  list_to_yojson maintenance_window_task_parameter_value_to_yojson tree

let maintenance_window_task_parameter_value_expression_to_yojson
    (x : maintenance_window_task_parameter_value_expression) =
  assoc_to_yojson
    [ ("Values", option_to_yojson maintenance_window_task_parameter_value_list_to_yojson x.values) ]

let maintenance_window_task_parameter_name_to_yojson = string_to_yojson

let maintenance_window_task_parameters_to_yojson tree =
  map_to_yojson maintenance_window_task_parameter_name_to_yojson
    maintenance_window_task_parameter_value_expression_to_yojson tree

let comment_to_yojson = string_to_yojson
let cloud_watch_log_group_name_to_yojson = string_to_yojson
let cloud_watch_output_enabled_to_yojson = bool_to_yojson

let cloud_watch_output_config_to_yojson (x : cloud_watch_output_config) =
  assoc_to_yojson
    [
      ( "CloudWatchOutputEnabled",
        option_to_yojson cloud_watch_output_enabled_to_yojson x.cloud_watch_output_enabled );
      ( "CloudWatchLogGroupName",
        option_to_yojson cloud_watch_log_group_name_to_yojson x.cloud_watch_log_group_name );
    ]

let document_hash_to_yojson = string_to_yojson

let document_hash_type_to_yojson (x : document_hash_type) =
  match x with SHA1 -> `String "Sha1" | SHA256 -> `String "Sha256" | Unknown_value v -> `String v

let document_version_to_yojson = string_to_yojson
let notification_arn_to_yojson = string_to_yojson

let notification_event_to_yojson (x : notification_event) =
  match x with
  | FAILED -> `String "Failed"
  | CANCELLED -> `String "Cancelled"
  | TIMED_OUT -> `String "TimedOut"
  | SUCCESS -> `String "Success"
  | IN_PROGRESS -> `String "InProgress"
  | ALL -> `String "All"
  | Unknown_value v -> `String v

let notification_event_list_to_yojson tree = list_to_yojson notification_event_to_yojson tree

let notification_type_to_yojson (x : notification_type) =
  match x with
  | Invocation -> `String "Invocation"
  | Command -> `String "Command"
  | Unknown_value v -> `String v

let notification_config_to_yojson (x : notification_config) =
  assoc_to_yojson
    [
      ("NotificationType", option_to_yojson notification_type_to_yojson x.notification_type);
      ( "NotificationEvents",
        option_to_yojson notification_event_list_to_yojson x.notification_events );
      ("NotificationArn", option_to_yojson notification_arn_to_yojson x.notification_arn);
    ]

let s3_bucket_name_to_yojson = string_to_yojson
let s3_key_prefix_to_yojson = string_to_yojson
let parameter_value_to_yojson = string_to_yojson
let parameter_value_list_to_yojson tree = list_to_yojson parameter_value_to_yojson tree
let parameter_name_to_yojson = string_to_yojson

let parameters_to_yojson tree =
  map_to_yojson parameter_name_to_yojson parameter_value_list_to_yojson tree

let timeout_seconds_to_yojson = int_to_yojson

let maintenance_window_run_command_parameters_to_yojson
    (x : maintenance_window_run_command_parameters) =
  assoc_to_yojson
    [
      ("TimeoutSeconds", option_to_yojson timeout_seconds_to_yojson x.timeout_seconds);
      ("ServiceRoleArn", option_to_yojson service_role_to_yojson x.service_role_arn);
      ("Parameters", option_to_yojson parameters_to_yojson x.parameters);
      ("OutputS3KeyPrefix", option_to_yojson s3_key_prefix_to_yojson x.output_s3_key_prefix);
      ("OutputS3BucketName", option_to_yojson s3_bucket_name_to_yojson x.output_s3_bucket_name);
      ("NotificationConfig", option_to_yojson notification_config_to_yojson x.notification_config);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("DocumentHashType", option_to_yojson document_hash_type_to_yojson x.document_hash_type);
      ("DocumentHash", option_to_yojson document_hash_to_yojson x.document_hash);
      ( "CloudWatchOutputConfig",
        option_to_yojson cloud_watch_output_config_to_yojson x.cloud_watch_output_config );
      ("Comment", option_to_yojson comment_to_yojson x.comment);
    ]

let automation_parameter_value_to_yojson = string_to_yojson

let automation_parameter_value_list_to_yojson tree =
  list_to_yojson automation_parameter_value_to_yojson tree

let automation_parameter_key_to_yojson = string_to_yojson

let automation_parameter_map_to_yojson tree =
  map_to_yojson automation_parameter_key_to_yojson automation_parameter_value_list_to_yojson tree

let maintenance_window_automation_parameters_to_yojson
    (x : maintenance_window_automation_parameters) =
  assoc_to_yojson
    [
      ("Parameters", option_to_yojson automation_parameter_map_to_yojson x.parameters);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
    ]

let maintenance_window_step_functions_input_to_yojson = string_to_yojson
let maintenance_window_step_functions_name_to_yojson = string_to_yojson

let maintenance_window_step_functions_parameters_to_yojson
    (x : maintenance_window_step_functions_parameters) =
  assoc_to_yojson
    [
      ("Name", option_to_yojson maintenance_window_step_functions_name_to_yojson x.name);
      ("Input", option_to_yojson maintenance_window_step_functions_input_to_yojson x.input);
    ]

let maintenance_window_lambda_client_context_to_yojson = string_to_yojson
let maintenance_window_lambda_qualifier_to_yojson = string_to_yojson
let maintenance_window_lambda_payload_to_yojson = blob_to_yojson

let maintenance_window_lambda_parameters_to_yojson (x : maintenance_window_lambda_parameters) =
  assoc_to_yojson
    [
      ("Payload", option_to_yojson maintenance_window_lambda_payload_to_yojson x.payload);
      ("Qualifier", option_to_yojson maintenance_window_lambda_qualifier_to_yojson x.qualifier);
      ( "ClientContext",
        option_to_yojson maintenance_window_lambda_client_context_to_yojson x.client_context );
    ]

let maintenance_window_task_invocation_parameters_to_yojson
    (x : maintenance_window_task_invocation_parameters) =
  assoc_to_yojson
    [
      ("Lambda", option_to_yojson maintenance_window_lambda_parameters_to_yojson x.lambda);
      ( "StepFunctions",
        option_to_yojson maintenance_window_step_functions_parameters_to_yojson x.step_functions );
      ( "Automation",
        option_to_yojson maintenance_window_automation_parameters_to_yojson x.automation );
      ( "RunCommand",
        option_to_yojson maintenance_window_run_command_parameters_to_yojson x.run_command );
    ]

let maintenance_window_task_priority_to_yojson = int_to_yojson
let max_concurrency_to_yojson = string_to_yojson
let max_errors_to_yojson = string_to_yojson
let s3_region_to_yojson = string_to_yojson

let logging_info_to_yojson (x : logging_info) =
  assoc_to_yojson
    [
      ("S3Region", Some (s3_region_to_yojson x.s3_region));
      ("S3KeyPrefix", option_to_yojson s3_key_prefix_to_yojson x.s3_key_prefix);
      ("S3BucketName", Some (s3_bucket_name_to_yojson x.s3_bucket_name));
    ]

let maintenance_window_name_to_yojson = string_to_yojson
let maintenance_window_description_to_yojson = string_to_yojson

let maintenance_window_task_cutoff_behavior_to_yojson (x : maintenance_window_task_cutoff_behavior)
    =
  match x with
  | CancelTask -> `String "CANCEL_TASK"
  | ContinueTask -> `String "CONTINUE_TASK"
  | Unknown_value v -> `String v

let alarm_name_to_yojson = string_to_yojson
let alarm_to_yojson (x : alarm) = assoc_to_yojson [ ("Name", Some (alarm_name_to_yojson x.name)) ]
let alarm_list_to_yojson tree = list_to_yojson alarm_to_yojson tree

let alarm_configuration_to_yojson (x : alarm_configuration) =
  assoc_to_yojson
    [
      ("Alarms", Some (alarm_list_to_yojson x.alarms));
      ("IgnorePollAlarmFailure", option_to_yojson boolean__to_yojson x.ignore_poll_alarm_failure);
    ]

let update_maintenance_window_task_request_to_yojson (x : update_maintenance_window_task_request) =
  assoc_to_yojson
    [
      ("AlarmConfiguration", option_to_yojson alarm_configuration_to_yojson x.alarm_configuration);
      ( "CutoffBehavior",
        option_to_yojson maintenance_window_task_cutoff_behavior_to_yojson x.cutoff_behavior );
      ("Replace", option_to_yojson boolean__to_yojson x.replace);
      ("Description", option_to_yojson maintenance_window_description_to_yojson x.description);
      ("Name", option_to_yojson maintenance_window_name_to_yojson x.name);
      ("LoggingInfo", option_to_yojson logging_info_to_yojson x.logging_info);
      ("MaxErrors", option_to_yojson max_errors_to_yojson x.max_errors);
      ("MaxConcurrency", option_to_yojson max_concurrency_to_yojson x.max_concurrency);
      ("Priority", option_to_yojson maintenance_window_task_priority_to_yojson x.priority);
      ( "TaskInvocationParameters",
        option_to_yojson maintenance_window_task_invocation_parameters_to_yojson
          x.task_invocation_parameters );
      ( "TaskParameters",
        option_to_yojson maintenance_window_task_parameters_to_yojson x.task_parameters );
      ("ServiceRoleArn", option_to_yojson service_role_to_yojson x.service_role_arn);
      ("TaskArn", option_to_yojson maintenance_window_task_arn_to_yojson x.task_arn);
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ("WindowTaskId", Some (maintenance_window_task_id_to_yojson x.window_task_id));
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let maintenance_window_target_id_to_yojson = string_to_yojson
let owner_information_to_yojson = string_to_yojson

let update_maintenance_window_target_request_to_yojson
    (x : update_maintenance_window_target_request) =
  assoc_to_yojson
    [
      ("Replace", option_to_yojson boolean__to_yojson x.replace);
      ("Description", option_to_yojson maintenance_window_description_to_yojson x.description);
      ("Name", option_to_yojson maintenance_window_name_to_yojson x.name);
      ("OwnerInformation", option_to_yojson owner_information_to_yojson x.owner_information);
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ("WindowTargetId", Some (maintenance_window_target_id_to_yojson x.window_target_id));
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let maintenance_window_string_date_time_to_yojson = string_to_yojson
let maintenance_window_schedule_to_yojson = string_to_yojson
let maintenance_window_timezone_to_yojson = string_to_yojson
let maintenance_window_offset_to_yojson = int_to_yojson
let maintenance_window_duration_hours_to_yojson = int_to_yojson
let maintenance_window_cutoff_to_yojson = int_to_yojson
let maintenance_window_allow_unassociated_targets_to_yojson = bool_to_yojson
let maintenance_window_enabled_to_yojson = bool_to_yojson

let update_maintenance_window_request_to_yojson (x : update_maintenance_window_request) =
  assoc_to_yojson
    [
      ("Replace", option_to_yojson boolean__to_yojson x.replace);
      ("Enabled", option_to_yojson maintenance_window_enabled_to_yojson x.enabled);
      ( "AllowUnassociatedTargets",
        option_to_yojson maintenance_window_allow_unassociated_targets_to_yojson
          x.allow_unassociated_targets );
      ("Cutoff", option_to_yojson maintenance_window_cutoff_to_yojson x.cutoff);
      ("Duration", option_to_yojson maintenance_window_duration_hours_to_yojson x.duration);
      ("ScheduleOffset", option_to_yojson maintenance_window_offset_to_yojson x.schedule_offset);
      ( "ScheduleTimezone",
        option_to_yojson maintenance_window_timezone_to_yojson x.schedule_timezone );
      ("Schedule", option_to_yojson maintenance_window_schedule_to_yojson x.schedule);
      ("EndDate", option_to_yojson maintenance_window_string_date_time_to_yojson x.end_date);
      ("StartDate", option_to_yojson maintenance_window_string_date_time_to_yojson x.start_date);
      ("Description", option_to_yojson maintenance_window_description_to_yojson x.description);
      ("Name", option_to_yojson maintenance_window_name_to_yojson x.name);
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let document_ar_n_to_yojson = string_to_yojson
let document_display_name_to_yojson = string_to_yojson
let document_version_name_to_yojson = string_to_yojson

let document_type_to_yojson (x : document_type) =
  match x with
  | AutoApprovalPolicy -> `String "AutoApprovalPolicy"
  | ManualApprovalPolicy -> `String "ManualApprovalPolicy"
  | QuickSetup -> `String "QuickSetup"
  | ConformancePackTemplate -> `String "ConformancePackTemplate"
  | CloudFormation -> `String "CloudFormation"
  | ProblemAnalysisTemplate -> `String "ProblemAnalysisTemplate"
  | ProblemAnalysis -> `String "ProblemAnalysis"
  | ChangeTemplate -> `String "Automation.ChangeTemplate"
  | ChangeCalendar -> `String "ChangeCalendar"
  | DeploymentStrategy -> `String "DeploymentStrategy"
  | ApplicationConfigurationSchema -> `String "ApplicationConfigurationSchema"
  | ApplicationConfiguration -> `String "ApplicationConfiguration"
  | Package -> `String "Package"
  | Session -> `String "Session"
  | Automation -> `String "Automation"
  | Policy -> `String "Policy"
  | Command -> `String "Command"
  | Unknown_value v -> `String v

let document_format_to_yojson (x : document_format) =
  match x with
  | TEXT -> `String "TEXT"
  | JSON -> `String "JSON"
  | YAML -> `String "YAML"
  | Unknown_value v -> `String v

let target_type_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree
let require_type_to_yojson = string_to_yojson

let document_requires_to_yojson (x : document_requires) =
  assoc_to_yojson
    [
      ("VersionName", option_to_yojson document_version_name_to_yojson x.version_name);
      ("RequireType", option_to_yojson require_type_to_yojson x.require_type);
      ("Version", option_to_yojson document_version_to_yojson x.version);
      ("Name", Some (document_ar_n_to_yojson x.name));
    ]

let document_requires_list_to_yojson tree = list_to_yojson document_requires_to_yojson tree
let document_content_to_yojson = string_to_yojson

let attachments_source_key_to_yojson (x : attachments_source_key) =
  match x with
  | AttachmentReference -> `String "AttachmentReference"
  | S3FileUrl -> `String "S3FileUrl"
  | SourceUrl -> `String "SourceUrl"
  | Unknown_value v -> `String v

let attachments_source_value_to_yojson = string_to_yojson

let attachments_source_values_to_yojson tree =
  list_to_yojson attachments_source_value_to_yojson tree

let attachment_identifier_to_yojson = string_to_yojson

let attachments_source_to_yojson (x : attachments_source) =
  assoc_to_yojson
    [
      ("Name", option_to_yojson attachment_identifier_to_yojson x.name);
      ("Values", option_to_yojson attachments_source_values_to_yojson x.values);
      ("Key", option_to_yojson attachments_source_key_to_yojson x.key);
    ]

let attachments_source_list_to_yojson tree = list_to_yojson attachments_source_to_yojson tree
let document_name_to_yojson = string_to_yojson

let update_document_request_to_yojson (x : update_document_request) =
  assoc_to_yojson
    [
      ("TargetType", option_to_yojson target_type_to_yojson x.target_type);
      ("DocumentFormat", option_to_yojson document_format_to_yojson x.document_format);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("VersionName", option_to_yojson document_version_name_to_yojson x.version_name);
      ("DisplayName", option_to_yojson document_display_name_to_yojson x.display_name);
      ("Name", Some (document_name_to_yojson x.name));
      ("Attachments", option_to_yojson attachments_source_list_to_yojson x.attachments);
      ("Content", Some (document_content_to_yojson x.content));
    ]

let document_review_action_to_yojson (x : document_review_action) =
  match x with
  | Reject -> `String "Reject"
  | Approve -> `String "Approve"
  | UpdateReview -> `String "UpdateReview"
  | SendForReview -> `String "SendForReview"
  | Unknown_value v -> `String v

let document_review_comment_type_to_yojson (x : document_review_comment_type) =
  match x with Comment -> `String "Comment" | Unknown_value v -> `String v

let document_review_comment_to_yojson = string_to_yojson

let document_review_comment_source_to_yojson (x : document_review_comment_source) =
  assoc_to_yojson
    [
      ("Content", option_to_yojson document_review_comment_to_yojson x.content);
      ("Type", option_to_yojson document_review_comment_type_to_yojson x.type_);
    ]

let document_review_comment_list_to_yojson tree =
  list_to_yojson document_review_comment_source_to_yojson tree

let document_reviews_to_yojson (x : document_reviews) =
  assoc_to_yojson
    [
      ("Comment", option_to_yojson document_review_comment_list_to_yojson x.comment);
      ("Action", Some (document_review_action_to_yojson x.action));
    ]

let update_document_metadata_request_to_yojson (x : update_document_metadata_request) =
  assoc_to_yojson
    [
      ("DocumentReviews", Some (document_reviews_to_yojson x.document_reviews));
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("Name", Some (document_name_to_yojson x.name));
    ]

let document_version_number_to_yojson = string_to_yojson

let update_document_default_version_request_to_yojson (x : update_document_default_version_request)
    =
  assoc_to_yojson
    [
      ("DocumentVersion", Some (document_version_number_to_yojson x.document_version));
      ("Name", Some (document_name_to_yojson x.name));
    ]

let instance_id_to_yojson = string_to_yojson
let association_version_to_yojson = string_to_yojson

let association_status_name_to_yojson (x : association_status_name) =
  match x with
  | Failed -> `String "Failed"
  | Success -> `String "Success"
  | Pending -> `String "Pending"
  | Unknown_value v -> `String v

let status_message_to_yojson = string_to_yojson
let status_additional_info_to_yojson = string_to_yojson

let association_status_to_yojson (x : association_status) =
  assoc_to_yojson
    [
      ("AdditionalInfo", option_to_yojson status_additional_info_to_yojson x.additional_info);
      ("Message", Some (status_message_to_yojson x.message));
      ("Name", Some (association_status_name_to_yojson x.name));
      ("Date", Some (date_time_to_yojson x.date));
    ]

let automation_target_parameter_name_to_yojson = string_to_yojson
let association_id_to_yojson = string_to_yojson
let schedule_expression_to_yojson = string_to_yojson

let s3_output_location_to_yojson (x : s3_output_location) =
  assoc_to_yojson
    [
      ("OutputS3KeyPrefix", option_to_yojson s3_key_prefix_to_yojson x.output_s3_key_prefix);
      ("OutputS3BucketName", option_to_yojson s3_bucket_name_to_yojson x.output_s3_bucket_name);
      ("OutputS3Region", option_to_yojson s3_region_to_yojson x.output_s3_region);
    ]

let instance_association_output_location_to_yojson (x : instance_association_output_location) =
  assoc_to_yojson [ ("S3Location", option_to_yojson s3_output_location_to_yojson x.s3_location) ]

let association_name_to_yojson = string_to_yojson

let association_compliance_severity_to_yojson (x : association_compliance_severity) =
  match x with
  | Unspecified -> `String "UNSPECIFIED"
  | Low -> `String "LOW"
  | Medium -> `String "MEDIUM"
  | High -> `String "HIGH"
  | Critical -> `String "CRITICAL"
  | Unknown_value v -> `String v

let association_sync_compliance_to_yojson (x : association_sync_compliance) =
  match x with Manual -> `String "MANUAL" | Auto -> `String "AUTO" | Unknown_value v -> `String v

let apply_only_at_cron_interval_to_yojson = bool_to_yojson
let calendar_name_or_ar_n_to_yojson = string_to_yojson
let calendar_name_or_arn_list_to_yojson tree = list_to_yojson calendar_name_or_ar_n_to_yojson tree
let account_to_yojson = string_to_yojson
let accounts_to_yojson tree = list_to_yojson account_to_yojson tree
let region_to_yojson = string_to_yojson
let regions_to_yojson tree = list_to_yojson region_to_yojson tree
let execution_role_name_to_yojson = string_to_yojson
let exclude_account_to_yojson = string_to_yojson
let exclude_accounts_to_yojson tree = list_to_yojson exclude_account_to_yojson tree

let target_location_to_yojson (x : target_location) =
  assoc_to_yojson
    [
      ("TargetsMaxErrors", option_to_yojson max_errors_to_yojson x.targets_max_errors);
      ("TargetsMaxConcurrency", option_to_yojson max_concurrency_to_yojson x.targets_max_concurrency);
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ("ExcludeAccounts", option_to_yojson exclude_accounts_to_yojson x.exclude_accounts);
      ( "IncludeChildOrganizationUnits",
        option_to_yojson boolean__to_yojson x.include_child_organization_units );
      ( "TargetLocationAlarmConfiguration",
        option_to_yojson alarm_configuration_to_yojson x.target_location_alarm_configuration );
      ("ExecutionRoleName", option_to_yojson execution_role_name_to_yojson x.execution_role_name);
      ("TargetLocationMaxErrors", option_to_yojson max_errors_to_yojson x.target_location_max_errors);
      ( "TargetLocationMaxConcurrency",
        option_to_yojson max_concurrency_to_yojson x.target_location_max_concurrency );
      ("Regions", option_to_yojson regions_to_yojson x.regions);
      ("Accounts", option_to_yojson accounts_to_yojson x.accounts);
    ]

let target_locations_to_yojson tree = list_to_yojson target_location_to_yojson tree
let schedule_offset_to_yojson = int_to_yojson
let duration_to_yojson = int_to_yojson
let target_map_value_to_yojson = string_to_yojson
let target_map_value_list_to_yojson tree = list_to_yojson target_map_value_to_yojson tree
let target_map_key_to_yojson = string_to_yojson

let target_map_to_yojson tree =
  map_to_yojson target_map_key_to_yojson target_map_value_list_to_yojson tree

let target_maps_to_yojson tree = list_to_yojson target_map_to_yojson tree
let association_dispatch_assume_role_arn_to_yojson = string_to_yojson

let update_association_status_request_to_yojson (x : update_association_status_request) =
  assoc_to_yojson
    [
      ("AssociationStatus", Some (association_status_to_yojson x.association_status));
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
      ("Name", Some (document_ar_n_to_yojson x.name));
    ]

let update_association_request_to_yojson (x : update_association_request) =
  assoc_to_yojson
    [
      ( "AssociationDispatchAssumeRole",
        option_to_yojson association_dispatch_assume_role_arn_to_yojson
          x.association_dispatch_assume_role );
      ("AlarmConfiguration", option_to_yojson alarm_configuration_to_yojson x.alarm_configuration);
      ("TargetMaps", option_to_yojson target_maps_to_yojson x.target_maps);
      ("Duration", option_to_yojson duration_to_yojson x.duration);
      ("ScheduleOffset", option_to_yojson schedule_offset_to_yojson x.schedule_offset);
      ("TargetLocations", option_to_yojson target_locations_to_yojson x.target_locations);
      ("CalendarNames", option_to_yojson calendar_name_or_arn_list_to_yojson x.calendar_names);
      ( "ApplyOnlyAtCronInterval",
        option_to_yojson apply_only_at_cron_interval_to_yojson x.apply_only_at_cron_interval );
      ("SyncCompliance", option_to_yojson association_sync_compliance_to_yojson x.sync_compliance);
      ( "ComplianceSeverity",
        option_to_yojson association_compliance_severity_to_yojson x.compliance_severity );
      ("MaxConcurrency", option_to_yojson max_concurrency_to_yojson x.max_concurrency);
      ("MaxErrors", option_to_yojson max_errors_to_yojson x.max_errors);
      ( "AutomationTargetParameterName",
        option_to_yojson automation_target_parameter_name_to_yojson
          x.automation_target_parameter_name );
      ("AssociationVersion", option_to_yojson association_version_to_yojson x.association_version);
      ("AssociationName", option_to_yojson association_name_to_yojson x.association_name);
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ("Name", option_to_yojson document_ar_n_to_yojson x.name);
      ( "OutputLocation",
        option_to_yojson instance_association_output_location_to_yojson x.output_location );
      ("ScheduleExpression", option_to_yojson schedule_expression_to_yojson x.schedule_expression);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("Parameters", option_to_yojson parameters_to_yojson x.parameters);
      ("AssociationId", Some (association_id_to_yojson x.association_id));
    ]

let inventory_item_type_name_to_yojson = string_to_yojson
let parameter_label_to_yojson = string_to_yojson
let parameter_label_list_to_yojson tree = list_to_yojson parameter_label_to_yojson tree
let ps_parameter_name_to_yojson = string_to_yojson
let ps_parameter_version_to_yojson = long_to_yojson

let unlabel_parameter_version_request_to_yojson (x : unlabel_parameter_version_request) =
  assoc_to_yojson
    [
      ("Labels", Some (parameter_label_list_to_yojson x.labels));
      ("ParameterVersion", Some (ps_parameter_version_to_yojson x.parameter_version));
      ("Name", Some (ps_parameter_name_to_yojson x.name));
    ]

let uui_d_to_yojson = string_to_yojson
let session_id_to_yojson = string_to_yojson

let terminate_session_request_to_yojson (x : terminate_session_request) =
  assoc_to_yojson [ ("SessionId", Some (session_id_to_yojson x.session_id)) ]

let target_locations_ur_l_to_yojson = string_to_yojson
let string_list_to_yojson tree = list_to_yojson string__to_yojson tree
let string1to256_to_yojson = string_to_yojson

let stop_type_to_yojson (x : stop_type) =
  match x with
  | CANCEL -> `String "Cancel"
  | COMPLETE -> `String "Complete"
  | Unknown_value v -> `String v

let automation_execution_id_to_yojson = string_to_yojson

let stop_automation_execution_request_to_yojson (x : stop_automation_execution_request) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson stop_type_to_yojson x.type_);
      ("AutomationExecutionId", Some (automation_execution_id_to_yojson x.automation_execution_id));
    ]

let step_execution_filter_value_to_yojson = string_to_yojson

let step_execution_filter_value_list_to_yojson tree =
  list_to_yojson step_execution_filter_value_to_yojson tree

let step_execution_filter_key_to_yojson (x : step_execution_filter_key) =
  match x with
  | PARENT_STEP_ITERATOR_VALUE -> `String "ParentStepIteratorValue"
  | PARENT_STEP_ITERATION -> `String "ParentStepIteration"
  | PARENT_STEP_EXECUTION_ID -> `String "ParentStepExecutionId"
  | ACTION -> `String "Action"
  | STEP_NAME -> `String "StepName"
  | STEP_EXECUTION_ID -> `String "StepExecutionId"
  | STEP_EXECUTION_STATUS -> `String "StepExecutionStatus"
  | START_TIME_AFTER -> `String "StartTimeAfter"
  | START_TIME_BEFORE -> `String "StartTimeBefore"
  | Unknown_value v -> `String v

let step_execution_filter_to_yojson (x : step_execution_filter) =
  assoc_to_yojson
    [
      ("Values", Some (step_execution_filter_value_list_to_yojson x.values));
      ("Key", Some (step_execution_filter_key_to_yojson x.key));
    ]

let step_execution_filter_list_to_yojson tree = list_to_yojson step_execution_filter_to_yojson tree
let session_target_to_yojson = string_to_yojson
let session_reason_to_yojson = string_to_yojson
let session_manager_parameter_value_to_yojson = string_to_yojson

let session_manager_parameter_value_list_to_yojson tree =
  list_to_yojson session_manager_parameter_value_to_yojson tree

let session_manager_parameter_name_to_yojson = string_to_yojson

let session_manager_parameters_to_yojson tree =
  map_to_yojson session_manager_parameter_name_to_yojson
    session_manager_parameter_value_list_to_yojson tree

let start_session_request_to_yojson (x : start_session_request) =
  assoc_to_yojson
    [
      ("Parameters", option_to_yojson session_manager_parameters_to_yojson x.parameters);
      ("Reason", option_to_yojson session_reason_to_yojson x.reason);
      ("DocumentName", option_to_yojson document_ar_n_to_yojson x.document_name);
      ("Target", Some (session_target_to_yojson x.target));
    ]

let execution_preview_id_to_yojson = string_to_yojson

let automation_execution_inputs_to_yojson (x : automation_execution_inputs) =
  assoc_to_yojson
    [
      ( "TargetLocationsURL",
        option_to_yojson target_locations_ur_l_to_yojson x.target_locations_ur_l );
      ("TargetLocations", option_to_yojson target_locations_to_yojson x.target_locations);
      ("TargetMaps", option_to_yojson target_maps_to_yojson x.target_maps);
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ( "TargetParameterName",
        option_to_yojson automation_parameter_key_to_yojson x.target_parameter_name );
      ("Parameters", option_to_yojson automation_parameter_map_to_yojson x.parameters);
    ]

let execution_inputs_to_yojson (x : execution_inputs) =
  match x with
  | Automation arg ->
      assoc_to_yojson [ ("Automation", Some (automation_execution_inputs_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg "execution_inputs: Unknown_value has no value to serialise"

let start_execution_preview_request_to_yojson (x : start_execution_preview_request) =
  assoc_to_yojson
    [
      ("ExecutionInputs", option_to_yojson execution_inputs_to_yojson x.execution_inputs);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("DocumentName", Some (document_name_to_yojson x.document_name));
    ]

let change_request_name_to_yojson = string_to_yojson
let idempotency_token_to_yojson = string_to_yojson

let runbook_to_yojson (x : runbook) =
  assoc_to_yojson
    [
      ("TargetLocations", option_to_yojson target_locations_to_yojson x.target_locations);
      ("MaxErrors", option_to_yojson max_errors_to_yojson x.max_errors);
      ("MaxConcurrency", option_to_yojson max_concurrency_to_yojson x.max_concurrency);
      ("TargetMaps", option_to_yojson target_maps_to_yojson x.target_maps);
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ( "TargetParameterName",
        option_to_yojson automation_parameter_key_to_yojson x.target_parameter_name );
      ("Parameters", option_to_yojson automation_parameter_map_to_yojson x.parameters);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("DocumentName", Some (document_ar_n_to_yojson x.document_name));
    ]

let runbooks_to_yojson tree = list_to_yojson runbook_to_yojson tree
let change_details_value_to_yojson = string_to_yojson

let start_change_request_execution_request_to_yojson (x : start_change_request_execution_request) =
  assoc_to_yojson
    [
      ("ChangeDetails", option_to_yojson change_details_value_to_yojson x.change_details);
      ("ScheduledEndTime", option_to_yojson date_time_to_yojson x.scheduled_end_time);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Runbooks", Some (runbooks_to_yojson x.runbooks));
      ("AutoApprove", option_to_yojson boolean__to_yojson x.auto_approve);
      ("ClientToken", option_to_yojson idempotency_token_to_yojson x.client_token);
      ("ChangeRequestName", option_to_yojson change_request_name_to_yojson x.change_request_name);
      ("Parameters", option_to_yojson automation_parameter_map_to_yojson x.parameters);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("DocumentName", Some (document_ar_n_to_yojson x.document_name));
      ("ScheduledTime", option_to_yojson date_time_to_yojson x.scheduled_time);
    ]

let execution_mode_to_yojson (x : execution_mode) =
  match x with
  | Interactive -> `String "Interactive"
  | Auto -> `String "Auto"
  | Unknown_value v -> `String v

let start_automation_execution_request_to_yojson (x : start_automation_execution_request) =
  assoc_to_yojson
    [
      ( "TargetLocationsURL",
        option_to_yojson target_locations_ur_l_to_yojson x.target_locations_ur_l );
      ("AlarmConfiguration", option_to_yojson alarm_configuration_to_yojson x.alarm_configuration);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("TargetLocations", option_to_yojson target_locations_to_yojson x.target_locations);
      ("MaxErrors", option_to_yojson max_errors_to_yojson x.max_errors);
      ("MaxConcurrency", option_to_yojson max_concurrency_to_yojson x.max_concurrency);
      ("TargetMaps", option_to_yojson target_maps_to_yojson x.target_maps);
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ( "TargetParameterName",
        option_to_yojson automation_parameter_key_to_yojson x.target_parameter_name );
      ("Mode", option_to_yojson execution_mode_to_yojson x.mode);
      ("ClientToken", option_to_yojson idempotency_token_to_yojson x.client_token);
      ("Parameters", option_to_yojson automation_parameter_map_to_yojson x.parameters);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("DocumentName", Some (document_ar_n_to_yojson x.document_name));
    ]

let association_id_list_to_yojson tree = list_to_yojson association_id_to_yojson tree

let start_associations_once_request_to_yojson (x : start_associations_once_request) =
  assoc_to_yojson [ ("AssociationIds", Some (association_id_list_to_yojson x.association_ids)) ]

let access_request_id_to_yojson = string_to_yojson

let start_access_request_request_to_yojson (x : start_access_request_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Targets", Some (targets_to_yojson x.targets));
      ("Reason", Some (string1to256_to_yojson x.reason));
    ]

let snapshot_id_to_yojson = string_to_yojson

let signal_type_to_yojson (x : signal_type) =
  match x with
  | REVOKE -> `String "Revoke"
  | RESUME -> `String "Resume"
  | STOP_STEP -> `String "StopStep"
  | START_STEP -> `String "StartStep"
  | REJECT -> `String "Reject"
  | APPROVE -> `String "Approve"
  | Unknown_value v -> `String v

let shared_document_version_to_yojson = string_to_yojson

let session_state_to_yojson (x : session_state) =
  match x with
  | HISTORY -> `String "History"
  | ACTIVE -> `String "Active"
  | Unknown_value v -> `String v

let session_max_results_to_yojson = int_to_yojson
let session_filter_value_to_yojson = string_to_yojson

let session_filter_key_to_yojson (x : session_filter_key) =
  match x with
  | ACCESS_TYPE -> `String "AccessType"
  | SESSION_ID -> `String "SessionId"
  | STATUS -> `String "Status"
  | OWNER -> `String "Owner"
  | TARGET_ID -> `String "Target"
  | INVOKED_BEFORE -> `String "InvokedBefore"
  | INVOKED_AFTER -> `String "InvokedAfter"
  | Unknown_value v -> `String v

let session_filter_to_yojson (x : session_filter) =
  assoc_to_yojson
    [
      ("value", Some (session_filter_value_to_yojson x.value));
      ("key", Some (session_filter_key_to_yojson x.key));
    ]

let session_filter_list_to_yojson tree = list_to_yojson session_filter_to_yojson tree
let command_id_to_yojson = string_to_yojson
let instance_id_list_to_yojson tree = list_to_yojson instance_id_to_yojson tree

let send_command_request_to_yojson (x : send_command_request) =
  assoc_to_yojson
    [
      ("AlarmConfiguration", option_to_yojson alarm_configuration_to_yojson x.alarm_configuration);
      ( "CloudWatchOutputConfig",
        option_to_yojson cloud_watch_output_config_to_yojson x.cloud_watch_output_config );
      ("NotificationConfig", option_to_yojson notification_config_to_yojson x.notification_config);
      ("ServiceRoleArn", option_to_yojson service_role_to_yojson x.service_role_arn);
      ("MaxErrors", option_to_yojson max_errors_to_yojson x.max_errors);
      ("MaxConcurrency", option_to_yojson max_concurrency_to_yojson x.max_concurrency);
      ("OutputS3KeyPrefix", option_to_yojson s3_key_prefix_to_yojson x.output_s3_key_prefix);
      ("OutputS3BucketName", option_to_yojson s3_bucket_name_to_yojson x.output_s3_bucket_name);
      ("OutputS3Region", option_to_yojson s3_region_to_yojson x.output_s3_region);
      ("Parameters", option_to_yojson parameters_to_yojson x.parameters);
      ("Comment", option_to_yojson comment_to_yojson x.comment);
      ("TimeoutSeconds", option_to_yojson timeout_seconds_to_yojson x.timeout_seconds);
      ("DocumentHashType", option_to_yojson document_hash_type_to_yojson x.document_hash_type);
      ("DocumentHash", option_to_yojson document_hash_to_yojson x.document_hash);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("DocumentName", Some (document_ar_n_to_yojson x.document_name));
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ("InstanceIds", option_to_yojson instance_id_list_to_yojson x.instance_ids);
    ]

let send_automation_signal_request_to_yojson (x : send_automation_signal_request) =
  assoc_to_yojson
    [
      ("Payload", option_to_yojson automation_parameter_map_to_yojson x.payload);
      ("SignalType", Some (signal_type_to_yojson x.signal_type));
      ("AutomationExecutionId", Some (automation_execution_id_to_yojson x.automation_execution_id));
    ]

let resume_session_request_to_yojson (x : resume_session_request) =
  assoc_to_yojson [ ("SessionId", Some (session_id_to_yojson x.session_id)) ]

let result_attribute_to_yojson (x : result_attribute) =
  assoc_to_yojson [ ("TypeName", Some (inventory_item_type_name_to_yojson x.type_name)) ]

let result_attribute_list_to_yojson tree = list_to_yojson result_attribute_to_yojson tree

let resource_type_for_tagging_to_yojson (x : resource_type_for_tagging) =
  match x with
  | ASSOCIATION -> `String "Association"
  | AUTOMATION -> `String "Automation"
  | OPSMETADATA -> `String "OpsMetadata"
  | OPS_ITEM -> `String "OpsItem"
  | PATCH_BASELINE -> `String "PatchBaseline"
  | PARAMETER -> `String "Parameter"
  | MAINTENANCE_WINDOW -> `String "MaintenanceWindow"
  | MANAGED_INSTANCE -> `String "ManagedInstance"
  | DOCUMENT -> `String "Document"
  | Unknown_value v -> `String v

let resource_policy_max_results_to_yojson = int_to_yojson
let resource_id_to_yojson = string_to_yojson
let resource_data_sync_s3_region_to_yojson = string_to_yojson
let resource_data_sync_s3_prefix_to_yojson = string_to_yojson

let resource_data_sync_s3_format_to_yojson (x : resource_data_sync_s3_format) =
  match x with JSON_SERDE -> `String "JsonSerDe" | Unknown_value v -> `String v

let resource_data_sync_s3_bucket_name_to_yojson = string_to_yojson
let resource_data_sync_awskms_key_ar_n_to_yojson = string_to_yojson
let resource_data_sync_destination_data_sharing_type_to_yojson = string_to_yojson

let resource_data_sync_destination_data_sharing_to_yojson
    (x : resource_data_sync_destination_data_sharing) =
  assoc_to_yojson
    [
      ( "DestinationDataSharingType",
        option_to_yojson resource_data_sync_destination_data_sharing_type_to_yojson
          x.destination_data_sharing_type );
    ]

let resource_data_sync_s3_destination_to_yojson (x : resource_data_sync_s3_destination) =
  assoc_to_yojson
    [
      ( "DestinationDataSharing",
        option_to_yojson resource_data_sync_destination_data_sharing_to_yojson
          x.destination_data_sharing );
      ( "AWSKMSKeyARN",
        option_to_yojson resource_data_sync_awskms_key_ar_n_to_yojson x.awskms_key_ar_n );
      ("Region", Some (resource_data_sync_s3_region_to_yojson x.region));
      ("SyncFormat", Some (resource_data_sync_s3_format_to_yojson x.sync_format));
      ("Prefix", option_to_yojson resource_data_sync_s3_prefix_to_yojson x.prefix);
      ("BucketName", Some (resource_data_sync_s3_bucket_name_to_yojson x.bucket_name));
    ]

let compliance_type_name_to_yojson = string_to_yojson
let compliance_resource_type_to_yojson = string_to_yojson
let compliance_resource_id_to_yojson = string_to_yojson

let compliance_status_to_yojson (x : compliance_status) =
  match x with
  | NonCompliant -> `String "NON_COMPLIANT"
  | Compliant -> `String "COMPLIANT"
  | Unknown_value v -> `String v

let compliance_severity_to_yojson (x : compliance_severity) =
  match x with
  | Unspecified -> `String "UNSPECIFIED"
  | Informational -> `String "INFORMATIONAL"
  | Low -> `String "LOW"
  | Medium -> `String "MEDIUM"
  | High -> `String "HIGH"
  | Critical -> `String "CRITICAL"
  | Unknown_value v -> `String v

let compliance_execution_id_to_yojson = string_to_yojson
let compliance_execution_type_to_yojson = string_to_yojson

let compliance_execution_summary_to_yojson (x : compliance_execution_summary) =
  assoc_to_yojson
    [
      ("ExecutionType", option_to_yojson compliance_execution_type_to_yojson x.execution_type);
      ("ExecutionId", option_to_yojson compliance_execution_id_to_yojson x.execution_id);
      ("ExecutionTime", Some (date_time_to_yojson x.execution_time));
    ]

let resource_arn_string_to_yojson = string_to_yojson

let reset_service_setting_request_to_yojson (x : reset_service_setting_request) =
  assoc_to_yojson [ ("SettingId", Some (service_setting_id_to_yojson x.setting_id)) ]

let key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let remove_tags_from_resource_request_to_yojson (x : remove_tags_from_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (key_list_to_yojson x.tag_keys));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
      ("ResourceType", Some (resource_type_for_tagging_to_yojson x.resource_type));
    ]

let registration_metadata_value_to_yojson = string_to_yojson
let registration_metadata_key_to_yojson = string_to_yojson

let registration_metadata_item_to_yojson (x : registration_metadata_item) =
  assoc_to_yojson
    [
      ("Value", Some (registration_metadata_value_to_yojson x.value));
      ("Key", Some (registration_metadata_key_to_yojson x.key));
    ]

let registration_metadata_list_to_yojson tree =
  list_to_yojson registration_metadata_item_to_yojson tree

let registration_limit_to_yojson = int_to_yojson

let maintenance_window_task_type_to_yojson (x : maintenance_window_task_type) =
  match x with
  | Lambda -> `String "LAMBDA"
  | StepFunctions -> `String "STEP_FUNCTIONS"
  | Automation -> `String "AUTOMATION"
  | RunCommand -> `String "RUN_COMMAND"
  | Unknown_value v -> `String v

let client_token_to_yojson = string_to_yojson

let register_task_with_maintenance_window_request_to_yojson
    (x : register_task_with_maintenance_window_request) =
  assoc_to_yojson
    [
      ("AlarmConfiguration", option_to_yojson alarm_configuration_to_yojson x.alarm_configuration);
      ( "CutoffBehavior",
        option_to_yojson maintenance_window_task_cutoff_behavior_to_yojson x.cutoff_behavior );
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Description", option_to_yojson maintenance_window_description_to_yojson x.description);
      ("Name", option_to_yojson maintenance_window_name_to_yojson x.name);
      ("LoggingInfo", option_to_yojson logging_info_to_yojson x.logging_info);
      ("MaxErrors", option_to_yojson max_errors_to_yojson x.max_errors);
      ("MaxConcurrency", option_to_yojson max_concurrency_to_yojson x.max_concurrency);
      ("Priority", option_to_yojson maintenance_window_task_priority_to_yojson x.priority);
      ( "TaskInvocationParameters",
        option_to_yojson maintenance_window_task_invocation_parameters_to_yojson
          x.task_invocation_parameters );
      ( "TaskParameters",
        option_to_yojson maintenance_window_task_parameters_to_yojson x.task_parameters );
      ("TaskType", Some (maintenance_window_task_type_to_yojson x.task_type));
      ("ServiceRoleArn", option_to_yojson service_role_to_yojson x.service_role_arn);
      ("TaskArn", Some (maintenance_window_task_arn_to_yojson x.task_arn));
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let maintenance_window_resource_type_to_yojson (x : maintenance_window_resource_type) =
  match x with
  | ResourceGroup -> `String "RESOURCE_GROUP"
  | Instance -> `String "INSTANCE"
  | Unknown_value v -> `String v

let register_target_with_maintenance_window_request_to_yojson
    (x : register_target_with_maintenance_window_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Description", option_to_yojson maintenance_window_description_to_yojson x.description);
      ("Name", option_to_yojson maintenance_window_name_to_yojson x.name);
      ("OwnerInformation", option_to_yojson owner_information_to_yojson x.owner_information);
      ("Targets", Some (targets_to_yojson x.targets));
      ("ResourceType", Some (maintenance_window_resource_type_to_yojson x.resource_type));
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let patch_group_to_yojson = string_to_yojson

let register_patch_baseline_for_patch_group_request_to_yojson
    (x : register_patch_baseline_for_patch_group_request) =
  assoc_to_yojson
    [
      ("PatchGroup", Some (patch_group_to_yojson x.patch_group));
      ("BaselineId", Some (baseline_id_to_yojson x.baseline_id));
    ]

let register_default_patch_baseline_request_to_yojson (x : register_default_patch_baseline_request)
    =
  assoc_to_yojson [ ("BaselineId", Some (baseline_id_to_yojson x.baseline_id)) ]

let policy_id_to_yojson = string_to_yojson
let policy_hash_to_yojson = string_to_yojson
let policy_to_yojson = string_to_yojson

let put_resource_policy_request_to_yojson (x : put_resource_policy_request) =
  assoc_to_yojson
    [
      ("PolicyHash", option_to_yojson policy_hash_to_yojson x.policy_hash);
      ("PolicyId", option_to_yojson policy_id_to_yojson x.policy_id);
      ("Policy", Some (policy_to_yojson x.policy));
      ("ResourceArn", Some (resource_arn_string_to_yojson x.resource_arn));
    ]

let parameter_tier_to_yojson (x : parameter_tier) =
  match x with
  | INTELLIGENT_TIERING -> `String "Intelligent-Tiering"
  | ADVANCED -> `String "Advanced"
  | STANDARD -> `String "Standard"
  | Unknown_value v -> `String v

let parameter_description_to_yojson = string_to_yojson
let ps_parameter_value_to_yojson = string_to_yojson

let parameter_type_to_yojson (x : parameter_type) =
  match x with
  | SECURE_STRING -> `String "SecureString"
  | STRING_LIST -> `String "StringList"
  | STRING -> `String "String"
  | Unknown_value v -> `String v

let parameter_key_id_to_yojson = string_to_yojson
let allowed_pattern_to_yojson = string_to_yojson
let parameter_policies_to_yojson = string_to_yojson
let parameter_data_type_to_yojson = string_to_yojson

let put_parameter_request_to_yojson (x : put_parameter_request) =
  assoc_to_yojson
    [
      ("DataType", option_to_yojson parameter_data_type_to_yojson x.data_type);
      ("Policies", option_to_yojson parameter_policies_to_yojson x.policies);
      ("Tier", option_to_yojson parameter_tier_to_yojson x.tier);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("AllowedPattern", option_to_yojson allowed_pattern_to_yojson x.allowed_pattern);
      ("Overwrite", option_to_yojson boolean__to_yojson x.overwrite);
      ("KeyId", option_to_yojson parameter_key_id_to_yojson x.key_id);
      ("Type", option_to_yojson parameter_type_to_yojson x.type_);
      ("Value", Some (ps_parameter_value_to_yojson x.value));
      ("Description", option_to_yojson parameter_description_to_yojson x.description);
      ("Name", Some (ps_parameter_name_to_yojson x.name));
    ]

let inventory_item_schema_version_to_yojson = string_to_yojson
let inventory_item_capture_time_to_yojson = string_to_yojson
let inventory_item_content_hash_to_yojson = string_to_yojson
let attribute_value_to_yojson = string_to_yojson
let attribute_name_to_yojson = string_to_yojson

let inventory_item_entry_to_yojson tree =
  map_to_yojson attribute_name_to_yojson attribute_value_to_yojson tree

let inventory_item_entry_list_to_yojson tree = list_to_yojson inventory_item_entry_to_yojson tree

let inventory_item_content_context_to_yojson tree =
  map_to_yojson attribute_name_to_yojson attribute_value_to_yojson tree

let inventory_item_to_yojson (x : inventory_item) =
  assoc_to_yojson
    [
      ("Context", option_to_yojson inventory_item_content_context_to_yojson x.context);
      ("Content", option_to_yojson inventory_item_entry_list_to_yojson x.content);
      ("ContentHash", option_to_yojson inventory_item_content_hash_to_yojson x.content_hash);
      ("CaptureTime", Some (inventory_item_capture_time_to_yojson x.capture_time));
      ("SchemaVersion", Some (inventory_item_schema_version_to_yojson x.schema_version));
      ("TypeName", Some (inventory_item_type_name_to_yojson x.type_name));
    ]

let inventory_item_list_to_yojson tree = list_to_yojson inventory_item_to_yojson tree

let put_inventory_request_to_yojson (x : put_inventory_request) =
  assoc_to_yojson
    [
      ("Items", Some (inventory_item_list_to_yojson x.items));
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
    ]

let compliance_item_id_to_yojson = string_to_yojson
let compliance_item_title_to_yojson = string_to_yojson

let compliance_item_details_to_yojson tree =
  map_to_yojson attribute_name_to_yojson attribute_value_to_yojson tree

let compliance_item_entry_to_yojson (x : compliance_item_entry) =
  assoc_to_yojson
    [
      ("Details", option_to_yojson compliance_item_details_to_yojson x.details);
      ("Status", Some (compliance_status_to_yojson x.status));
      ("Severity", Some (compliance_severity_to_yojson x.severity));
      ("Title", option_to_yojson compliance_item_title_to_yojson x.title);
      ("Id", option_to_yojson compliance_item_id_to_yojson x.id);
    ]

let compliance_item_entry_list_to_yojson tree = list_to_yojson compliance_item_entry_to_yojson tree
let compliance_item_content_hash_to_yojson = string_to_yojson

let compliance_upload_type_to_yojson (x : compliance_upload_type) =
  match x with
  | Partial -> `String "PARTIAL"
  | Complete -> `String "COMPLETE"
  | Unknown_value v -> `String v

let put_compliance_items_request_to_yojson (x : put_compliance_items_request) =
  assoc_to_yojson
    [
      ("UploadType", option_to_yojson compliance_upload_type_to_yojson x.upload_type);
      ( "ItemContentHash",
        option_to_yojson compliance_item_content_hash_to_yojson x.item_content_hash );
      ("Items", Some (compliance_item_entry_list_to_yojson x.items));
      ("ExecutionSummary", Some (compliance_execution_summary_to_yojson x.execution_summary));
      ("ComplianceType", Some (compliance_type_name_to_yojson x.compliance_type));
      ("ResourceType", Some (compliance_resource_type_to_yojson x.resource_type));
      ("ResourceId", Some (compliance_resource_id_to_yojson x.resource_id));
    ]

let patch_set_to_yojson (x : patch_set) =
  match x with
  | Application -> `String "APPLICATION"
  | Os -> `String "OS"
  | Unknown_value v -> `String v

let patch_property_to_yojson (x : patch_property) =
  match x with
  | PatchSeverity -> `String "SEVERITY"
  | PatchPriority -> `String "PRIORITY"
  | PatchMsrcSeverity -> `String "MSRC_SEVERITY"
  | PatchClassification -> `String "CLASSIFICATION"
  | PatchProductFamily -> `String "PRODUCT_FAMILY"
  | Product -> `String "PRODUCT"
  | Unknown_value v -> `String v

let patch_orchestrator_filter_value_to_yojson = string_to_yojson

let patch_orchestrator_filter_values_to_yojson tree =
  list_to_yojson patch_orchestrator_filter_value_to_yojson tree

let patch_orchestrator_filter_key_to_yojson = string_to_yojson

let patch_orchestrator_filter_to_yojson (x : patch_orchestrator_filter) =
  assoc_to_yojson
    [
      ("Values", option_to_yojson patch_orchestrator_filter_values_to_yojson x.values);
      ("Key", option_to_yojson patch_orchestrator_filter_key_to_yojson x.key);
    ]

let patch_orchestrator_filter_list_to_yojson tree =
  list_to_yojson patch_orchestrator_filter_to_yojson tree

let patch_compliance_max_results_to_yojson = int_to_yojson
let patch_baseline_max_results_to_yojson = int_to_yojson
let parameters_filter_value_to_yojson = string_to_yojson

let parameters_filter_value_list_to_yojson tree =
  list_to_yojson parameters_filter_value_to_yojson tree

let parameters_filter_key_to_yojson (x : parameters_filter_key) =
  match x with
  | KEY_ID -> `String "KeyId"
  | TYPE -> `String "Type"
  | NAME -> `String "Name"
  | Unknown_value v -> `String v

let parameters_filter_to_yojson (x : parameters_filter) =
  assoc_to_yojson
    [
      ("Values", Some (parameters_filter_value_list_to_yojson x.values));
      ("Key", Some (parameters_filter_key_to_yojson x.key));
    ]

let parameters_filter_list_to_yojson tree = list_to_yojson parameters_filter_to_yojson tree
let parameter_string_query_option_to_yojson = string_to_yojson
let parameter_string_filter_value_to_yojson = string_to_yojson

let parameter_string_filter_value_list_to_yojson tree =
  list_to_yojson parameter_string_filter_value_to_yojson tree

let parameter_string_filter_key_to_yojson = string_to_yojson

let parameter_string_filter_to_yojson (x : parameter_string_filter) =
  assoc_to_yojson
    [
      ("Values", option_to_yojson parameter_string_filter_value_list_to_yojson x.values);
      ("Option", option_to_yojson parameter_string_query_option_to_yojson x.option_);
      ("Key", Some (parameter_string_filter_key_to_yojson x.key));
    ]

let parameter_string_filter_list_to_yojson tree =
  list_to_yojson parameter_string_filter_to_yojson tree

let parameter_name_list_to_yojson tree = list_to_yojson ps_parameter_name_to_yojson tree
let ops_data_type_name_to_yojson = string_to_yojson

let ops_result_attribute_to_yojson (x : ops_result_attribute) =
  assoc_to_yojson [ ("TypeName", Some (ops_data_type_name_to_yojson x.type_name)) ]

let ops_result_attribute_list_to_yojson tree = list_to_yojson ops_result_attribute_to_yojson tree
let ops_metadata_resource_id_to_yojson = string_to_yojson
let ops_metadata_filter_value_to_yojson = string_to_yojson

let ops_metadata_filter_value_list_to_yojson tree =
  list_to_yojson ops_metadata_filter_value_to_yojson tree

let ops_metadata_filter_key_to_yojson = string_to_yojson

let ops_metadata_filter_to_yojson (x : ops_metadata_filter) =
  assoc_to_yojson
    [
      ("Values", Some (ops_metadata_filter_value_list_to_yojson x.values));
      ("Key", Some (ops_metadata_filter_key_to_yojson x.key));
    ]

let ops_metadata_filter_list_to_yojson tree = list_to_yojson ops_metadata_filter_to_yojson tree
let ops_item_type_to_yojson = string_to_yojson
let ops_item_source_to_yojson = string_to_yojson
let ops_item_related_items_max_results_to_yojson = int_to_yojson

let ops_item_related_items_filter_key_to_yojson (x : ops_item_related_items_filter_key) =
  match x with
  | RESOURCE_URI -> `String "ResourceUri"
  | ASSOCIATION_ID -> `String "AssociationId"
  | RESOURCE_TYPE -> `String "ResourceType"
  | Unknown_value v -> `String v

let ops_item_related_items_filter_value_to_yojson = string_to_yojson

let ops_item_related_items_filter_values_to_yojson tree =
  list_to_yojson ops_item_related_items_filter_value_to_yojson tree

let ops_item_related_items_filter_operator_to_yojson (x : ops_item_related_items_filter_operator) =
  match x with EQUAL -> `String "Equal" | Unknown_value v -> `String v

let ops_item_related_items_filter_to_yojson (x : ops_item_related_items_filter) =
  assoc_to_yojson
    [
      ("Operator", Some (ops_item_related_items_filter_operator_to_yojson x.operator));
      ("Values", Some (ops_item_related_items_filter_values_to_yojson x.values));
      ("Key", Some (ops_item_related_items_filter_key_to_yojson x.key));
    ]

let ops_item_related_items_filters_to_yojson tree =
  list_to_yojson ops_item_related_items_filter_to_yojson tree

let ops_item_related_item_association_id_to_yojson = string_to_yojson
let ops_item_related_item_association_resource_type_to_yojson = string_to_yojson
let ops_item_related_item_association_type_to_yojson = string_to_yojson
let ops_item_related_item_association_resource_uri_to_yojson = string_to_yojson
let ops_item_max_results_to_yojson = int_to_yojson

let ops_item_filter_key_to_yojson (x : ops_item_filter_key) =
  match x with
  | ACCOUNT_ID -> `String "AccountId"
  | INSIGHT_TYPE -> `String "InsightByType"
  | CHANGE_REQUEST_TARGETS_RESOURCE_GROUP -> `String "ChangeRequestByTargetsResourceGroup"
  | CHANGE_REQUEST_TEMPLATE -> `String "ChangeRequestByTemplate"
  | CHANGE_REQUEST_APPROVER_NAME -> `String "ChangeRequestByApproverName"
  | CHANGE_REQUEST_APPROVER_ARN -> `String "ChangeRequestByApproverArn"
  | CHANGE_REQUEST_REQUESTER_NAME -> `String "ChangeRequestByRequesterName"
  | CHANGE_REQUEST_REQUESTER_ARN -> `String "ChangeRequestByRequesterArn"
  | ACCESS_REQUEST_TARGET_RESOURCE_ID -> `String "AccessRequestByTargetResourceId"
  | ACCESS_REQUEST_IS_REPLICA -> `String "AccessRequestByIsReplica"
  | ACCESS_REQUEST_SOURCE_REGION -> `String "AccessRequestBySourceRegion"
  | ACCESS_REQUEST_SOURCE_OPS_ITEM_ID -> `String "AccessRequestBySourceOpsItemId"
  | ACCESS_REQUEST_SOURCE_ACCOUNT_ID -> `String "AccessRequestBySourceAccountId"
  | ACCESS_REQUEST_APPROVER_ID -> `String "AccessRequestByApproverId"
  | ACCESS_REQUEST_APPROVER_ARN -> `String "AccessRequestByApproverArn"
  | ACCESS_REQUEST_REQUESTER_ID -> `String "AccessRequestByRequesterId"
  | ACCESS_REQUEST_REQUESTER_ARN -> `String "AccessRequestByRequesterArn"
  | OPSITEM_TYPE -> `String "OpsItemType"
  | SEVERITY -> `String "Severity"
  | CATEGORY -> `String "Category"
  | AUTOMATION_ID -> `String "AutomationId"
  | RESOURCE_ID -> `String "ResourceId"
  | OPERATIONAL_DATA_VALUE -> `String "OperationalDataValue"
  | OPERATIONAL_DATA_KEY -> `String "OperationalDataKey"
  | OPERATIONAL_DATA -> `String "OperationalData"
  | PLANNED_END_TIME -> `String "PlannedEndTime"
  | PLANNED_START_TIME -> `String "PlannedStartTime"
  | ACTUAL_END_TIME -> `String "ActualEndTime"
  | ACTUAL_START_TIME -> `String "ActualStartTime"
  | LAST_MODIFIED_TIME -> `String "LastModifiedTime"
  | CREATED_TIME -> `String "CreatedTime"
  | OPSITEM_ID -> `String "OpsItemId"
  | TITLE -> `String "Title"
  | PRIORITY -> `String "Priority"
  | SOURCE -> `String "Source"
  | CREATED_BY -> `String "CreatedBy"
  | STATUS -> `String "Status"
  | Unknown_value v -> `String v

let ops_item_filter_value_to_yojson = string_to_yojson
let ops_item_filter_values_to_yojson tree = list_to_yojson ops_item_filter_value_to_yojson tree

let ops_item_filter_operator_to_yojson (x : ops_item_filter_operator) =
  match x with
  | LESS_THAN -> `String "LessThan"
  | GREATER_THAN -> `String "GreaterThan"
  | CONTAINS -> `String "Contains"
  | EQUAL -> `String "Equal"
  | Unknown_value v -> `String v

let ops_item_filter_to_yojson (x : ops_item_filter) =
  assoc_to_yojson
    [
      ("Operator", Some (ops_item_filter_operator_to_yojson x.operator));
      ("Values", Some (ops_item_filter_values_to_yojson x.values));
      ("Key", Some (ops_item_filter_key_to_yojson x.key));
    ]

let ops_item_filters_to_yojson tree = list_to_yojson ops_item_filter_to_yojson tree
let ops_item_event_max_results_to_yojson = int_to_yojson

let ops_item_event_filter_key_to_yojson (x : ops_item_event_filter_key) =
  match x with OPSITEM_ID -> `String "OpsItemId" | Unknown_value v -> `String v

let ops_item_event_filter_value_to_yojson = string_to_yojson

let ops_item_event_filter_values_to_yojson tree =
  list_to_yojson ops_item_event_filter_value_to_yojson tree

let ops_item_event_filter_operator_to_yojson (x : ops_item_event_filter_operator) =
  match x with EQUAL -> `String "Equal" | Unknown_value v -> `String v

let ops_item_event_filter_to_yojson (x : ops_item_event_filter) =
  assoc_to_yojson
    [
      ("Operator", Some (ops_item_event_filter_operator_to_yojson x.operator));
      ("Values", Some (ops_item_event_filter_values_to_yojson x.values));
      ("Key", Some (ops_item_event_filter_key_to_yojson x.key));
    ]

let ops_item_event_filters_to_yojson tree = list_to_yojson ops_item_event_filter_to_yojson tree
let ops_item_account_id_to_yojson = string_to_yojson
let ops_filter_value_to_yojson = string_to_yojson
let ops_filter_value_list_to_yojson tree = list_to_yojson ops_filter_value_to_yojson tree

let ops_filter_operator_type_to_yojson (x : ops_filter_operator_type) =
  match x with
  | EXISTS -> `String "Exists"
  | GREATER_THAN -> `String "GreaterThan"
  | LESS_THAN -> `String "LessThan"
  | BEGIN_WITH -> `String "BeginWith"
  | NOT_EQUAL -> `String "NotEqual"
  | EQUAL -> `String "Equal"
  | Unknown_value v -> `String v

let ops_filter_key_to_yojson = string_to_yojson

let ops_filter_to_yojson (x : ops_filter) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson ops_filter_operator_type_to_yojson x.type_);
      ("Values", Some (ops_filter_value_list_to_yojson x.values));
      ("Key", Some (ops_filter_key_to_yojson x.key));
    ]

let ops_filter_list_to_yojson tree = list_to_yojson ops_filter_to_yojson tree
let ops_data_attribute_name_to_yojson = string_to_yojson
let ops_aggregator_value_to_yojson = string_to_yojson
let ops_aggregator_value_key_to_yojson = string_to_yojson

let ops_aggregator_value_map_to_yojson tree =
  map_to_yojson ops_aggregator_value_key_to_yojson ops_aggregator_value_to_yojson tree

let ops_aggregator_type_to_yojson = string_to_yojson

let rec ops_aggregator_to_yojson (x : ops_aggregator) =
  assoc_to_yojson
    [
      ("Aggregators", option_to_yojson ops_aggregator_list_to_yojson x.aggregators);
      ("Filters", option_to_yojson ops_filter_list_to_yojson x.filters);
      ("Values", option_to_yojson ops_aggregator_value_map_to_yojson x.values);
      ("AttributeName", option_to_yojson ops_data_attribute_name_to_yojson x.attribute_name);
      ("TypeName", option_to_yojson ops_data_type_name_to_yojson x.type_name);
      ("AggregatorType", option_to_yojson ops_aggregator_type_to_yojson x.aggregator_type);
    ]

and ops_aggregator_list_to_yojson tree = list_to_yojson ops_aggregator_to_yojson tree

let node_type_name_to_yojson (x : node_type_name) =
  match x with INSTANCE -> `String "Instance" | Unknown_value v -> `String v

let node_filter_value_to_yojson = string_to_yojson
let node_filter_value_list_to_yojson tree = list_to_yojson node_filter_value_to_yojson tree

let node_filter_operator_type_to_yojson (x : node_filter_operator_type) =
  match x with
  | BEGIN_WITH -> `String "BeginWith"
  | NOT_EQUAL -> `String "NotEqual"
  | EQUAL -> `String "Equal"
  | Unknown_value v -> `String v

let node_filter_key_to_yojson (x : node_filter_key) =
  match x with
  | ACCOUNT_ID -> `String "AccountId"
  | REGION -> `String "Region"
  | ORGANIZATIONAL_UNIT_PATH -> `String "OrganizationalUnitPath"
  | ORGANIZATIONAL_UNIT_ID -> `String "OrganizationalUnitId"
  | RESOURCE_TYPE -> `String "ResourceType"
  | PLATFORM_VERSION -> `String "PlatformVersion"
  | PLATFORM_TYPE -> `String "PlatformType"
  | PLATFORM_NAME -> `String "PlatformName"
  | MANAGED_STATUS -> `String "ManagedStatus"
  | IP_ADDRESS -> `String "IpAddress"
  | INSTANCE_STATUS -> `String "InstanceStatus"
  | INSTANCE_ID -> `String "InstanceId"
  | COMPUTER_NAME -> `String "ComputerName"
  | AGENT_VERSION -> `String "AgentVersion"
  | AGENT_TYPE -> `String "AgentType"
  | Unknown_value v -> `String v

let node_filter_to_yojson (x : node_filter) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson node_filter_operator_type_to_yojson x.type_);
      ("Values", Some (node_filter_value_list_to_yojson x.values));
      ("Key", Some (node_filter_key_to_yojson x.key));
    ]

let node_filter_list_to_yojson tree = list_to_yojson node_filter_to_yojson tree

let node_attribute_name_to_yojson (x : node_attribute_name) =
  match x with
  | RESOURCE_TYPE -> `String "ResourceType"
  | REGION -> `String "Region"
  | PLATFORM_VERSION -> `String "PlatformVersion"
  | PLATFORM_TYPE -> `String "PlatformType"
  | PLATFORM_NAME -> `String "PlatformName"
  | AGENT_VERSION -> `String "AgentVersion"
  | Unknown_value v -> `String v

let node_aggregator_type_to_yojson (x : node_aggregator_type) =
  match x with COUNT -> `String "Count" | Unknown_value v -> `String v

let rec node_aggregator_to_yojson (x : node_aggregator) =
  assoc_to_yojson
    [
      ("Aggregators", option_to_yojson node_aggregator_list_to_yojson x.aggregators);
      ("AttributeName", Some (node_attribute_name_to_yojson x.attribute_name));
      ("TypeName", Some (node_type_name_to_yojson x.type_name));
      ("AggregatorType", Some (node_aggregator_type_to_yojson x.aggregator_type));
    ]

and node_aggregator_list_to_yojson tree = list_to_yojson node_aggregator_to_yojson tree

let next_token_to_yojson = string_to_yojson

let document_permission_type_to_yojson (x : document_permission_type) =
  match x with SHARE -> `String "Share" | Unknown_value v -> `String v

let account_id_to_yojson = string_to_yojson
let account_id_list_to_yojson tree = list_to_yojson account_id_to_yojson tree

let modify_document_permission_request_to_yojson (x : modify_document_permission_request) =
  assoc_to_yojson
    [
      ( "SharedDocumentVersion",
        option_to_yojson shared_document_version_to_yojson x.shared_document_version );
      ("AccountIdsToRemove", option_to_yojson account_id_list_to_yojson x.account_ids_to_remove);
      ("AccountIdsToAdd", option_to_yojson account_id_list_to_yojson x.account_ids_to_add);
      ("PermissionType", Some (document_permission_type_to_yojson x.permission_type));
      ("Name", Some (document_name_to_yojson x.name));
    ]

let max_results_ec2_compatible_to_yojson = int_to_yojson
let max_results_to_yojson = int_to_yojson
let maintenance_window_search_max_results_to_yojson = int_to_yojson
let maintenance_window_max_results_to_yojson = int_to_yojson
let maintenance_window_filter_value_to_yojson = string_to_yojson

let maintenance_window_filter_values_to_yojson tree =
  list_to_yojson maintenance_window_filter_value_to_yojson tree

let maintenance_window_filter_key_to_yojson = string_to_yojson

let maintenance_window_filter_to_yojson (x : maintenance_window_filter) =
  assoc_to_yojson
    [
      ("Values", option_to_yojson maintenance_window_filter_values_to_yojson x.values);
      ("Key", option_to_yojson maintenance_window_filter_key_to_yojson x.key);
    ]

let maintenance_window_filter_list_to_yojson tree =
  list_to_yojson maintenance_window_filter_to_yojson tree

let maintenance_window_execution_id_to_yojson = string_to_yojson
let maintenance_window_execution_task_id_to_yojson = string_to_yojson
let maintenance_window_execution_task_invocation_id_to_yojson = string_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
      ("ResourceType", Some (resource_type_for_tagging_to_yojson x.resource_type));
    ]

let list_resource_data_sync_request_to_yojson (x : list_resource_data_sync_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("SyncType", option_to_yojson resource_data_sync_type_to_yojson x.sync_type);
    ]

let compliance_string_filter_key_to_yojson = string_to_yojson
let compliance_filter_value_to_yojson = string_to_yojson

let compliance_string_filter_value_list_to_yojson tree =
  list_to_yojson compliance_filter_value_to_yojson tree

let compliance_query_operator_type_to_yojson (x : compliance_query_operator_type) =
  match x with
  | GreaterThan -> `String "GREATER_THAN"
  | LessThan -> `String "LESS_THAN"
  | BeginWith -> `String "BEGIN_WITH"
  | NotEqual -> `String "NOT_EQUAL"
  | Equal -> `String "EQUAL"
  | Unknown_value v -> `String v

let compliance_string_filter_to_yojson (x : compliance_string_filter) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson compliance_query_operator_type_to_yojson x.type_);
      ("Values", option_to_yojson compliance_string_filter_value_list_to_yojson x.values);
      ("Key", option_to_yojson compliance_string_filter_key_to_yojson x.key);
    ]

let compliance_string_filter_list_to_yojson tree =
  list_to_yojson compliance_string_filter_to_yojson tree

let list_resource_compliance_summaries_request_to_yojson
    (x : list_resource_compliance_summaries_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", option_to_yojson compliance_string_filter_list_to_yojson x.filters);
    ]

let list_ops_metadata_max_results_to_yojson = int_to_yojson

let list_ops_metadata_request_to_yojson (x : list_ops_metadata_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson list_ops_metadata_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson ops_metadata_filter_list_to_yojson x.filters);
    ]

let list_ops_item_related_items_request_to_yojson (x : list_ops_item_related_items_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson ops_item_related_items_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson ops_item_related_items_filters_to_yojson x.filters);
      ("OpsItemId", option_to_yojson ops_item_id_to_yojson x.ops_item_id);
    ]

let list_ops_item_events_request_to_yojson (x : list_ops_item_events_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson ops_item_event_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson ops_item_event_filters_to_yojson x.filters);
    ]

let list_nodes_summary_request_to_yojson (x : list_nodes_summary_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Aggregators", Some (node_aggregator_list_to_yojson x.aggregators));
      ("Filters", option_to_yojson node_filter_list_to_yojson x.filters);
      ("SyncName", option_to_yojson resource_data_sync_name_to_yojson x.sync_name);
    ]

let list_nodes_request_to_yojson (x : list_nodes_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", option_to_yojson node_filter_list_to_yojson x.filters);
      ("SyncName", option_to_yojson resource_data_sync_name_to_yojson x.sync_name);
    ]

let inventory_filter_key_to_yojson = string_to_yojson
let inventory_filter_value_to_yojson = string_to_yojson

let inventory_filter_value_list_to_yojson tree =
  list_to_yojson inventory_filter_value_to_yojson tree

let inventory_query_operator_type_to_yojson (x : inventory_query_operator_type) =
  match x with
  | EXISTS -> `String "Exists"
  | GREATER_THAN -> `String "GreaterThan"
  | LESS_THAN -> `String "LessThan"
  | BEGIN_WITH -> `String "BeginWith"
  | NOT_EQUAL -> `String "NotEqual"
  | EQUAL -> `String "Equal"
  | Unknown_value v -> `String v

let inventory_filter_to_yojson (x : inventory_filter) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson inventory_query_operator_type_to_yojson x.type_);
      ("Values", Some (inventory_filter_value_list_to_yojson x.values));
      ("Key", Some (inventory_filter_key_to_yojson x.key));
    ]

let inventory_filter_list_to_yojson tree = list_to_yojson inventory_filter_to_yojson tree

let list_inventory_entries_request_to_yojson (x : list_inventory_entries_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", option_to_yojson inventory_filter_list_to_yojson x.filters);
      ("TypeName", Some (inventory_item_type_name_to_yojson x.type_name));
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
    ]

let document_filter_key_to_yojson (x : document_filter_key) =
  match x with
  | DocumentType -> `String "DocumentType"
  | PlatformTypes -> `String "PlatformTypes"
  | Owner -> `String "Owner"
  | Name -> `String "Name"
  | Unknown_value v -> `String v

let document_filter_value_to_yojson = string_to_yojson

let document_filter_to_yojson (x : document_filter) =
  assoc_to_yojson
    [
      ("value", Some (document_filter_value_to_yojson x.value));
      ("key", Some (document_filter_key_to_yojson x.key));
    ]

let document_filter_list_to_yojson tree = list_to_yojson document_filter_to_yojson tree
let document_key_values_filter_key_to_yojson = string_to_yojson
let document_key_values_filter_value_to_yojson = string_to_yojson

let document_key_values_filter_values_to_yojson tree =
  list_to_yojson document_key_values_filter_value_to_yojson tree

let document_key_values_filter_to_yojson (x : document_key_values_filter) =
  assoc_to_yojson
    [
      ("Values", option_to_yojson document_key_values_filter_values_to_yojson x.values);
      ("Key", option_to_yojson document_key_values_filter_key_to_yojson x.key);
    ]

let document_key_values_filter_list_to_yojson tree =
  list_to_yojson document_key_values_filter_to_yojson tree

let list_documents_request_to_yojson (x : list_documents_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson document_key_values_filter_list_to_yojson x.filters);
      ("DocumentFilterList", option_to_yojson document_filter_list_to_yojson x.document_filter_list);
    ]

let list_document_versions_request_to_yojson (x : list_document_versions_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Name", Some (document_ar_n_to_yojson x.name));
    ]

let document_metadata_enum_to_yojson (x : document_metadata_enum) =
  match x with DocumentReviews -> `String "DocumentReviews" | Unknown_value v -> `String v

let list_document_metadata_history_request_to_yojson (x : list_document_metadata_history_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Metadata", Some (document_metadata_enum_to_yojson x.metadata));
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("Name", Some (document_name_to_yojson x.name));
    ]

let list_compliance_summaries_request_to_yojson (x : list_compliance_summaries_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", option_to_yojson compliance_string_filter_list_to_yojson x.filters);
    ]

let compliance_resource_id_list_to_yojson tree =
  list_to_yojson compliance_resource_id_to_yojson tree

let compliance_resource_type_list_to_yojson tree =
  list_to_yojson compliance_resource_type_to_yojson tree

let list_compliance_items_request_to_yojson (x : list_compliance_items_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ResourceTypes", option_to_yojson compliance_resource_type_list_to_yojson x.resource_types);
      ("ResourceIds", option_to_yojson compliance_resource_id_list_to_yojson x.resource_ids);
      ("Filters", option_to_yojson compliance_string_filter_list_to_yojson x.filters);
    ]

let command_max_results_to_yojson = int_to_yojson

let command_filter_key_to_yojson (x : command_filter_key) =
  match x with
  | DOCUMENT_NAME -> `String "DocumentName"
  | EXECUTION_STAGE -> `String "ExecutionStage"
  | STATUS -> `String "Status"
  | INVOKED_BEFORE -> `String "InvokedBefore"
  | INVOKED_AFTER -> `String "InvokedAfter"
  | Unknown_value v -> `String v

let command_filter_value_to_yojson = string_to_yojson

let command_filter_to_yojson (x : command_filter) =
  assoc_to_yojson
    [
      ("value", Some (command_filter_value_to_yojson x.value));
      ("key", Some (command_filter_key_to_yojson x.key));
    ]

let command_filter_list_to_yojson tree = list_to_yojson command_filter_to_yojson tree

let list_commands_request_to_yojson (x : list_commands_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson command_filter_list_to_yojson x.filters);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson command_max_results_to_yojson x.max_results);
      ("InstanceId", option_to_yojson instance_id_to_yojson x.instance_id);
      ("CommandId", option_to_yojson command_id_to_yojson x.command_id);
    ]

let command_plugin_name_to_yojson = string_to_yojson

let list_command_invocations_request_to_yojson (x : list_command_invocations_request) =
  assoc_to_yojson
    [
      ("Details", option_to_yojson boolean__to_yojson x.details);
      ("Filters", option_to_yojson command_filter_list_to_yojson x.filters);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson command_max_results_to_yojson x.max_results);
      ("InstanceId", option_to_yojson instance_id_to_yojson x.instance_id);
      ("CommandId", option_to_yojson command_id_to_yojson x.command_id);
    ]

let association_filter_key_to_yojson (x : association_filter_key) =
  match x with
  | ResourceGroupName -> `String "ResourceGroupName"
  | AssociationName -> `String "AssociationName"
  | LastExecutedAfter -> `String "LastExecutedAfter"
  | LastExecutedBefore -> `String "LastExecutedBefore"
  | Status -> `String "AssociationStatusName"
  | AssociationId -> `String "AssociationId"
  | Name -> `String "Name"
  | InstanceId -> `String "InstanceId"
  | Unknown_value v -> `String v

let association_filter_value_to_yojson = string_to_yojson

let association_filter_to_yojson (x : association_filter) =
  assoc_to_yojson
    [
      ("value", Some (association_filter_value_to_yojson x.value));
      ("key", Some (association_filter_key_to_yojson x.key));
    ]

let association_filter_list_to_yojson tree = list_to_yojson association_filter_to_yojson tree

let list_associations_request_to_yojson (x : list_associations_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ( "AssociationFilterList",
        option_to_yojson association_filter_list_to_yojson x.association_filter_list );
    ]

let list_association_versions_request_to_yojson (x : list_association_versions_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("AssociationId", Some (association_id_to_yojson x.association_id));
    ]

let label_parameter_version_request_to_yojson (x : label_parameter_version_request) =
  assoc_to_yojson
    [
      ("Labels", Some (parameter_label_list_to_yojson x.labels));
      ("ParameterVersion", option_to_yojson ps_parameter_version_to_yojson x.parameter_version);
      ("Name", Some (ps_parameter_name_to_yojson x.name));
    ]

let is_sub_type_schema_to_yojson = bool_to_yojson

let inventory_schema_delete_option_to_yojson (x : inventory_schema_delete_option) =
  match x with
  | DELETE_SCHEMA -> `String "DeleteSchema"
  | DISABLE_SCHEMA -> `String "DisableSchema"
  | Unknown_value v -> `String v

let inventory_item_type_name_filter_to_yojson = string_to_yojson
let inventory_group_name_to_yojson = string_to_yojson

let inventory_group_to_yojson (x : inventory_group) =
  assoc_to_yojson
    [
      ("Filters", Some (inventory_filter_list_to_yojson x.filters));
      ("Name", Some (inventory_group_name_to_yojson x.name));
    ]

let inventory_group_list_to_yojson tree = list_to_yojson inventory_group_to_yojson tree
let inventory_aggregator_expression_to_yojson = string_to_yojson

let rec inventory_aggregator_to_yojson (x : inventory_aggregator) =
  assoc_to_yojson
    [
      ("Groups", option_to_yojson inventory_group_list_to_yojson x.groups);
      ("Aggregators", option_to_yojson inventory_aggregator_list_to_yojson x.aggregators);
      ("Expression", option_to_yojson inventory_aggregator_expression_to_yojson x.expression);
    ]

and inventory_aggregator_list_to_yojson tree = list_to_yojson inventory_aggregator_to_yojson tree

let instance_property_string_filter_key_to_yojson = string_to_yojson
let instance_property_filter_value_to_yojson = string_to_yojson

let instance_property_filter_value_set_to_yojson tree =
  list_to_yojson instance_property_filter_value_to_yojson tree

let instance_property_filter_operator_to_yojson (x : instance_property_filter_operator) =
  match x with
  | GREATER_THAN -> `String "GreaterThan"
  | LESS_THAN -> `String "LessThan"
  | BEGIN_WITH -> `String "BeginWith"
  | NOT_EQUAL -> `String "NotEqual"
  | EQUAL -> `String "Equal"
  | Unknown_value v -> `String v

let instance_property_string_filter_to_yojson (x : instance_property_string_filter) =
  assoc_to_yojson
    [
      ("Operator", option_to_yojson instance_property_filter_operator_to_yojson x.operator);
      ("Values", Some (instance_property_filter_value_set_to_yojson x.values));
      ("Key", Some (instance_property_string_filter_key_to_yojson x.key));
    ]

let instance_property_string_filter_list_to_yojson tree =
  list_to_yojson instance_property_string_filter_to_yojson tree

let instance_property_filter_key_to_yojson (x : instance_property_filter_key) =
  match x with
  | ASSOCIATION_STATUS -> `String "AssociationStatus"
  | RESOURCE_TYPE -> `String "ResourceType"
  | IAM_ROLE -> `String "IamRole"
  | ACTIVATION_IDS -> `String "ActivationIds"
  | DOCUMENT_NAME -> `String "DocumentName"
  | PLATFORM_TYPES -> `String "PlatformTypes"
  | PING_STATUS -> `String "PingStatus"
  | AGENT_VERSION -> `String "AgentVersion"
  | INSTANCE_IDS -> `String "InstanceIds"
  | Unknown_value v -> `String v

let instance_property_filter_to_yojson (x : instance_property_filter) =
  assoc_to_yojson
    [
      ("valueSet", Some (instance_property_filter_value_set_to_yojson x.value_set));
      ("key", Some (instance_property_filter_key_to_yojson x.key));
    ]

let instance_property_filter_list_to_yojson tree =
  list_to_yojson instance_property_filter_to_yojson tree

let activation_id_to_yojson = string_to_yojson

let instance_patch_state_operator_type_to_yojson (x : instance_patch_state_operator_type) =
  match x with
  | GREATER_THAN -> `String "GreaterThan"
  | LESS_THAN -> `String "LessThan"
  | NOT_EQUAL -> `String "NotEqual"
  | EQUAL -> `String "Equal"
  | Unknown_value v -> `String v

let instance_patch_state_filter_value_to_yojson = string_to_yojson

let instance_patch_state_filter_values_to_yojson tree =
  list_to_yojson instance_patch_state_filter_value_to_yojson tree

let instance_patch_state_filter_key_to_yojson = string_to_yojson

let instance_patch_state_filter_to_yojson (x : instance_patch_state_filter) =
  assoc_to_yojson
    [
      ("Type", Some (instance_patch_state_operator_type_to_yojson x.type_));
      ("Values", Some (instance_patch_state_filter_values_to_yojson x.values));
      ("Key", Some (instance_patch_state_filter_key_to_yojson x.key));
    ]

let instance_patch_state_filter_list_to_yojson tree =
  list_to_yojson instance_patch_state_filter_to_yojson tree

let instance_information_string_filter_key_to_yojson = string_to_yojson
let instance_information_filter_value_to_yojson = string_to_yojson

let instance_information_filter_value_set_to_yojson tree =
  list_to_yojson instance_information_filter_value_to_yojson tree

let instance_information_string_filter_to_yojson (x : instance_information_string_filter) =
  assoc_to_yojson
    [
      ("Values", Some (instance_information_filter_value_set_to_yojson x.values));
      ("Key", Some (instance_information_string_filter_key_to_yojson x.key));
    ]

let instance_information_string_filter_list_to_yojson tree =
  list_to_yojson instance_information_string_filter_to_yojson tree

let instance_information_filter_key_to_yojson (x : instance_information_filter_key) =
  match x with
  | ASSOCIATION_STATUS -> `String "AssociationStatus"
  | RESOURCE_TYPE -> `String "ResourceType"
  | IAM_ROLE -> `String "IamRole"
  | ACTIVATION_IDS -> `String "ActivationIds"
  | PLATFORM_TYPES -> `String "PlatformTypes"
  | PING_STATUS -> `String "PingStatus"
  | AGENT_VERSION -> `String "AgentVersion"
  | INSTANCE_IDS -> `String "InstanceIds"
  | Unknown_value v -> `String v

let instance_information_filter_to_yojson (x : instance_information_filter) =
  assoc_to_yojson
    [
      ("valueSet", Some (instance_information_filter_value_set_to_yojson x.value_set));
      ("key", Some (instance_information_filter_key_to_yojson x.key));
    ]

let instance_information_filter_list_to_yojson tree =
  list_to_yojson instance_information_filter_to_yojson tree

let iso8601_string_to_yojson = string_to_yojson

let get_service_setting_request_to_yojson (x : get_service_setting_request) =
  assoc_to_yojson [ ("SettingId", Some (service_setting_id_to_yojson x.setting_id)) ]

let get_resource_policies_request_to_yojson (x : get_resource_policies_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson resource_policy_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("ResourceArn", Some (resource_arn_string_to_yojson x.resource_arn));
    ]

let get_patch_baseline_request_to_yojson (x : get_patch_baseline_request) =
  assoc_to_yojson [ ("BaselineId", Some (baseline_id_to_yojson x.baseline_id)) ]

let get_patch_baseline_for_patch_group_request_to_yojson
    (x : get_patch_baseline_for_patch_group_request) =
  assoc_to_yojson
    [
      ("OperatingSystem", option_to_yojson operating_system_to_yojson x.operating_system);
      ("PatchGroup", Some (patch_group_to_yojson x.patch_group));
    ]

let get_parameters_request_to_yojson (x : get_parameters_request) =
  assoc_to_yojson
    [
      ("WithDecryption", option_to_yojson boolean__to_yojson x.with_decryption);
      ("Names", Some (parameter_name_list_to_yojson x.names));
    ]

let get_parameters_by_path_max_results_to_yojson = int_to_yojson

let get_parameters_by_path_request_to_yojson (x : get_parameters_by_path_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson get_parameters_by_path_max_results_to_yojson x.max_results);
      ("WithDecryption", option_to_yojson boolean__to_yojson x.with_decryption);
      ( "ParameterFilters",
        option_to_yojson parameter_string_filter_list_to_yojson x.parameter_filters );
      ("Recursive", option_to_yojson boolean__to_yojson x.recursive);
      ("Path", Some (ps_parameter_name_to_yojson x.path));
    ]

let get_parameter_request_to_yojson (x : get_parameter_request) =
  assoc_to_yojson
    [
      ("WithDecryption", option_to_yojson boolean__to_yojson x.with_decryption);
      ("Name", Some (ps_parameter_name_to_yojson x.name));
    ]

let get_parameter_history_request_to_yojson (x : get_parameter_history_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("WithDecryption", option_to_yojson boolean__to_yojson x.with_decryption);
      ("Name", Some (ps_parameter_name_to_yojson x.name));
    ]

let get_ops_summary_request_to_yojson (x : get_ops_summary_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ResultAttributes", option_to_yojson ops_result_attribute_list_to_yojson x.result_attributes);
      ("Aggregators", option_to_yojson ops_aggregator_list_to_yojson x.aggregators);
      ("Filters", option_to_yojson ops_filter_list_to_yojson x.filters);
      ("SyncName", option_to_yojson resource_data_sync_name_to_yojson x.sync_name);
    ]

let get_ops_metadata_max_results_to_yojson = int_to_yojson

let get_ops_metadata_request_to_yojson (x : get_ops_metadata_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson get_ops_metadata_max_results_to_yojson x.max_results);
      ("OpsMetadataArn", Some (ops_metadata_arn_to_yojson x.ops_metadata_arn));
    ]

let get_ops_item_request_to_yojson (x : get_ops_item_request) =
  assoc_to_yojson
    [
      ("OpsItemArn", option_to_yojson ops_item_arn_to_yojson x.ops_item_arn);
      ("OpsItemId", Some (ops_item_id_to_yojson x.ops_item_id));
    ]

let get_maintenance_window_task_request_to_yojson (x : get_maintenance_window_task_request) =
  assoc_to_yojson
    [
      ("WindowTaskId", Some (maintenance_window_task_id_to_yojson x.window_task_id));
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let get_maintenance_window_request_to_yojson (x : get_maintenance_window_request) =
  assoc_to_yojson [ ("WindowId", Some (maintenance_window_id_to_yojson x.window_id)) ]

let get_maintenance_window_execution_task_request_to_yojson
    (x : get_maintenance_window_execution_task_request) =
  assoc_to_yojson
    [
      ("TaskId", Some (maintenance_window_execution_task_id_to_yojson x.task_id));
      ("WindowExecutionId", Some (maintenance_window_execution_id_to_yojson x.window_execution_id));
    ]

let get_maintenance_window_execution_task_invocation_request_to_yojson
    (x : get_maintenance_window_execution_task_invocation_request) =
  assoc_to_yojson
    [
      ( "InvocationId",
        Some (maintenance_window_execution_task_invocation_id_to_yojson x.invocation_id) );
      ("TaskId", Some (maintenance_window_execution_task_id_to_yojson x.task_id));
      ("WindowExecutionId", Some (maintenance_window_execution_id_to_yojson x.window_execution_id));
    ]

let get_maintenance_window_execution_request_to_yojson
    (x : get_maintenance_window_execution_request) =
  assoc_to_yojson
    [
      ("WindowExecutionId", Some (maintenance_window_execution_id_to_yojson x.window_execution_id));
    ]

let get_inventory_schema_max_results_to_yojson = int_to_yojson
let aggregator_schema_only_to_yojson = bool_to_yojson

let get_inventory_schema_request_to_yojson (x : get_inventory_schema_request) =
  assoc_to_yojson
    [
      ("SubType", option_to_yojson is_sub_type_schema_to_yojson x.sub_type);
      ("Aggregator", option_to_yojson aggregator_schema_only_to_yojson x.aggregator);
      ("MaxResults", option_to_yojson get_inventory_schema_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("TypeName", option_to_yojson inventory_item_type_name_filter_to_yojson x.type_name);
    ]

let get_inventory_request_to_yojson (x : get_inventory_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ResultAttributes", option_to_yojson result_attribute_list_to_yojson x.result_attributes);
      ("Aggregators", option_to_yojson inventory_aggregator_list_to_yojson x.aggregators);
      ("Filters", option_to_yojson inventory_filter_list_to_yojson x.filters);
    ]

let get_execution_preview_request_to_yojson (x : get_execution_preview_request) =
  assoc_to_yojson
    [ ("ExecutionPreviewId", Some (execution_preview_id_to_yojson x.execution_preview_id)) ]

let get_document_request_to_yojson (x : get_document_request) =
  assoc_to_yojson
    [
      ("DocumentFormat", option_to_yojson document_format_to_yojson x.document_format);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("VersionName", option_to_yojson document_version_name_to_yojson x.version_name);
      ("Name", Some (document_ar_n_to_yojson x.name));
    ]

let baseline_override_to_yojson (x : baseline_override) =
  assoc_to_yojson
    [
      ( "AvailableSecurityUpdatesComplianceStatus",
        option_to_yojson patch_compliance_status_to_yojson
          x.available_security_updates_compliance_status );
      ("Sources", option_to_yojson patch_source_list_to_yojson x.sources);
      ( "ApprovedPatchesEnableNonSecurity",
        option_to_yojson boolean__to_yojson x.approved_patches_enable_non_security );
      ("RejectedPatchesAction", option_to_yojson patch_action_to_yojson x.rejected_patches_action);
      ("RejectedPatches", option_to_yojson patch_id_list_to_yojson x.rejected_patches);
      ( "ApprovedPatchesComplianceLevel",
        option_to_yojson patch_compliance_level_to_yojson x.approved_patches_compliance_level );
      ("ApprovedPatches", option_to_yojson patch_id_list_to_yojson x.approved_patches);
      ("ApprovalRules", option_to_yojson patch_rule_group_to_yojson x.approval_rules);
      ("GlobalFilters", option_to_yojson patch_filter_group_to_yojson x.global_filters);
      ("OperatingSystem", option_to_yojson operating_system_to_yojson x.operating_system);
    ]

let get_deployable_patch_snapshot_for_instance_request_to_yojson
    (x : get_deployable_patch_snapshot_for_instance_request) =
  assoc_to_yojson
    [
      ("UseS3DualStackEndpoint", option_to_yojson boolean__to_yojson x.use_s3_dual_stack_endpoint);
      ("BaselineOverride", option_to_yojson baseline_override_to_yojson x.baseline_override);
      ("SnapshotId", Some (snapshot_id_to_yojson x.snapshot_id));
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
    ]

let get_default_patch_baseline_request_to_yojson (x : get_default_patch_baseline_request) =
  assoc_to_yojson
    [ ("OperatingSystem", option_to_yojson operating_system_to_yojson x.operating_system) ]

let get_connection_status_request_to_yojson (x : get_connection_status_request) =
  assoc_to_yojson [ ("Target", Some (session_target_to_yojson x.target)) ]

let get_command_invocation_request_to_yojson (x : get_command_invocation_request) =
  assoc_to_yojson
    [
      ("PluginName", option_to_yojson command_plugin_name_to_yojson x.plugin_name);
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
      ("CommandId", Some (command_id_to_yojson x.command_id));
    ]

let get_calendar_state_request_to_yojson (x : get_calendar_state_request) =
  assoc_to_yojson
    [
      ("AtTime", option_to_yojson iso8601_string_to_yojson x.at_time);
      ("CalendarNames", Some (calendar_name_or_arn_list_to_yojson x.calendar_names));
    ]

let get_automation_execution_request_to_yojson (x : get_automation_execution_request) =
  assoc_to_yojson
    [
      ("AutomationExecutionId", Some (automation_execution_id_to_yojson x.automation_execution_id));
    ]

let get_access_token_request_to_yojson (x : get_access_token_request) =
  assoc_to_yojson [ ("AccessRequestId", Some (access_request_id_to_yojson x.access_request_id)) ]

let create_association_batch_request_entry_to_yojson (x : create_association_batch_request_entry) =
  assoc_to_yojson
    [
      ("AlarmConfiguration", option_to_yojson alarm_configuration_to_yojson x.alarm_configuration);
      ("TargetMaps", option_to_yojson target_maps_to_yojson x.target_maps);
      ("Duration", option_to_yojson duration_to_yojson x.duration);
      ("ScheduleOffset", option_to_yojson schedule_offset_to_yojson x.schedule_offset);
      ("TargetLocations", option_to_yojson target_locations_to_yojson x.target_locations);
      ("CalendarNames", option_to_yojson calendar_name_or_arn_list_to_yojson x.calendar_names);
      ( "ApplyOnlyAtCronInterval",
        option_to_yojson apply_only_at_cron_interval_to_yojson x.apply_only_at_cron_interval );
      ("SyncCompliance", option_to_yojson association_sync_compliance_to_yojson x.sync_compliance);
      ( "ComplianceSeverity",
        option_to_yojson association_compliance_severity_to_yojson x.compliance_severity );
      ("MaxConcurrency", option_to_yojson max_concurrency_to_yojson x.max_concurrency);
      ("MaxErrors", option_to_yojson max_errors_to_yojson x.max_errors);
      ("AssociationName", option_to_yojson association_name_to_yojson x.association_name);
      ( "OutputLocation",
        option_to_yojson instance_association_output_location_to_yojson x.output_location );
      ("ScheduleExpression", option_to_yojson schedule_expression_to_yojson x.schedule_expression);
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ( "AutomationTargetParameterName",
        option_to_yojson automation_target_parameter_name_to_yojson
          x.automation_target_parameter_name );
      ("Parameters", option_to_yojson parameters_to_yojson x.parameters);
      ("InstanceId", option_to_yojson instance_id_to_yojson x.instance_id);
      ("Name", Some (document_ar_n_to_yojson x.name));
    ]

let expiration_date_to_yojson = timestamp_epoch_seconds_to_yojson
let effective_instance_association_max_results_to_yojson = int_to_yojson
let dry_run_to_yojson = bool_to_yojson
let document_permission_max_results_to_yojson = int_to_yojson

let disassociate_ops_item_related_item_request_to_yojson
    (x : disassociate_ops_item_related_item_request) =
  assoc_to_yojson
    [
      ("AssociationId", Some (ops_item_related_item_association_id_to_yojson x.association_id));
      ("OpsItemId", Some (ops_item_id_to_yojson x.ops_item_id));
    ]

let describe_sessions_request_to_yojson (x : describe_sessions_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson session_filter_list_to_yojson x.filters);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson session_max_results_to_yojson x.max_results);
      ("State", Some (session_state_to_yojson x.state));
    ]

let describe_patch_properties_request_to_yojson (x : describe_patch_properties_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("PatchSet", option_to_yojson patch_set_to_yojson x.patch_set);
      ("Property", Some (patch_property_to_yojson x.property));
      ("OperatingSystem", Some (operating_system_to_yojson x.operating_system));
    ]

let describe_patch_groups_request_to_yojson (x : describe_patch_groups_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", option_to_yojson patch_orchestrator_filter_list_to_yojson x.filters);
      ("MaxResults", option_to_yojson patch_baseline_max_results_to_yojson x.max_results);
    ]

let describe_patch_group_state_request_to_yojson (x : describe_patch_group_state_request) =
  assoc_to_yojson [ ("PatchGroup", Some (patch_group_to_yojson x.patch_group)) ]

let describe_patch_baselines_request_to_yojson (x : describe_patch_baselines_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson patch_baseline_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson patch_orchestrator_filter_list_to_yojson x.filters);
    ]

let describe_parameters_request_to_yojson (x : describe_parameters_request) =
  assoc_to_yojson
    [
      ("Shared", option_to_yojson boolean__to_yojson x.shared);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ( "ParameterFilters",
        option_to_yojson parameter_string_filter_list_to_yojson x.parameter_filters );
      ("Filters", option_to_yojson parameters_filter_list_to_yojson x.filters);
    ]

let describe_ops_items_request_to_yojson (x : describe_ops_items_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson ops_item_max_results_to_yojson x.max_results);
      ("OpsItemFilters", option_to_yojson ops_item_filters_to_yojson x.ops_item_filters);
    ]

let describe_maintenance_windows_request_to_yojson (x : describe_maintenance_windows_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson maintenance_window_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson maintenance_window_filter_list_to_yojson x.filters);
    ]

let describe_maintenance_windows_for_target_request_to_yojson
    (x : describe_maintenance_windows_for_target_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson maintenance_window_search_max_results_to_yojson x.max_results);
      ("ResourceType", Some (maintenance_window_resource_type_to_yojson x.resource_type));
      ("Targets", Some (targets_to_yojson x.targets));
    ]

let describe_maintenance_window_tasks_request_to_yojson
    (x : describe_maintenance_window_tasks_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson maintenance_window_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson maintenance_window_filter_list_to_yojson x.filters);
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let describe_maintenance_window_targets_request_to_yojson
    (x : describe_maintenance_window_targets_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson maintenance_window_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson maintenance_window_filter_list_to_yojson x.filters);
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let describe_maintenance_window_schedule_request_to_yojson
    (x : describe_maintenance_window_schedule_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson maintenance_window_search_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson patch_orchestrator_filter_list_to_yojson x.filters);
      ("ResourceType", option_to_yojson maintenance_window_resource_type_to_yojson x.resource_type);
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ("WindowId", option_to_yojson maintenance_window_id_to_yojson x.window_id);
    ]

let describe_maintenance_window_executions_request_to_yojson
    (x : describe_maintenance_window_executions_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson maintenance_window_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson maintenance_window_filter_list_to_yojson x.filters);
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let describe_maintenance_window_execution_tasks_request_to_yojson
    (x : describe_maintenance_window_execution_tasks_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson maintenance_window_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson maintenance_window_filter_list_to_yojson x.filters);
      ("WindowExecutionId", Some (maintenance_window_execution_id_to_yojson x.window_execution_id));
    ]

let describe_maintenance_window_execution_task_invocations_request_to_yojson
    (x : describe_maintenance_window_execution_task_invocations_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson maintenance_window_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson maintenance_window_filter_list_to_yojson x.filters);
      ("TaskId", Some (maintenance_window_execution_task_id_to_yojson x.task_id));
      ("WindowExecutionId", Some (maintenance_window_execution_id_to_yojson x.window_execution_id));
    ]

let describe_inventory_deletions_request_to_yojson (x : describe_inventory_deletions_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("DeletionId", option_to_yojson uui_d_to_yojson x.deletion_id);
    ]

let describe_instance_properties_max_results_to_yojson = int_to_yojson

let describe_instance_properties_request_to_yojson (x : describe_instance_properties_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "MaxResults",
        option_to_yojson describe_instance_properties_max_results_to_yojson x.max_results );
      ( "FiltersWithOperator",
        option_to_yojson instance_property_string_filter_list_to_yojson x.filters_with_operator );
      ( "InstancePropertyFilterList",
        option_to_yojson instance_property_filter_list_to_yojson x.instance_property_filter_list );
    ]

let describe_instance_patches_request_to_yojson (x : describe_instance_patches_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson patch_compliance_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", option_to_yojson patch_orchestrator_filter_list_to_yojson x.filters);
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
    ]

let describe_instance_patch_states_request_to_yojson (x : describe_instance_patch_states_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson patch_compliance_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("InstanceIds", Some (instance_id_list_to_yojson x.instance_ids));
    ]

let describe_instance_patch_states_for_patch_group_request_to_yojson
    (x : describe_instance_patch_states_for_patch_group_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson patch_compliance_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", option_to_yojson instance_patch_state_filter_list_to_yojson x.filters);
      ("PatchGroup", Some (patch_group_to_yojson x.patch_group));
    ]

let describe_instance_information_request_to_yojson (x : describe_instance_information_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_ec2_compatible_to_yojson x.max_results);
      ("Filters", option_to_yojson instance_information_string_filter_list_to_yojson x.filters);
      ( "InstanceInformationFilterList",
        option_to_yojson instance_information_filter_list_to_yojson
          x.instance_information_filter_list );
    ]

let describe_instance_associations_status_request_to_yojson
    (x : describe_instance_associations_status_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
    ]

let describe_effective_patches_for_patch_baseline_request_to_yojson
    (x : describe_effective_patches_for_patch_baseline_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson patch_baseline_max_results_to_yojson x.max_results);
      ("BaselineId", Some (baseline_id_to_yojson x.baseline_id));
    ]

let describe_effective_instance_associations_request_to_yojson
    (x : describe_effective_instance_associations_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "MaxResults",
        option_to_yojson effective_instance_association_max_results_to_yojson x.max_results );
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
    ]

let describe_document_request_to_yojson (x : describe_document_request) =
  assoc_to_yojson
    [
      ("VersionName", option_to_yojson document_version_name_to_yojson x.version_name);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("Name", Some (document_ar_n_to_yojson x.name));
    ]

let describe_document_permission_request_to_yojson (x : describe_document_permission_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson document_permission_max_results_to_yojson x.max_results);
      ("PermissionType", Some (document_permission_type_to_yojson x.permission_type));
      ("Name", Some (document_name_to_yojson x.name));
    ]

let describe_available_patches_request_to_yojson (x : describe_available_patches_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson patch_baseline_max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson patch_orchestrator_filter_list_to_yojson x.filters);
    ]

let describe_automation_step_executions_request_to_yojson
    (x : describe_automation_step_executions_request) =
  assoc_to_yojson
    [
      ("ReverseOrder", option_to_yojson boolean__to_yojson x.reverse_order);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Filters", option_to_yojson step_execution_filter_list_to_yojson x.filters);
      ("AutomationExecutionId", Some (automation_execution_id_to_yojson x.automation_execution_id));
    ]

let automation_execution_filter_key_to_yojson (x : automation_execution_filter_key) =
  match x with
  | OPS_ITEM_ID -> `String "OpsItemId"
  | AUTOMATION_SUBTYPE -> `String "AutomationSubtype"
  | TARGET_RESOURCE_GROUP -> `String "TargetResourceGroup"
  | TAG_KEY -> `String "TagKey"
  | AUTOMATION_TYPE -> `String "AutomationType"
  | START_TIME_AFTER -> `String "StartTimeAfter"
  | START_TIME_BEFORE -> `String "StartTimeBefore"
  | CURRENT_ACTION -> `String "CurrentAction"
  | PARENT_EXECUTION_ID -> `String "ParentExecutionId"
  | EXECUTION_ID -> `String "ExecutionId"
  | EXECUTION_STATUS -> `String "ExecutionStatus"
  | DOCUMENT_NAME_PREFIX -> `String "DocumentNamePrefix"
  | Unknown_value v -> `String v

let automation_execution_filter_value_to_yojson = string_to_yojson

let automation_execution_filter_value_list_to_yojson tree =
  list_to_yojson automation_execution_filter_value_to_yojson tree

let automation_execution_filter_to_yojson (x : automation_execution_filter) =
  assoc_to_yojson
    [
      ("Values", Some (automation_execution_filter_value_list_to_yojson x.values));
      ("Key", Some (automation_execution_filter_key_to_yojson x.key));
    ]

let automation_execution_filter_list_to_yojson tree =
  list_to_yojson automation_execution_filter_to_yojson tree

let describe_automation_executions_request_to_yojson (x : describe_automation_executions_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson automation_execution_filter_list_to_yojson x.filters);
    ]

let describe_association_request_to_yojson (x : describe_association_request) =
  assoc_to_yojson
    [
      ("AssociationVersion", option_to_yojson association_version_to_yojson x.association_version);
      ("AssociationId", option_to_yojson association_id_to_yojson x.association_id);
      ("InstanceId", option_to_yojson instance_id_to_yojson x.instance_id);
      ("Name", option_to_yojson document_ar_n_to_yojson x.name);
    ]

let association_execution_id_to_yojson = string_to_yojson

let association_execution_filter_key_to_yojson (x : association_execution_filter_key) =
  match x with
  | CreatedTime -> `String "CreatedTime"
  | Status -> `String "Status"
  | ExecutionId -> `String "ExecutionId"
  | Unknown_value v -> `String v

let association_execution_filter_value_to_yojson = string_to_yojson

let association_filter_operator_type_to_yojson (x : association_filter_operator_type) =
  match x with
  | GreaterThan -> `String "GREATER_THAN"
  | LessThan -> `String "LESS_THAN"
  | Equal -> `String "EQUAL"
  | Unknown_value v -> `String v

let association_execution_filter_to_yojson (x : association_execution_filter) =
  assoc_to_yojson
    [
      ("Type", Some (association_filter_operator_type_to_yojson x.type_));
      ("Value", Some (association_execution_filter_value_to_yojson x.value));
      ("Key", Some (association_execution_filter_key_to_yojson x.key));
    ]

let association_execution_filter_list_to_yojson tree =
  list_to_yojson association_execution_filter_to_yojson tree

let describe_association_executions_request_to_yojson (x : describe_association_executions_request)
    =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson association_execution_filter_list_to_yojson x.filters);
      ("AssociationId", Some (association_id_to_yojson x.association_id));
    ]

let association_execution_targets_filter_key_to_yojson
    (x : association_execution_targets_filter_key) =
  match x with
  | ResourceType -> `String "ResourceType"
  | ResourceId -> `String "ResourceId"
  | Status -> `String "Status"
  | Unknown_value v -> `String v

let association_execution_targets_filter_value_to_yojson = string_to_yojson

let association_execution_targets_filter_to_yojson (x : association_execution_targets_filter) =
  assoc_to_yojson
    [
      ("Value", Some (association_execution_targets_filter_value_to_yojson x.value));
      ("Key", Some (association_execution_targets_filter_key_to_yojson x.key));
    ]

let association_execution_targets_filter_list_to_yojson tree =
  list_to_yojson association_execution_targets_filter_to_yojson tree

let describe_association_execution_targets_request_to_yojson
    (x : describe_association_execution_targets_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson association_execution_targets_filter_list_to_yojson x.filters);
      ("ExecutionId", Some (association_execution_id_to_yojson x.execution_id));
      ("AssociationId", Some (association_id_to_yojson x.association_id));
    ]

let activation_description_to_yojson = string_to_yojson
let default_instance_name_to_yojson = string_to_yojson

let describe_activations_filter_keys_to_yojson (x : describe_activations_filter_keys) =
  match x with
  | IAM_ROLE -> `String "IamRole"
  | DEFAULT_INSTANCE_NAME -> `String "DefaultInstanceName"
  | ACTIVATION_IDS -> `String "ActivationIds"
  | Unknown_value v -> `String v

let describe_activations_filter_to_yojson (x : describe_activations_filter) =
  assoc_to_yojson
    [
      ("FilterValues", option_to_yojson string_list_to_yojson x.filter_values);
      ("FilterKey", option_to_yojson describe_activations_filter_keys_to_yojson x.filter_key);
    ]

let describe_activations_filter_list_to_yojson tree =
  list_to_yojson describe_activations_filter_to_yojson tree

let describe_activations_request_to_yojson (x : describe_activations_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Filters", option_to_yojson describe_activations_filter_list_to_yojson x.filters);
    ]

let deregister_task_from_maintenance_window_request_to_yojson
    (x : deregister_task_from_maintenance_window_request) =
  assoc_to_yojson
    [
      ("WindowTaskId", Some (maintenance_window_task_id_to_yojson x.window_task_id));
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let deregister_target_from_maintenance_window_request_to_yojson
    (x : deregister_target_from_maintenance_window_request) =
  assoc_to_yojson
    [
      ("Safe", option_to_yojson boolean__to_yojson x.safe);
      ("WindowTargetId", Some (maintenance_window_target_id_to_yojson x.window_target_id));
      ("WindowId", Some (maintenance_window_id_to_yojson x.window_id));
    ]

let deregister_patch_baseline_for_patch_group_request_to_yojson
    (x : deregister_patch_baseline_for_patch_group_request) =
  assoc_to_yojson
    [
      ("PatchGroup", Some (patch_group_to_yojson x.patch_group));
      ("BaselineId", Some (baseline_id_to_yojson x.baseline_id));
    ]

let deregister_managed_instance_request_to_yojson (x : deregister_managed_instance_request) =
  assoc_to_yojson [ ("InstanceId", Some (managed_instance_id_to_yojson x.instance_id)) ]

let delete_resource_policy_request_to_yojson (x : delete_resource_policy_request) =
  assoc_to_yojson
    [
      ("PolicyHash", Some (policy_hash_to_yojson x.policy_hash));
      ("PolicyId", Some (policy_id_to_yojson x.policy_id));
      ("ResourceArn", Some (resource_arn_string_to_yojson x.resource_arn));
    ]

let delete_resource_data_sync_request_to_yojson (x : delete_resource_data_sync_request) =
  assoc_to_yojson
    [
      ("SyncType", option_to_yojson resource_data_sync_type_to_yojson x.sync_type);
      ("SyncName", Some (resource_data_sync_name_to_yojson x.sync_name));
    ]

let delete_patch_baseline_request_to_yojson (x : delete_patch_baseline_request) =
  assoc_to_yojson [ ("BaselineId", Some (baseline_id_to_yojson x.baseline_id)) ]

let delete_parameters_request_to_yojson (x : delete_parameters_request) =
  assoc_to_yojson [ ("Names", Some (parameter_name_list_to_yojson x.names)) ]

let delete_parameter_request_to_yojson (x : delete_parameter_request) =
  assoc_to_yojson [ ("Name", Some (ps_parameter_name_to_yojson x.name)) ]

let delete_ops_metadata_request_to_yojson (x : delete_ops_metadata_request) =
  assoc_to_yojson [ ("OpsMetadataArn", Some (ops_metadata_arn_to_yojson x.ops_metadata_arn)) ]

let delete_ops_item_request_to_yojson (x : delete_ops_item_request) =
  assoc_to_yojson [ ("OpsItemId", Some (ops_item_id_to_yojson x.ops_item_id)) ]

let delete_maintenance_window_request_to_yojson (x : delete_maintenance_window_request) =
  assoc_to_yojson [ ("WindowId", Some (maintenance_window_id_to_yojson x.window_id)) ]

let delete_inventory_request_to_yojson (x : delete_inventory_request) =
  assoc_to_yojson
    [
      ( "ClientToken",
        Some
          (uui_d_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ( "SchemaDeleteOption",
        option_to_yojson inventory_schema_delete_option_to_yojson x.schema_delete_option );
      ("TypeName", Some (inventory_item_type_name_to_yojson x.type_name));
    ]

let delete_document_request_to_yojson (x : delete_document_request) =
  assoc_to_yojson
    [
      ("Force", option_to_yojson boolean__to_yojson x.force);
      ("VersionName", option_to_yojson document_version_name_to_yojson x.version_name);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("Name", Some (document_name_to_yojson x.name));
    ]

let delete_association_request_to_yojson (x : delete_association_request) =
  assoc_to_yojson
    [
      ("AssociationId", option_to_yojson association_id_to_yojson x.association_id);
      ("InstanceId", option_to_yojson instance_id_to_yojson x.instance_id);
      ("Name", option_to_yojson document_ar_n_to_yojson x.name);
    ]

let delete_activation_request_to_yojson (x : delete_activation_request) =
  assoc_to_yojson [ ("ActivationId", Some (activation_id_to_yojson x.activation_id)) ]

let create_resource_data_sync_request_to_yojson (x : create_resource_data_sync_request) =
  assoc_to_yojson
    [
      ("SyncSource", option_to_yojson resource_data_sync_source_to_yojson x.sync_source);
      ("SyncType", option_to_yojson resource_data_sync_type_to_yojson x.sync_type);
      ( "S3Destination",
        option_to_yojson resource_data_sync_s3_destination_to_yojson x.s3_destination );
      ("SyncName", Some (resource_data_sync_name_to_yojson x.sync_name));
    ]

let create_patch_baseline_request_to_yojson (x : create_patch_baseline_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "AvailableSecurityUpdatesComplianceStatus",
        option_to_yojson patch_compliance_status_to_yojson
          x.available_security_updates_compliance_status );
      ("Sources", option_to_yojson patch_source_list_to_yojson x.sources);
      ("Description", option_to_yojson baseline_description_to_yojson x.description);
      ("RejectedPatchesAction", option_to_yojson patch_action_to_yojson x.rejected_patches_action);
      ("RejectedPatches", option_to_yojson patch_id_list_to_yojson x.rejected_patches);
      ( "ApprovedPatchesEnableNonSecurity",
        option_to_yojson boolean__to_yojson x.approved_patches_enable_non_security );
      ( "ApprovedPatchesComplianceLevel",
        option_to_yojson patch_compliance_level_to_yojson x.approved_patches_compliance_level );
      ("ApprovedPatches", option_to_yojson patch_id_list_to_yojson x.approved_patches);
      ("ApprovalRules", option_to_yojson patch_rule_group_to_yojson x.approval_rules);
      ("GlobalFilters", option_to_yojson patch_filter_group_to_yojson x.global_filters);
      ("Name", Some (baseline_name_to_yojson x.name));
      ("OperatingSystem", option_to_yojson operating_system_to_yojson x.operating_system);
    ]

let create_ops_metadata_request_to_yojson (x : create_ops_metadata_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Metadata", option_to_yojson metadata_map_to_yojson x.metadata);
      ("ResourceId", Some (ops_metadata_resource_id_to_yojson x.resource_id));
    ]

let create_ops_item_request_to_yojson (x : create_ops_item_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson ops_item_account_id_to_yojson x.account_id);
      ("PlannedEndTime", option_to_yojson date_time_to_yojson x.planned_end_time);
      ("PlannedStartTime", option_to_yojson date_time_to_yojson x.planned_start_time);
      ("ActualEndTime", option_to_yojson date_time_to_yojson x.actual_end_time);
      ("ActualStartTime", option_to_yojson date_time_to_yojson x.actual_start_time);
      ("Severity", option_to_yojson ops_item_severity_to_yojson x.severity);
      ("Category", option_to_yojson ops_item_category_to_yojson x.category);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Title", Some (ops_item_title_to_yojson x.title));
      ("Source", Some (ops_item_source_to_yojson x.source));
      ("RelatedOpsItems", option_to_yojson related_ops_items_to_yojson x.related_ops_items);
      ("Priority", option_to_yojson ops_item_priority_to_yojson x.priority);
      ("Notifications", option_to_yojson ops_item_notifications_to_yojson x.notifications);
      ("OperationalData", option_to_yojson ops_item_operational_data_to_yojson x.operational_data);
      ("OpsItemType", option_to_yojson ops_item_type_to_yojson x.ops_item_type);
      ("Description", Some (ops_item_description_to_yojson x.description));
    ]

let create_maintenance_window_request_to_yojson (x : create_maintenance_window_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "AllowUnassociatedTargets",
        Some (maintenance_window_allow_unassociated_targets_to_yojson x.allow_unassociated_targets)
      );
      ("Cutoff", Some (maintenance_window_cutoff_to_yojson x.cutoff));
      ("Duration", Some (maintenance_window_duration_hours_to_yojson x.duration));
      ("ScheduleOffset", option_to_yojson maintenance_window_offset_to_yojson x.schedule_offset);
      ( "ScheduleTimezone",
        option_to_yojson maintenance_window_timezone_to_yojson x.schedule_timezone );
      ("Schedule", Some (maintenance_window_schedule_to_yojson x.schedule));
      ("EndDate", option_to_yojson maintenance_window_string_date_time_to_yojson x.end_date);
      ("StartDate", option_to_yojson maintenance_window_string_date_time_to_yojson x.start_date);
      ("Description", option_to_yojson maintenance_window_description_to_yojson x.description);
      ("Name", Some (maintenance_window_name_to_yojson x.name));
    ]

let create_document_request_to_yojson (x : create_document_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("TargetType", option_to_yojson target_type_to_yojson x.target_type);
      ("DocumentFormat", option_to_yojson document_format_to_yojson x.document_format);
      ("DocumentType", option_to_yojson document_type_to_yojson x.document_type);
      ("VersionName", option_to_yojson document_version_name_to_yojson x.version_name);
      ("DisplayName", option_to_yojson document_display_name_to_yojson x.display_name);
      ("Name", Some (document_name_to_yojson x.name));
      ("Attachments", option_to_yojson attachments_source_list_to_yojson x.attachments);
      ("Requires", option_to_yojson document_requires_list_to_yojson x.requires);
      ("Content", Some (document_content_to_yojson x.content));
    ]

let create_association_request_to_yojson (x : create_association_request) =
  assoc_to_yojson
    [
      ( "AssociationDispatchAssumeRole",
        option_to_yojson association_dispatch_assume_role_arn_to_yojson
          x.association_dispatch_assume_role );
      ("AlarmConfiguration", option_to_yojson alarm_configuration_to_yojson x.alarm_configuration);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("TargetMaps", option_to_yojson target_maps_to_yojson x.target_maps);
      ("Duration", option_to_yojson duration_to_yojson x.duration);
      ("ScheduleOffset", option_to_yojson schedule_offset_to_yojson x.schedule_offset);
      ("TargetLocations", option_to_yojson target_locations_to_yojson x.target_locations);
      ("CalendarNames", option_to_yojson calendar_name_or_arn_list_to_yojson x.calendar_names);
      ( "ApplyOnlyAtCronInterval",
        option_to_yojson apply_only_at_cron_interval_to_yojson x.apply_only_at_cron_interval );
      ("SyncCompliance", option_to_yojson association_sync_compliance_to_yojson x.sync_compliance);
      ( "ComplianceSeverity",
        option_to_yojson association_compliance_severity_to_yojson x.compliance_severity );
      ("MaxConcurrency", option_to_yojson max_concurrency_to_yojson x.max_concurrency);
      ("MaxErrors", option_to_yojson max_errors_to_yojson x.max_errors);
      ( "AutomationTargetParameterName",
        option_to_yojson automation_target_parameter_name_to_yojson
          x.automation_target_parameter_name );
      ("AssociationName", option_to_yojson association_name_to_yojson x.association_name);
      ( "OutputLocation",
        option_to_yojson instance_association_output_location_to_yojson x.output_location );
      ("ScheduleExpression", option_to_yojson schedule_expression_to_yojson x.schedule_expression);
      ("Targets", option_to_yojson targets_to_yojson x.targets);
      ("Parameters", option_to_yojson parameters_to_yojson x.parameters);
      ("InstanceId", option_to_yojson instance_id_to_yojson x.instance_id);
      ("DocumentVersion", option_to_yojson document_version_to_yojson x.document_version);
      ("Name", Some (document_ar_n_to_yojson x.name));
    ]

let create_association_batch_request_entries_to_yojson tree =
  list_to_yojson create_association_batch_request_entry_to_yojson tree

let create_association_batch_request_to_yojson (x : create_association_batch_request) =
  assoc_to_yojson
    [
      ( "AssociationDispatchAssumeRole",
        option_to_yojson association_dispatch_assume_role_arn_to_yojson
          x.association_dispatch_assume_role );
      ("Entries", Some (create_association_batch_request_entries_to_yojson x.entries));
    ]

let create_activation_request_to_yojson (x : create_activation_request) =
  assoc_to_yojson
    [
      ( "RegistrationMetadata",
        option_to_yojson registration_metadata_list_to_yojson x.registration_metadata );
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ExpirationDate", option_to_yojson expiration_date_to_yojson x.expiration_date);
      ("RegistrationLimit", option_to_yojson registration_limit_to_yojson x.registration_limit);
      ("IamRole", Some (iam_role_to_yojson x.iam_role));
      ( "DefaultInstanceName",
        option_to_yojson default_instance_name_to_yojson x.default_instance_name );
      ("Description", option_to_yojson activation_description_to_yojson x.description);
    ]

let cancel_maintenance_window_execution_request_to_yojson
    (x : cancel_maintenance_window_execution_request) =
  assoc_to_yojson
    [
      ("WindowExecutionId", Some (maintenance_window_execution_id_to_yojson x.window_execution_id));
    ]

let cancel_command_request_to_yojson (x : cancel_command_request) =
  assoc_to_yojson
    [
      ("InstanceIds", option_to_yojson instance_id_list_to_yojson x.instance_ids);
      ("CommandId", Some (command_id_to_yojson x.command_id));
    ]

let associate_ops_item_related_item_request_to_yojson (x : associate_ops_item_related_item_request)
    =
  assoc_to_yojson
    [
      ("ResourceUri", Some (ops_item_related_item_association_resource_uri_to_yojson x.resource_uri));
      ( "ResourceType",
        Some (ops_item_related_item_association_resource_type_to_yojson x.resource_type) );
      ("AssociationType", Some (ops_item_related_item_association_type_to_yojson x.association_type));
      ("OpsItemId", Some (ops_item_id_to_yojson x.ops_item_id));
    ]

let add_tags_to_resource_request_to_yojson (x : add_tags_to_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
      ("ResourceType", Some (resource_type_for_tagging_to_yojson x.resource_type));
    ]
