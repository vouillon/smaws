open Smaws_Lib.Json.SerializeHelpers
open Types

let with_key_to_yojson = string_to_yojson
let vpc_endpoint_id_to_yojson = string_to_yojson
let value_key_to_yojson = string_to_yojson
let upper_case_string_with_keys_to_yojson tree = list_to_yojson with_key_to_yojson tree

let upper_case_string_to_yojson (x : upper_case_string) =
  assoc_to_yojson [ ("withKeys", Some (upper_case_string_with_keys_to_yojson x.with_keys)) ]

let arn_to_yojson = string_to_yojson
let scheduled_query_name_to_yojson = string_to_yojson
let scheduled_query_description_to_yojson = string_to_yojson

let query_language_to_yojson (x : query_language) =
  match x with
  | PPL -> `String "PPL"
  | SQL -> `String "SQL"
  | CWLI -> `String "CWLI"
  | Unknown_value v -> `String v

let query_string_to_yojson = string_to_yojson
let log_group_identifier_to_yojson = string_to_yojson

let scheduled_query_log_group_identifiers_to_yojson tree =
  list_to_yojson log_group_identifier_to_yojson tree

let schedule_expression_to_yojson = string_to_yojson
let schedule_timezone_to_yojson = string_to_yojson
let start_time_offset_to_yojson = long_to_yojson
let end_time_offset_to_yojson = long_to_yojson
let s3_uri_to_yojson = string_to_yojson
let role_arn_to_yojson = string_to_yojson
let account_id_to_yojson = string_to_yojson
let kms_key_id_to_yojson = string_to_yojson

