open Smaws_Lib.Json.SerializeHelpers
open Types

let model_name_to_yojson = string_to_yojson
let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let retraining_frequency_to_yojson = string_to_yojson
let lookback_window_to_yojson = string_to_yojson

let model_promote_mode_to_yojson (x : model_promote_mode) =
  match x with
  | MANUAL -> `String "MANUAL"
  | MANAGED -> `String "MANAGED"
  | Unknown_value v -> `String v

let update_retraining_scheduler_request_to_yojson (x : update_retraining_scheduler_request) =
  assoc_to_yojson
    [
      ("PromoteMode", option_to_yojson model_promote_mode_to_yojson x.promote_mode);
      ("LookbackWindow", option_to_yojson lookback_window_to_yojson x.lookback_window);
      ("RetrainingFrequency", option_to_yojson retraining_frequency_to_yojson x.retraining_frequency);
      ("RetrainingStartDate", option_to_yojson timestamp_to_yojson x.retraining_start_date);
      ("ModelName", Some (model_name_to_yojson x.model_name));
    ]

let s3_bucket_to_yojson = string_to_yojson
let s3_prefix_to_yojson = string_to_yojson

let labels_s3_input_configuration_to_yojson (x : labels_s3_input_configuration) =
  assoc_to_yojson
    [
      ("Prefix", option_to_yojson s3_prefix_to_yojson x.prefix);
      ("Bucket", Some (s3_bucket_to_yojson x.bucket));
    ]

let label_group_name_to_yojson = string_to_yojson

let labels_input_configuration_to_yojson (x : labels_input_configuration) =
  assoc_to_yojson
    [
      ("LabelGroupName", option_to_yojson label_group_name_to_yojson x.label_group_name);
      ( "S3InputConfiguration",
        option_to_yojson labels_s3_input_configuration_to_yojson x.s3_input_configuration );
    ]

let iam_role_arn_to_yojson = string_to_yojson

let model_diagnostics_s3_output_configuration_to_yojson
    (x : model_diagnostics_s3_output_configuration) =
  assoc_to_yojson
    [
      ("Prefix", option_to_yojson s3_prefix_to_yojson x.prefix);
      ("Bucket", Some (s3_bucket_to_yojson x.bucket));
    ]

let name_or_arn_to_yojson = string_to_yojson

let model_diagnostics_output_configuration_to_yojson (x : model_diagnostics_output_configuration) =
  assoc_to_yojson
    [
      ("KmsKeyId", option_to_yojson name_or_arn_to_yojson x.kms_key_id);
      ( "S3OutputConfiguration",
        Some (model_diagnostics_s3_output_configuration_to_yojson x.s3_output_configuration) );
    ]

let update_model_request_to_yojson (x : update_model_request) =
  assoc_to_yojson
    [
      ( "ModelDiagnosticsOutputConfiguration",
        option_to_yojson model_diagnostics_output_configuration_to_yojson
          x.model_diagnostics_output_configuration );
      ("RoleArn", option_to_yojson iam_role_arn_to_yojson x.role_arn);
      ( "LabelsInputConfiguration",
        option_to_yojson labels_input_configuration_to_yojson x.labels_input_configuration );
      ("ModelName", Some (model_name_to_yojson x.model_name));
    ]

let fault_code_to_yojson = string_to_yojson
let fault_codes_to_yojson tree = list_to_yojson fault_code_to_yojson tree

let update_label_group_request_to_yojson (x : update_label_group_request) =
  assoc_to_yojson
    [
      ("FaultCodes", option_to_yojson fault_codes_to_yojson x.fault_codes);
      ("LabelGroupName", Some (label_group_name_to_yojson x.label_group_name));
    ]

let inference_scheduler_identifier_to_yojson = string_to_yojson
let data_delay_offset_in_minutes_to_yojson = long_to_yojson

let data_upload_frequency_to_yojson (x : data_upload_frequency) =
  match x with
  | PT1H -> `String "PT1H"
  | PT30M -> `String "PT30M"
  | PT15M -> `String "PT15M"
  | PT10M -> `String "PT10M"
  | PT5M -> `String "PT5M"
  | Unknown_value v -> `String v

let inference_s3_input_configuration_to_yojson (x : inference_s3_input_configuration) =
  assoc_to_yojson
    [
      ("Prefix", option_to_yojson s3_prefix_to_yojson x.prefix);
      ("Bucket", Some (s3_bucket_to_yojson x.bucket));
    ]

let time_zone_offset_to_yojson = string_to_yojson
let file_name_timestamp_format_to_yojson = string_to_yojson
let component_timestamp_delimiter_to_yojson = string_to_yojson

let inference_input_name_configuration_to_yojson (x : inference_input_name_configuration) =
  assoc_to_yojson
    [
      ( "ComponentTimestampDelimiter",
        option_to_yojson component_timestamp_delimiter_to_yojson x.component_timestamp_delimiter );
      ("TimestampFormat", option_to_yojson file_name_timestamp_format_to_yojson x.timestamp_format);
    ]

let inference_input_configuration_to_yojson (x : inference_input_configuration) =
  assoc_to_yojson
    [
      ( "InferenceInputNameConfiguration",
        option_to_yojson inference_input_name_configuration_to_yojson
          x.inference_input_name_configuration );
      ("InputTimeZoneOffset", option_to_yojson time_zone_offset_to_yojson x.input_time_zone_offset);
      ( "S3InputConfiguration",
        option_to_yojson inference_s3_input_configuration_to_yojson x.s3_input_configuration );
    ]

let inference_s3_output_configuration_to_yojson (x : inference_s3_output_configuration) =
  assoc_to_yojson
    [
      ("Prefix", option_to_yojson s3_prefix_to_yojson x.prefix);
      ("Bucket", Some (s3_bucket_to_yojson x.bucket));
    ]

let inference_output_configuration_to_yojson (x : inference_output_configuration) =
  assoc_to_yojson
    [
      ("KmsKeyId", option_to_yojson name_or_arn_to_yojson x.kms_key_id);
      ( "S3OutputConfiguration",
        Some (inference_s3_output_configuration_to_yojson x.s3_output_configuration) );
    ]

let update_inference_scheduler_request_to_yojson (x : update_inference_scheduler_request) =
  assoc_to_yojson
    [
      ("RoleArn", option_to_yojson iam_role_arn_to_yojson x.role_arn);
      ( "DataOutputConfiguration",
        option_to_yojson inference_output_configuration_to_yojson x.data_output_configuration );
      ( "DataInputConfiguration",
        option_to_yojson inference_input_configuration_to_yojson x.data_input_configuration );
      ( "DataUploadFrequency",
        option_to_yojson data_upload_frequency_to_yojson x.data_upload_frequency );
      ( "DataDelayOffsetInMinutes",
        option_to_yojson data_delay_offset_in_minutes_to_yojson x.data_delay_offset_in_minutes );
      ( "InferenceSchedulerName",
        Some (inference_scheduler_identifier_to_yojson x.inference_scheduler_name) );
    ]

let model_version_to_yojson = long_to_yojson
let model_version_arn_to_yojson = string_to_yojson

let update_active_model_version_request_to_yojson (x : update_active_model_version_request) =
  assoc_to_yojson
    [
      ("ModelVersion", Some (model_version_to_yojson x.model_version));
      ("ModelName", Some (model_name_to_yojson x.model_name));
    ]

let amazon_resource_arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (amazon_resource_arn_to_yojson x.resource_arn));
    ]

let target_sampling_rate_to_yojson (x : target_sampling_rate) =
  match x with
  | PT1H -> `String "PT1H"
  | PT30M -> `String "PT30M"
  | PT15M -> `String "PT15M"
  | PT10M -> `String "PT10M"
  | PT5M -> `String "PT5M"
  | PT1M -> `String "PT1M"
  | PT30S -> `String "PT30S"
  | PT15S -> `String "PT15S"
  | PT10S -> `String "PT10S"
  | PT5S -> `String "PT5S"
  | PT1S -> `String "PT1S"
  | Unknown_value v -> `String v

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceArn", Some (amazon_resource_arn_to_yojson x.resource_arn));
    ]

let synthesized_json_inline_data_schema_to_yojson = string_to_yojson

let retraining_scheduler_status_to_yojson (x : retraining_scheduler_status) =
  match x with
  | STOPPED -> `String "STOPPED"
  | STOPPING -> `String "STOPPING"
  | RUNNING -> `String "RUNNING"
  | PENDING -> `String "PENDING"
  | Unknown_value v -> `String v

