open Smaws_Lib.Json.SerializeHelpers
open Types

let whole_number_version_string_to_yojson = string_to_yojson
let variable_value_to_yojson = string_to_yojson
let variable_type_to_yojson = string_to_yojson
let variable_name_to_yojson = string_to_yojson
let utc_timestamp_is_o8601_to_yojson = string_to_yojson
let time_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("value", Some (tag_value_to_yojson x.value)); ("key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree
let string__to_yojson = string_to_yojson
let sage_maker_endpoint_identifier_to_yojson = string_to_yojson
let s3_bucket_location_to_yojson = string_to_yojson
let rule_expression_to_yojson = string_to_yojson
let no_dash_identifier_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson
let models_max_page_size_to_yojson = int_to_yojson
let model_identifier_to_yojson = string_to_yojson

let model_type_enum_to_yojson (x : model_type_enum) =
  match x with
  | ACCOUNT_TAKEOVER_INSIGHTS -> `String "ACCOUNT_TAKEOVER_INSIGHTS"
  | TRANSACTION_FRAUD_INSIGHTS -> `String "TRANSACTION_FRAUD_INSIGHTS"
  | ONLINE_FRAUD_INSIGHTS -> `String "ONLINE_FRAUD_INSIGHTS"
  | Unknown_value v -> `String v

let float_version_string_to_yojson = string_to_yojson

let training_data_source_enum_to_yojson (x : training_data_source_enum) =
  match x with
  | INGESTED_EVENTS -> `String "INGESTED_EVENTS"
  | EXTERNAL_EVENTS -> `String "EXTERNAL_EVENTS"
  | Unknown_value v -> `String v

let list_of_strings_to_yojson tree = list_to_yojson string__to_yojson tree
let label_mapper_to_yojson tree = map_to_yojson string__to_yojson list_of_strings_to_yojson tree

let unlabeled_events_treatment_to_yojson (x : unlabeled_events_treatment) =
  match x with
  | AUTO -> `String "AUTO"
  | LEGIT -> `String "LEGIT"
  | FRAUD -> `String "FRAUD"
  | IGNORE -> `String "IGNORE"
  | Unknown_value v -> `String v

let label_schema_to_yojson (x : label_schema) =
  assoc_to_yojson
    [
      ( "unlabeledEventsTreatment",
        option_to_yojson unlabeled_events_treatment_to_yojson x.unlabeled_events_treatment );
      ("labelMapper", option_to_yojson label_mapper_to_yojson x.label_mapper);
    ]

let training_data_schema_to_yojson (x : training_data_schema) =
  assoc_to_yojson
    [
      ("labelSchema", option_to_yojson label_schema_to_yojson x.label_schema);
      ("modelVariables", Some (list_of_strings_to_yojson x.model_variables));
    ]

let iam_role_arn_to_yojson = string_to_yojson

let external_events_detail_to_yojson (x : external_events_detail) =
  assoc_to_yojson
    [
      ("dataAccessRoleArn", Some (iam_role_arn_to_yojson x.data_access_role_arn));
      ("dataLocation", Some (s3_bucket_location_to_yojson x.data_location));
    ]

let ingested_events_time_window_to_yojson (x : ingested_events_time_window) =
  assoc_to_yojson
    [
      ("endTime", Some (time_to_yojson x.end_time));
      ("startTime", Some (time_to_yojson x.start_time));
    ]

let ingested_events_detail_to_yojson (x : ingested_events_detail) =
  assoc_to_yojson
    [
      ( "ingestedEventsTimeWindow",
        Some (ingested_events_time_window_to_yojson x.ingested_events_time_window) );
    ]

let fraud_detector_arn_to_yojson = string_to_yojson
let description_to_yojson = string_to_yojson
let model_input_template_to_yojson = string_to_yojson
let entity_restricted_string_to_yojson = string_to_yojson

let entity_to_yojson (x : entity) =
  assoc_to_yojson
    [
      ("entityId", Some (entity_restricted_string_to_yojson x.entity_id));
      ("entityType", Some (string__to_yojson x.entity_type));
    ]

let list_of_entities_to_yojson tree = list_to_yojson entity_to_yojson tree
let labels_max_results_to_yojson = int_to_yojson
let identifier_to_yojson = string_to_yojson
let filter_string_to_yojson = string_to_yojson
let event_types_max_results_to_yojson = int_to_yojson
let non_empty_list_of_strings_to_yojson tree = list_to_yojson string__to_yojson tree

let event_ingestion_to_yojson (x : event_ingestion) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let boolean__to_yojson = bool_to_yojson

let event_orchestration_to_yojson (x : event_orchestration) =
  assoc_to_yojson [ ("eventBridgeEnabled", Some (boolean__to_yojson x.event_bridge_enabled)) ]

let entity_types_max_results_to_yojson = int_to_yojson
let content_type_to_yojson = string_to_yojson
let blob_to_yojson = blob_to_yojson
let batch_predictions_max_page_size_to_yojson = int_to_yojson
let batch_imports_max_page_size_to_yojson = int_to_yojson
let variables_max_results_to_yojson = int_to_yojson

let data_type_to_yojson (x : data_type) =
  match x with
  | DATETIME -> `String "DATETIME"
  | BOOLEAN -> `String "BOOLEAN"
  | FLOAT -> `String "FLOAT"
  | INTEGER -> `String "INTEGER"
  | STRING -> `String "STRING"
  | Unknown_value v -> `String v

let data_source_to_yojson (x : data_source) =
  match x with
  | EXTERNAL_MODEL_SCORE -> `String "EXTERNAL_MODEL_SCORE"
  | MODEL_SCORE -> `String "MODEL_SCORE"
  | EVENT -> `String "EVENT"
  | Unknown_value v -> `String v

let variable_entry_to_yojson (x : variable_entry) =
  assoc_to_yojson
    [
      ("variableType", option_to_yojson string__to_yojson x.variable_type);
      ("description", option_to_yojson string__to_yojson x.description);
      ("defaultValue", option_to_yojson string__to_yojson x.default_value);
      ("dataSource", option_to_yojson string__to_yojson x.data_source);
      ("dataType", option_to_yojson string__to_yojson x.data_type);
      ("name", option_to_yojson string__to_yojson x.name);
    ]

let variable_entry_list_to_yojson tree = list_to_yojson variable_entry_to_yojson tree
let use_event_variables_to_yojson = bool_to_yojson

let update_variable_request_to_yojson (x : update_variable_request) =
  assoc_to_yojson
    [
      ("variableType", option_to_yojson string__to_yojson x.variable_type);
      ("description", option_to_yojson string__to_yojson x.description);
      ("defaultValue", option_to_yojson string__to_yojson x.default_value);
      ("name", Some (string__to_yojson x.name));
    ]

let rule_to_yojson (x : rule) =
  assoc_to_yojson
    [
      ("ruleVersion", Some (whole_number_version_string_to_yojson x.rule_version));
      ("ruleId", Some (identifier_to_yojson x.rule_id));
      ("detectorId", Some (identifier_to_yojson x.detector_id));
    ]

let language_to_yojson (x : language) =
  match x with DETECTORPL -> `String "DETECTORPL" | Unknown_value v -> `String v

let update_rule_version_request_to_yojson (x : update_rule_version_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("outcomes", Some (non_empty_list_of_strings_to_yojson x.outcomes));
      ("language", Some (language_to_yojson x.language));
      ("expression", Some (rule_expression_to_yojson x.expression));
      ("description", option_to_yojson description_to_yojson x.description);
      ("rule", Some (rule_to_yojson x.rule));
    ]

let update_rule_metadata_request_to_yojson (x : update_rule_metadata_request) =
  assoc_to_yojson
    [
      ("description", Some (description_to_yojson x.description));
      ("rule", Some (rule_to_yojson x.rule));
    ]

let model_version_status_to_yojson (x : model_version_status) =
  match x with
  | TRAINING_CANCELLED -> `String "TRAINING_CANCELLED"
  | INACTIVE -> `String "INACTIVE"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let update_model_version_status_request_to_yojson (x : update_model_version_status_request) =
  assoc_to_yojson
    [
      ("status", Some (model_version_status_to_yojson x.status));
      ("modelVersionNumber", Some (float_version_string_to_yojson x.model_version_number));
      ("modelType", Some (model_type_enum_to_yojson x.model_type));
      ("modelId", Some (model_identifier_to_yojson x.model_id));
    ]

let update_model_version_request_to_yojson (x : update_model_version_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "ingestedEventsDetail",
        option_to_yojson ingested_events_detail_to_yojson x.ingested_events_detail );
      ( "externalEventsDetail",
        option_to_yojson external_events_detail_to_yojson x.external_events_detail );
      ("majorVersionNumber", Some (whole_number_version_string_to_yojson x.major_version_number));
      ("modelType", Some (model_type_enum_to_yojson x.model_type));
      ("modelId", Some (model_identifier_to_yojson x.model_id));
    ]

