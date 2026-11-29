open Smaws_Lib.Json.SerializeHelpers
open Types

let update_date_time_to_yojson = timestamp_epoch_seconds_to_yojson
let token_to_yojson = string_to_yojson

let status_to_yojson (x : status) =
  match x with
  | COMPLETED -> `String "COMPLETED"
  | FAILED -> `String "FAILED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | NOT_STARTED -> `String "NOT_STARTED"
  | Unknown_value v -> `String v

let status_detail_to_yojson = string_to_yojson
let progress_percent_to_yojson = int_to_yojson

let task_to_yojson (x : task) =
  assoc_to_yojson
    [
      ("ProgressPercent", option_to_yojson progress_percent_to_yojson x.progress_percent);
      ("StatusDetail", option_to_yojson status_detail_to_yojson x.status_detail);
      ("Status", Some (status_to_yojson x.status));
    ]

let source_resource_name_to_yojson = string_to_yojson
let source_resource_description_to_yojson = string_to_yojson

let source_resource_to_yojson (x : source_resource) =
  assoc_to_yojson
    [
      ("StatusDetail", option_to_yojson status_detail_to_yojson x.status_detail);
      ("Description", option_to_yojson source_resource_description_to_yojson x.description);
      ("Name", Some (source_resource_name_to_yojson x.name));
    ]

let resource_name_to_yojson = string_to_yojson
let resource_attribute_value_to_yojson = string_to_yojson

let resource_attribute_type_to_yojson (x : resource_attribute_type) =
  match x with
  | MOTHERBOARD_SERIAL_NUMBER -> `String "MOTHERBOARD_SERIAL_NUMBER"
  | BIOS_ID -> `String "BIOS_ID"
  | VM_PATH -> `String "VM_PATH"
  | VM_NAME -> `String "VM_NAME"
  | VM_MANAGED_OBJECT_REFERENCE -> `String "VM_MANAGED_OBJECT_REFERENCE"
  | VM_MANAGER_ID -> `String "VM_MANAGER_ID"
  | FQDN -> `String "FQDN"
  | MAC_ADDRESS -> `String "MAC_ADDRESS"
  | IPV6_ADDRESS -> `String "IPV6_ADDRESS"
  | IPV4_ADDRESS -> `String "IPV4_ADDRESS"
  | Unknown_value v -> `String v

let resource_attribute_to_yojson (x : resource_attribute) =
  assoc_to_yojson
    [
      ("Value", Some (resource_attribute_value_to_yojson x.value));
      ("Type", Some (resource_attribute_type_to_yojson x.type_));
    ]

let resource_attribute_list_to_yojson tree = list_to_yojson resource_attribute_to_yojson tree
let progress_update_stream_to_yojson = string_to_yojson
let migration_task_name_to_yojson = string_to_yojson
let dry_run_to_yojson = bool_to_yojson

