open Smaws_Lib.Json.SerializeHelpers
open Types

let version_weight_to_yojson = int_to_yojson
let version_description_to_yojson = string_to_yojson

let validate_state_machine_definition_severity_to_yojson
    (x : validate_state_machine_definition_severity) =
  match x with
  | WARNING -> `String "WARNING"
  | ERROR -> `String "ERROR"
  | Unknown_value v -> `String v

let validate_state_machine_definition_max_result_to_yojson = int_to_yojson
let definition_to_yojson = string_to_yojson

let state_machine_type_to_yojson (x : state_machine_type) =
  match x with
  | EXPRESS -> `String "EXPRESS"
  | STANDARD -> `String "STANDARD"
  | Unknown_value v -> `String v

let validate_state_machine_definition_input_to_yojson (x : validate_state_machine_definition_input)
    =
  assoc_to_yojson
    [
      ( "maxResults",
        option_to_yojson validate_state_machine_definition_max_result_to_yojson x.max_results );
      ("severity", option_to_yojson validate_state_machine_definition_severity_to_yojson x.severity);
      ("type", option_to_yojson state_machine_type_to_yojson x.type_);
      ("definition", Some (definition_to_yojson x.definition));
    ]

let revision_id_to_yojson = string_to_yojson
let arn_to_yojson = string_to_yojson

let log_level_to_yojson (x : log_level) =
  match x with
  | OFF -> `String "OFF"
  | FATAL -> `String "FATAL"
  | ERROR -> `String "ERROR"
  | ALL -> `String "ALL"
  | Unknown_value v -> `String v

let include_execution_data_to_yojson = bool_to_yojson

let cloud_watch_logs_log_group_to_yojson (x : cloud_watch_logs_log_group) =
  assoc_to_yojson [ ("logGroupArn", option_to_yojson arn_to_yojson x.log_group_arn) ]

let log_destination_to_yojson (x : log_destination) =
  assoc_to_yojson
    [
      ( "cloudWatchLogsLogGroup",
        option_to_yojson cloud_watch_logs_log_group_to_yojson x.cloud_watch_logs_log_group );
    ]

let log_destination_list_to_yojson tree = list_to_yojson log_destination_to_yojson tree

let logging_configuration_to_yojson (x : logging_configuration) =
  assoc_to_yojson
    [
      ("destinations", option_to_yojson log_destination_list_to_yojson x.destinations);
      ( "includeExecutionData",
        option_to_yojson include_execution_data_to_yojson x.include_execution_data );
      ("level", option_to_yojson log_level_to_yojson x.level);
    ]

let enabled_to_yojson = bool_to_yojson

let tracing_configuration_to_yojson (x : tracing_configuration) =
  assoc_to_yojson [ ("enabled", option_to_yojson enabled_to_yojson x.enabled) ]

let publish_to_yojson = bool_to_yojson
let kms_key_id_to_yojson = string_to_yojson
let kms_data_key_reuse_period_seconds_to_yojson = int_to_yojson

let encryption_type_to_yojson (x : encryption_type) =
  match x with
  | CUSTOMER_MANAGED_KMS_KEY -> `String "CUSTOMER_MANAGED_KMS_KEY"
  | AWS_OWNED_KEY -> `String "AWS_OWNED_KEY"
  | Unknown_value v -> `String v

