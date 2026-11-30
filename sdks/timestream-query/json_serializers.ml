open Smaws_Lib.Json.SerializeHelpers
open Types

let amazon_resource_name_to_yojson = string_to_yojson

let scheduled_query_state_to_yojson (x : scheduled_query_state) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let update_scheduled_query_request_to_yojson (x : update_scheduled_query_request) =
  assoc_to_yojson
    [
      ("State", Some (scheduled_query_state_to_yojson x.state));
      ("ScheduledQueryArn", Some (amazon_resource_name_to_yojson x.scheduled_query_arn));
    ]

let max_query_capacity_to_yojson = int_to_yojson

let query_pricing_model_to_yojson (x : query_pricing_model) =
  match x with
  | COMPUTE_UNITS -> `String "COMPUTE_UNITS"
  | BYTES_SCANNED -> `String "BYTES_SCANNED"
  | Unknown_value v -> `String v

let compute_mode_to_yojson (x : compute_mode) =
  match x with
  | PROVISIONED -> `String "PROVISIONED"
  | ON_DEMAND -> `String "ON_DEMAND"
  | Unknown_value v -> `String v

let query_tc_u_to_yojson = int_to_yojson

let sns_configuration_to_yojson (x : sns_configuration) =
  assoc_to_yojson [ ("TopicArn", Some (amazon_resource_name_to_yojson x.topic_arn)) ]

let account_settings_notification_configuration_to_yojson
    (x : account_settings_notification_configuration) =
  assoc_to_yojson
    [
      ("RoleArn", Some (amazon_resource_name_to_yojson x.role_arn));
      ("SnsConfiguration", option_to_yojson sns_configuration_to_yojson x.sns_configuration);
    ]

let provisioned_capacity_request_to_yojson (x : provisioned_capacity_request) =
  assoc_to_yojson
    [
      ( "NotificationConfiguration",
        option_to_yojson account_settings_notification_configuration_to_yojson
          x.notification_configuration );
      ("TargetQueryTCU", Some (query_tc_u_to_yojson x.target_query_tc_u));
    ]

let query_compute_request_to_yojson (x : query_compute_request) =
  assoc_to_yojson
    [
      ( "ProvisionedCapacity",
        option_to_yojson provisioned_capacity_request_to_yojson x.provisioned_capacity );
      ("ComputeMode", option_to_yojson compute_mode_to_yojson x.compute_mode);
    ]

let update_account_settings_request_to_yojson (x : update_account_settings_request) =
  assoc_to_yojson
    [
      ("QueryCompute", option_to_yojson query_compute_request_to_yojson x.query_compute);
      ("QueryPricingModel", option_to_yojson query_pricing_model_to_yojson x.query_pricing_model);
      ("MaxQueryTCU", option_to_yojson max_query_capacity_to_yojson x.max_query_tc_u);
    ]

let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let query_id_to_yojson = string_to_yojson
let pagination_token_to_yojson = string_to_yojson
let nullable_boolean_to_yojson = bool_to_yojson
let query_string_to_yojson = string_to_yojson
let client_request_token_to_yojson = string_to_yojson
let max_query_results_to_yojson = int_to_yojson

let query_insights_mode_to_yojson (x : query_insights_mode) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED_WITH_RATE_CONTROL -> `String "ENABLED_WITH_RATE_CONTROL"
  | Unknown_value v -> `String v

let query_insights_to_yojson (x : query_insights) =
  assoc_to_yojson [ ("Mode", Some (query_insights_mode_to_yojson x.mode)) ]

let query_request_to_yojson (x : query_request) =
  assoc_to_yojson
    [
      ("QueryInsights", option_to_yojson query_insights_to_yojson x.query_insights);
      ("MaxRows", option_to_yojson max_query_results_to_yojson x.max_rows);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ( "ClientToken",
        Some
          (client_request_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("QueryString", Some (query_string_to_yojson x.query_string));
    ]

let resource_name_to_yojson = string_to_yojson

let prepare_query_request_to_yojson (x : prepare_query_request) =
  assoc_to_yojson
    [
      ("ValidateOnly", option_to_yojson nullable_boolean_to_yojson x.validate_only);
      ("QueryString", Some (query_string_to_yojson x.query_string));
    ]

let next_tags_for_resource_results_token_to_yojson = string_to_yojson
let max_tags_for_resource_result_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_tags_for_resource_results_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_tags_for_resource_result_to_yojson x.max_results);
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
    ]