let s3_configuration_to_yojson (x : s3_configuration) =
  assoc_to_yojson
    [
      ("kmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("ownerAccountId", option_to_yojson account_id_to_yojson x.owner_account_id);
      ("roleArn", Some (role_arn_to_yojson x.role_arn));
      ("destinationIdentifier", Some (s3_uri_to_yojson x.destination_identifier));
    ]

let destination_configuration_to_yojson (x : destination_configuration) =
  assoc_to_yojson [ ("s3Configuration", Some (s3_configuration_to_yojson x.s3_configuration)) ]

let scheduled_query_state_to_yojson (x : scheduled_query_state) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let schedule_type_to_yojson (x : schedule_type) =
  match x with
  | AWS_MANAGED -> `String "AWS_MANAGED"
  | CUSTOMER_MANAGED -> `String "CUSTOMER_MANAGED"
  | Unknown_value v -> `String v

let timestamp_to_yojson = long_to_yojson

let execution_status_to_yojson (x : execution_status) =
  match x with
  | Timeout -> `String "Timeout"
  | Failed -> `String "Failed"
  | Complete -> `String "Complete"
  | InvalidQuery -> `String "InvalidQuery"
  | Running -> `String "Running"
  | Unknown_value v -> `String v

let scheduled_query_identifier_to_yojson = string_to_yojson

let update_scheduled_query_request_to_yojson (x : update_scheduled_query_request) =
  assoc_to_yojson
    [
      ("state", option_to_yojson scheduled_query_state_to_yojson x.state);
      ("executionRoleArn", Some (role_arn_to_yojson x.execution_role_arn));
      ("scheduleEndTime", option_to_yojson timestamp_to_yojson x.schedule_end_time);
      ("scheduleStartTime", option_to_yojson timestamp_to_yojson x.schedule_start_time);
      ( "destinationConfiguration",
        option_to_yojson destination_configuration_to_yojson x.destination_configuration );
      ("endTimeOffset", option_to_yojson end_time_offset_to_yojson x.end_time_offset);
      ("startTimeOffset", option_to_yojson start_time_offset_to_yojson x.start_time_offset);
      ("timezone", option_to_yojson schedule_timezone_to_yojson x.timezone);
      ("scheduleExpression", Some (schedule_expression_to_yojson x.schedule_expression));
      ( "logGroupIdentifiers",
        option_to_yojson scheduled_query_log_group_identifiers_to_yojson x.log_group_identifiers );
      ("queryString", Some (query_string_to_yojson x.query_string));
      ("queryLanguage", Some (query_language_to_yojson x.query_language));
      ("description", option_to_yojson scheduled_query_description_to_yojson x.description);
      ("identifier", Some (scheduled_query_identifier_to_yojson x.identifier));
    ]

let lookup_table_description_to_yojson = string_to_yojson
let table_body_to_yojson = string_to_yojson

let update_lookup_table_request_to_yojson (x : update_lookup_table_request) =
  assoc_to_yojson
    [
      ("kmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("tableBody", Some (table_body_to_yojson x.table_body));
      ("description", option_to_yojson lookup_table_description_to_yojson x.description);
      ("lookupTableArn", Some (arn_to_yojson x.lookup_table_arn));
    ]

let anomaly_detector_arn_to_yojson = string_to_yojson

let evaluation_frequency_to_yojson (x : evaluation_frequency) =
  match x with
  | ONE_HOUR -> `String "ONE_HOUR"
  | THIRTY_MIN -> `String "THIRTY_MIN"
  | FIFTEEN_MIN -> `String "FIFTEEN_MIN"
  | TEN_MIN -> `String "TEN_MIN"
  | FIVE_MIN -> `String "FIVE_MIN"
  | ONE_MIN -> `String "ONE_MIN"
  | Unknown_value v -> `String v

let filter_pattern_to_yojson = string_to_yojson
let anomaly_visibility_time_to_yojson = long_to_yojson
let boolean__to_yojson = bool_to_yojson

let update_log_anomaly_detector_request_to_yojson (x : update_log_anomaly_detector_request) =
  assoc_to_yojson
    [
      ("enabled", Some (boolean__to_yojson x.enabled));
      ( "anomalyVisibilityTime",
        option_to_yojson anomaly_visibility_time_to_yojson x.anomaly_visibility_time );
      ("filterPattern", option_to_yojson filter_pattern_to_yojson x.filter_pattern);
      ("evaluationFrequency", option_to_yojson evaluation_frequency_to_yojson x.evaluation_frequency);
      ("anomalyDetectorArn", Some (anomaly_detector_arn_to_yojson x.anomaly_detector_arn));
    ]

let delivery_id_to_yojson = string_to_yojson
let field_header_to_yojson = string_to_yojson
let record_fields_to_yojson tree = list_to_yojson field_header_to_yojson tree
let field_delimiter_to_yojson = string_to_yojson
let delivery_suffix_path_to_yojson = string_to_yojson

let s3_delivery_configuration_to_yojson (x : s3_delivery_configuration) =
  assoc_to_yojson
    [
      ("enableHiveCompatiblePath", option_to_yojson boolean__to_yojson x.enable_hive_compatible_path);
      ("suffixPath", option_to_yojson delivery_suffix_path_to_yojson x.suffix_path);
    ]

let update_delivery_configuration_request_to_yojson (x : update_delivery_configuration_request) =
  assoc_to_yojson
    [
      ( "s3DeliveryConfiguration",
        option_to_yojson s3_delivery_configuration_to_yojson x.s3_delivery_configuration );
      ("fieldDelimiter", option_to_yojson field_delimiter_to_yojson x.field_delimiter);
      ("recordFields", option_to_yojson record_fields_to_yojson x.record_fields);
      ("id", Some (delivery_id_to_yojson x.id));
    ]

let anomaly_id_to_yojson = string_to_yojson
let pattern_id_to_yojson = string_to_yojson

let suppression_type_to_yojson (x : suppression_type) =
  match x with
  | INFINITE -> `String "INFINITE"
  | LIMITED -> `String "LIMITED"
  | Unknown_value v -> `String v

let integer_to_yojson = int_to_yojson

let suppression_unit_to_yojson (x : suppression_unit) =
  match x with
  | HOURS -> `String "HOURS"
  | MINUTES -> `String "MINUTES"
  | SECONDS -> `String "SECONDS"
  | Unknown_value v -> `String v

let suppression_period_to_yojson (x : suppression_period) =
  assoc_to_yojson
    [
      ("suppressionUnit", option_to_yojson suppression_unit_to_yojson x.suppression_unit);
      ("value", option_to_yojson integer_to_yojson x.value);
    ]

let baseline_to_yojson = bool_to_yojson

let update_anomaly_request_to_yojson (x : update_anomaly_request) =
  assoc_to_yojson
    [
      ("baseline", option_to_yojson baseline_to_yojson x.baseline);
      ("suppressionPeriod", option_to_yojson suppression_period_to_yojson x.suppression_period);
      ("suppressionType", option_to_yojson suppression_type_to_yojson x.suppression_type);
      ("anomalyDetectorArn", Some (anomaly_detector_arn_to_yojson x.anomaly_detector_arn));
      ("patternId", option_to_yojson pattern_id_to_yojson x.pattern_id);
      ("anomalyId", option_to_yojson anomaly_id_to_yojson x.anomaly_id);
    ]

let amazon_resource_name_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (amazon_resource_name_to_yojson x.resource_arn));
    ]

let log_group_name_to_yojson = string_to_yojson
let tag_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_log_group_request_to_yojson (x : untag_log_group_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let unmask_to_yojson = bool_to_yojson
let key_to_yojson = string_to_yojson

let type__to_yojson (x : type_) =
  match x with
  | STRING -> `String "string"
  | DOUBLE -> `String "double"
  | INTEGER -> `String "integer"
  | BOOLEAN -> `String "boolean"
  | Unknown_value v -> `String v

let type_converter_entry_to_yojson (x : type_converter_entry) =
  assoc_to_yojson [ ("type", Some (type__to_yojson x.type_)); ("key", Some (key_to_yojson x.key)) ]

let type_converter_entries_to_yojson tree = list_to_yojson type_converter_entry_to_yojson tree

let type_converter_to_yojson (x : type_converter) =
  assoc_to_yojson [ ("entries", Some (type_converter_entries_to_yojson x.entries)) ]

let trim_string_with_keys_to_yojson tree = list_to_yojson with_key_to_yojson tree

let trim_string_to_yojson (x : trim_string) =
  assoc_to_yojson [ ("withKeys", Some (trim_string_with_keys_to_yojson x.with_keys)) ]

let query_id_to_yojson = string_to_yojson
let event_message_to_yojson = string_to_yojson
let to_key_to_yojson = string_to_yojson
let add_key_value_to_yojson = string_to_yojson
let overwrite_if_exists_to_yojson = bool_to_yojson

let add_key_entry_to_yojson (x : add_key_entry) =
  assoc_to_yojson
    [
      ("overwriteIfExists", option_to_yojson overwrite_if_exists_to_yojson x.overwrite_if_exists);
      ("value", Some (add_key_value_to_yojson x.value));
      ("key", Some (key_to_yojson x.key));
    ]

let add_key_entries_to_yojson tree = list_to_yojson add_key_entry_to_yojson tree

let add_keys_to_yojson (x : add_keys) =
  assoc_to_yojson [ ("entries", Some (add_key_entries_to_yojson x.entries)) ]

let source_to_yojson = string_to_yojson
let target_to_yojson = string_to_yojson

let copy_value_entry_to_yojson (x : copy_value_entry) =
  assoc_to_yojson
    [
      ("overwriteIfExists", option_to_yojson overwrite_if_exists_to_yojson x.overwrite_if_exists);
      ("target", Some (target_to_yojson x.target));
      ("source", Some (source_to_yojson x.source));
    ]

let copy_value_entries_to_yojson tree = list_to_yojson copy_value_entry_to_yojson tree

let copy_value_to_yojson (x : copy_value) =
  assoc_to_yojson [ ("entries", Some (copy_value_entries_to_yojson x.entries)) ]

let quote_character_to_yojson = string_to_yojson
let delimiter_to_yojson = string_to_yojson
let column_to_yojson = string_to_yojson
let columns_to_yojson tree = list_to_yojson column_to_yojson tree
let destination_field_to_yojson = string_to_yojson

let cs_v_to_yojson (x : cs_v) =
  assoc_to_yojson
    [
      ("destination", option_to_yojson destination_field_to_yojson x.destination);
      ("source", option_to_yojson source_to_yojson x.source);
      ("columns", option_to_yojson columns_to_yojson x.columns);
      ("delimiter", option_to_yojson delimiter_to_yojson x.delimiter);
      ("quoteCharacter", option_to_yojson quote_character_to_yojson x.quote_character);
    ]

let target_format_to_yojson = string_to_yojson
let match_pattern_to_yojson = string_to_yojson
let match_patterns_to_yojson tree = list_to_yojson match_pattern_to_yojson tree
let source_timezone_to_yojson = string_to_yojson
let target_timezone_to_yojson = string_to_yojson
let locale_to_yojson = string_to_yojson

let date_time_converter_to_yojson (x : date_time_converter) =
  assoc_to_yojson
    [
      ("locale", option_to_yojson locale_to_yojson x.locale);
      ("targetTimezone", option_to_yojson target_timezone_to_yojson x.target_timezone);
      ("sourceTimezone", option_to_yojson source_timezone_to_yojson x.source_timezone);
      ("matchPatterns", Some (match_patterns_to_yojson x.match_patterns));
      ("targetFormat", option_to_yojson target_format_to_yojson x.target_format);
      ("target", Some (target_to_yojson x.target));
      ("source", Some (source_to_yojson x.source));
    ]

let delete_with_keys_to_yojson tree = list_to_yojson with_key_to_yojson tree

let delete_keys_to_yojson (x : delete_keys) =
  assoc_to_yojson [ ("withKeys", Some (delete_with_keys_to_yojson x.with_keys)) ]

let grok_match_to_yojson = string_to_yojson

let grok_to_yojson (x : grok) =
  assoc_to_yojson
    [
      ("match", Some (grok_match_to_yojson x.match_));
      ("source", option_to_yojson source_to_yojson x.source);
    ]

let flatten_to_yojson = bool_to_yojson

let flattened_element_to_yojson (x : flattened_element) =
  match x with LAST -> `String "last" | FIRST -> `String "first" | Unknown_value v -> `String v

let list_to_map_to_yojson (x : list_to_map) =
  assoc_to_yojson
    [
      ("flattenedElement", option_to_yojson flattened_element_to_yojson x.flattened_element);
      ("flatten", option_to_yojson flatten_to_yojson x.flatten);
      ("target", option_to_yojson target_to_yojson x.target);
      ("valueKey", option_to_yojson value_key_to_yojson x.value_key);
      ("key", Some (key_to_yojson x.key));
      ("source", Some (source_to_yojson x.source));
    ]

let lower_case_string_with_keys_to_yojson tree = list_to_yojson with_key_to_yojson tree

let lower_case_string_to_yojson (x : lower_case_string) =
  assoc_to_yojson [ ("withKeys", Some (lower_case_string_with_keys_to_yojson x.with_keys)) ]

let move_key_entry_to_yojson (x : move_key_entry) =
  assoc_to_yojson
    [
      ("overwriteIfExists", option_to_yojson overwrite_if_exists_to_yojson x.overwrite_if_exists);
      ("target", Some (target_to_yojson x.target));
      ("source", Some (source_to_yojson x.source));
    ]

let move_key_entries_to_yojson tree = list_to_yojson move_key_entry_to_yojson tree

let move_keys_to_yojson (x : move_keys) =
  assoc_to_yojson [ ("entries", Some (move_key_entries_to_yojson x.entries)) ]

let parse_cloudfront_to_yojson (x : parse_cloudfront) =
  assoc_to_yojson [ ("source", option_to_yojson source_to_yojson x.source) ]

let parse_jso_n_to_yojson (x : parse_jso_n) =
  assoc_to_yojson
    [
      ("destination", option_to_yojson destination_field_to_yojson x.destination);
      ("source", option_to_yojson source_to_yojson x.source);
    ]

let parser_field_delimiter_to_yojson = string_to_yojson
let key_value_delimiter_to_yojson = string_to_yojson
let key_prefix_to_yojson = string_to_yojson
let non_match_value_to_yojson = string_to_yojson

let parse_key_value_to_yojson (x : parse_key_value) =
  assoc_to_yojson
    [
      ("overwriteIfExists", option_to_yojson overwrite_if_exists_to_yojson x.overwrite_if_exists);
      ("nonMatchValue", option_to_yojson non_match_value_to_yojson x.non_match_value);
      ("keyPrefix", option_to_yojson key_prefix_to_yojson x.key_prefix);
      ("keyValueDelimiter", option_to_yojson key_value_delimiter_to_yojson x.key_value_delimiter);
      ("fieldDelimiter", option_to_yojson parser_field_delimiter_to_yojson x.field_delimiter);
      ("destination", option_to_yojson destination_field_to_yojson x.destination);
      ("source", option_to_yojson source_to_yojson x.source);
    ]

let parse_route53_to_yojson (x : parse_route53) =
  assoc_to_yojson [ ("source", option_to_yojson source_to_yojson x.source) ]

let event_source_to_yojson (x : event_source) =
  match x with
  | AWSWAF -> `String "AWSWAF"
  | EKS_AUDIT -> `String "EKSAudit"
  | VPC_FLOW -> `String "VPCFlow"
  | ROUTE53_RESOLVER -> `String "Route53Resolver"
  | CLOUD_TRAIL -> `String "CloudTrail"
  | Unknown_value v -> `String v

let ocsf_version_to_yojson (x : ocsf_version) =
  match x with V1_5 -> `String "V1.5" | V1_1 -> `String "V1.1" | Unknown_value v -> `String v

let mapping_version_to_yojson = string_to_yojson

let parse_to_ocs_f_to_yojson (x : parse_to_ocs_f) =
  assoc_to_yojson
    [
      ("mappingVersion", option_to_yojson mapping_version_to_yojson x.mapping_version);
      ("ocsfVersion", Some (ocsf_version_to_yojson x.ocsf_version));
      ("eventSource", Some (event_source_to_yojson x.event_source));
      ("source", option_to_yojson source_to_yojson x.source);
    ]

let parse_postgres_to_yojson (x : parse_postgres) =
  assoc_to_yojson [ ("source", option_to_yojson source_to_yojson x.source) ]

let parse_vp_c_to_yojson (x : parse_vp_c) =
  assoc_to_yojson [ ("source", option_to_yojson source_to_yojson x.source) ]

let parse_wa_f_to_yojson (x : parse_wa_f) =
  assoc_to_yojson [ ("source", option_to_yojson source_to_yojson x.source) ]

let rename_to_to_yojson = string_to_yojson

let rename_key_entry_to_yojson (x : rename_key_entry) =
  assoc_to_yojson
    [
      ("overwriteIfExists", option_to_yojson overwrite_if_exists_to_yojson x.overwrite_if_exists);
      ("renameTo", Some (rename_to_to_yojson x.rename_to));
      ("key", Some (key_to_yojson x.key));
    ]

let rename_key_entries_to_yojson tree = list_to_yojson rename_key_entry_to_yojson tree

let rename_keys_to_yojson (x : rename_keys) =
  assoc_to_yojson [ ("entries", Some (rename_key_entries_to_yojson x.entries)) ]

let split_string_delimiter_to_yojson = string_to_yojson

let split_string_entry_to_yojson (x : split_string_entry) =
  assoc_to_yojson
    [
      ("delimiter", Some (split_string_delimiter_to_yojson x.delimiter));
      ("source", Some (source_to_yojson x.source));
    ]

let split_string_entries_to_yojson tree = list_to_yojson split_string_entry_to_yojson tree

let split_string_to_yojson (x : split_string) =
  assoc_to_yojson [ ("entries", Some (split_string_entries_to_yojson x.entries)) ]

let from_key_to_yojson = string_to_yojson

let substitute_string_entry_to_yojson (x : substitute_string_entry) =
  assoc_to_yojson
    [
      ("to", Some (to_key_to_yojson x.to_));
      ("from", Some (from_key_to_yojson x.from_));
      ("source", Some (source_to_yojson x.source));
    ]

let substitute_string_entries_to_yojson tree = list_to_yojson substitute_string_entry_to_yojson tree

let substitute_string_to_yojson (x : substitute_string) =
  assoc_to_yojson [ ("entries", Some (substitute_string_entries_to_yojson x.entries)) ]

let processor_to_yojson (x : processor) =
  assoc_to_yojson
    [
      ("upperCaseString", option_to_yojson upper_case_string_to_yojson x.upper_case_string);
      ("typeConverter", option_to_yojson type_converter_to_yojson x.type_converter);
      ("trimString", option_to_yojson trim_string_to_yojson x.trim_string);
      ("substituteString", option_to_yojson substitute_string_to_yojson x.substitute_string);
      ("splitString", option_to_yojson split_string_to_yojson x.split_string);
      ("renameKeys", option_to_yojson rename_keys_to_yojson x.rename_keys);
      ("parseWAF", option_to_yojson parse_wa_f_to_yojson x.parse_wa_f);
      ("parseVPC", option_to_yojson parse_vp_c_to_yojson x.parse_vp_c);
      ("parsePostgres", option_to_yojson parse_postgres_to_yojson x.parse_postgres);
      ("parseToOCSF", option_to_yojson parse_to_ocs_f_to_yojson x.parse_to_ocs_f);
      ("parseRoute53", option_to_yojson parse_route53_to_yojson x.parse_route53);
      ("parseKeyValue", option_to_yojson parse_key_value_to_yojson x.parse_key_value);
      ("parseJSON", option_to_yojson parse_jso_n_to_yojson x.parse_jso_n);
      ("parseCloudfront", option_to_yojson parse_cloudfront_to_yojson x.parse_cloudfront);
      ("moveKeys", option_to_yojson move_keys_to_yojson x.move_keys);
      ("lowerCaseString", option_to_yojson lower_case_string_to_yojson x.lower_case_string);
      ("listToMap", option_to_yojson list_to_map_to_yojson x.list_to_map);
      ("grok", option_to_yojson grok_to_yojson x.grok);
      ("deleteKeys", option_to_yojson delete_keys_to_yojson x.delete_keys);
      ("dateTimeConverter", option_to_yojson date_time_converter_to_yojson x.date_time_converter);
      ("csv", option_to_yojson cs_v_to_yojson x.csv);
      ("copyValue", option_to_yojson copy_value_to_yojson x.copy_value);
      ("addKeys", option_to_yojson add_keys_to_yojson x.add_keys);
    ]

let processors_to_yojson tree = list_to_yojson processor_to_yojson tree
let test_event_messages_to_yojson tree = list_to_yojson event_message_to_yojson tree

let test_transformer_request_to_yojson (x : test_transformer_request) =
  assoc_to_yojson
    [
      ("logEventMessages", Some (test_event_messages_to_yojson x.log_event_messages));
      ("transformerConfig", Some (processors_to_yojson x.transformer_config));
    ]

let test_metric_filter_request_to_yojson (x : test_metric_filter_request) =
  assoc_to_yojson
    [
      ("logEventMessages", Some (test_event_messages_to_yojson x.log_event_messages));
      ("filterPattern", Some (filter_pattern_to_yojson x.filter_pattern));
    ]

let target_arn_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson
let tags_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tags_to_yojson x.tags));
      ("resourceArn", Some (amazon_resource_name_to_yojson x.resource_arn));
    ]