let stop_retraining_scheduler_request_to_yojson (x : stop_retraining_scheduler_request) =
  assoc_to_yojson [ ("ModelName", Some (model_name_to_yojson x.model_name)) ]

let inference_scheduler_name_to_yojson = string_to_yojson

let inference_scheduler_status_to_yojson (x : inference_scheduler_status) =
  match x with
  | STOPPED -> `String "STOPPED"
  | STOPPING -> `String "STOPPING"
  | RUNNING -> `String "RUNNING"
  | PENDING -> `String "PENDING"
  | Unknown_value v -> `String v

let stop_inference_scheduler_request_to_yojson (x : stop_inference_scheduler_request) =
  assoc_to_yojson
    [
      ( "InferenceSchedulerName",
        Some (inference_scheduler_identifier_to_yojson x.inference_scheduler_name) );
    ]

let start_retraining_scheduler_request_to_yojson (x : start_retraining_scheduler_request) =
  assoc_to_yojson [ ("ModelName", Some (model_name_to_yojson x.model_name)) ]

let start_inference_scheduler_request_to_yojson (x : start_inference_scheduler_request) =
  assoc_to_yojson
    [
      ( "InferenceSchedulerName",
        Some (inference_scheduler_identifier_to_yojson x.inference_scheduler_name) );
    ]

let ingestion_job_id_to_yojson = string_to_yojson

let ingestion_job_status_to_yojson (x : ingestion_job_status) =
  match x with
  | IMPORT_IN_PROGRESS -> `String "IMPORT_IN_PROGRESS"
  | FAILED -> `String "FAILED"
  | SUCCESS -> `String "SUCCESS"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | Unknown_value v -> `String v

let dataset_identifier_to_yojson = string_to_yojson
let key_pattern_to_yojson = string_to_yojson

let ingestion_s3_input_configuration_to_yojson (x : ingestion_s3_input_configuration) =
  assoc_to_yojson
    [
      ("KeyPattern", option_to_yojson key_pattern_to_yojson x.key_pattern);
      ("Prefix", option_to_yojson s3_prefix_to_yojson x.prefix);
      ("Bucket", Some (s3_bucket_to_yojson x.bucket));
    ]

let ingestion_input_configuration_to_yojson (x : ingestion_input_configuration) =
  assoc_to_yojson
    [
      ( "S3InputConfiguration",
        Some (ingestion_s3_input_configuration_to_yojson x.s3_input_configuration) );
    ]

let idempotence_token_to_yojson = string_to_yojson

let start_data_ingestion_job_request_to_yojson (x : start_data_ingestion_job_request) =
  assoc_to_yojson
    [
      ("ClientToken", Some (idempotence_token_to_yojson x.client_token));
      ("RoleArn", Some (iam_role_arn_to_yojson x.role_arn));
      ( "IngestionInputConfiguration",
        Some (ingestion_input_configuration_to_yojson x.ingestion_input_configuration) );
      ("DatasetName", Some (dataset_identifier_to_yojson x.dataset_name));
    ]

let resource_arn_to_yojson = string_to_yojson
let policy_revision_id_to_yojson = string_to_yojson
let policy_to_yojson = string_to_yojson

let put_resource_policy_request_to_yojson (x : put_resource_policy_request) =
  assoc_to_yojson
    [
      ("ClientToken", Some (idempotence_token_to_yojson x.client_token));
      ("PolicyRevisionId", option_to_yojson policy_revision_id_to_yojson x.policy_revision_id);
      ("ResourcePolicy", Some (policy_to_yojson x.resource_policy));
      ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let off_condition_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson

let model_version_status_to_yojson (x : model_version_status) =
  match x with
  | CANCELED -> `String "CANCELED"
  | IMPORT_IN_PROGRESS -> `String "IMPORT_IN_PROGRESS"
  | FAILED -> `String "FAILED"
  | SUCCESS -> `String "SUCCESS"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | Unknown_value v -> `String v

