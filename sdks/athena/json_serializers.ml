open Smaws_Lib.Json.SerializeHelpers
open Types

let work_group_name_to_yojson = string_to_yojson

let work_group_state_to_yojson (x : work_group_state) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let work_group_description_string_to_yojson = string_to_yojson
let name_string_to_yojson = string_to_yojson

let engine_version_to_yojson (x : engine_version) =
  assoc_to_yojson
    [
      ("EffectiveEngineVersion", option_to_yojson name_string_to_yojson x.effective_engine_version);
      ("SelectedEngineVersion", option_to_yojson name_string_to_yojson x.selected_engine_version);
    ]

let work_group_names_list_to_yojson tree = list_to_yojson work_group_name_to_yojson tree
let boxed_boolean_to_yojson = bool_to_yojson
let result_output_location_to_yojson = string_to_yojson

let encryption_option_to_yojson (x : encryption_option) =
  match x with
  | CSE_KMS -> `String "CSE_KMS"
  | SSE_KMS -> `String "SSE_KMS"
  | SSE_S3 -> `String "SSE_S3"
  | Unknown_value v -> `String v

let string__to_yojson = string_to_yojson

let encryption_configuration_to_yojson (x : encryption_configuration) =
  assoc_to_yojson
    [
      ("KmsKey", option_to_yojson string__to_yojson x.kms_key);
      ("EncryptionOption", Some (encryption_option_to_yojson x.encryption_option));
    ]

let aws_account_id_to_yojson = string_to_yojson

let s3_acl_option_to_yojson (x : s3_acl_option) =
  match x with
  | BUCKET_OWNER_FULL_CONTROL -> `String "BUCKET_OWNER_FULL_CONTROL"
  | Unknown_value v -> `String v

let acl_configuration_to_yojson (x : acl_configuration) =
  assoc_to_yojson [ ("S3AclOption", Some (s3_acl_option_to_yojson x.s3_acl_option)) ]

let result_configuration_updates_to_yojson (x : result_configuration_updates) =
  assoc_to_yojson
    [
      ("RemoveAclConfiguration", option_to_yojson boxed_boolean_to_yojson x.remove_acl_configuration);
      ("AclConfiguration", option_to_yojson acl_configuration_to_yojson x.acl_configuration);
      ( "RemoveExpectedBucketOwner",
        option_to_yojson boxed_boolean_to_yojson x.remove_expected_bucket_owner );
      ("ExpectedBucketOwner", option_to_yojson aws_account_id_to_yojson x.expected_bucket_owner);
      ( "RemoveEncryptionConfiguration",
        option_to_yojson boxed_boolean_to_yojson x.remove_encryption_configuration );
      ( "EncryptionConfiguration",
        option_to_yojson encryption_configuration_to_yojson x.encryption_configuration );
      ("RemoveOutputLocation", option_to_yojson boxed_boolean_to_yojson x.remove_output_location);
      ("OutputLocation", option_to_yojson result_output_location_to_yojson x.output_location);
    ]

let kms_key_to_yojson = string_to_yojson

let managed_query_results_encryption_configuration_to_yojson
    (x : managed_query_results_encryption_configuration) =
  assoc_to_yojson [ ("KmsKey", Some (kms_key_to_yojson x.kms_key)) ]

let managed_query_results_configuration_updates_to_yojson
    (x : managed_query_results_configuration_updates) =
  assoc_to_yojson
    [
      ( "RemoveEncryptionConfiguration",
        option_to_yojson boxed_boolean_to_yojson x.remove_encryption_configuration );
      ( "EncryptionConfiguration",
        option_to_yojson managed_query_results_encryption_configuration_to_yojson
          x.encryption_configuration );
      ("Enabled", option_to_yojson boxed_boolean_to_yojson x.enabled);
    ]

let bytes_scanned_cutoff_value_to_yojson = long_to_yojson
let role_arn_to_yojson = string_to_yojson

let customer_content_encryption_configuration_to_yojson
    (x : customer_content_encryption_configuration) =
  assoc_to_yojson [ ("KmsKey", Some (kms_key_to_yojson x.kms_key)) ]

let authentication_type_to_yojson (x : authentication_type) =
  match x with DIRECTORY_IDENTITY -> `String "DIRECTORY_IDENTITY" | Unknown_value v -> `String v

let query_results_s3_access_grants_configuration_to_yojson
    (x : query_results_s3_access_grants_configuration) =
  assoc_to_yojson
    [
      ("AuthenticationType", Some (authentication_type_to_yojson x.authentication_type));
      ("CreateUserLevelPrefix", option_to_yojson boxed_boolean_to_yojson x.create_user_level_prefix);
      ("EnableS3AccessGrants", Some (boxed_boolean_to_yojson x.enable_s3_access_grants));
    ]

let log_group_name_to_yojson = string_to_yojson
let log_stream_name_prefix_to_yojson = string_to_yojson
let log_type_value_to_yojson = string_to_yojson
let log_type_values_list_to_yojson tree = list_to_yojson log_type_value_to_yojson tree
let log_type_key_to_yojson = string_to_yojson