let update_model_request_to_yojson (x : update_model_request) =
  assoc_to_yojson
    [
      ("description", option_to_yojson description_to_yojson x.description);
      ("modelType", Some (model_type_enum_to_yojson x.model_type));
      ("modelId", Some (model_identifier_to_yojson x.model_id));
    ]

let elements_to_yojson = string_to_yojson
let elements_list_to_yojson tree = list_to_yojson elements_to_yojson tree

let list_update_mode_to_yojson (x : list_update_mode) =
  match x with
  | REMOVE -> `String "REMOVE"
  | APPEND -> `String "APPEND"
  | REPLACE -> `String "REPLACE"
  | Unknown_value v -> `String v

let update_list_request_to_yojson (x : update_list_request) =
  assoc_to_yojson
    [
      ("variableType", option_to_yojson variable_type_to_yojson x.variable_type);
      ("updateMode", option_to_yojson list_update_mode_to_yojson x.update_mode);
      ("description", option_to_yojson description_to_yojson x.description);
      ("elements", option_to_yojson elements_list_to_yojson x.elements);
      ("name", Some (no_dash_identifier_to_yojson x.name));
    ]

let update_event_label_request_to_yojson (x : update_event_label_request) =
  assoc_to_yojson
    [
      ("labelTimestamp", Some (utc_timestamp_is_o8601_to_yojson x.label_timestamp));
      ("assignedLabel", Some (identifier_to_yojson x.assigned_label));
      ("eventTypeName", Some (identifier_to_yojson x.event_type_name));
      ("eventId", Some (identifier_to_yojson x.event_id));
    ]