let model_version_source_type_to_yojson (x : model_version_source_type) =
  match x with
  | IMPORT -> `String "IMPORT"
  | RETRAINING -> `String "RETRAINING"
  | TRAINING -> `String "TRAINING"
  | Unknown_value v -> `String v

let dataset_name_to_yojson = string_to_yojson
let dataset_arn_to_yojson = string_to_yojson

let model_status_to_yojson (x : model_status) =
  match x with
  | IMPORT_IN_PROGRESS -> `String "IMPORT_IN_PROGRESS"
  | FAILED -> `String "FAILED"
  | SUCCESS -> `String "SUCCESS"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | Unknown_value v -> `String v

let max_results_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (amazon_resource_arn_to_yojson x.resource_arn)) ]

let list_sensor_statistics_request_to_yojson (x : list_sensor_statistics_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("IngestionJobId", option_to_yojson ingestion_job_id_to_yojson x.ingestion_job_id);
      ("DatasetName", Some (dataset_name_to_yojson x.dataset_name));
    ]

let list_retraining_schedulers_request_to_yojson (x : list_retraining_schedulers_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Status", option_to_yojson retraining_scheduler_status_to_yojson x.status);
      ("ModelNameBeginsWith", option_to_yojson model_name_to_yojson x.model_name_begins_with);
    ]