let put_resource_attributes_request_to_yojson (x : put_resource_attributes_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("ResourceAttributeList", Some (resource_attribute_list_to_yojson x.resource_attribute_list));
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let next_update_seconds_to_yojson = int_to_yojson

let notify_migration_task_state_request_to_yojson (x : notify_migration_task_state_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("NextUpdateSeconds", Some (next_update_seconds_to_yojson x.next_update_seconds));
      ("UpdateDateTime", Some (update_date_time_to_yojson x.update_date_time));
      ("Task", Some (task_to_yojson x.task));
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let application_id_to_yojson = string_to_yojson

let application_status_to_yojson (x : application_status) =
  match x with
  | COMPLETED -> `String "COMPLETED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | NOT_STARTED -> `String "NOT_STARTED"
  | Unknown_value v -> `String v

let notify_application_state_request_to_yojson (x : notify_application_state_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("UpdateDateTime", option_to_yojson update_date_time_to_yojson x.update_date_time);
      ("Status", Some (application_status_to_yojson x.status));
      ("ApplicationId", Some (application_id_to_yojson x.application_id));
    ]

let max_results_source_resources_to_yojson = int_to_yojson
let max_results_resources_to_yojson = int_to_yojson
let max_results_created_artifacts_to_yojson = int_to_yojson
let max_results_to_yojson = int_to_yojson

let list_source_resources_request_to_yojson (x : list_source_resources_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_source_resources_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let list_progress_update_streams_request_to_yojson (x : list_progress_update_streams_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
    ]

let list_migration_tasks_request_to_yojson (x : list_migration_tasks_request) =
  assoc_to_yojson
    [
      ("ResourceName", option_to_yojson resource_name_to_yojson x.resource_name);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
    ]

let list_migration_task_updates_request_to_yojson (x : list_migration_task_updates_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let configuration_id_to_yojson = string_to_yojson
let discovered_resource_description_to_yojson = string_to_yojson

let discovered_resource_to_yojson (x : discovered_resource) =
  assoc_to_yojson
    [
      ("Description", option_to_yojson discovered_resource_description_to_yojson x.description);
      ("ConfigurationId", Some (configuration_id_to_yojson x.configuration_id));
    ]

let list_discovered_resources_request_to_yojson (x : list_discovered_resources_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_resources_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let created_artifact_name_to_yojson = string_to_yojson
let created_artifact_description_to_yojson = string_to_yojson

let created_artifact_to_yojson (x : created_artifact) =
  assoc_to_yojson
    [
      ("Description", option_to_yojson created_artifact_description_to_yojson x.description);
      ("Name", Some (created_artifact_name_to_yojson x.name));
    ]

let list_created_artifacts_request_to_yojson (x : list_created_artifacts_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_created_artifacts_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let application_ids_to_yojson tree = list_to_yojson application_id_to_yojson tree

let list_application_states_request_to_yojson (x : list_application_states_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("ApplicationIds", option_to_yojson application_ids_to_yojson x.application_ids);
    ]

let import_migration_task_request_to_yojson (x : import_migration_task_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let disassociate_source_resource_request_to_yojson (x : disassociate_source_resource_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("SourceResourceName", Some (source_resource_name_to_yojson x.source_resource_name));
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let disassociate_discovered_resource_request_to_yojson
    (x : disassociate_discovered_resource_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("ConfigurationId", Some (configuration_id_to_yojson x.configuration_id));
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let disassociate_created_artifact_request_to_yojson (x : disassociate_created_artifact_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("CreatedArtifactName", Some (created_artifact_name_to_yojson x.created_artifact_name));
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let describe_migration_task_request_to_yojson (x : describe_migration_task_request) =
  assoc_to_yojson
    [
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let describe_application_state_request_to_yojson (x : describe_application_state_request) =
  assoc_to_yojson [ ("ApplicationId", Some (application_id_to_yojson x.application_id)) ]

let delete_progress_update_stream_request_to_yojson (x : delete_progress_update_stream_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ( "ProgressUpdateStreamName",
        Some (progress_update_stream_to_yojson x.progress_update_stream_name) );
    ]

let create_progress_update_stream_request_to_yojson (x : create_progress_update_stream_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ( "ProgressUpdateStreamName",
        Some (progress_update_stream_to_yojson x.progress_update_stream_name) );
    ]

let associate_source_resource_request_to_yojson (x : associate_source_resource_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("SourceResource", Some (source_resource_to_yojson x.source_resource));
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let associate_discovered_resource_request_to_yojson (x : associate_discovered_resource_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("DiscoveredResource", Some (discovered_resource_to_yojson x.discovered_resource));
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]

let associate_created_artifact_request_to_yojson (x : associate_created_artifact_request) =
  assoc_to_yojson
    [
      ("DryRun", option_to_yojson dry_run_to_yojson x.dry_run);
      ("CreatedArtifact", Some (created_artifact_to_yojson x.created_artifact));
      ("MigrationTaskName", Some (migration_task_name_to_yojson x.migration_task_name));
      ("ProgressUpdateStream", Some (progress_update_stream_to_yojson x.progress_update_stream));
    ]