let detector_version_status_to_yojson (x : detector_version_status) =
  match x with
  | INACTIVE -> `String "INACTIVE"
  | ACTIVE -> `String "ACTIVE"
  | DRAFT -> `String "DRAFT"
  | Unknown_value v -> `String v

let update_detector_version_status_request_to_yojson (x : update_detector_version_status_request) =
  assoc_to_yojson
    [
      ("status", Some (detector_version_status_to_yojson x.status));
      ("detectorVersionId", Some (whole_number_version_string_to_yojson x.detector_version_id));
      ("detectorId", Some (identifier_to_yojson x.detector_id));
    ]

let rule_list_to_yojson tree = list_to_yojson rule_to_yojson tree

let model_version_to_yojson (x : model_version) =
  assoc_to_yojson
    [
      ("arn", option_to_yojson fraud_detector_arn_to_yojson x.arn);
      ("modelVersionNumber", Some (float_version_string_to_yojson x.model_version_number));
      ("modelType", Some (model_type_enum_to_yojson x.model_type));
      ("modelId", Some (model_identifier_to_yojson x.model_id));
    ]

let list_of_model_versions_to_yojson tree = list_to_yojson model_version_to_yojson tree

let rule_execution_mode_to_yojson (x : rule_execution_mode) =
  match x with
  | FIRST_MATCHED -> `String "FIRST_MATCHED"
  | ALL_MATCHED -> `String "ALL_MATCHED"
  | Unknown_value v -> `String v

let update_detector_version_request_to_yojson (x : update_detector_version_request) =
  assoc_to_yojson
    [
      ("ruleExecutionMode", option_to_yojson rule_execution_mode_to_yojson x.rule_execution_mode);
      ("modelVersions", option_to_yojson list_of_model_versions_to_yojson x.model_versions);
      ("description", option_to_yojson description_to_yojson x.description);
      ("rules", Some (rule_list_to_yojson x.rules));
      ("externalModelEndpoints", Some (list_of_strings_to_yojson x.external_model_endpoints));
      ("detectorVersionId", Some (whole_number_version_string_to_yojson x.detector_version_id));
      ("detectorId", Some (identifier_to_yojson x.detector_id));
    ]

let update_detector_version_metadata_request_to_yojson
    (x : update_detector_version_metadata_request) =
  assoc_to_yojson
    [
      ("description", Some (description_to_yojson x.description));
      ("detectorVersionId", Some (whole_number_version_string_to_yojson x.detector_version_id));
      ("detectorId", Some (identifier_to_yojson x.detector_id));
    ]

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceARN", Some (fraud_detector_arn_to_yojson x.resource_ar_n));
    ]

let tags_max_results_to_yojson = int_to_yojson

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceARN", Some (fraud_detector_arn_to_yojson x.resource_ar_n));
    ]

let event_variable_map_to_yojson tree =
  map_to_yojson variable_name_to_yojson variable_value_to_yojson tree

let send_event_request_to_yojson (x : send_event_request) =
  assoc_to_yojson
    [
      ("entities", Some (list_of_entities_to_yojson x.entities));
      ("labelTimestamp", option_to_yojson utc_timestamp_is_o8601_to_yojson x.label_timestamp);
      ("assignedLabel", option_to_yojson identifier_to_yojson x.assigned_label);
      ("eventVariables", Some (event_variable_map_to_yojson x.event_variables));
      ("eventTimestamp", Some (utc_timestamp_is_o8601_to_yojson x.event_timestamp));
      ("eventTypeName", Some (identifier_to_yojson x.event_type_name));
      ("eventId", Some (identifier_to_yojson x.event_id));
    ]

let rules_max_results_to_yojson = int_to_yojson

let put_outcome_request_to_yojson (x : put_outcome_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("description", option_to_yojson description_to_yojson x.description);
      ("name", Some (identifier_to_yojson x.name));
    ]

let put_label_request_to_yojson (x : put_label_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("description", option_to_yojson description_to_yojson x.description);
      ("name", Some (identifier_to_yojson x.name));
    ]

let kms_encryption_key_arn_to_yojson = string_to_yojson

let put_kms_encryption_key_request_to_yojson (x : put_kms_encryption_key_request) =
  assoc_to_yojson
    [ ("kmsEncryptionKeyArn", Some (kms_encryption_key_arn_to_yojson x.kms_encryption_key_arn)) ]

let model_source_to_yojson (x : model_source) =
  match x with SAGEMAKER -> `String "SAGEMAKER" | Unknown_value v -> `String v

let model_input_data_format_to_yojson (x : model_input_data_format) =
  match x with
  | JSON -> `String "APPLICATION_JSON"
  | CSV -> `String "TEXT_CSV"
  | Unknown_value v -> `String v