let list_models_request_to_yojson (x : list_models_request) =
  assoc_to_yojson
    [
      ("DatasetNameBeginsWith", option_to_yojson dataset_name_to_yojson x.dataset_name_begins_with);
      ("ModelNameBeginsWith", option_to_yojson model_name_to_yojson x.model_name_begins_with);
      ("Status", option_to_yojson model_status_to_yojson x.status);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_model_versions_request_to_yojson (x : list_model_versions_request) =
  assoc_to_yojson
    [
      ("MinModelVersion", option_to_yojson model_version_to_yojson x.min_model_version);
      ("MaxModelVersion", option_to_yojson model_version_to_yojson x.max_model_version);
      ("CreatedAtStartTime", option_to_yojson timestamp_to_yojson x.created_at_start_time);
      ("CreatedAtEndTime", option_to_yojson timestamp_to_yojson x.created_at_end_time);
      ("SourceType", option_to_yojson model_version_source_type_to_yojson x.source_type);
      ("Status", option_to_yojson model_version_status_to_yojson x.status);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ModelName", Some (model_name_to_yojson x.model_name));
    ]

let label_id_to_yojson = string_to_yojson

let label_rating_to_yojson (x : label_rating) =
  match x with
  | NEUTRAL -> `String "NEUTRAL"
  | NO_ANOMALY -> `String "NO_ANOMALY"
  | ANOMALY -> `String "ANOMALY"
  | Unknown_value v -> `String v

let equipment_to_yojson = string_to_yojson

let list_labels_request_to_yojson (x : list_labels_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Equipment", option_to_yojson equipment_to_yojson x.equipment);
      ("FaultCode", option_to_yojson fault_code_to_yojson x.fault_code);
      ("IntervalEndTime", option_to_yojson timestamp_to_yojson x.interval_end_time);
      ("IntervalStartTime", option_to_yojson timestamp_to_yojson x.interval_start_time);
      ("LabelGroupName", Some (label_group_name_to_yojson x.label_group_name));
    ]

let list_label_groups_request_to_yojson (x : list_label_groups_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "LabelGroupNameBeginsWith",
        option_to_yojson label_group_name_to_yojson x.label_group_name_begins_with );
    ]