let scheduled_query_name_to_yojson = string_to_yojson
let time_to_yojson = timestamp_epoch_seconds_to_yojson
let s3_bucket_name_to_yojson = string_to_yojson
let s3_object_key_prefix_to_yojson = string_to_yojson

let s3_encryption_option_to_yojson (x : s3_encryption_option) =
  match x with
  | SSE_KMS -> `String "SSE_KMS"
  | SSE_S3 -> `String "SSE_S3"
  | Unknown_value v -> `String v

let s3_configuration_to_yojson (x : s3_configuration) =
  assoc_to_yojson
    [
      ("EncryptionOption", option_to_yojson s3_encryption_option_to_yojson x.encryption_option);
      ("ObjectKeyPrefix", option_to_yojson s3_object_key_prefix_to_yojson x.object_key_prefix);
      ("BucketName", Some (s3_bucket_name_to_yojson x.bucket_name));
    ]

let error_report_configuration_to_yojson (x : error_report_configuration) =
  assoc_to_yojson [ ("S3Configuration", Some (s3_configuration_to_yojson x.s3_configuration)) ]

let next_scheduled_queries_results_token_to_yojson = string_to_yojson
let max_scheduled_queries_results_to_yojson = int_to_yojson

let list_scheduled_queries_request_to_yojson (x : list_scheduled_queries_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_scheduled_queries_results_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_scheduled_queries_results_to_yojson x.max_results);
    ]

let client_token_to_yojson = string_to_yojson

let scheduled_query_insights_mode_to_yojson (x : scheduled_query_insights_mode) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED_WITH_RATE_CONTROL -> `String "ENABLED_WITH_RATE_CONTROL"
  | Unknown_value v -> `String v

let scheduled_query_insights_to_yojson (x : scheduled_query_insights) =
  assoc_to_yojson [ ("Mode", Some (scheduled_query_insights_mode_to_yojson x.mode)) ]

let execute_scheduled_query_request_to_yojson (x : execute_scheduled_query_request) =
  assoc_to_yojson
    [
      ("QueryInsights", option_to_yojson scheduled_query_insights_to_yojson x.query_insights);
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("InvocationTime", Some (time_to_yojson x.invocation_time));
      ("ScheduledQueryArn", Some (amazon_resource_name_to_yojson x.scheduled_query_arn));
    ]

let schedule_expression_to_yojson = string_to_yojson

let schedule_configuration_to_yojson (x : schedule_configuration) =
  assoc_to_yojson
    [ ("ScheduleExpression", Some (schedule_expression_to_yojson x.schedule_expression)) ]

let notification_configuration_to_yojson (x : notification_configuration) =
  assoc_to_yojson [ ("SnsConfiguration", Some (sns_configuration_to_yojson x.sns_configuration)) ]

let schema_name_to_yojson = string_to_yojson

let dimension_value_type_to_yojson (x : dimension_value_type) =
  match x with VARCHAR -> `String "VARCHAR" | Unknown_value v -> `String v

let dimension_mapping_to_yojson (x : dimension_mapping) =
  assoc_to_yojson
    [
      ("DimensionValueType", Some (dimension_value_type_to_yojson x.dimension_value_type));
      ("Name", Some (schema_name_to_yojson x.name));
    ]

let dimension_mapping_list_to_yojson tree = list_to_yojson dimension_mapping_to_yojson tree

let scalar_measure_value_type_to_yojson (x : scalar_measure_value_type) =
  match x with
  | TIMESTAMP -> `String "TIMESTAMP"
  | VARCHAR -> `String "VARCHAR"
  | DOUBLE -> `String "DOUBLE"
  | BOOLEAN -> `String "BOOLEAN"
  | BIGINT -> `String "BIGINT"
  | Unknown_value v -> `String v

let multi_measure_attribute_mapping_to_yojson (x : multi_measure_attribute_mapping) =
  assoc_to_yojson
    [
      ("MeasureValueType", Some (scalar_measure_value_type_to_yojson x.measure_value_type));
      ( "TargetMultiMeasureAttributeName",
        option_to_yojson schema_name_to_yojson x.target_multi_measure_attribute_name );
      ("SourceColumn", Some (schema_name_to_yojson x.source_column));
    ]

let multi_measure_attribute_mapping_list_to_yojson tree =
  list_to_yojson multi_measure_attribute_mapping_to_yojson tree

let multi_measure_mappings_to_yojson (x : multi_measure_mappings) =
  assoc_to_yojson
    [
      ( "MultiMeasureAttributeMappings",
        Some (multi_measure_attribute_mapping_list_to_yojson x.multi_measure_attribute_mappings) );
      ("TargetMultiMeasureName", option_to_yojson schema_name_to_yojson x.target_multi_measure_name);
    ]

let measure_value_type_to_yojson (x : measure_value_type) =
  match x with
  | MULTI -> `String "MULTI"
  | VARCHAR -> `String "VARCHAR"
  | DOUBLE -> `String "DOUBLE"
  | BOOLEAN -> `String "BOOLEAN"
  | BIGINT -> `String "BIGINT"
  | Unknown_value v -> `String v

let mixed_measure_mapping_to_yojson (x : mixed_measure_mapping) =
  assoc_to_yojson
    [
      ( "MultiMeasureAttributeMappings",
        option_to_yojson multi_measure_attribute_mapping_list_to_yojson
          x.multi_measure_attribute_mappings );
      ("MeasureValueType", Some (measure_value_type_to_yojson x.measure_value_type));
      ("TargetMeasureName", option_to_yojson schema_name_to_yojson x.target_measure_name);
      ("SourceColumn", option_to_yojson schema_name_to_yojson x.source_column);
      ("MeasureName", option_to_yojson schema_name_to_yojson x.measure_name);
    ]

let mixed_measure_mapping_list_to_yojson tree = list_to_yojson mixed_measure_mapping_to_yojson tree

let timestream_configuration_to_yojson (x : timestream_configuration) =
  assoc_to_yojson
    [
      ("MeasureNameColumn", option_to_yojson schema_name_to_yojson x.measure_name_column);
      ( "MixedMeasureMappings",
        option_to_yojson mixed_measure_mapping_list_to_yojson x.mixed_measure_mappings );
      ( "MultiMeasureMappings",
        option_to_yojson multi_measure_mappings_to_yojson x.multi_measure_mappings );
      ("DimensionMappings", Some (dimension_mapping_list_to_yojson x.dimension_mappings));
      ("TimeColumn", Some (schema_name_to_yojson x.time_column));
      ("TableName", Some (resource_name_to_yojson x.table_name));
      ("DatabaseName", Some (resource_name_to_yojson x.database_name));
    ]

let target_configuration_to_yojson (x : target_configuration) =
  assoc_to_yojson
    [
      ( "TimestreamConfiguration",
        Some (timestream_configuration_to_yojson x.timestream_configuration) );
    ]

let string_value2048_to_yojson = string_to_yojson

let describe_scheduled_query_request_to_yojson (x : describe_scheduled_query_request) =
  assoc_to_yojson
    [ ("ScheduledQueryArn", Some (amazon_resource_name_to_yojson x.scheduled_query_arn)) ]

let describe_endpoints_request_to_yojson = unit_to_yojson
let describe_account_settings_request_to_yojson = unit_to_yojson

let delete_scheduled_query_request_to_yojson (x : delete_scheduled_query_request) =
  assoc_to_yojson
    [ ("ScheduledQueryArn", Some (amazon_resource_name_to_yojson x.scheduled_query_arn)) ]

let create_scheduled_query_request_to_yojson (x : create_scheduled_query_request) =
  assoc_to_yojson
    [
      ( "ErrorReportConfiguration",
        Some (error_report_configuration_to_yojson x.error_report_configuration) );
      ("KmsKeyId", option_to_yojson string_value2048_to_yojson x.kms_key_id);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "ScheduledQueryExecutionRoleArn",
        Some (amazon_resource_name_to_yojson x.scheduled_query_execution_role_arn) );
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("TargetConfiguration", option_to_yojson target_configuration_to_yojson x.target_configuration);
      ( "NotificationConfiguration",
        Some (notification_configuration_to_yojson x.notification_configuration) );
      ("ScheduleConfiguration", Some (schedule_configuration_to_yojson x.schedule_configuration));
      ("QueryString", Some (query_string_to_yojson x.query_string));
      ("Name", Some (scheduled_query_name_to_yojson x.name));
    ]

let cancel_query_request_to_yojson (x : cancel_query_request) =
  assoc_to_yojson [ ("QueryId", Some (query_id_to_yojson x.query_id)) ]