let model_input_configuration_to_yojson (x : model_input_configuration) =
  assoc_to_yojson
    [
      ("csvInputTemplate", option_to_yojson model_input_template_to_yojson x.csv_input_template);
      ("jsonInputTemplate", option_to_yojson model_input_template_to_yojson x.json_input_template);
      ("useEventVariables", Some (use_event_variables_to_yojson x.use_event_variables));
      ("format", option_to_yojson model_input_data_format_to_yojson x.format);
      ("eventTypeName", option_to_yojson identifier_to_yojson x.event_type_name);
    ]

let model_output_data_format_to_yojson (x : model_output_data_format) =
  match x with
  | JSONLINES -> `String "APPLICATION_JSONLINES"
  | CSV -> `String "TEXT_CSV"
  | Unknown_value v -> `String v

let json_key_to_variable_map_to_yojson tree = map_to_yojson string__to_yojson string__to_yojson tree

let csv_index_to_variable_map_to_yojson tree =
  map_to_yojson string__to_yojson string__to_yojson tree

let model_output_configuration_to_yojson (x : model_output_configuration) =
  assoc_to_yojson
    [
      ( "csvIndexToVariableMap",
        option_to_yojson csv_index_to_variable_map_to_yojson x.csv_index_to_variable_map );
      ( "jsonKeyToVariableMap",
        option_to_yojson json_key_to_variable_map_to_yojson x.json_key_to_variable_map );
      ("format", Some (model_output_data_format_to_yojson x.format));
    ]

let model_endpoint_status_to_yojson (x : model_endpoint_status) =
  match x with
  | DISSOCIATED -> `String "DISSOCIATED"
  | ASSOCIATED -> `String "ASSOCIATED"
  | Unknown_value v -> `String v