let tag_log_group_request_to_yojson (x : tag_log_group_request) =
  assoc_to_yojson
    [
      ("tags", Some (tags_to_yojson x.tags));
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let tag_filter_key_to_yojson = string_to_yojson
let tag_filter_value_to_yojson = string_to_yojson
let tag_filter_values_to_yojson tree = list_to_yojson tag_filter_value_to_yojson tree

let tag_filter_to_yojson (x : tag_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson tag_filter_values_to_yojson x.values);
      ("key", Some (tag_filter_key_to_yojson x.key));
    ]

let tag_filters_to_yojson tree = list_to_yojson tag_filter_to_yojson tree
let system_field_to_yojson = string_to_yojson
let log_group_arn_to_yojson = string_to_yojson

let suppression_state_to_yojson (x : suppression_state) =
  match x with
  | UNSUPPRESSED -> `String "UNSUPPRESSED"
  | SUPPRESSED -> `String "SUPPRESSED"
  | Unknown_value v -> `String v

let filter_name_to_yojson = string_to_yojson
let destination_arn_to_yojson = string_to_yojson

let distribution_to_yojson (x : distribution) =
  match x with
  | ByLogStream -> `String "ByLogStream"
  | Random -> `String "Random"
  | Unknown_value v -> `String v

let apply_on_transformed_logs_to_yojson = bool_to_yojson
let field_selection_criteria_to_yojson = string_to_yojson
let emit_system_fields_to_yojson tree = list_to_yojson system_field_to_yojson tree

let stop_query_request_to_yojson (x : stop_query_request) =
  assoc_to_yojson [ ("queryId", Some (query_id_to_yojson x.query_id)) ]

let log_group_names_to_yojson tree = list_to_yojson log_group_name_to_yojson tree
let log_group_identifiers_to_yojson tree = list_to_yojson log_group_identifier_to_yojson tree
let events_limit_start_query_to_yojson = int_to_yojson

let start_query_request_to_yojson (x : start_query_request) =
  assoc_to_yojson
    [
      ("limit", option_to_yojson events_limit_start_query_to_yojson x.limit);
      ("queryString", Some (query_string_to_yojson x.query_string));
      ("endTime", Some (timestamp_to_yojson x.end_time));
      ("startTime", Some (timestamp_to_yojson x.start_time));
      ( "logGroupIdentifiers",
        option_to_yojson log_group_identifiers_to_yojson x.log_group_identifiers );
      ("logGroupNames", option_to_yojson log_group_names_to_yojson x.log_group_names);
      ("logGroupName", option_to_yojson log_group_name_to_yojson x.log_group_name);
      ("queryLanguage", option_to_yojson query_language_to_yojson x.query_language);
    ]

let start_live_tail_log_group_identifiers_to_yojson tree =
  list_to_yojson log_group_identifier_to_yojson tree

let log_stream_name_to_yojson = string_to_yojson
let input_log_stream_names_to_yojson tree = list_to_yojson log_stream_name_to_yojson tree

let start_live_tail_request_to_yojson (x : start_live_tail_request) =
  assoc_to_yojson
    [
      ("logEventFilterPattern", option_to_yojson filter_pattern_to_yojson x.log_event_filter_pattern);
      ( "logStreamNamePrefixes",
        option_to_yojson input_log_stream_names_to_yojson x.log_stream_name_prefixes );
      ("logStreamNames", option_to_yojson input_log_stream_names_to_yojson x.log_stream_names);
      ( "logGroupIdentifiers",
        Some (start_live_tail_log_group_identifiers_to_yojson x.log_group_identifiers) );
    ]

let start_from_head_to_yojson = bool_to_yojson

let standard_unit_to_yojson (x : standard_unit) =
  match x with
  | None_ -> `String "None"
  | CountSecond -> `String "Count/Second"
  | TerabitsSecond -> `String "Terabits/Second"
  | GigabitsSecond -> `String "Gigabits/Second"
  | MegabitsSecond -> `String "Megabits/Second"
  | KilobitsSecond -> `String "Kilobits/Second"
  | BitsSecond -> `String "Bits/Second"
  | TerabytesSecond -> `String "Terabytes/Second"
  | GigabytesSecond -> `String "Gigabytes/Second"
  | MegabytesSecond -> `String "Megabytes/Second"
  | KilobytesSecond -> `String "Kilobytes/Second"
  | BytesSecond -> `String "Bytes/Second"
  | Count -> `String "Count"
  | Percent -> `String "Percent"
  | Terabits -> `String "Terabits"
  | Gigabits -> `String "Gigabits"
  | Megabits -> `String "Megabits"
  | Kilobits -> `String "Kilobits"
  | Bits -> `String "Bits"
  | Terabytes -> `String "Terabytes"
  | Gigabytes -> `String "Gigabytes"
  | Megabytes -> `String "Megabytes"
  | Kilobytes -> `String "Kilobytes"
  | Bytes -> `String "Bytes"
  | Milliseconds -> `String "Milliseconds"
  | Microseconds -> `String "Microseconds"
  | Seconds -> `String "Seconds"
  | Unknown_value v -> `String v

let service_to_yojson = string_to_yojson
let sequence_token_to_yojson = string_to_yojson
let selection_criteria_to_yojson = string_to_yojson
let scope_to_yojson (x : scope) = match x with ALL -> `String "ALL" | Unknown_value v -> `String v
let s3_table_integration_source_identifier_to_yojson = string_to_yojson
let data_source_name_to_yojson = string_to_yojson
let data_source_type_to_yojson = string_to_yojson