let encryption_configuration_to_yojson (x : encryption_configuration) =
  assoc_to_yojson
    [
      ("type", Some (encryption_type_to_yojson x.type_));
      ( "kmsDataKeyReusePeriodSeconds",
        option_to_yojson kms_data_key_reuse_period_seconds_to_yojson
          x.kms_data_key_reuse_period_seconds );
      ("kmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
    ]

let update_state_machine_input_to_yojson (x : update_state_machine_input) =
  assoc_to_yojson
    [
      ( "encryptionConfiguration",
        option_to_yojson encryption_configuration_to_yojson x.encryption_configuration );
      ("versionDescription", option_to_yojson version_description_to_yojson x.version_description);
      ("publish", option_to_yojson publish_to_yojson x.publish);
      ( "tracingConfiguration",
        option_to_yojson tracing_configuration_to_yojson x.tracing_configuration );
      ( "loggingConfiguration",
        option_to_yojson logging_configuration_to_yojson x.logging_configuration );
      ("roleArn", option_to_yojson arn_to_yojson x.role_arn);
      ("definition", option_to_yojson definition_to_yojson x.definition);
      ("stateMachineArn", Some (arn_to_yojson x.state_machine_arn));
    ]

let alias_description_to_yojson = string_to_yojson

let routing_configuration_list_item_to_yojson (x : routing_configuration_list_item) =
  assoc_to_yojson
    [
      ("weight", Some (version_weight_to_yojson x.weight));
      ("stateMachineVersionArn", Some (arn_to_yojson x.state_machine_version_arn));
    ]

let routing_configuration_list_to_yojson tree =
  list_to_yojson routing_configuration_list_item_to_yojson tree

let update_state_machine_alias_input_to_yojson (x : update_state_machine_alias_input) =
  assoc_to_yojson
    [
      ( "routingConfiguration",
        option_to_yojson routing_configuration_list_to_yojson x.routing_configuration );
      ("description", option_to_yojson alias_description_to_yojson x.description);
      ("stateMachineAliasArn", Some (arn_to_yojson x.state_machine_alias_arn));
    ]

let long_arn_to_yojson = string_to_yojson
let max_concurrency_to_yojson = int_to_yojson
let tolerated_failure_percentage_to_yojson = float_to_yojson
let tolerated_failure_count_to_yojson = long_to_yojson

let update_map_run_input_to_yojson (x : update_map_run_input) =
  assoc_to_yojson
    [
      ( "toleratedFailureCount",
        option_to_yojson tolerated_failure_count_to_yojson x.tolerated_failure_count );
      ( "toleratedFailurePercentage",
        option_to_yojson tolerated_failure_percentage_to_yojson x.tolerated_failure_percentage );
      ("maxConcurrency", option_to_yojson max_concurrency_to_yojson x.max_concurrency);
      ("mapRunArn", Some (long_arn_to_yojson x.map_run_arn));
    ]

let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let trace_header_to_yojson = string_to_yojson
let test_state_state_name_to_yojson = string_to_yojson
let sensitive_data_to_yojson = string_to_yojson
let sensitive_error_to_yojson = string_to_yojson
let sensitive_cause_to_yojson = string_to_yojson

let inspection_level_to_yojson (x : inspection_level) =
  match x with
  | TRACE -> `String "TRACE"
  | DEBUG -> `String "DEBUG"
  | INFO -> `String "INFO"
  | Unknown_value v -> `String v

let reveal_secrets_to_yojson = bool_to_yojson

let mock_error_output_to_yojson (x : mock_error_output) =
  assoc_to_yojson
    [
      ("cause", option_to_yojson sensitive_cause_to_yojson x.cause);
      ("error", option_to_yojson sensitive_error_to_yojson x.error);
    ]

let mock_response_validation_mode_to_yojson (x : mock_response_validation_mode) =
  match x with
  | NONE -> `String "NONE"
  | PRESENT -> `String "PRESENT"
  | STRICT -> `String "STRICT"
  | Unknown_value v -> `String v

let mock_input_to_yojson (x : mock_input) =
  assoc_to_yojson
    [
      ( "fieldValidationMode",
        option_to_yojson mock_response_validation_mode_to_yojson x.field_validation_mode );
      ("errorOutput", option_to_yojson mock_error_output_to_yojson x.error_output);
      ("result", option_to_yojson sensitive_data_to_yojson x.result_);
    ]

let retrier_retry_count_to_yojson = int_to_yojson
let map_iteration_failure_count_to_yojson = int_to_yojson

let test_state_configuration_to_yojson (x : test_state_configuration) =
  assoc_to_yojson
    [
      ("mapItemReaderData", option_to_yojson sensitive_data_to_yojson x.map_item_reader_data);
      ( "mapIterationFailureCount",
        option_to_yojson map_iteration_failure_count_to_yojson x.map_iteration_failure_count );
      ( "errorCausedByState",
        option_to_yojson test_state_state_name_to_yojson x.error_caused_by_state );
      ("retrierRetryCount", option_to_yojson retrier_retry_count_to_yojson x.retrier_retry_count);
    ]

let test_state_input_to_yojson (x : test_state_input) =
  assoc_to_yojson
    [
      ( "stateConfiguration",
        option_to_yojson test_state_configuration_to_yojson x.state_configuration );
      ("context", option_to_yojson sensitive_data_to_yojson x.context);
      ("mock", option_to_yojson mock_input_to_yojson x.mock);
      ("stateName", option_to_yojson test_state_state_name_to_yojson x.state_name);
      ("variables", option_to_yojson sensitive_data_to_yojson x.variables);
      ("revealSecrets", option_to_yojson reveal_secrets_to_yojson x.reveal_secrets);
      ("inspectionLevel", option_to_yojson inspection_level_to_yojson x.inspection_level);
      ("input", option_to_yojson sensitive_data_to_yojson x.input);
      ("roleArn", option_to_yojson arn_to_yojson x.role_arn);
      ("definition", Some (definition_to_yojson x.definition));
    ]

let task_token_to_yojson = string_to_yojson
let name_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("value", option_to_yojson tag_value_to_yojson x.value);
      ("key", option_to_yojson tag_key_to_yojson x.key);
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let stop_execution_input_to_yojson (x : stop_execution_input) =
  assoc_to_yojson
    [
      ("cause", option_to_yojson sensitive_cause_to_yojson x.cause);
      ("error", option_to_yojson sensitive_error_to_yojson x.error);
      ("executionArn", Some (arn_to_yojson x.execution_arn));
    ]

let included_data_to_yojson (x : included_data) =
  match x with
  | METADATA_ONLY -> `String "METADATA_ONLY"
  | ALL_DATA -> `String "ALL_DATA"
  | Unknown_value v -> `String v

let start_sync_execution_input_to_yojson (x : start_sync_execution_input) =
  assoc_to_yojson
    [
      ("includedData", option_to_yojson included_data_to_yojson x.included_data);
      ("traceHeader", option_to_yojson trace_header_to_yojson x.trace_header);
      ("input", option_to_yojson sensitive_data_to_yojson x.input);
      ("name", option_to_yojson name_to_yojson x.name);
      ("stateMachineArn", Some (arn_to_yojson x.state_machine_arn));
    ]

let start_execution_input_to_yojson (x : start_execution_input) =
  assoc_to_yojson
    [
      ("traceHeader", option_to_yojson trace_header_to_yojson x.trace_header);
      ("input", option_to_yojson sensitive_data_to_yojson x.input);
      ("name", option_to_yojson name_to_yojson x.name);
      ("stateMachineArn", Some (arn_to_yojson x.state_machine_arn));
    ]

let send_task_success_input_to_yojson (x : send_task_success_input) =
  assoc_to_yojson
    [
      ("output", Some (sensitive_data_to_yojson x.output));
      ("taskToken", Some (task_token_to_yojson x.task_token));
    ]

let send_task_heartbeat_input_to_yojson (x : send_task_heartbeat_input) =
  assoc_to_yojson [ ("taskToken", Some (task_token_to_yojson x.task_token)) ]

let send_task_failure_input_to_yojson (x : send_task_failure_input) =
  assoc_to_yojson
    [
      ("cause", option_to_yojson sensitive_cause_to_yojson x.cause);
      ("error", option_to_yojson sensitive_error_to_yojson x.error);
      ("taskToken", Some (task_token_to_yojson x.task_token));
    ]

let reverse_order_to_yojson = bool_to_yojson
let client_token_to_yojson = string_to_yojson

let redrive_execution_input_to_yojson (x : redrive_execution_input) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("executionArn", Some (arn_to_yojson x.execution_arn));
    ]

let publish_state_machine_version_input_to_yojson (x : publish_state_machine_version_input) =
  assoc_to_yojson
    [
      ("description", option_to_yojson version_description_to_yojson x.description);
      ("revisionId", option_to_yojson revision_id_to_yojson x.revision_id);
      ("stateMachineArn", Some (arn_to_yojson x.state_machine_arn));
    ]

let page_token_to_yojson = string_to_yojson
let page_size_to_yojson = int_to_yojson

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson [ ("resourceArn", Some (arn_to_yojson x.resource_arn)) ]

let list_state_machines_input_to_yojson (x : list_state_machines_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson page_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson page_size_to_yojson x.max_results);
    ]

let list_state_machine_versions_input_to_yojson (x : list_state_machine_versions_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("nextToken", option_to_yojson page_token_to_yojson x.next_token);
      ("stateMachineArn", Some (arn_to_yojson x.state_machine_arn));
    ]

let list_state_machine_aliases_input_to_yojson (x : list_state_machine_aliases_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("nextToken", option_to_yojson page_token_to_yojson x.next_token);
      ("stateMachineArn", Some (arn_to_yojson x.state_machine_arn));
    ]

let list_map_runs_input_to_yojson (x : list_map_runs_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson page_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("executionArn", Some (arn_to_yojson x.execution_arn));
    ]

let list_executions_page_token_to_yojson = string_to_yojson

let execution_status_to_yojson (x : execution_status) =
  match x with
  | PENDING_REDRIVE -> `String "PENDING_REDRIVE"
  | ABORTED -> `String "ABORTED"
  | TIMED_OUT -> `String "TIMED_OUT"
  | FAILED -> `String "FAILED"
  | SUCCEEDED -> `String "SUCCEEDED"
  | RUNNING -> `String "RUNNING"
  | Unknown_value v -> `String v

let execution_redrive_filter_to_yojson (x : execution_redrive_filter) =
  match x with
  | NOT_REDRIVEN -> `String "NOT_REDRIVEN"
  | REDRIVEN -> `String "REDRIVEN"
  | Unknown_value v -> `String v

let list_executions_input_to_yojson (x : list_executions_input) =
  assoc_to_yojson
    [
      ("redriveFilter", option_to_yojson execution_redrive_filter_to_yojson x.redrive_filter);
      ("mapRunArn", option_to_yojson long_arn_to_yojson x.map_run_arn);
      ("nextToken", option_to_yojson list_executions_page_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("statusFilter", option_to_yojson execution_status_to_yojson x.status_filter);
      ("stateMachineArn", option_to_yojson arn_to_yojson x.state_machine_arn);
    ]

let list_activities_input_to_yojson (x : list_activities_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson page_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson page_size_to_yojson x.max_results);
    ]

let include_execution_data_get_execution_history_to_yojson = bool_to_yojson

let get_execution_history_input_to_yojson (x : get_execution_history_input) =
  assoc_to_yojson
    [
      ( "includeExecutionData",
        option_to_yojson include_execution_data_get_execution_history_to_yojson
          x.include_execution_data );
      ("nextToken", option_to_yojson page_token_to_yojson x.next_token);
      ("reverseOrder", option_to_yojson reverse_order_to_yojson x.reverse_order);
      ("maxResults", option_to_yojson page_size_to_yojson x.max_results);
      ("executionArn", Some (arn_to_yojson x.execution_arn));
    ]

let get_activity_task_input_to_yojson (x : get_activity_task_input) =
  assoc_to_yojson
    [
      ("workerName", option_to_yojson name_to_yojson x.worker_name);
      ("activityArn", Some (arn_to_yojson x.activity_arn));
    ]

let describe_state_machine_input_to_yojson (x : describe_state_machine_input) =
  assoc_to_yojson
    [
      ("includedData", option_to_yojson included_data_to_yojson x.included_data);
      ("stateMachineArn", Some (arn_to_yojson x.state_machine_arn));
    ]

let describe_state_machine_for_execution_input_to_yojson
    (x : describe_state_machine_for_execution_input) =
  assoc_to_yojson
    [
      ("includedData", option_to_yojson included_data_to_yojson x.included_data);
      ("executionArn", Some (arn_to_yojson x.execution_arn));
    ]

let describe_state_machine_alias_input_to_yojson (x : describe_state_machine_alias_input) =
  assoc_to_yojson [ ("stateMachineAliasArn", Some (arn_to_yojson x.state_machine_alias_arn)) ]

let describe_map_run_input_to_yojson (x : describe_map_run_input) =
  assoc_to_yojson [ ("mapRunArn", Some (long_arn_to_yojson x.map_run_arn)) ]

let describe_execution_input_to_yojson (x : describe_execution_input) =
  assoc_to_yojson
    [
      ("includedData", option_to_yojson included_data_to_yojson x.included_data);
      ("executionArn", Some (arn_to_yojson x.execution_arn));
    ]

let describe_activity_input_to_yojson (x : describe_activity_input) =
  assoc_to_yojson [ ("activityArn", Some (arn_to_yojson x.activity_arn)) ]

let delete_state_machine_version_input_to_yojson (x : delete_state_machine_version_input) =
  assoc_to_yojson
    [ ("stateMachineVersionArn", Some (long_arn_to_yojson x.state_machine_version_arn)) ]

let delete_state_machine_input_to_yojson (x : delete_state_machine_input) =
  assoc_to_yojson [ ("stateMachineArn", Some (arn_to_yojson x.state_machine_arn)) ]

let delete_state_machine_alias_input_to_yojson (x : delete_state_machine_alias_input) =
  assoc_to_yojson [ ("stateMachineAliasArn", Some (arn_to_yojson x.state_machine_alias_arn)) ]

let delete_activity_input_to_yojson (x : delete_activity_input) =
  assoc_to_yojson [ ("activityArn", Some (arn_to_yojson x.activity_arn)) ]

let create_state_machine_input_to_yojson (x : create_state_machine_input) =
  assoc_to_yojson
    [
      ( "encryptionConfiguration",
        option_to_yojson encryption_configuration_to_yojson x.encryption_configuration );
      ("versionDescription", option_to_yojson version_description_to_yojson x.version_description);
      ("publish", option_to_yojson publish_to_yojson x.publish);
      ( "tracingConfiguration",
        option_to_yojson tracing_configuration_to_yojson x.tracing_configuration );
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "loggingConfiguration",
        option_to_yojson logging_configuration_to_yojson x.logging_configuration );
      ("type", option_to_yojson state_machine_type_to_yojson x.type_);
      ("roleArn", Some (arn_to_yojson x.role_arn));
      ("definition", Some (definition_to_yojson x.definition));
      ("name", Some (name_to_yojson x.name));
    ]

let character_restricted_name_to_yojson = string_to_yojson

let create_state_machine_alias_input_to_yojson (x : create_state_machine_alias_input) =
  assoc_to_yojson
    [
      ("routingConfiguration", Some (routing_configuration_list_to_yojson x.routing_configuration));
      ("name", Some (character_restricted_name_to_yojson x.name));
      ("description", option_to_yojson alias_description_to_yojson x.description);
    ]

let create_activity_input_to_yojson (x : create_activity_input) =
  assoc_to_yojson
    [
      ( "encryptionConfiguration",
        option_to_yojson encryption_configuration_to_yojson x.encryption_configuration );
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("name", Some (name_to_yojson x.name));
    ]