let put_external_model_request_to_yojson (x : put_external_model_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("modelEndpointStatus", Some (model_endpoint_status_to_yojson x.model_endpoint_status));
      ("outputConfiguration", Some (model_output_configuration_to_yojson x.output_configuration));
      ("inputConfiguration", Some (model_input_configuration_to_yojson x.input_configuration));
      ("invokeModelEndpointRoleArn", Some (string__to_yojson x.invoke_model_endpoint_role_arn));
      ("modelSource", Some (model_source_to_yojson x.model_source));
      ("modelEndpoint", Some (sage_maker_endpoint_identifier_to_yojson x.model_endpoint));
    ]

let put_event_type_request_to_yojson (x : put_event_type_request) =
  assoc_to_yojson
    [
      ("eventOrchestration", option_to_yojson event_orchestration_to_yojson x.event_orchestration);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("eventIngestion", option_to_yojson event_ingestion_to_yojson x.event_ingestion);
      ("entityTypes", Some (non_empty_list_of_strings_to_yojson x.entity_types));
      ("labels", option_to_yojson list_of_strings_to_yojson x.labels);
      ("eventVariables", Some (non_empty_list_of_strings_to_yojson x.event_variables));
      ("description", option_to_yojson description_to_yojson x.description);
      ("name", Some (identifier_to_yojson x.name));
    ]

let put_entity_type_request_to_yojson (x : put_entity_type_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("description", option_to_yojson description_to_yojson x.description);
      ("name", Some (identifier_to_yojson x.name));
    ]

let put_detector_request_to_yojson (x : put_detector_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("eventTypeName", Some (identifier_to_yojson x.event_type_name));
      ("description", option_to_yojson description_to_yojson x.description);
      ("detectorId", Some (identifier_to_yojson x.detector_id));
    ]

let prediction_time_range_to_yojson (x : prediction_time_range) =
  assoc_to_yojson
    [
      ("endTime", Some (time_to_yojson x.end_time));
      ("startTime", Some (time_to_yojson x.start_time));
    ]

let outcomes_max_results_to_yojson = int_to_yojson
let name_list_to_yojson tree = list_to_yojson string__to_yojson tree

let model_endpoint_data_blob_to_yojson (x : model_endpoint_data_blob) =
  assoc_to_yojson
    [
      ("contentType", option_to_yojson content_type_to_yojson x.content_type);
      ("byteBuffer", option_to_yojson blob_to_yojson x.byte_buffer);
    ]

let lists_metadata_max_results_to_yojson = int_to_yojson
let lists_elements_max_results_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson tags_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("resourceARN", Some (fraud_detector_arn_to_yojson x.resource_ar_n));
    ]

let filter_condition_to_yojson (x : filter_condition) =
  assoc_to_yojson [ ("value", option_to_yojson filter_string_to_yojson x.value) ]

let event_predictions_max_results_to_yojson = int_to_yojson

let list_event_predictions_request_to_yojson (x : list_event_predictions_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson event_predictions_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ( "predictionTimeRange",
        option_to_yojson prediction_time_range_to_yojson x.prediction_time_range );
      ("detectorVersionId", option_to_yojson filter_condition_to_yojson x.detector_version_id);
      ("detectorId", option_to_yojson filter_condition_to_yojson x.detector_id);
      ("eventType", option_to_yojson filter_condition_to_yojson x.event_type);
      ("eventId", option_to_yojson filter_condition_to_yojson x.event_id);
    ]

let get_variables_request_to_yojson (x : get_variables_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson variables_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("name", option_to_yojson string__to_yojson x.name);
    ]

let get_rules_request_to_yojson (x : get_rules_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson rules_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("ruleVersion", option_to_yojson whole_number_version_string_to_yojson x.rule_version);
      ("detectorId", Some (identifier_to_yojson x.detector_id));
      ("ruleId", option_to_yojson identifier_to_yojson x.rule_id);
    ]

let get_outcomes_request_to_yojson (x : get_outcomes_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson outcomes_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("name", option_to_yojson identifier_to_yojson x.name);
    ]

let get_models_request_to_yojson (x : get_models_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson models_max_page_size_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("modelType", option_to_yojson model_type_enum_to_yojson x.model_type);
      ("modelId", option_to_yojson model_identifier_to_yojson x.model_id);
    ]

let get_model_version_request_to_yojson (x : get_model_version_request) =
  assoc_to_yojson
    [
      ("modelVersionNumber", Some (float_version_string_to_yojson x.model_version_number));
      ("modelType", Some (model_type_enum_to_yojson x.model_type));
      ("modelId", Some (model_identifier_to_yojson x.model_id));
    ]