let data_source_to_yojson (x : data_source) =
  assoc_to_yojson
    [
      ("type", option_to_yojson data_source_type_to_yojson x.type_);
      ("name", Some (data_source_name_to_yojson x.name));
    ]

let resource_type_to_yojson = string_to_yojson
let resource_types_to_yojson tree = list_to_yojson resource_type_to_yojson tree
let policy_name_to_yojson = string_to_yojson
let policy_document_to_yojson = string_to_yojson

let policy_scope_to_yojson (x : policy_scope) =
  match x with
  | RESOURCE -> `String "RESOURCE"
  | ACCOUNT -> `String "ACCOUNT"
  | Unknown_value v -> `String v

let expected_revision_id_to_yojson = string_to_yojson
let resource_identifier_to_yojson = string_to_yojson
let dashboard_viewer_principals_to_yojson tree = list_to_yojson arn_to_yojson tree
let collection_retention_days_to_yojson = int_to_yojson

let open_search_resource_config_to_yojson (x : open_search_resource_config) =
  assoc_to_yojson
    [
      ("retentionDays", Some (collection_retention_days_to_yojson x.retention_days));
      ("applicationArn", option_to_yojson arn_to_yojson x.application_arn);
      ( "dashboardViewerPrincipals",
        Some (dashboard_viewer_principals_to_yojson x.dashboard_viewer_principals) );
      ("dataSourceRoleArn", Some (arn_to_yojson x.data_source_role_arn));
      ("kmsKeyArn", option_to_yojson arn_to_yojson x.kms_key_arn);
    ]

let resource_config_to_yojson (x : resource_config) =
  match x with
  | OpenSearchResourceConfig arg ->
      assoc_to_yojson
        [ ("openSearchResourceConfig", Some (open_search_resource_config_to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "resource_config: Unknown_value has no value to serialise"

let query_status_to_yojson (x : query_status) =
  match x with
  | Unknown -> `String "Unknown"
  | Timeout -> `String "Timeout"
  | Cancelled -> `String "Cancelled"
  | Failed -> `String "Failed"
  | Complete -> `String "Complete"
  | Running -> `String "Running"
  | Scheduled -> `String "Scheduled"
  | Unknown_value v -> `String v

let query_parameter_name_to_yojson = string_to_yojson
let query_parameter_default_value_to_yojson = string_to_yojson
let query_parameter_description_to_yojson = string_to_yojson

let query_parameter_to_yojson (x : query_parameter) =
  assoc_to_yojson
    [
      ("description", option_to_yojson query_parameter_description_to_yojson x.description);
      ("defaultValue", option_to_yojson query_parameter_default_value_to_yojson x.default_value);
      ("name", Some (query_parameter_name_to_yojson x.name));
    ]

let query_parameter_list_to_yojson tree = list_to_yojson query_parameter_to_yojson tree
let query_list_max_results_to_yojson = int_to_yojson
let query_definition_string_to_yojson = string_to_yojson
let query_definition_name_to_yojson = string_to_yojson

let put_transformer_request_to_yojson (x : put_transformer_request) =
  assoc_to_yojson
    [
      ("transformerConfig", Some (processors_to_yojson x.transformer_config));
      ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier));
    ]

let put_syslog_configuration_request_to_yojson (x : put_syslog_configuration_request) =
  assoc_to_yojson
    [
      ("vpcEndpointId", option_to_yojson vpc_endpoint_id_to_yojson x.vpc_endpoint_id);
      ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier));
    ]

let put_subscription_filter_request_to_yojson (x : put_subscription_filter_request) =
  assoc_to_yojson
    [
      ("emitSystemFields", option_to_yojson emit_system_fields_to_yojson x.emit_system_fields);
      ( "fieldSelectionCriteria",
        option_to_yojson field_selection_criteria_to_yojson x.field_selection_criteria );
      ( "applyOnTransformedLogs",
        option_to_yojson apply_on_transformed_logs_to_yojson x.apply_on_transformed_logs );
      ("distribution", option_to_yojson distribution_to_yojson x.distribution);
      ("roleArn", option_to_yojson role_arn_to_yojson x.role_arn);
      ("destinationArn", Some (destination_arn_to_yojson x.destination_arn));
      ("filterPattern", Some (filter_pattern_to_yojson x.filter_pattern));
      ("filterName", Some (filter_name_to_yojson x.filter_name));
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let days_to_yojson = int_to_yojson

let put_retention_policy_request_to_yojson (x : put_retention_policy_request) =
  assoc_to_yojson
    [
      ("retentionInDays", Some (days_to_yojson x.retention_in_days));
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let put_resource_policy_request_to_yojson (x : put_resource_policy_request) =
  assoc_to_yojson
    [
      ("expectedRevisionId", option_to_yojson expected_revision_id_to_yojson x.expected_revision_id);
      ("resourceArn", option_to_yojson arn_to_yojson x.resource_arn);
      ("policyDocument", option_to_yojson policy_document_to_yojson x.policy_document);
      ("policyName", option_to_yojson policy_name_to_yojson x.policy_name);
    ]

let client_token_to_yojson = string_to_yojson

let put_query_definition_request_to_yojson (x : put_query_definition_request) =
  assoc_to_yojson
    [
      ("parameters", option_to_yojson query_parameter_list_to_yojson x.parameters);
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("queryString", Some (query_definition_string_to_yojson x.query_string));
      ("logGroupNames", option_to_yojson log_group_names_to_yojson x.log_group_names);
      ("queryDefinitionId", option_to_yojson query_id_to_yojson x.query_definition_id);
      ("name", Some (query_definition_name_to_yojson x.name));
      ("queryLanguage", option_to_yojson query_language_to_yojson x.query_language);
    ]

let metric_name_to_yojson = string_to_yojson
let metric_namespace_to_yojson = string_to_yojson
let metric_value_to_yojson = string_to_yojson
let default_value_to_yojson = double_to_yojson
let dimensions_value_to_yojson = string_to_yojson
let dimensions_key_to_yojson = string_to_yojson

let dimensions_to_yojson tree =
  map_to_yojson dimensions_key_to_yojson dimensions_value_to_yojson tree

let metric_transformation_to_yojson (x : metric_transformation) =
  assoc_to_yojson
    [
      ("unit", option_to_yojson standard_unit_to_yojson x.unit_);
      ("dimensions", option_to_yojson dimensions_to_yojson x.dimensions);
      ("defaultValue", option_to_yojson default_value_to_yojson x.default_value);
      ("metricValue", Some (metric_value_to_yojson x.metric_value));
      ("metricNamespace", Some (metric_namespace_to_yojson x.metric_namespace));
      ("metricName", Some (metric_name_to_yojson x.metric_name));
    ]

let metric_transformations_to_yojson tree = list_to_yojson metric_transformation_to_yojson tree

let put_metric_filter_request_to_yojson (x : put_metric_filter_request) =
  assoc_to_yojson
    [
      ( "emitSystemFieldDimensions",
        option_to_yojson emit_system_fields_to_yojson x.emit_system_field_dimensions );
      ( "fieldSelectionCriteria",
        option_to_yojson field_selection_criteria_to_yojson x.field_selection_criteria );
      ( "applyOnTransformedLogs",
        option_to_yojson apply_on_transformed_logs_to_yojson x.apply_on_transformed_logs );
      ("metricTransformations", Some (metric_transformations_to_yojson x.metric_transformations));
      ("filterPattern", Some (filter_pattern_to_yojson x.filter_pattern));
      ("filterName", Some (filter_name_to_yojson x.filter_name));
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let deletion_protection_enabled_to_yojson = bool_to_yojson

let put_log_group_deletion_protection_request_to_yojson
    (x : put_log_group_deletion_protection_request) =
  assoc_to_yojson
    [
      ( "deletionProtectionEnabled",
        Some (deletion_protection_enabled_to_yojson x.deletion_protection_enabled) );
      ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier));
    ]

let input_log_event_to_yojson (x : input_log_event) =
  assoc_to_yojson
    [
      ("message", Some (event_message_to_yojson x.message));
      ("timestamp", Some (timestamp_to_yojson x.timestamp));
    ]

let input_log_events_to_yojson tree = list_to_yojson input_log_event_to_yojson tree
let entity_key_attributes_value_to_yojson = string_to_yojson
let entity_key_attributes_key_to_yojson = string_to_yojson

let entity_key_attributes_to_yojson tree =
  map_to_yojson entity_key_attributes_key_to_yojson entity_key_attributes_value_to_yojson tree

let entity_attributes_value_to_yojson = string_to_yojson
let entity_attributes_key_to_yojson = string_to_yojson

let entity_attributes_to_yojson tree =
  map_to_yojson entity_attributes_key_to_yojson entity_attributes_value_to_yojson tree

let entity_to_yojson (x : entity) =
  assoc_to_yojson
    [
      ("attributes", option_to_yojson entity_attributes_to_yojson x.attributes);
      ("keyAttributes", option_to_yojson entity_key_attributes_to_yojson x.key_attributes);
    ]

let put_log_events_request_to_yojson (x : put_log_events_request) =
  assoc_to_yojson
    [
      ("entity", option_to_yojson entity_to_yojson x.entity);
      ("sequenceToken", option_to_yojson sequence_token_to_yojson x.sequence_token);
      ("logEvents", Some (input_log_events_to_yojson x.log_events));
      ("logStreamName", Some (log_stream_name_to_yojson x.log_stream_name));
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let integration_name_to_yojson = string_to_yojson

let integration_status_to_yojson (x : integration_status) =
  match x with
  | FAILED -> `String "FAILED"
  | ACTIVE -> `String "ACTIVE"
  | PROVISIONING -> `String "PROVISIONING"
  | Unknown_value v -> `String v

let integration_type_to_yojson (x : integration_type) =
  match x with OPENSEARCH -> `String "OPENSEARCH" | Unknown_value v -> `String v

let put_integration_request_to_yojson (x : put_integration_request) =
  assoc_to_yojson
    [
      ("integrationType", Some (integration_type_to_yojson x.integration_type));
      ("resourceConfig", Some (resource_config_to_yojson x.resource_config));
      ("integrationName", Some (integration_name_to_yojson x.integration_name));
    ]

let put_index_policy_request_to_yojson (x : put_index_policy_request) =
  assoc_to_yojson
    [
      ("policyDocument", Some (policy_document_to_yojson x.policy_document));
      ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier));
    ]

let destination_name_to_yojson = string_to_yojson
let access_policy_to_yojson = string_to_yojson

let put_destination_request_to_yojson (x : put_destination_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ("roleArn", Some (role_arn_to_yojson x.role_arn));
      ("targetArn", Some (target_arn_to_yojson x.target_arn));
      ("destinationName", Some (destination_name_to_yojson x.destination_name));
    ]

let force_update_to_yojson = bool_to_yojson

let put_destination_policy_request_to_yojson (x : put_destination_policy_request) =
  assoc_to_yojson
    [
      ("forceUpdate", option_to_yojson force_update_to_yojson x.force_update);
      ("accessPolicy", Some (access_policy_to_yojson x.access_policy));
      ("destinationName", Some (destination_name_to_yojson x.destination_name));
    ]

let delivery_source_name_to_yojson = string_to_yojson
let log_type_to_yojson = string_to_yojson
let delivery_source_configuration_value_to_yojson = string_to_yojson
let delivery_source_configuration_key_to_yojson = string_to_yojson

let delivery_source_configuration_to_yojson tree =
  map_to_yojson delivery_source_configuration_key_to_yojson
    delivery_source_configuration_value_to_yojson tree

let put_delivery_source_request_to_yojson (x : put_delivery_source_request) =
  assoc_to_yojson
    [
      ( "deliverySourceConfiguration",
        option_to_yojson delivery_source_configuration_to_yojson x.delivery_source_configuration );
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ("logType", Some (log_type_to_yojson x.log_type));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
      ("name", Some (delivery_source_name_to_yojson x.name));
    ]

let delivery_destination_name_to_yojson = string_to_yojson

let delivery_destination_type_to_yojson (x : delivery_destination_type) =
  match x with
  | XRAY -> `String "XRAY"
  | FH -> `String "FH"
  | CWL -> `String "CWL"
  | S3 -> `String "S3"
  | Unknown_value v -> `String v