let list_inference_schedulers_request_to_yojson (x : list_inference_schedulers_request) =
  assoc_to_yojson
    [
      ("Status", option_to_yojson inference_scheduler_status_to_yojson x.status);
      ("ModelName", option_to_yojson model_name_to_yojson x.model_name);
      ( "InferenceSchedulerNameBeginsWith",
        option_to_yojson inference_scheduler_identifier_to_yojson
          x.inference_scheduler_name_begins_with );
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let inference_execution_status_to_yojson (x : inference_execution_status) =
  match x with
  | FAILED -> `String "FAILED"
  | SUCCESS -> `String "SUCCESS"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | Unknown_value v -> `String v

let list_inference_executions_request_to_yojson (x : list_inference_executions_request) =
  assoc_to_yojson
    [
      ("Status", option_to_yojson inference_execution_status_to_yojson x.status);
      ("DataEndTimeBefore", option_to_yojson timestamp_to_yojson x.data_end_time_before);
      ("DataStartTimeAfter", option_to_yojson timestamp_to_yojson x.data_start_time_after);
      ( "InferenceSchedulerName",
        Some (inference_scheduler_identifier_to_yojson x.inference_scheduler_name) );
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_inference_events_request_to_yojson (x : list_inference_events_request) =
  assoc_to_yojson
    [
      ("IntervalEndTime", Some (timestamp_to_yojson x.interval_end_time));
      ("IntervalStartTime", Some (timestamp_to_yojson x.interval_start_time));
      ( "InferenceSchedulerName",
        Some (inference_scheduler_identifier_to_yojson x.inference_scheduler_name) );
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_datasets_request_to_yojson (x : list_datasets_request) =
  assoc_to_yojson
    [
      ("DatasetNameBeginsWith", option_to_yojson dataset_name_to_yojson x.dataset_name_begins_with);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_data_ingestion_jobs_request_to_yojson (x : list_data_ingestion_jobs_request) =
  assoc_to_yojson
    [
      ("Status", option_to_yojson ingestion_job_status_to_yojson x.status);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("DatasetName", option_to_yojson dataset_name_to_yojson x.dataset_name);
    ]

let inference_data_import_strategy_to_yojson (x : inference_data_import_strategy) =
  match x with
  | OVERWRITE -> `String "OVERWRITE"
  | ADD_WHEN_EMPTY -> `String "ADD_WHEN_EMPTY"
  | NO_IMPORT -> `String "NO_IMPORT"
  | Unknown_value v -> `String v

let import_model_version_request_to_yojson (x : import_model_version_request) =
  assoc_to_yojson
    [
      ( "InferenceDataImportStrategy",
        option_to_yojson inference_data_import_strategy_to_yojson x.inference_data_import_strategy
      );
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ServerSideKmsKeyId", option_to_yojson name_or_arn_to_yojson x.server_side_kms_key_id);
      ("RoleArn", option_to_yojson iam_role_arn_to_yojson x.role_arn);
      ("ClientToken", Some (idempotence_token_to_yojson x.client_token));
      ( "LabelsInputConfiguration",
        option_to_yojson labels_input_configuration_to_yojson x.labels_input_configuration );
      ("DatasetName", Some (dataset_identifier_to_yojson x.dataset_name));
      ("ModelName", option_to_yojson model_name_to_yojson x.model_name);
      ("SourceModelVersionArn", Some (model_version_arn_to_yojson x.source_model_version_arn));
    ]

let import_dataset_request_to_yojson (x : import_dataset_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ServerSideKmsKeyId", option_to_yojson name_or_arn_to_yojson x.server_side_kms_key_id);
      ("ClientToken", Some (idempotence_token_to_yojson x.client_token));
      ("DatasetName", option_to_yojson dataset_name_to_yojson x.dataset_name);
      ("SourceDatasetArn", Some (dataset_arn_to_yojson x.source_dataset_arn));
    ]

let describe_retraining_scheduler_request_to_yojson (x : describe_retraining_scheduler_request) =
  assoc_to_yojson [ ("ModelName", Some (model_name_to_yojson x.model_name)) ]

let describe_resource_policy_request_to_yojson (x : describe_resource_policy_request) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let data_pre_processing_configuration_to_yojson (x : data_pre_processing_configuration) =
  assoc_to_yojson
    [
      ("TargetSamplingRate", option_to_yojson target_sampling_rate_to_yojson x.target_sampling_rate);
    ]

let describe_model_version_request_to_yojson (x : describe_model_version_request) =
  assoc_to_yojson
    [
      ("ModelVersion", Some (model_version_to_yojson x.model_version));
      ("ModelName", Some (model_name_to_yojson x.model_name));
    ]

let describe_model_request_to_yojson (x : describe_model_request) =
  assoc_to_yojson [ ("ModelName", Some (model_name_to_yojson x.model_name)) ]

let comments_to_yojson = string_to_yojson

let describe_label_request_to_yojson (x : describe_label_request) =
  assoc_to_yojson
    [
      ("LabelId", Some (label_id_to_yojson x.label_id));
      ("LabelGroupName", Some (label_group_name_to_yojson x.label_group_name));
    ]

let describe_label_group_request_to_yojson (x : describe_label_group_request) =
  assoc_to_yojson [ ("LabelGroupName", Some (label_group_name_to_yojson x.label_group_name)) ]

let describe_inference_scheduler_request_to_yojson (x : describe_inference_scheduler_request) =
  assoc_to_yojson
    [
      ( "InferenceSchedulerName",
        Some (inference_scheduler_identifier_to_yojson x.inference_scheduler_name) );
    ]

let describe_dataset_request_to_yojson (x : describe_dataset_request) =
  assoc_to_yojson [ ("DatasetName", Some (dataset_identifier_to_yojson x.dataset_name)) ]

let describe_data_ingestion_job_request_to_yojson (x : describe_data_ingestion_job_request) =
  assoc_to_yojson [ ("JobId", Some (ingestion_job_id_to_yojson x.job_id)) ]

let delete_retraining_scheduler_request_to_yojson (x : delete_retraining_scheduler_request) =
  assoc_to_yojson [ ("ModelName", Some (model_name_to_yojson x.model_name)) ]

let delete_resource_policy_request_to_yojson (x : delete_resource_policy_request) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let delete_model_request_to_yojson (x : delete_model_request) =
  assoc_to_yojson [ ("ModelName", Some (model_name_to_yojson x.model_name)) ]

let delete_label_request_to_yojson (x : delete_label_request) =
  assoc_to_yojson
    [
      ("LabelId", Some (label_id_to_yojson x.label_id));
      ("LabelGroupName", Some (label_group_name_to_yojson x.label_group_name));
    ]

let delete_label_group_request_to_yojson (x : delete_label_group_request) =
  assoc_to_yojson [ ("LabelGroupName", Some (label_group_name_to_yojson x.label_group_name)) ]

let delete_inference_scheduler_request_to_yojson (x : delete_inference_scheduler_request) =
  assoc_to_yojson
    [
      ( "InferenceSchedulerName",
        Some (inference_scheduler_identifier_to_yojson x.inference_scheduler_name) );
    ]

let delete_dataset_request_to_yojson (x : delete_dataset_request) =
  assoc_to_yojson [ ("DatasetName", Some (dataset_identifier_to_yojson x.dataset_name)) ]

let dataset_schema_to_yojson (x : dataset_schema) =
  assoc_to_yojson
    [
      ( "InlineDataSchema",
        option_to_yojson synthesized_json_inline_data_schema_to_yojson x.inline_data_schema );
    ]

let create_retraining_scheduler_request_to_yojson (x : create_retraining_scheduler_request) =
  assoc_to_yojson
    [
      ("ClientToken", Some (idempotence_token_to_yojson x.client_token));
      ("PromoteMode", option_to_yojson model_promote_mode_to_yojson x.promote_mode);
      ("LookbackWindow", Some (lookback_window_to_yojson x.lookback_window));
      ("RetrainingFrequency", Some (retraining_frequency_to_yojson x.retraining_frequency));
      ("RetrainingStartDate", option_to_yojson timestamp_to_yojson x.retraining_start_date);
      ("ModelName", Some (model_name_to_yojson x.model_name));
    ]

let create_model_request_to_yojson (x : create_model_request) =
  assoc_to_yojson
    [
      ( "ModelDiagnosticsOutputConfiguration",
        option_to_yojson model_diagnostics_output_configuration_to_yojson
          x.model_diagnostics_output_configuration );
      ("OffCondition", option_to_yojson off_condition_to_yojson x.off_condition);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ServerSideKmsKeyId", option_to_yojson name_or_arn_to_yojson x.server_side_kms_key_id);
      ( "DataPreProcessingConfiguration",
        option_to_yojson data_pre_processing_configuration_to_yojson
          x.data_pre_processing_configuration );
      ("RoleArn", option_to_yojson iam_role_arn_to_yojson x.role_arn);
      ("EvaluationDataEndTime", option_to_yojson timestamp_to_yojson x.evaluation_data_end_time);
      ("EvaluationDataStartTime", option_to_yojson timestamp_to_yojson x.evaluation_data_start_time);
      ("TrainingDataEndTime", option_to_yojson timestamp_to_yojson x.training_data_end_time);
      ("TrainingDataStartTime", option_to_yojson timestamp_to_yojson x.training_data_start_time);
      ("ClientToken", Some (idempotence_token_to_yojson x.client_token));
      ( "LabelsInputConfiguration",
        option_to_yojson labels_input_configuration_to_yojson x.labels_input_configuration );
      ("DatasetSchema", option_to_yojson dataset_schema_to_yojson x.dataset_schema);
      ("DatasetName", Some (dataset_identifier_to_yojson x.dataset_name));
      ("ModelName", Some (model_name_to_yojson x.model_name));
    ]

let create_label_request_to_yojson (x : create_label_request) =
  assoc_to_yojson
    [
      ("ClientToken", Some (idempotence_token_to_yojson x.client_token));
      ("Equipment", option_to_yojson equipment_to_yojson x.equipment);
      ("Notes", option_to_yojson comments_to_yojson x.notes);
      ("FaultCode", option_to_yojson fault_code_to_yojson x.fault_code);
      ("Rating", Some (label_rating_to_yojson x.rating));
      ("EndTime", Some (timestamp_to_yojson x.end_time));
      ("StartTime", Some (timestamp_to_yojson x.start_time));
      ("LabelGroupName", Some (label_group_name_to_yojson x.label_group_name));
    ]

let create_label_group_request_to_yojson (x : create_label_group_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ClientToken", Some (idempotence_token_to_yojson x.client_token));
      ("FaultCodes", option_to_yojson fault_codes_to_yojson x.fault_codes);
      ("LabelGroupName", Some (label_group_name_to_yojson x.label_group_name));
    ]

let create_inference_scheduler_request_to_yojson (x : create_inference_scheduler_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ClientToken", Some (idempotence_token_to_yojson x.client_token));
      ("ServerSideKmsKeyId", option_to_yojson name_or_arn_to_yojson x.server_side_kms_key_id);
      ("RoleArn", Some (iam_role_arn_to_yojson x.role_arn));
      ( "DataOutputConfiguration",
        Some (inference_output_configuration_to_yojson x.data_output_configuration) );
      ( "DataInputConfiguration",
        Some (inference_input_configuration_to_yojson x.data_input_configuration) );
      ("DataUploadFrequency", Some (data_upload_frequency_to_yojson x.data_upload_frequency));
      ( "DataDelayOffsetInMinutes",
        option_to_yojson data_delay_offset_in_minutes_to_yojson x.data_delay_offset_in_minutes );
      ( "InferenceSchedulerName",
        Some (inference_scheduler_name_to_yojson x.inference_scheduler_name) );
      ("ModelName", Some (model_name_to_yojson x.model_name));
    ]

let create_dataset_request_to_yojson (x : create_dataset_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ClientToken", Some (idempotence_token_to_yojson x.client_token));
      ("ServerSideKmsKeyId", option_to_yojson name_or_arn_to_yojson x.server_side_kms_key_id);
      ("DatasetSchema", option_to_yojson dataset_schema_to_yojson x.dataset_schema);
      ("DatasetName", Some (dataset_name_to_yojson x.dataset_name));
    ]