let get_lists_metadata_request_to_yojson (x : get_lists_metadata_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson lists_metadata_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("name", option_to_yojson no_dash_identifier_to_yojson x.name);
    ]

let get_list_elements_request_to_yojson (x : get_list_elements_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson lists_elements_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("name", Some (no_dash_identifier_to_yojson x.name));
    ]

let get_labels_request_to_yojson (x : get_labels_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson labels_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("name", option_to_yojson identifier_to_yojson x.name);
    ]

let external_models_max_results_to_yojson = int_to_yojson

let get_external_models_request_to_yojson (x : get_external_models_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson external_models_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("modelEndpoint", option_to_yojson string__to_yojson x.model_endpoint);
    ]

let get_event_types_request_to_yojson (x : get_event_types_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson event_types_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("name", option_to_yojson identifier_to_yojson x.name);
    ]

let get_event_request_to_yojson (x : get_event_request) =
  assoc_to_yojson
    [
      ("eventTypeName", Some (string__to_yojson x.event_type_name));
      ("eventId", Some (string__to_yojson x.event_id));
    ]

let external_model_endpoint_data_blob_map_to_yojson tree =
  map_to_yojson sage_maker_endpoint_identifier_to_yojson model_endpoint_data_blob_to_yojson tree

let get_event_prediction_request_to_yojson (x : get_event_prediction_request) =
  assoc_to_yojson
    [
      ( "externalModelEndpointDataBlobs",
        option_to_yojson external_model_endpoint_data_blob_map_to_yojson
          x.external_model_endpoint_data_blobs );
      ("eventVariables", Some (event_variable_map_to_yojson x.event_variables));
      ("eventTimestamp", Some (utc_timestamp_is_o8601_to_yojson x.event_timestamp));
      ("entities", Some (list_of_entities_to_yojson x.entities));
      ("eventTypeName", Some (string__to_yojson x.event_type_name));
      ("eventId", Some (string__to_yojson x.event_id));
      ( "detectorVersionId",
        option_to_yojson whole_number_version_string_to_yojson x.detector_version_id );
      ("detectorId", Some (string__to_yojson x.detector_id));
    ]

let get_event_prediction_metadata_request_to_yojson (x : get_event_prediction_metadata_request) =
  assoc_to_yojson
    [
      ("predictionTimestamp", Some (time_to_yojson x.prediction_timestamp));
      ("detectorVersionId", Some (whole_number_version_string_to_yojson x.detector_version_id));
      ("detectorId", Some (identifier_to_yojson x.detector_id));
      ("eventTypeName", Some (identifier_to_yojson x.event_type_name));
      ("eventId", Some (identifier_to_yojson x.event_id));
    ]

let get_entity_types_request_to_yojson (x : get_entity_types_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson entity_types_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("name", option_to_yojson identifier_to_yojson x.name);
    ]

let detectors_max_results_to_yojson = int_to_yojson

let get_detectors_request_to_yojson (x : get_detectors_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson detectors_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("detectorId", option_to_yojson identifier_to_yojson x.detector_id);
    ]

let get_detector_version_request_to_yojson (x : get_detector_version_request) =
  assoc_to_yojson
    [
      ("detectorVersionId", Some (whole_number_version_string_to_yojson x.detector_version_id));
      ("detectorId", Some (identifier_to_yojson x.detector_id));
    ]

let get_delete_events_by_event_type_status_request_to_yojson
    (x : get_delete_events_by_event_type_status_request) =
  assoc_to_yojson [ ("eventTypeName", Some (identifier_to_yojson x.event_type_name)) ]

let get_batch_prediction_jobs_request_to_yojson (x : get_batch_prediction_jobs_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("maxResults", option_to_yojson batch_predictions_max_page_size_to_yojson x.max_results);
      ("jobId", option_to_yojson identifier_to_yojson x.job_id);
    ]

let get_batch_import_jobs_request_to_yojson (x : get_batch_import_jobs_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("maxResults", option_to_yojson batch_imports_max_page_size_to_yojson x.max_results);
      ("jobId", option_to_yojson identifier_to_yojson x.job_id);
    ]

let detector_version_max_results_to_yojson = int_to_yojson