let output_format_to_yojson (x : output_format) =
  match x with
  | PARQUET -> `String "parquet"
  | RAW -> `String "raw"
  | W3C -> `String "w3c"
  | PLAIN -> `String "plain"
  | JSON -> `String "json"
  | Unknown_value v -> `String v

let delivery_destination_configuration_to_yojson (x : delivery_destination_configuration) =
  assoc_to_yojson [ ("destinationResourceArn", Some (arn_to_yojson x.destination_resource_arn)) ]

let put_delivery_destination_request_to_yojson (x : put_delivery_destination_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ( "deliveryDestinationType",
        option_to_yojson delivery_destination_type_to_yojson x.delivery_destination_type );
      ( "deliveryDestinationConfiguration",
        option_to_yojson delivery_destination_configuration_to_yojson
          x.delivery_destination_configuration );
      ("outputFormat", option_to_yojson output_format_to_yojson x.output_format);
      ("name", Some (delivery_destination_name_to_yojson x.name));
    ]

let delivery_destination_policy_to_yojson = string_to_yojson

let put_delivery_destination_policy_request_to_yojson (x : put_delivery_destination_policy_request)
    =
  assoc_to_yojson
    [
      ( "deliveryDestinationPolicy",
        Some (delivery_destination_policy_to_yojson x.delivery_destination_policy) );
      ( "deliveryDestinationName",
        Some (delivery_destination_name_to_yojson x.delivery_destination_name) );
    ]

let data_protection_policy_document_to_yojson = string_to_yojson

let put_data_protection_policy_request_to_yojson (x : put_data_protection_policy_request) =
  assoc_to_yojson
    [
      ("policyDocument", Some (data_protection_policy_document_to_yojson x.policy_document));
      ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier));
    ]

let bearer_token_authentication_enabled_to_yojson = bool_to_yojson

let put_bearer_token_authentication_request_to_yojson (x : put_bearer_token_authentication_request)
    =
  assoc_to_yojson
    [
      ( "bearerTokenAuthenticationEnabled",
        Some (bearer_token_authentication_enabled_to_yojson x.bearer_token_authentication_enabled)
      );
      ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier));
    ]

let account_policy_document_to_yojson = string_to_yojson

let policy_type_to_yojson (x : policy_type) =
  match x with
  | METRIC_EXTRACTION_POLICY -> `String "METRIC_EXTRACTION_POLICY"
  | TRANSFORMER_POLICY -> `String "TRANSFORMER_POLICY"
  | FIELD_INDEX_POLICY -> `String "FIELD_INDEX_POLICY"
  | SUBSCRIPTION_FILTER_POLICY -> `String "SUBSCRIPTION_FILTER_POLICY"
  | DATA_PROTECTION_POLICY -> `String "DATA_PROTECTION_POLICY"
  | Unknown_value v -> `String v

let put_account_policy_request_to_yojson (x : put_account_policy_request) =
  assoc_to_yojson
    [
      ("selectionCriteria", option_to_yojson selection_criteria_to_yojson x.selection_criteria);
      ("scope", option_to_yojson scope_to_yojson x.scope);
      ("policyType", Some (policy_type_to_yojson x.policy_type));
      ("policyDocument", Some (account_policy_document_to_yojson x.policy_document));
      ("policyName", Some (policy_name_to_yojson x.policy_name));
    ]

let order_by_to_yojson (x : order_by) =
  match x with
  | LastEventTime -> `String "LastEventTime"
  | LogStreamName -> `String "LogStreamName"
  | Unknown_value v -> `String v

let next_token_to_yojson = string_to_yojson
let lookup_table_name_to_yojson = string_to_yojson

let list_tags_log_group_request_to_yojson (x : list_tags_log_group_request) =
  assoc_to_yojson [ ("logGroupName", Some (log_group_name_to_yojson x.log_group_name)) ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (amazon_resource_name_to_yojson x.resource_arn)) ]

let list_syslog_configurations_max_results_to_yojson = int_to_yojson

let list_syslog_configurations_request_to_yojson (x : list_syslog_configurations_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson list_syslog_configurations_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("vpcEndpointId", option_to_yojson vpc_endpoint_id_to_yojson x.vpc_endpoint_id);
      ("logGroupIdentifier", option_to_yojson log_group_identifier_to_yojson x.log_group_identifier);
    ]

let list_sources_for_s3_table_integration_max_results_to_yojson = int_to_yojson

let list_sources_for_s3_table_integration_request_to_yojson
    (x : list_sources_for_s3_table_integration_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson list_sources_for_s3_table_integration_max_results_to_yojson x.max_results
      );
      ("integrationArn", Some (arn_to_yojson x.integration_arn));
    ]

let list_scheduled_queries_max_results_to_yojson = int_to_yojson

let list_scheduled_queries_request_to_yojson (x : list_scheduled_queries_request) =
  assoc_to_yojson
    [
      ("scheduleType", option_to_yojson schedule_type_to_yojson x.schedule_type);
      ("state", option_to_yojson scheduled_query_state_to_yojson x.state);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson list_scheduled_queries_max_results_to_yojson x.max_results);
    ]

let list_log_groups_for_query_max_results_to_yojson = int_to_yojson

let list_log_groups_for_query_request_to_yojson (x : list_log_groups_for_query_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson list_log_groups_for_query_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("queryId", Some (query_id_to_yojson x.query_id));
    ]

let log_group_class_to_yojson (x : log_group_class) =
  match x with
  | DELIVERY -> `String "DELIVERY"
  | INFREQUENT_ACCESS -> `String "INFREQUENT_ACCESS"
  | STANDARD -> `String "STANDARD"
  | Unknown_value v -> `String v

let log_group_name_regex_pattern_to_yojson = string_to_yojson
let include_linked_accounts_to_yojson = bool_to_yojson
let account_ids_to_yojson tree = list_to_yojson account_id_to_yojson tree
let list_limit_to_yojson = int_to_yojson

let data_source_filter_to_yojson (x : data_source_filter) =
  assoc_to_yojson
    [
      ("type", option_to_yojson data_source_type_to_yojson x.type_);
      ("name", Some (data_source_name_to_yojson x.name));
    ]

let data_source_filters_to_yojson tree = list_to_yojson data_source_filter_to_yojson tree
let field_index_name_to_yojson = string_to_yojson
let field_index_names_to_yojson tree = list_to_yojson field_index_name_to_yojson tree

let list_log_groups_request_to_yojson (x : list_log_groups_request) =
  assoc_to_yojson
    [
      ("logGroupTags", option_to_yojson tag_filters_to_yojson x.log_group_tags);
      ("fieldIndexNames", option_to_yojson field_index_names_to_yojson x.field_index_names);
      ("dataSources", option_to_yojson data_source_filters_to_yojson x.data_sources);
      ("limit", option_to_yojson list_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("accountIdentifiers", option_to_yojson account_ids_to_yojson x.account_identifiers);
      ( "includeLinkedAccounts",
        option_to_yojson include_linked_accounts_to_yojson x.include_linked_accounts );
      ("logGroupClass", option_to_yojson log_group_class_to_yojson x.log_group_class);
      ( "logGroupNamePattern",
        option_to_yojson log_group_name_regex_pattern_to_yojson x.log_group_name_pattern );
    ]

let detector_name_to_yojson = string_to_yojson
let log_group_arn_list_to_yojson tree = list_to_yojson log_group_arn_to_yojson tree
let list_log_anomaly_detectors_limit_to_yojson = int_to_yojson

let list_log_anomaly_detectors_request_to_yojson (x : list_log_anomaly_detectors_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("limit", option_to_yojson list_log_anomaly_detectors_limit_to_yojson x.limit);
      ("filterLogGroupArn", option_to_yojson log_group_arn_to_yojson x.filter_log_group_arn);
    ]

let integration_name_prefix_to_yojson = string_to_yojson

let list_integrations_request_to_yojson (x : list_integrations_request) =
  assoc_to_yojson
    [
      ("integrationStatus", option_to_yojson integration_status_to_yojson x.integration_status);
      ("integrationType", option_to_yojson integration_type_to_yojson x.integration_type);
      ( "integrationNamePrefix",
        option_to_yojson integration_name_prefix_to_yojson x.integration_name_prefix );
    ]

let list_anomalies_limit_to_yojson = int_to_yojson

let list_anomalies_request_to_yojson (x : list_anomalies_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("limit", option_to_yojson list_anomalies_limit_to_yojson x.limit);
      ("suppressionState", option_to_yojson suppression_state_to_yojson x.suppression_state);
      ("anomalyDetectorArn", option_to_yojson anomaly_detector_arn_to_yojson x.anomaly_detector_arn);
    ]

let list_aggregate_log_group_summaries_group_by_to_yojson
    (x : list_aggregate_log_group_summaries_group_by) =
  match x with
  | DATA_SOURCE_NAME_AND_TYPE -> `String "DATA_SOURCE_NAME_AND_TYPE"
  | DATA_SOURCE_NAME_TYPE_AND_FORMAT -> `String "DATA_SOURCE_NAME_TYPE_AND_FORMAT"
  | Unknown_value v -> `String v