let log_types_map_to_yojson tree =
  map_to_yojson log_type_key_to_yojson log_type_values_list_to_yojson tree

let cloud_watch_logging_configuration_to_yojson (x : cloud_watch_logging_configuration) =
  assoc_to_yojson
    [
      ("LogTypes", option_to_yojson log_types_map_to_yojson x.log_types);
      ( "LogStreamNamePrefix",
        option_to_yojson log_stream_name_prefix_to_yojson x.log_stream_name_prefix );
      ("LogGroup", option_to_yojson log_group_name_to_yojson x.log_group);
      ("Enabled", Some (boxed_boolean_to_yojson x.enabled));
    ]

let managed_logging_configuration_to_yojson (x : managed_logging_configuration) =
  assoc_to_yojson
    [
      ("KmsKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("Enabled", Some (boxed_boolean_to_yojson x.enabled));
    ]

let s3_output_location_to_yojson = string_to_yojson

let s3_logging_configuration_to_yojson (x : s3_logging_configuration) =
  assoc_to_yojson
    [
      ("LogLocation", option_to_yojson s3_output_location_to_yojson x.log_location);
      ("KmsKey", option_to_yojson kms_key_to_yojson x.kms_key);
      ("Enabled", Some (boxed_boolean_to_yojson x.enabled));
    ]

let monitoring_configuration_to_yojson (x : monitoring_configuration) =
  assoc_to_yojson
    [
      ( "S3LoggingConfiguration",
        option_to_yojson s3_logging_configuration_to_yojson x.s3_logging_configuration );
      ( "ManagedLoggingConfiguration",
        option_to_yojson managed_logging_configuration_to_yojson x.managed_logging_configuration );
      ( "CloudWatchLoggingConfiguration",
        option_to_yojson cloud_watch_logging_configuration_to_yojson
          x.cloud_watch_logging_configuration );
    ]

let coordinator_dpu_size_to_yojson = int_to_yojson
let max_concurrent_dpus_to_yojson = int_to_yojson
let default_executor_dpu_size_to_yojson = int_to_yojson
let parameters_map_value_to_yojson = string_to_yojson
let key_string_to_yojson = string_to_yojson

let parameters_map_to_yojson tree =
  map_to_yojson key_string_to_yojson parameters_map_value_to_yojson tree

let classification_to_yojson (x : classification) =
  assoc_to_yojson
    [
      ("Properties", option_to_yojson parameters_map_to_yojson x.properties);
      ("Name", option_to_yojson name_string_to_yojson x.name);
    ]

let classification_list_to_yojson tree = list_to_yojson classification_to_yojson tree

let engine_configuration_to_yojson (x : engine_configuration) =
  assoc_to_yojson
    [
      ("Classifications", option_to_yojson classification_list_to_yojson x.classifications);
      ("SparkProperties", option_to_yojson parameters_map_to_yojson x.spark_properties);
      ("AdditionalConfigs", option_to_yojson parameters_map_to_yojson x.additional_configs);
      ( "DefaultExecutorDpuSize",
        option_to_yojson default_executor_dpu_size_to_yojson x.default_executor_dpu_size );
      ("MaxConcurrentDpus", option_to_yojson max_concurrent_dpus_to_yojson x.max_concurrent_dpus);
      ("CoordinatorDpuSize", option_to_yojson coordinator_dpu_size_to_yojson x.coordinator_dpu_size);
    ]

let work_group_configuration_updates_to_yojson (x : work_group_configuration_updates) =
  assoc_to_yojson
    [
      ("EngineConfiguration", option_to_yojson engine_configuration_to_yojson x.engine_configuration);
      ( "MonitoringConfiguration",
        option_to_yojson monitoring_configuration_to_yojson x.monitoring_configuration );
      ( "QueryResultsS3AccessGrantsConfiguration",
        option_to_yojson query_results_s3_access_grants_configuration_to_yojson
          x.query_results_s3_access_grants_configuration );
      ( "EnableMinimumEncryptionConfiguration",
        option_to_yojson boxed_boolean_to_yojson x.enable_minimum_encryption_configuration );
      ( "CustomerContentEncryptionConfiguration",
        option_to_yojson customer_content_encryption_configuration_to_yojson
          x.customer_content_encryption_configuration );
      ("ExecutionRole", option_to_yojson role_arn_to_yojson x.execution_role);
      ("AdditionalConfiguration", option_to_yojson name_string_to_yojson x.additional_configuration);
      ( "RemoveCustomerContentEncryptionConfiguration",
        option_to_yojson boxed_boolean_to_yojson x.remove_customer_content_encryption_configuration
      );
      ("EngineVersion", option_to_yojson engine_version_to_yojson x.engine_version);
      ("RequesterPaysEnabled", option_to_yojson boxed_boolean_to_yojson x.requester_pays_enabled);
      ( "RemoveBytesScannedCutoffPerQuery",
        option_to_yojson boxed_boolean_to_yojson x.remove_bytes_scanned_cutoff_per_query );
      ( "BytesScannedCutoffPerQuery",
        option_to_yojson bytes_scanned_cutoff_value_to_yojson x.bytes_scanned_cutoff_per_query );
      ( "PublishCloudWatchMetricsEnabled",
        option_to_yojson boxed_boolean_to_yojson x.publish_cloud_watch_metrics_enabled );
      ( "ManagedQueryResultsConfigurationUpdates",
        option_to_yojson managed_query_results_configuration_updates_to_yojson
          x.managed_query_results_configuration_updates );
      ( "ResultConfigurationUpdates",
        option_to_yojson result_configuration_updates_to_yojson x.result_configuration_updates );
      ( "EnforceWorkGroupConfiguration",
        option_to_yojson boxed_boolean_to_yojson x.enforce_work_group_configuration );
    ]

let result_configuration_to_yojson (x : result_configuration) =
  assoc_to_yojson
    [
      ("AclConfiguration", option_to_yojson acl_configuration_to_yojson x.acl_configuration);
      ("ExpectedBucketOwner", option_to_yojson aws_account_id_to_yojson x.expected_bucket_owner);
      ( "EncryptionConfiguration",
        option_to_yojson encryption_configuration_to_yojson x.encryption_configuration );
      ("OutputLocation", option_to_yojson result_output_location_to_yojson x.output_location);
    ]

let boolean__to_yojson = bool_to_yojson

let managed_query_results_configuration_to_yojson (x : managed_query_results_configuration) =
  assoc_to_yojson
    [
      ( "EncryptionConfiguration",
        option_to_yojson managed_query_results_encryption_configuration_to_yojson
          x.encryption_configuration );
      ("Enabled", Some (boolean__to_yojson x.enabled));
    ]

let identity_center_instance_arn_to_yojson = string_to_yojson

let identity_center_configuration_to_yojson (x : identity_center_configuration) =
  assoc_to_yojson
    [
      ( "IdentityCenterInstanceArn",
        option_to_yojson identity_center_instance_arn_to_yojson x.identity_center_instance_arn );
      ("EnableIdentityCenter", option_to_yojson boxed_boolean_to_yojson x.enable_identity_center);
    ]

let work_group_configuration_to_yojson (x : work_group_configuration) =
  assoc_to_yojson
    [
      ( "QueryResultsS3AccessGrantsConfiguration",
        option_to_yojson query_results_s3_access_grants_configuration_to_yojson
          x.query_results_s3_access_grants_configuration );
      ( "IdentityCenterConfiguration",
        option_to_yojson identity_center_configuration_to_yojson x.identity_center_configuration );
      ( "EnableMinimumEncryptionConfiguration",
        option_to_yojson boxed_boolean_to_yojson x.enable_minimum_encryption_configuration );
      ( "CustomerContentEncryptionConfiguration",
        option_to_yojson customer_content_encryption_configuration_to_yojson
          x.customer_content_encryption_configuration );
      ("EngineConfiguration", option_to_yojson engine_configuration_to_yojson x.engine_configuration);
      ( "MonitoringConfiguration",
        option_to_yojson monitoring_configuration_to_yojson x.monitoring_configuration );
      ("ExecutionRole", option_to_yojson role_arn_to_yojson x.execution_role);
      ("AdditionalConfiguration", option_to_yojson name_string_to_yojson x.additional_configuration);
      ("EngineVersion", option_to_yojson engine_version_to_yojson x.engine_version);
      ("RequesterPaysEnabled", option_to_yojson boxed_boolean_to_yojson x.requester_pays_enabled);
      ( "BytesScannedCutoffPerQuery",
        option_to_yojson bytes_scanned_cutoff_value_to_yojson x.bytes_scanned_cutoff_per_query );
      ( "PublishCloudWatchMetricsEnabled",
        option_to_yojson boxed_boolean_to_yojson x.publish_cloud_watch_metrics_enabled );
      ( "EnforceWorkGroupConfiguration",
        option_to_yojson boxed_boolean_to_yojson x.enforce_work_group_configuration );
      ( "ManagedQueryResultsConfiguration",
        option_to_yojson managed_query_results_configuration_to_yojson
          x.managed_query_results_configuration );
      ("ResultConfiguration", option_to_yojson result_configuration_to_yojson x.result_configuration);
    ]

let update_work_group_input_to_yojson (x : update_work_group_input) =
  assoc_to_yojson
    [
      ("State", option_to_yojson work_group_state_to_yojson x.state);
      ( "ConfigurationUpdates",
        option_to_yojson work_group_configuration_updates_to_yojson x.configuration_updates );
      ("Description", option_to_yojson work_group_description_string_to_yojson x.description);
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
    ]

let statement_name_to_yojson = string_to_yojson
let query_string_to_yojson = string_to_yojson
let description_string_to_yojson = string_to_yojson

let update_prepared_statement_input_to_yojson (x : update_prepared_statement_input) =
  assoc_to_yojson
    [
      ("Description", option_to_yojson description_string_to_yojson x.description);
      ("QueryStatement", Some (query_string_to_yojson x.query_statement));
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
      ("StatementName", Some (statement_name_to_yojson x.statement_name));
    ]

let amazon_resource_name_to_yojson = string_to_yojson
let notebook_id_to_yojson = string_to_yojson
let client_request_token_to_yojson = string_to_yojson
let notebook_name_to_yojson = string_to_yojson

let update_notebook_metadata_input_to_yojson (x : update_notebook_metadata_input) =
  assoc_to_yojson
    [
      ("Name", Some (notebook_name_to_yojson x.name));
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("NotebookId", Some (notebook_id_to_yojson x.notebook_id));
    ]

let payload_to_yojson = string_to_yojson

let notebook_type_to_yojson (x : notebook_type) =
  match x with IPYNB -> `String "IPYNB" | Unknown_value v -> `String v

let session_id_to_yojson = string_to_yojson

let update_notebook_input_to_yojson (x : update_notebook_input) =
  assoc_to_yojson
    [
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("SessionId", option_to_yojson session_id_to_yojson x.session_id);
      ("Type", Some (notebook_type_to_yojson x.type_));
      ("Payload", Some (payload_to_yojson x.payload));
      ("NotebookId", Some (notebook_id_to_yojson x.notebook_id));
    ]

let named_query_id_to_yojson = string_to_yojson
let named_query_description_string_to_yojson = string_to_yojson

let update_named_query_input_to_yojson (x : update_named_query_input) =
  assoc_to_yojson
    [
      ("QueryString", Some (query_string_to_yojson x.query_string));
      ("Description", option_to_yojson named_query_description_string_to_yojson x.description);
      ("Name", Some (name_string_to_yojson x.name));
      ("NamedQueryId", Some (named_query_id_to_yojson x.named_query_id));
    ]

let catalog_name_string_to_yojson = string_to_yojson

let data_catalog_type_to_yojson (x : data_catalog_type) =
  match x with
  | FEDERATED -> `String "FEDERATED"
  | HIVE -> `String "HIVE"
  | GLUE -> `String "GLUE"
  | LAMBDA -> `String "LAMBDA"
  | Unknown_value v -> `String v

let update_data_catalog_input_to_yojson (x : update_data_catalog_input) =
  assoc_to_yojson
    [
      ("Parameters", option_to_yojson parameters_map_to_yojson x.parameters);
      ("Description", option_to_yojson description_string_to_yojson x.description);
      ("Type", Some (data_catalog_type_to_yojson x.type_));
      ("Name", Some (catalog_name_string_to_yojson x.name));
    ]

let target_dpus_integer_to_yojson = int_to_yojson
let capacity_reservation_name_to_yojson = string_to_yojson

let update_capacity_reservation_input_to_yojson (x : update_capacity_reservation_input) =
  assoc_to_yojson
    [
      ("Name", Some (capacity_reservation_name_to_yojson x.name));
      ("TargetDpus", Some (target_dpus_integer_to_yojson x.target_dpus));
    ]

let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let query_execution_id_to_yojson = string_to_yojson
let token_to_yojson = string_to_yojson

let session_state_to_yojson (x : session_state) =
  match x with
  | FAILED -> `String "FAILED"
  | DEGRADED -> `String "DEGRADED"
  | TERMINATED -> `String "TERMINATED"
  | TERMINATING -> `String "TERMINATING"
  | BUSY -> `String "BUSY"
  | IDLE -> `String "IDLE"
  | CREATED -> `String "CREATED"
  | CREATING -> `String "CREATING"
  | Unknown_value v -> `String v

let terminate_session_request_to_yojson (x : terminate_session_request) =
  assoc_to_yojson [ ("SessionId", Some (session_id_to_yojson x.session_id)) ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson tag_value_to_yojson x.value);
      ("Key", option_to_yojson tag_key_to_yojson x.key);
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let stop_query_execution_input_to_yojson (x : stop_query_execution_input) =
  assoc_to_yojson [ ("QueryExecutionId", Some (query_execution_id_to_yojson x.query_execution_id)) ]

let calculation_execution_state_to_yojson (x : calculation_execution_state) =
  match x with
  | FAILED -> `String "FAILED"
  | COMPLETED -> `String "COMPLETED"
  | CANCELED -> `String "CANCELED"
  | CANCELING -> `String "CANCELING"
  | RUNNING -> `String "RUNNING"
  | QUEUED -> `String "QUEUED"
  | CREATED -> `String "CREATED"
  | CREATING -> `String "CREATING"
  | Unknown_value v -> `String v

let calculation_execution_id_to_yojson = string_to_yojson

let stop_calculation_execution_request_to_yojson (x : stop_calculation_execution_request) =
  assoc_to_yojson
    [
      ( "CalculationExecutionId",
        Some (calculation_execution_id_to_yojson x.calculation_execution_id) );
    ]

let session_idle_timeout_in_minutes_to_yojson = int_to_yojson
let idempotency_token_to_yojson = string_to_yojson

let start_session_request_to_yojson (x : start_session_request) =
  assoc_to_yojson
    [
      ("CopyWorkGroupTags", option_to_yojson boxed_boolean_to_yojson x.copy_work_group_tags);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ClientRequestToken", option_to_yojson idempotency_token_to_yojson x.client_request_token);
      ( "SessionIdleTimeoutInMinutes",
        option_to_yojson session_idle_timeout_in_minutes_to_yojson x.session_idle_timeout_in_minutes
      );
      ("NotebookVersion", option_to_yojson name_string_to_yojson x.notebook_version);
      ( "MonitoringConfiguration",
        option_to_yojson monitoring_configuration_to_yojson x.monitoring_configuration );
      ("ExecutionRole", option_to_yojson role_arn_to_yojson x.execution_role);
      ("EngineConfiguration", Some (engine_configuration_to_yojson x.engine_configuration));
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
      ("Description", option_to_yojson description_string_to_yojson x.description);
    ]

let database_string_to_yojson = string_to_yojson

let query_execution_context_to_yojson (x : query_execution_context) =
  assoc_to_yojson
    [
      ("Catalog", option_to_yojson catalog_name_string_to_yojson x.catalog);
      ("Database", option_to_yojson database_string_to_yojson x.database);
    ]

let execution_parameter_to_yojson = string_to_yojson
let execution_parameters_to_yojson tree = list_to_yojson execution_parameter_to_yojson tree
let age_to_yojson = int_to_yojson

let result_reuse_by_age_configuration_to_yojson (x : result_reuse_by_age_configuration) =
  assoc_to_yojson
    [
      ("MaxAgeInMinutes", option_to_yojson age_to_yojson x.max_age_in_minutes);
      ("Enabled", Some (boolean__to_yojson x.enabled));
    ]

let result_reuse_configuration_to_yojson (x : result_reuse_configuration) =
  assoc_to_yojson
    [
      ( "ResultReuseByAgeConfiguration",
        option_to_yojson result_reuse_by_age_configuration_to_yojson
          x.result_reuse_by_age_configuration );
    ]

let start_query_execution_input_to_yojson (x : start_query_execution_input) =
  assoc_to_yojson
    [
      ("EngineConfiguration", option_to_yojson engine_configuration_to_yojson x.engine_configuration);
      ( "ResultReuseConfiguration",
        option_to_yojson result_reuse_configuration_to_yojson x.result_reuse_configuration );
      ("ExecutionParameters", option_to_yojson execution_parameters_to_yojson x.execution_parameters);
      ("WorkGroup", option_to_yojson work_group_name_to_yojson x.work_group);
      ("ResultConfiguration", option_to_yojson result_configuration_to_yojson x.result_configuration);
      ( "QueryExecutionContext",
        option_to_yojson query_execution_context_to_yojson x.query_execution_context );
      ( "ClientRequestToken",
        Some
          (idempotency_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("QueryString", Some (query_string_to_yojson x.query_string));
    ]

let code_block_to_yojson = string_to_yojson

let calculation_configuration_to_yojson (x : calculation_configuration) =
  assoc_to_yojson [ ("CodeBlock", option_to_yojson code_block_to_yojson x.code_block) ]

let start_calculation_execution_request_to_yojson (x : start_calculation_execution_request) =
  assoc_to_yojson
    [
      ("ClientRequestToken", option_to_yojson idempotency_token_to_yojson x.client_request_token);
      ("CodeBlock", option_to_yojson code_block_to_yojson x.code_block);
      ( "CalculationConfiguration",
        option_to_yojson calculation_configuration_to_yojson x.calculation_configuration );
      ("Description", option_to_yojson description_string_to_yojson x.description);
      ("SessionId", Some (session_id_to_yojson x.session_id));
    ]

let session_manager_token_to_yojson = string_to_yojson
let s3_uri_to_yojson = string_to_yojson

let query_result_type_to_yojson (x : query_result_type) =
  match x with
  | DATA_ROWS -> `String "DATA_ROWS"
  | DATA_MANIFEST -> `String "DATA_MANIFEST"
  | Unknown_value v -> `String v

let query_execution_id_list_to_yojson tree = list_to_yojson query_execution_id_to_yojson tree

let capacity_assignment_to_yojson (x : capacity_assignment) =
  assoc_to_yojson
    [ ("WorkGroupNames", option_to_yojson work_group_names_list_to_yojson x.work_group_names) ]

let capacity_assignments_list_to_yojson tree = list_to_yojson capacity_assignment_to_yojson tree

let put_capacity_assignment_configuration_input_to_yojson
    (x : put_capacity_assignment_configuration_input) =
  assoc_to_yojson
    [
      ("CapacityAssignments", Some (capacity_assignments_list_to_yojson x.capacity_assignments));
      ( "CapacityReservationName",
        Some (capacity_reservation_name_to_yojson x.capacity_reservation_name) );
    ]

let prepared_statement_name_list_to_yojson tree = list_to_yojson statement_name_to_yojson tree
let named_query_id_list_to_yojson tree = list_to_yojson named_query_id_to_yojson tree
let max_work_groups_count_to_yojson = int_to_yojson
let max_tags_count_to_yojson = int_to_yojson
let max_table_metadata_count_to_yojson = int_to_yojson
let max_sessions_count_to_yojson = int_to_yojson
let max_query_results_to_yojson = int_to_yojson
let max_query_executions_count_to_yojson = int_to_yojson
let max_prepared_statements_count_to_yojson = int_to_yojson
let max_notebooks_count_to_yojson = int_to_yojson
let max_named_queries_count_to_yojson = int_to_yojson
let max_list_executors_count_to_yojson = int_to_yojson
let max_engine_versions_count_to_yojson = int_to_yojson
let max_databases_count_to_yojson = int_to_yojson
let max_data_catalogs_count_to_yojson = int_to_yojson
let max_capacity_reservations_count_to_yojson = int_to_yojson
let max_calculations_count_to_yojson = int_to_yojson
let max_application_dpu_sizes_count_to_yojson = int_to_yojson

let list_work_groups_input_to_yojson (x : list_work_groups_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_work_groups_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
    ]

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_tags_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let expression_string_to_yojson = string_to_yojson

let list_table_metadata_input_to_yojson (x : list_table_metadata_input) =
  assoc_to_yojson
    [
      ("WorkGroup", option_to_yojson work_group_name_to_yojson x.work_group);
      ("MaxResults", option_to_yojson max_table_metadata_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("Expression", option_to_yojson expression_string_to_yojson x.expression);
      ("DatabaseName", Some (name_string_to_yojson x.database_name));
      ("CatalogName", Some (catalog_name_string_to_yojson x.catalog_name));
    ]

let list_sessions_request_to_yojson (x : list_sessions_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson session_manager_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_sessions_count_to_yojson x.max_results);
      ("StateFilter", option_to_yojson session_state_to_yojson x.state_filter);
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
    ]

let list_query_executions_input_to_yojson (x : list_query_executions_input) =
  assoc_to_yojson
    [
      ("WorkGroup", option_to_yojson work_group_name_to_yojson x.work_group);
      ("MaxResults", option_to_yojson max_query_executions_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
    ]

let list_prepared_statements_input_to_yojson (x : list_prepared_statements_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_prepared_statements_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
    ]

let list_notebook_sessions_request_to_yojson (x : list_notebook_sessions_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_sessions_count_to_yojson x.max_results);
      ("NotebookId", Some (notebook_id_to_yojson x.notebook_id));
    ]

let filter_definition_to_yojson (x : filter_definition) =
  assoc_to_yojson [ ("Name", option_to_yojson notebook_name_to_yojson x.name) ]

let list_notebook_metadata_input_to_yojson (x : list_notebook_metadata_input) =
  assoc_to_yojson
    [
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
      ("MaxResults", option_to_yojson max_notebooks_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("Filters", option_to_yojson filter_definition_to_yojson x.filters);
    ]

let list_named_queries_input_to_yojson (x : list_named_queries_input) =
  assoc_to_yojson
    [
      ("WorkGroup", option_to_yojson work_group_name_to_yojson x.work_group);
      ("MaxResults", option_to_yojson max_named_queries_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
    ]

let executor_state_to_yojson (x : executor_state) =
  match x with
  | FAILED -> `String "FAILED"
  | TERMINATED -> `String "TERMINATED"
  | TERMINATING -> `String "TERMINATING"
  | REGISTERED -> `String "REGISTERED"
  | CREATED -> `String "CREATED"
  | CREATING -> `String "CREATING"
  | Unknown_value v -> `String v

let list_executors_request_to_yojson (x : list_executors_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson session_manager_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_list_executors_count_to_yojson x.max_results);
      ("ExecutorStateFilter", option_to_yojson executor_state_to_yojson x.executor_state_filter);
      ("SessionId", Some (session_id_to_yojson x.session_id));
    ]

let list_engine_versions_input_to_yojson (x : list_engine_versions_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_engine_versions_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
    ]

let list_databases_input_to_yojson (x : list_databases_input) =
  assoc_to_yojson
    [
      ("WorkGroup", option_to_yojson work_group_name_to_yojson x.work_group);
      ("MaxResults", option_to_yojson max_databases_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("CatalogName", Some (catalog_name_string_to_yojson x.catalog_name));
    ]

let list_data_catalogs_input_to_yojson (x : list_data_catalogs_input) =
  assoc_to_yojson
    [
      ("WorkGroup", option_to_yojson work_group_name_to_yojson x.work_group);
      ("MaxResults", option_to_yojson max_data_catalogs_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
    ]

let list_capacity_reservations_input_to_yojson (x : list_capacity_reservations_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_capacity_reservations_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
    ]

let list_calculation_executions_request_to_yojson (x : list_calculation_executions_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson session_manager_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_calculations_count_to_yojson x.max_results);
      ("StateFilter", option_to_yojson calculation_execution_state_to_yojson x.state_filter);
      ("SessionId", Some (session_id_to_yojson x.session_id));
    ]

let list_application_dpu_sizes_input_to_yojson (x : list_application_dpu_sizes_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_application_dpu_sizes_count_to_yojson x.max_results);
    ]

let import_notebook_input_to_yojson (x : import_notebook_input) =
  assoc_to_yojson
    [
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("NotebookS3LocationUri", option_to_yojson s3_uri_to_yojson x.notebook_s3_location_uri);
      ("Type", Some (notebook_type_to_yojson x.type_));
      ("Payload", option_to_yojson payload_to_yojson x.payload);
      ("Name", Some (notebook_name_to_yojson x.name));
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
    ]

let get_work_group_input_to_yojson (x : get_work_group_input) =
  assoc_to_yojson [ ("WorkGroup", Some (work_group_name_to_yojson x.work_group)) ]

let get_table_metadata_input_to_yojson (x : get_table_metadata_input) =
  assoc_to_yojson
    [
      ("WorkGroup", option_to_yojson work_group_name_to_yojson x.work_group);
      ("TableName", Some (name_string_to_yojson x.table_name));
      ("DatabaseName", Some (name_string_to_yojson x.database_name));
      ("CatalogName", Some (catalog_name_string_to_yojson x.catalog_name));
    ]

let get_session_status_request_to_yojson (x : get_session_status_request) =
  assoc_to_yojson [ ("SessionId", Some (session_id_to_yojson x.session_id)) ]

let get_session_request_to_yojson (x : get_session_request) =
  assoc_to_yojson [ ("SessionId", Some (session_id_to_yojson x.session_id)) ]

let get_session_endpoint_request_to_yojson (x : get_session_endpoint_request) =
  assoc_to_yojson [ ("SessionId", Some (session_id_to_yojson x.session_id)) ]

let get_resource_dashboard_request_to_yojson (x : get_resource_dashboard_request) =
  assoc_to_yojson [ ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n)) ]

let get_query_runtime_statistics_input_to_yojson (x : get_query_runtime_statistics_input) =
  assoc_to_yojson [ ("QueryExecutionId", Some (query_execution_id_to_yojson x.query_execution_id)) ]

let get_query_results_input_to_yojson (x : get_query_results_input) =
  assoc_to_yojson
    [
      ("QueryResultType", option_to_yojson query_result_type_to_yojson x.query_result_type);
      ("MaxResults", option_to_yojson max_query_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("QueryExecutionId", Some (query_execution_id_to_yojson x.query_execution_id));
    ]

let get_query_execution_input_to_yojson (x : get_query_execution_input) =
  assoc_to_yojson [ ("QueryExecutionId", Some (query_execution_id_to_yojson x.query_execution_id)) ]

let get_prepared_statement_input_to_yojson (x : get_prepared_statement_input) =
  assoc_to_yojson
    [
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
      ("StatementName", Some (statement_name_to_yojson x.statement_name));
    ]

let get_notebook_metadata_input_to_yojson (x : get_notebook_metadata_input) =
  assoc_to_yojson [ ("NotebookId", Some (notebook_id_to_yojson x.notebook_id)) ]

let get_named_query_input_to_yojson (x : get_named_query_input) =
  assoc_to_yojson [ ("NamedQueryId", Some (named_query_id_to_yojson x.named_query_id)) ]

let get_database_input_to_yojson (x : get_database_input) =
  assoc_to_yojson
    [
      ("WorkGroup", option_to_yojson work_group_name_to_yojson x.work_group);
      ("DatabaseName", Some (name_string_to_yojson x.database_name));
      ("CatalogName", Some (catalog_name_string_to_yojson x.catalog_name));
    ]

let get_data_catalog_input_to_yojson (x : get_data_catalog_input) =
  assoc_to_yojson
    [
      ("WorkGroup", option_to_yojson work_group_name_to_yojson x.work_group);
      ("Name", Some (catalog_name_string_to_yojson x.name));
    ]

let get_capacity_reservation_input_to_yojson (x : get_capacity_reservation_input) =
  assoc_to_yojson [ ("Name", Some (capacity_reservation_name_to_yojson x.name)) ]

let get_capacity_assignment_configuration_input_to_yojson
    (x : get_capacity_assignment_configuration_input) =
  assoc_to_yojson
    [
      ( "CapacityReservationName",
        Some (capacity_reservation_name_to_yojson x.capacity_reservation_name) );
    ]

let get_calculation_execution_status_request_to_yojson
    (x : get_calculation_execution_status_request) =
  assoc_to_yojson
    [
      ( "CalculationExecutionId",
        Some (calculation_execution_id_to_yojson x.calculation_execution_id) );
    ]

let get_calculation_execution_request_to_yojson (x : get_calculation_execution_request) =
  assoc_to_yojson
    [
      ( "CalculationExecutionId",
        Some (calculation_execution_id_to_yojson x.calculation_execution_id) );
    ]

let get_calculation_execution_code_request_to_yojson (x : get_calculation_execution_code_request) =
  assoc_to_yojson
    [
      ( "CalculationExecutionId",
        Some (calculation_execution_id_to_yojson x.calculation_execution_id) );
    ]

let export_notebook_input_to_yojson (x : export_notebook_input) =
  assoc_to_yojson [ ("NotebookId", Some (notebook_id_to_yojson x.notebook_id)) ]

let delete_work_group_input_to_yojson (x : delete_work_group_input) =
  assoc_to_yojson
    [
      ("RecursiveDeleteOption", option_to_yojson boxed_boolean_to_yojson x.recursive_delete_option);
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
    ]

let delete_prepared_statement_input_to_yojson (x : delete_prepared_statement_input) =
  assoc_to_yojson
    [
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
      ("StatementName", Some (statement_name_to_yojson x.statement_name));
    ]

let delete_notebook_input_to_yojson (x : delete_notebook_input) =
  assoc_to_yojson [ ("NotebookId", Some (notebook_id_to_yojson x.notebook_id)) ]

let delete_named_query_input_to_yojson (x : delete_named_query_input) =
  assoc_to_yojson [ ("NamedQueryId", Some (named_query_id_to_yojson x.named_query_id)) ]

let delete_data_catalog_input_to_yojson (x : delete_data_catalog_input) =
  assoc_to_yojson
    [
      ("DeleteCatalogOnly", option_to_yojson boolean__to_yojson x.delete_catalog_only);
      ("Name", Some (catalog_name_string_to_yojson x.name));
    ]

let delete_capacity_reservation_input_to_yojson (x : delete_capacity_reservation_input) =
  assoc_to_yojson [ ("Name", Some (capacity_reservation_name_to_yojson x.name)) ]

let create_work_group_input_to_yojson (x : create_work_group_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Description", option_to_yojson work_group_description_string_to_yojson x.description);
      ("Configuration", option_to_yojson work_group_configuration_to_yojson x.configuration);
      ("Name", Some (work_group_name_to_yojson x.name));
    ]

let create_presigned_notebook_url_request_to_yojson (x : create_presigned_notebook_url_request) =
  assoc_to_yojson [ ("SessionId", Some (session_id_to_yojson x.session_id)) ]

let create_prepared_statement_input_to_yojson (x : create_prepared_statement_input) =
  assoc_to_yojson
    [
      ("Description", option_to_yojson description_string_to_yojson x.description);
      ("QueryStatement", Some (query_string_to_yojson x.query_statement));
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
      ("StatementName", Some (statement_name_to_yojson x.statement_name));
    ]

let create_notebook_input_to_yojson (x : create_notebook_input) =
  assoc_to_yojson
    [
      ("ClientRequestToken", option_to_yojson client_request_token_to_yojson x.client_request_token);
      ("Name", Some (notebook_name_to_yojson x.name));
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
    ]

let create_named_query_input_to_yojson (x : create_named_query_input) =
  assoc_to_yojson
    [
      ("WorkGroup", option_to_yojson work_group_name_to_yojson x.work_group);
      ( "ClientRequestToken",
        Some
          (idempotency_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("QueryString", Some (query_string_to_yojson x.query_string));
      ("Database", Some (database_string_to_yojson x.database));
      ("Description", option_to_yojson description_string_to_yojson x.description);
      ("Name", Some (name_string_to_yojson x.name));
    ]

let create_data_catalog_input_to_yojson (x : create_data_catalog_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Parameters", option_to_yojson parameters_map_to_yojson x.parameters);
      ("Description", option_to_yojson description_string_to_yojson x.description);
      ("Type", Some (data_catalog_type_to_yojson x.type_));
      ("Name", Some (catalog_name_string_to_yojson x.name));
    ]

let create_capacity_reservation_input_to_yojson (x : create_capacity_reservation_input) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Name", Some (capacity_reservation_name_to_yojson x.name));
      ("TargetDpus", Some (target_dpus_integer_to_yojson x.target_dpus));
    ]

let cancel_capacity_reservation_input_to_yojson (x : cancel_capacity_reservation_input) =
  assoc_to_yojson [ ("Name", Some (capacity_reservation_name_to_yojson x.name)) ]

let batch_get_query_execution_input_to_yojson (x : batch_get_query_execution_input) =
  assoc_to_yojson
    [ ("QueryExecutionIds", Some (query_execution_id_list_to_yojson x.query_execution_ids)) ]

let batch_get_prepared_statement_input_to_yojson (x : batch_get_prepared_statement_input) =
  assoc_to_yojson
    [
      ("WorkGroup", Some (work_group_name_to_yojson x.work_group));
      ( "PreparedStatementNames",
        Some (prepared_statement_name_list_to_yojson x.prepared_statement_names) );
    ]

let batch_get_named_query_input_to_yojson (x : batch_get_named_query_input) =
  assoc_to_yojson [ ("NamedQueryIds", Some (named_query_id_list_to_yojson x.named_query_ids)) ]