let describe_model_versions_request_to_yojson (x : describe_model_versions_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson models_max_page_size_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("modelType", option_to_yojson model_type_enum_to_yojson x.model_type);
      ("modelVersionNumber", option_to_yojson float_version_string_to_yojson x.model_version_number);
      ("modelId", option_to_yojson model_identifier_to_yojson x.model_id);
    ]

let describe_detector_request_to_yojson (x : describe_detector_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson detector_version_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson string__to_yojson x.next_token);
      ("detectorId", Some (identifier_to_yojson x.detector_id));
    ]

let delete_variable_request_to_yojson (x : delete_variable_request) =
  assoc_to_yojson [ ("name", Some (string__to_yojson x.name)) ]

let delete_rule_request_to_yojson (x : delete_rule_request) =
  assoc_to_yojson [ ("rule", Some (rule_to_yojson x.rule)) ]

let delete_outcome_request_to_yojson (x : delete_outcome_request) =
  assoc_to_yojson [ ("name", Some (identifier_to_yojson x.name)) ]

let delete_model_version_request_to_yojson (x : delete_model_version_request) =
  assoc_to_yojson
    [
      ("modelVersionNumber", Some (float_version_string_to_yojson x.model_version_number));
      ("modelType", Some (model_type_enum_to_yojson x.model_type));
      ("modelId", Some (model_identifier_to_yojson x.model_id));
    ]

let delete_model_request_to_yojson (x : delete_model_request) =
  assoc_to_yojson
    [
      ("modelType", Some (model_type_enum_to_yojson x.model_type));
      ("modelId", Some (model_identifier_to_yojson x.model_id));
    ]

let delete_list_request_to_yojson (x : delete_list_request) =
  assoc_to_yojson [ ("name", Some (no_dash_identifier_to_yojson x.name)) ]

let delete_label_request_to_yojson (x : delete_label_request) =
  assoc_to_yojson [ ("name", Some (identifier_to_yojson x.name)) ]

let delete_external_model_request_to_yojson (x : delete_external_model_request) =
  assoc_to_yojson
    [ ("modelEndpoint", Some (sage_maker_endpoint_identifier_to_yojson x.model_endpoint)) ]

let delete_events_by_event_type_request_to_yojson (x : delete_events_by_event_type_request) =
  assoc_to_yojson [ ("eventTypeName", Some (identifier_to_yojson x.event_type_name)) ]

let delete_event_type_request_to_yojson (x : delete_event_type_request) =
  assoc_to_yojson [ ("name", Some (identifier_to_yojson x.name)) ]

let delete_audit_history_to_yojson = bool_to_yojson

let delete_event_request_to_yojson (x : delete_event_request) =
  assoc_to_yojson
    [
      ("deleteAuditHistory", option_to_yojson delete_audit_history_to_yojson x.delete_audit_history);
      ("eventTypeName", Some (identifier_to_yojson x.event_type_name));
      ("eventId", Some (identifier_to_yojson x.event_id));
    ]

let delete_entity_type_request_to_yojson (x : delete_entity_type_request) =
  assoc_to_yojson [ ("name", Some (identifier_to_yojson x.name)) ]

let delete_detector_version_request_to_yojson (x : delete_detector_version_request) =
  assoc_to_yojson
    [
      ("detectorVersionId", Some (whole_number_version_string_to_yojson x.detector_version_id));
      ("detectorId", Some (identifier_to_yojson x.detector_id));
    ]

let delete_detector_request_to_yojson (x : delete_detector_request) =
  assoc_to_yojson [ ("detectorId", Some (identifier_to_yojson x.detector_id)) ]

let delete_batch_prediction_job_request_to_yojson (x : delete_batch_prediction_job_request) =
  assoc_to_yojson [ ("jobId", Some (identifier_to_yojson x.job_id)) ]

let delete_batch_import_job_request_to_yojson (x : delete_batch_import_job_request) =
  assoc_to_yojson [ ("jobId", Some (identifier_to_yojson x.job_id)) ]

let create_variable_request_to_yojson (x : create_variable_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("variableType", option_to_yojson string__to_yojson x.variable_type);
      ("description", option_to_yojson string__to_yojson x.description);
      ("defaultValue", Some (string__to_yojson x.default_value));
      ("dataSource", Some (data_source_to_yojson x.data_source));
      ("dataType", Some (data_type_to_yojson x.data_type));
      ("name", Some (string__to_yojson x.name));
    ]