let list_log_groups_request_limit_to_yojson = int_to_yojson

let list_aggregate_log_group_summaries_request_to_yojson
    (x : list_aggregate_log_group_summaries_request) =
  assoc_to_yojson
    [
      ("limit", option_to_yojson list_log_groups_request_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("groupBy", Some (list_aggregate_log_group_summaries_group_by_to_yojson x.group_by));
      ("dataSources", option_to_yojson data_source_filters_to_yojson x.data_sources);
      ( "logGroupNamePattern",
        option_to_yojson log_group_name_regex_pattern_to_yojson x.log_group_name_pattern );
      ("logGroupClass", option_to_yojson log_group_class_to_yojson x.log_group_class);
      ( "includeLinkedAccounts",
        option_to_yojson include_linked_accounts_to_yojson x.include_linked_accounts );
      ("accountIdentifiers", option_to_yojson account_ids_to_yojson x.account_identifiers);
    ]

let get_transformer_request_to_yojson (x : get_transformer_request) =
  assoc_to_yojson
    [ ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier)) ]

let execution_status_list_to_yojson tree = list_to_yojson execution_status_to_yojson tree
let get_scheduled_query_history_max_results_to_yojson = int_to_yojson

let get_scheduled_query_history_request_to_yojson (x : get_scheduled_query_history_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson get_scheduled_query_history_max_results_to_yojson x.max_results );
      ("executionStatuses", option_to_yojson execution_status_list_to_yojson x.execution_statuses);
      ("endTime", Some (timestamp_to_yojson x.end_time));
      ("startTime", Some (timestamp_to_yojson x.start_time));
      ("identifier", Some (scheduled_query_identifier_to_yojson x.identifier));
    ]

let get_scheduled_query_request_to_yojson (x : get_scheduled_query_request) =
  assoc_to_yojson [ ("identifier", Some (scheduled_query_identifier_to_yojson x.identifier)) ]

let get_query_results_next_token_to_yojson = string_to_yojson
let get_query_results_max_items_to_yojson = int_to_yojson

let get_query_results_request_to_yojson (x : get_query_results_request) =
  assoc_to_yojson
    [
      ("maxItems", option_to_yojson get_query_results_max_items_to_yojson x.max_items);
      ("nextToken", option_to_yojson get_query_results_next_token_to_yojson x.next_token);
      ("queryId", Some (query_id_to_yojson x.query_id));
    ]

let get_lookup_table_request_to_yojson (x : get_lookup_table_request) =
  assoc_to_yojson [ ("lookupTableArn", Some (arn_to_yojson x.lookup_table_arn)) ]

let log_record_pointer_to_yojson = string_to_yojson

let get_log_record_request_to_yojson (x : get_log_record_request) =
  assoc_to_yojson
    [
      ("unmask", option_to_yojson unmask_to_yojson x.unmask);
      ("logRecordPointer", Some (log_record_pointer_to_yojson x.log_record_pointer));
    ]

let log_object_pointer_to_yojson = string_to_yojson

let get_log_object_request_to_yojson (x : get_log_object_request) =
  assoc_to_yojson
    [
      ("logObjectPointer", Some (log_object_pointer_to_yojson x.log_object_pointer));
      ("unmask", option_to_yojson unmask_to_yojson x.unmask);
    ]

let get_log_group_fields_request_to_yojson (x : get_log_group_fields_request) =
  assoc_to_yojson
    [
      ("logGroupIdentifier", option_to_yojson log_group_identifier_to_yojson x.log_group_identifier);
      ("time", option_to_yojson timestamp_to_yojson x.time);
      ("logGroupName", option_to_yojson log_group_name_to_yojson x.log_group_name);
    ]

let get_log_fields_request_to_yojson (x : get_log_fields_request) =
  assoc_to_yojson
    [
      ("dataSourceType", Some (data_source_type_to_yojson x.data_source_type));
      ("dataSourceName", Some (data_source_name_to_yojson x.data_source_name));
    ]

let events_limit_to_yojson = int_to_yojson

let get_log_events_request_to_yojson (x : get_log_events_request) =
  assoc_to_yojson
    [
      ("unmask", option_to_yojson unmask_to_yojson x.unmask);
      ("startFromHead", option_to_yojson start_from_head_to_yojson x.start_from_head);
      ("limit", option_to_yojson events_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("endTime", option_to_yojson timestamp_to_yojson x.end_time);
      ("startTime", option_to_yojson timestamp_to_yojson x.start_time);
      ("logStreamName", Some (log_stream_name_to_yojson x.log_stream_name));
      ("logGroupIdentifier", option_to_yojson log_group_identifier_to_yojson x.log_group_identifier);
      ("logGroupName", option_to_yojson log_group_name_to_yojson x.log_group_name);
    ]

let get_log_anomaly_detector_request_to_yojson (x : get_log_anomaly_detector_request) =
  assoc_to_yojson
    [ ("anomalyDetectorArn", Some (anomaly_detector_arn_to_yojson x.anomaly_detector_arn)) ]

let get_integration_request_to_yojson (x : get_integration_request) =
  assoc_to_yojson [ ("integrationName", Some (integration_name_to_yojson x.integration_name)) ]

let get_delivery_source_request_to_yojson (x : get_delivery_source_request) =
  assoc_to_yojson [ ("name", Some (delivery_source_name_to_yojson x.name)) ]

let get_delivery_destination_policy_request_to_yojson (x : get_delivery_destination_policy_request)
    =
  assoc_to_yojson
    [
      ( "deliveryDestinationName",
        Some (delivery_destination_name_to_yojson x.delivery_destination_name) );
    ]

let get_delivery_destination_request_to_yojson (x : get_delivery_destination_request) =
  assoc_to_yojson [ ("name", Some (delivery_destination_name_to_yojson x.name)) ]

let get_delivery_request_to_yojson (x : get_delivery_request) =
  assoc_to_yojson [ ("id", Some (delivery_id_to_yojson x.id)) ]

let get_data_protection_policy_request_to_yojson (x : get_data_protection_policy_request) =
  assoc_to_yojson
    [ ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier)) ]

let interleaved_to_yojson = bool_to_yojson