let create_rule_request_to_yojson (x : create_rule_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("outcomes", Some (non_empty_list_of_strings_to_yojson x.outcomes));
      ("language", Some (language_to_yojson x.language));
      ("expression", Some (rule_expression_to_yojson x.expression));
      ("description", option_to_yojson description_to_yojson x.description);
      ("detectorId", Some (identifier_to_yojson x.detector_id));
      ("ruleId", Some (identifier_to_yojson x.rule_id));
    ]

let create_model_version_request_to_yojson (x : create_model_version_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "ingestedEventsDetail",
        option_to_yojson ingested_events_detail_to_yojson x.ingested_events_detail );
      ( "externalEventsDetail",
        option_to_yojson external_events_detail_to_yojson x.external_events_detail );
      ("trainingDataSchema", Some (training_data_schema_to_yojson x.training_data_schema));
      ("trainingDataSource", Some (training_data_source_enum_to_yojson x.training_data_source));
      ("modelType", Some (model_type_enum_to_yojson x.model_type));
      ("modelId", Some (model_identifier_to_yojson x.model_id));
    ]

let create_model_request_to_yojson (x : create_model_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("eventTypeName", Some (string__to_yojson x.event_type_name));
      ("description", option_to_yojson description_to_yojson x.description);
      ("modelType", Some (model_type_enum_to_yojson x.model_type));
      ("modelId", Some (model_identifier_to_yojson x.model_id));
    ]

let create_list_request_to_yojson (x : create_list_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("description", option_to_yojson description_to_yojson x.description);
      ("variableType", option_to_yojson variable_type_to_yojson x.variable_type);
      ("elements", option_to_yojson elements_list_to_yojson x.elements);
      ("name", Some (no_dash_identifier_to_yojson x.name));
    ]

let create_detector_version_request_to_yojson (x : create_detector_version_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ruleExecutionMode", option_to_yojson rule_execution_mode_to_yojson x.rule_execution_mode);
      ("modelVersions", option_to_yojson list_of_model_versions_to_yojson x.model_versions);
      ("rules", Some (rule_list_to_yojson x.rules));
      ( "externalModelEndpoints",
        option_to_yojson list_of_strings_to_yojson x.external_model_endpoints );
      ("description", option_to_yojson description_to_yojson x.description);
      ("detectorId", Some (identifier_to_yojson x.detector_id));
    ]

let create_batch_prediction_job_request_to_yojson (x : create_batch_prediction_job_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("iamRoleArn", Some (iam_role_arn_to_yojson x.iam_role_arn));
      ("detectorVersion", option_to_yojson whole_number_version_string_to_yojson x.detector_version);
      ("detectorName", Some (identifier_to_yojson x.detector_name));
      ("eventTypeName", Some (identifier_to_yojson x.event_type_name));
      ("outputPath", Some (s3_bucket_location_to_yojson x.output_path));
      ("inputPath", Some (s3_bucket_location_to_yojson x.input_path));
      ("jobId", Some (identifier_to_yojson x.job_id));
    ]

let create_batch_import_job_request_to_yojson (x : create_batch_import_job_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("iamRoleArn", Some (iam_role_arn_to_yojson x.iam_role_arn));
      ("eventTypeName", Some (identifier_to_yojson x.event_type_name));
      ("outputPath", Some (s3_bucket_location_to_yojson x.output_path));
      ("inputPath", Some (s3_bucket_location_to_yojson x.input_path));
      ("jobId", Some (identifier_to_yojson x.job_id));
    ]

let cancel_batch_prediction_job_request_to_yojson (x : cancel_batch_prediction_job_request) =
  assoc_to_yojson [ ("jobId", Some (identifier_to_yojson x.job_id)) ]

let cancel_batch_import_job_request_to_yojson (x : cancel_batch_import_job_request) =
  assoc_to_yojson [ ("jobId", Some (identifier_to_yojson x.job_id)) ]

let batch_get_variable_request_to_yojson (x : batch_get_variable_request) =
  assoc_to_yojson [ ("names", Some (name_list_to_yojson x.names)) ]

let batch_create_variable_request_to_yojson (x : batch_create_variable_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("variableEntries", Some (variable_entry_list_to_yojson x.variable_entries));
    ]