let filter_log_events_request_to_yojson (x : filter_log_events_request) =
  assoc_to_yojson
    [
      ("unmask", option_to_yojson unmask_to_yojson x.unmask);
      ("interleaved", option_to_yojson interleaved_to_yojson x.interleaved);
      ("startFromHead", option_to_yojson start_from_head_to_yojson x.start_from_head);
      ("limit", option_to_yojson events_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filterPattern", option_to_yojson filter_pattern_to_yojson x.filter_pattern);
      ("endTime", option_to_yojson timestamp_to_yojson x.end_time);
      ("startTime", option_to_yojson timestamp_to_yojson x.start_time);
      ("logStreamNamePrefix", option_to_yojson log_stream_name_to_yojson x.log_stream_name_prefix);
      ("logStreamNames", option_to_yojson input_log_stream_names_to_yojson x.log_stream_names);
      ("logGroupIdentifier", option_to_yojson log_group_identifier_to_yojson x.log_group_identifier);
      ("logGroupName", option_to_yojson log_group_name_to_yojson x.log_group_name);
    ]

let disassociate_source_from_s3_table_integration_request_to_yojson
    (x : disassociate_source_from_s3_table_integration_request) =
  assoc_to_yojson
    [ ("identifier", Some (s3_table_integration_source_identifier_to_yojson x.identifier)) ]

let disassociate_kms_key_request_to_yojson (x : disassociate_kms_key_request) =
  assoc_to_yojson
    [
      ("resourceIdentifier", option_to_yojson resource_identifier_to_yojson x.resource_identifier);
      ("logGroupName", option_to_yojson log_group_name_to_yojson x.log_group_name);
    ]

let describe_limit_to_yojson = int_to_yojson

let describe_subscription_filters_request_to_yojson (x : describe_subscription_filters_request) =
  assoc_to_yojson
    [
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filterNamePrefix", option_to_yojson filter_name_to_yojson x.filter_name_prefix);
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let describe_resource_policies_request_to_yojson (x : describe_resource_policies_request) =
  assoc_to_yojson
    [
      ("policyScope", option_to_yojson policy_scope_to_yojson x.policy_scope);
      ("resourceArn", option_to_yojson arn_to_yojson x.resource_arn);
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let describe_query_definitions_request_to_yojson (x : describe_query_definitions_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson query_list_max_results_to_yojson x.max_results);
      ( "queryDefinitionNamePrefix",
        option_to_yojson query_definition_name_to_yojson x.query_definition_name_prefix );
      ("queryLanguage", option_to_yojson query_language_to_yojson x.query_language);
    ]

let describe_queries_max_results_to_yojson = int_to_yojson

let describe_queries_request_to_yojson (x : describe_queries_request) =
  assoc_to_yojson
    [
      ("queryLanguage", option_to_yojson query_language_to_yojson x.query_language);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson describe_queries_max_results_to_yojson x.max_results);
      ("status", option_to_yojson query_status_to_yojson x.status);
      ("logGroupName", option_to_yojson log_group_name_to_yojson x.log_group_name);
    ]

let describe_metric_filters_request_to_yojson (x : describe_metric_filters_request) =
  assoc_to_yojson
    [
      ("metricNamespace", option_to_yojson metric_namespace_to_yojson x.metric_namespace);
      ("metricName", option_to_yojson metric_name_to_yojson x.metric_name);
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filterNamePrefix", option_to_yojson filter_name_to_yojson x.filter_name_prefix);
      ("logGroupName", option_to_yojson log_group_name_to_yojson x.log_group_name);
    ]

let describe_lookup_tables_max_results_to_yojson = int_to_yojson

let describe_lookup_tables_request_to_yojson (x : describe_lookup_tables_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson describe_lookup_tables_max_results_to_yojson x.max_results);
      ( "lookupTableNamePrefix",
        option_to_yojson lookup_table_name_to_yojson x.lookup_table_name_prefix );
    ]

let descending_to_yojson = bool_to_yojson

let describe_log_streams_request_to_yojson (x : describe_log_streams_request) =
  assoc_to_yojson
    [
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("descending", option_to_yojson descending_to_yojson x.descending);
      ("orderBy", option_to_yojson order_by_to_yojson x.order_by);
      ("logStreamNamePrefix", option_to_yojson log_stream_name_to_yojson x.log_stream_name_prefix);
      ("logGroupIdentifier", option_to_yojson log_group_identifier_to_yojson x.log_group_identifier);
      ("logGroupName", option_to_yojson log_group_name_to_yojson x.log_group_name);
    ]

let log_group_name_pattern_to_yojson = string_to_yojson

let describe_log_groups_log_group_identifiers_to_yojson tree =
  list_to_yojson log_group_identifier_to_yojson tree

let describe_log_groups_request_to_yojson (x : describe_log_groups_request) =
  assoc_to_yojson
    [
      ( "logGroupIdentifiers",
        option_to_yojson describe_log_groups_log_group_identifiers_to_yojson x.log_group_identifiers
      );
      ("logGroupClass", option_to_yojson log_group_class_to_yojson x.log_group_class);
      ( "includeLinkedAccounts",
        option_to_yojson include_linked_accounts_to_yojson x.include_linked_accounts );
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "logGroupNamePattern",
        option_to_yojson log_group_name_pattern_to_yojson x.log_group_name_pattern );
      ("logGroupNamePrefix", option_to_yojson log_group_name_to_yojson x.log_group_name_prefix);
      ("accountIdentifiers", option_to_yojson account_ids_to_yojson x.account_identifiers);
    ]

let describe_index_policies_log_group_identifiers_to_yojson tree =
  list_to_yojson log_group_identifier_to_yojson tree

let describe_index_policies_request_to_yojson (x : describe_index_policies_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "logGroupIdentifiers",
        Some (describe_index_policies_log_group_identifiers_to_yojson x.log_group_identifiers) );
    ]

let import_id_to_yojson = string_to_yojson

let import_status_to_yojson (x : import_status) =
  match x with
  | FAILED -> `String "FAILED"
  | COMPLETED -> `String "COMPLETED"
  | CANCELLED -> `String "CANCELLED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | Unknown_value v -> `String v

let import_filter_to_yojson (x : import_filter) =
  assoc_to_yojson
    [
      ("endEventTime", option_to_yojson timestamp_to_yojson x.end_event_time);
      ("startEventTime", option_to_yojson timestamp_to_yojson x.start_event_time);
    ]

let describe_import_tasks_request_to_yojson (x : describe_import_tasks_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("importSourceArn", option_to_yojson arn_to_yojson x.import_source_arn);
      ("importStatus", option_to_yojson import_status_to_yojson x.import_status);
      ("importId", option_to_yojson import_id_to_yojson x.import_id);
    ]

let import_status_list_to_yojson tree = list_to_yojson import_status_to_yojson tree

let describe_import_task_batches_request_to_yojson (x : describe_import_task_batches_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("batchImportStatus", option_to_yojson import_status_list_to_yojson x.batch_import_status);
      ("importId", Some (import_id_to_yojson x.import_id));
    ]

let describe_field_indexes_log_group_identifiers_to_yojson tree =
  list_to_yojson log_group_identifier_to_yojson tree

let describe_field_indexes_request_to_yojson (x : describe_field_indexes_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "logGroupIdentifiers",
        Some (describe_field_indexes_log_group_identifiers_to_yojson x.log_group_identifiers) );
    ]

let export_task_id_to_yojson = string_to_yojson
let export_task_name_to_yojson = string_to_yojson
let export_destination_bucket_to_yojson = string_to_yojson
let export_destination_prefix_to_yojson = string_to_yojson

let export_task_status_code_to_yojson (x : export_task_status_code) =
  match x with
  | RUNNING -> `String "RUNNING"
  | PENDING_CANCEL -> `String "PENDING_CANCEL"
  | PENDING -> `String "PENDING"
  | FAILED -> `String "FAILED"
  | COMPLETED -> `String "COMPLETED"
  | CANCELLED -> `String "CANCELLED"
  | Unknown_value v -> `String v

let describe_export_tasks_request_to_yojson (x : describe_export_tasks_request) =
  assoc_to_yojson
    [
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("statusCode", option_to_yojson export_task_status_code_to_yojson x.status_code);
      ("taskId", option_to_yojson export_task_id_to_yojson x.task_id);
    ]

let describe_destinations_request_to_yojson (x : describe_destinations_request) =
  assoc_to_yojson
    [
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "DestinationNamePrefix",
        option_to_yojson destination_name_to_yojson x.destination_name_prefix );
    ]

let describe_delivery_sources_request_to_yojson (x : describe_delivery_sources_request) =
  assoc_to_yojson
    [
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let describe_delivery_destinations_request_to_yojson (x : describe_delivery_destinations_request) =
  assoc_to_yojson
    [
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let describe_deliveries_request_to_yojson (x : describe_deliveries_request) =
  assoc_to_yojson
    [
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let log_types_to_yojson tree = list_to_yojson log_type_to_yojson tree

let delivery_destination_types_to_yojson tree =
  list_to_yojson delivery_destination_type_to_yojson tree

let describe_configuration_templates_request_to_yojson
    (x : describe_configuration_templates_request) =
  assoc_to_yojson
    [
      ("limit", option_to_yojson describe_limit_to_yojson x.limit);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "deliveryDestinationTypes",
        option_to_yojson delivery_destination_types_to_yojson x.delivery_destination_types );
      ("resourceTypes", option_to_yojson resource_types_to_yojson x.resource_types);
      ("logTypes", option_to_yojson log_types_to_yojson x.log_types);
      ("service", option_to_yojson service_to_yojson x.service);
    ]

let describe_account_policies_request_to_yojson (x : describe_account_policies_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("accountIdentifiers", option_to_yojson account_ids_to_yojson x.account_identifiers);
      ("policyName", option_to_yojson policy_name_to_yojson x.policy_name);
      ("policyType", Some (policy_type_to_yojson x.policy_type));
    ]

let delete_transformer_request_to_yojson (x : delete_transformer_request) =
  assoc_to_yojson
    [ ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier)) ]

let delete_syslog_configuration_request_to_yojson (x : delete_syslog_configuration_request) =
  assoc_to_yojson
    [
      ("vpcEndpointId", option_to_yojson vpc_endpoint_id_to_yojson x.vpc_endpoint_id);
      ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier));
    ]

let delete_subscription_filter_request_to_yojson (x : delete_subscription_filter_request) =
  assoc_to_yojson
    [
      ("filterName", Some (filter_name_to_yojson x.filter_name));
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let delete_scheduled_query_request_to_yojson (x : delete_scheduled_query_request) =
  assoc_to_yojson [ ("identifier", Some (scheduled_query_identifier_to_yojson x.identifier)) ]

let delete_retention_policy_request_to_yojson (x : delete_retention_policy_request) =
  assoc_to_yojson [ ("logGroupName", Some (log_group_name_to_yojson x.log_group_name)) ]

let delete_resource_policy_request_to_yojson (x : delete_resource_policy_request) =
  assoc_to_yojson
    [
      ("expectedRevisionId", option_to_yojson expected_revision_id_to_yojson x.expected_revision_id);
      ("resourceArn", option_to_yojson arn_to_yojson x.resource_arn);
      ("policyName", option_to_yojson policy_name_to_yojson x.policy_name);
    ]

let delete_query_definition_request_to_yojson (x : delete_query_definition_request) =
  assoc_to_yojson [ ("queryDefinitionId", Some (query_id_to_yojson x.query_definition_id)) ]

let delete_metric_filter_request_to_yojson (x : delete_metric_filter_request) =
  assoc_to_yojson
    [
      ("filterName", Some (filter_name_to_yojson x.filter_name));
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let delete_lookup_table_request_to_yojson (x : delete_lookup_table_request) =
  assoc_to_yojson [ ("lookupTableArn", Some (arn_to_yojson x.lookup_table_arn)) ]

let delete_log_stream_request_to_yojson (x : delete_log_stream_request) =
  assoc_to_yojson
    [
      ("logStreamName", Some (log_stream_name_to_yojson x.log_stream_name));
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let delete_log_group_request_to_yojson (x : delete_log_group_request) =
  assoc_to_yojson [ ("logGroupName", Some (log_group_name_to_yojson x.log_group_name)) ]

let delete_log_anomaly_detector_request_to_yojson (x : delete_log_anomaly_detector_request) =
  assoc_to_yojson
    [ ("anomalyDetectorArn", Some (anomaly_detector_arn_to_yojson x.anomaly_detector_arn)) ]

let force_to_yojson = bool_to_yojson

let delete_integration_request_to_yojson (x : delete_integration_request) =
  assoc_to_yojson
    [
      ("force", option_to_yojson force_to_yojson x.force);
      ("integrationName", Some (integration_name_to_yojson x.integration_name));
    ]

let delete_index_policy_request_to_yojson (x : delete_index_policy_request) =
  assoc_to_yojson
    [ ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier)) ]

let delete_destination_request_to_yojson (x : delete_destination_request) =
  assoc_to_yojson [ ("destinationName", Some (destination_name_to_yojson x.destination_name)) ]

let delete_delivery_source_request_to_yojson (x : delete_delivery_source_request) =
  assoc_to_yojson [ ("name", Some (delivery_source_name_to_yojson x.name)) ]

let delete_delivery_destination_policy_request_to_yojson
    (x : delete_delivery_destination_policy_request) =
  assoc_to_yojson
    [
      ( "deliveryDestinationName",
        Some (delivery_destination_name_to_yojson x.delivery_destination_name) );
    ]

let delete_delivery_destination_request_to_yojson (x : delete_delivery_destination_request) =
  assoc_to_yojson [ ("name", Some (delivery_destination_name_to_yojson x.name)) ]

let delete_delivery_request_to_yojson (x : delete_delivery_request) =
  assoc_to_yojson [ ("id", Some (delivery_id_to_yojson x.id)) ]

let delete_data_protection_policy_request_to_yojson (x : delete_data_protection_policy_request) =
  assoc_to_yojson
    [ ("logGroupIdentifier", Some (log_group_identifier_to_yojson x.log_group_identifier)) ]

let delete_account_policy_request_to_yojson (x : delete_account_policy_request) =
  assoc_to_yojson
    [
      ("policyType", Some (policy_type_to_yojson x.policy_type));
      ("policyName", Some (policy_name_to_yojson x.policy_name));
    ]

let create_scheduled_query_request_to_yojson (x : create_scheduled_query_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ("state", option_to_yojson scheduled_query_state_to_yojson x.state);
      ("executionRoleArn", Some (role_arn_to_yojson x.execution_role_arn));
      ("scheduleEndTime", option_to_yojson timestamp_to_yojson x.schedule_end_time);
      ("scheduleStartTime", option_to_yojson timestamp_to_yojson x.schedule_start_time);
      ( "destinationConfiguration",
        option_to_yojson destination_configuration_to_yojson x.destination_configuration );
      ("endTimeOffset", option_to_yojson end_time_offset_to_yojson x.end_time_offset);
      ("startTimeOffset", option_to_yojson start_time_offset_to_yojson x.start_time_offset);
      ("timezone", option_to_yojson schedule_timezone_to_yojson x.timezone);
      ("scheduleExpression", Some (schedule_expression_to_yojson x.schedule_expression));
      ( "logGroupIdentifiers",
        option_to_yojson scheduled_query_log_group_identifiers_to_yojson x.log_group_identifiers );
      ("queryString", Some (query_string_to_yojson x.query_string));
      ("queryLanguage", Some (query_language_to_yojson x.query_language));
      ("description", option_to_yojson scheduled_query_description_to_yojson x.description);
      ("name", Some (scheduled_query_name_to_yojson x.name));
    ]

let create_lookup_table_request_to_yojson (x : create_lookup_table_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ("kmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("tableBody", Some (table_body_to_yojson x.table_body));
      ("description", option_to_yojson lookup_table_description_to_yojson x.description);
      ("lookupTableName", Some (lookup_table_name_to_yojson x.lookup_table_name));
    ]

let create_log_stream_request_to_yojson (x : create_log_stream_request) =
  assoc_to_yojson
    [
      ("logStreamName", Some (log_stream_name_to_yojson x.log_stream_name));
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let create_log_group_request_to_yojson (x : create_log_group_request) =
  assoc_to_yojson
    [
      ( "deletionProtectionEnabled",
        option_to_yojson deletion_protection_enabled_to_yojson x.deletion_protection_enabled );
      ("logGroupClass", option_to_yojson log_group_class_to_yojson x.log_group_class);
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ("kmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
    ]

let detector_kms_key_arn_to_yojson = string_to_yojson

let create_log_anomaly_detector_request_to_yojson (x : create_log_anomaly_detector_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ( "anomalyVisibilityTime",
        option_to_yojson anomaly_visibility_time_to_yojson x.anomaly_visibility_time );
      ("kmsKeyId", option_to_yojson detector_kms_key_arn_to_yojson x.kms_key_id);
      ("filterPattern", option_to_yojson filter_pattern_to_yojson x.filter_pattern);
      ("evaluationFrequency", option_to_yojson evaluation_frequency_to_yojson x.evaluation_frequency);
      ("detectorName", option_to_yojson detector_name_to_yojson x.detector_name);
      ("logGroupArnList", Some (log_group_arn_list_to_yojson x.log_group_arn_list));
    ]

let create_import_task_request_to_yojson (x : create_import_task_request) =
  assoc_to_yojson
    [
      ("importFilter", option_to_yojson import_filter_to_yojson x.import_filter);
      ("importRoleArn", Some (role_arn_to_yojson x.import_role_arn));
      ("importSourceArn", Some (arn_to_yojson x.import_source_arn));
    ]

let create_export_task_request_to_yojson (x : create_export_task_request) =
  assoc_to_yojson
    [
      ( "destinationPrefix",
        option_to_yojson export_destination_prefix_to_yojson x.destination_prefix );
      ("destination", Some (export_destination_bucket_to_yojson x.destination));
      ("to", Some (timestamp_to_yojson x.to_));
      ("from", Some (timestamp_to_yojson x.from_));
      ("logStreamNamePrefix", option_to_yojson log_stream_name_to_yojson x.log_stream_name_prefix);
      ("logGroupName", Some (log_group_name_to_yojson x.log_group_name));
      ("taskName", option_to_yojson export_task_name_to_yojson x.task_name);
    ]

let create_delivery_request_to_yojson (x : create_delivery_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ( "s3DeliveryConfiguration",
        option_to_yojson s3_delivery_configuration_to_yojson x.s3_delivery_configuration );
      ("fieldDelimiter", option_to_yojson field_delimiter_to_yojson x.field_delimiter);
      ("recordFields", option_to_yojson record_fields_to_yojson x.record_fields);
      ("deliveryDestinationArn", Some (arn_to_yojson x.delivery_destination_arn));
      ("deliverySourceName", Some (delivery_source_name_to_yojson x.delivery_source_name));
    ]

let cancel_import_task_request_to_yojson (x : cancel_import_task_request) =
  assoc_to_yojson [ ("importId", Some (import_id_to_yojson x.import_id)) ]

let cancel_export_task_request_to_yojson (x : cancel_export_task_request) =
  assoc_to_yojson [ ("taskId", Some (export_task_id_to_yojson x.task_id)) ]

let associate_source_to_s3_table_integration_request_to_yojson
    (x : associate_source_to_s3_table_integration_request) =
  assoc_to_yojson
    [
      ("dataSource", Some (data_source_to_yojson x.data_source));
      ("integrationArn", Some (arn_to_yojson x.integration_arn));
    ]

let associate_kms_key_request_to_yojson (x : associate_kms_key_request) =
  assoc_to_yojson
    [
      ("resourceIdentifier", option_to_yojson resource_identifier_to_yojson x.resource_identifier);
      ("kmsKeyId", Some (kms_key_id_to_yojson x.kms_key_id));
      ("logGroupName", option_to_yojson log_group_name_to_yojson x.log_group_name);
    ]
