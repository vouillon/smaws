open Smaws_Lib.Json.SerializeHelpers
open Types

let resource_name_to_yojson = string_to_yojson
let schema_name_to_yojson = string_to_yojson
let schema_value_to_yojson = string_to_yojson

let dimension_value_type_to_yojson (x : dimension_value_type) =
  match x with VARCHAR -> `String "VARCHAR" | Unknown_value v -> `String v

let dimension_to_yojson (x : dimension) =
  assoc_to_yojson
    [
      ("DimensionValueType", option_to_yojson dimension_value_type_to_yojson x.dimension_value_type);
      ("Value", Some (schema_value_to_yojson x.value));
      ("Name", Some (schema_name_to_yojson x.name));
    ]

let dimensions_to_yojson tree = list_to_yojson dimension_to_yojson tree
let string_value2048_to_yojson = string_to_yojson

let measure_value_type_to_yojson (x : measure_value_type) =
  match x with
  | MULTI -> `String "MULTI"
  | TIMESTAMP -> `String "TIMESTAMP"
  | BOOLEAN -> `String "BOOLEAN"
  | VARCHAR -> `String "VARCHAR"
  | BIGINT -> `String "BIGINT"
  | DOUBLE -> `String "DOUBLE"
  | Unknown_value v -> `String v

let string_value256_to_yojson = string_to_yojson

let time_unit_to_yojson (x : time_unit) =
  match x with
  | NANOSECONDS -> `String "NANOSECONDS"
  | MICROSECONDS -> `String "MICROSECONDS"
  | SECONDS -> `String "SECONDS"
  | MILLISECONDS -> `String "MILLISECONDS"
  | Unknown_value v -> `String v

let record_version_to_yojson = long_to_yojson

let measure_value_to_yojson (x : measure_value) =
  assoc_to_yojson
    [
      ("Type", Some (measure_value_type_to_yojson x.type_));
      ("Value", Some (string_value2048_to_yojson x.value));
      ("Name", Some (schema_name_to_yojson x.name));
    ]

let measure_values_to_yojson tree = list_to_yojson measure_value_to_yojson tree

let record_to_yojson (x : record) =
  assoc_to_yojson
    [
      ("MeasureValues", option_to_yojson measure_values_to_yojson x.measure_values);
      ("Version", option_to_yojson record_version_to_yojson x.version);
      ("TimeUnit", option_to_yojson time_unit_to_yojson x.time_unit);
      ("Time", option_to_yojson string_value256_to_yojson x.time);
      ("MeasureValueType", option_to_yojson measure_value_type_to_yojson x.measure_value_type);
      ("MeasureValue", option_to_yojson string_value2048_to_yojson x.measure_value);
      ("MeasureName", option_to_yojson schema_name_to_yojson x.measure_name);
      ("Dimensions", option_to_yojson dimensions_to_yojson x.dimensions);
    ]

let records_to_yojson tree = list_to_yojson record_to_yojson tree

let write_records_request_to_yojson (x : write_records_request) =
  assoc_to_yojson
    [
      ("Records", Some (records_to_yojson x.records));
      ("CommonAttributes", option_to_yojson record_to_yojson x.common_attributes);
      ("TableName", Some (resource_name_to_yojson x.table_name));
      ("DatabaseName", Some (resource_name_to_yojson x.database_name));
    ]

let string__to_yojson = string_to_yojson
let memory_store_retention_period_in_hours_to_yojson = long_to_yojson
let magnetic_store_retention_period_in_days_to_yojson = long_to_yojson

let retention_properties_to_yojson (x : retention_properties) =
  assoc_to_yojson
    [
      ( "MagneticStoreRetentionPeriodInDays",
        Some
          (magnetic_store_retention_period_in_days_to_yojson
             x.magnetic_store_retention_period_in_days) );
      ( "MemoryStoreRetentionPeriodInHours",
        Some
          (memory_store_retention_period_in_hours_to_yojson x.memory_store_retention_period_in_hours)
      );
    ]

let boolean__to_yojson = bool_to_yojson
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
      ("KmsKeyId", option_to_yojson string_value2048_to_yojson x.kms_key_id);
      ("EncryptionOption", option_to_yojson s3_encryption_option_to_yojson x.encryption_option);
      ("ObjectKeyPrefix", option_to_yojson s3_object_key_prefix_to_yojson x.object_key_prefix);
      ("BucketName", option_to_yojson s3_bucket_name_to_yojson x.bucket_name);
    ]

let magnetic_store_rejected_data_location_to_yojson (x : magnetic_store_rejected_data_location) =
  assoc_to_yojson
    [ ("S3Configuration", option_to_yojson s3_configuration_to_yojson x.s3_configuration) ]

let magnetic_store_write_properties_to_yojson (x : magnetic_store_write_properties) =
  assoc_to_yojson
    [
      ( "MagneticStoreRejectedDataLocation",
        option_to_yojson magnetic_store_rejected_data_location_to_yojson
          x.magnetic_store_rejected_data_location );
      ("EnableMagneticStoreWrites", Some (boolean__to_yojson x.enable_magnetic_store_writes));
    ]

let partition_key_type_to_yojson (x : partition_key_type) =
  match x with
  | MEASURE -> `String "MEASURE"
  | DIMENSION -> `String "DIMENSION"
  | Unknown_value v -> `String v

let partition_key_enforcement_level_to_yojson (x : partition_key_enforcement_level) =
  match x with
  | OPTIONAL -> `String "OPTIONAL"
  | REQUIRED -> `String "REQUIRED"
  | Unknown_value v -> `String v

let partition_key_to_yojson (x : partition_key) =
  assoc_to_yojson
    [
      ( "EnforcementInRecord",
        option_to_yojson partition_key_enforcement_level_to_yojson x.enforcement_in_record );
      ("Name", option_to_yojson schema_name_to_yojson x.name);
      ("Type", Some (partition_key_type_to_yojson x.type_));
    ]

let partition_key_list_to_yojson tree = list_to_yojson partition_key_to_yojson tree

let schema_to_yojson (x : schema) =
  assoc_to_yojson
    [
      ( "CompositePartitionKey",
        option_to_yojson partition_key_list_to_yojson x.composite_partition_key );
    ]

let update_table_request_to_yojson (x : update_table_request) =
  assoc_to_yojson
    [
      ("Schema", option_to_yojson schema_to_yojson x.schema);
      ( "MagneticStoreWriteProperties",
        option_to_yojson magnetic_store_write_properties_to_yojson x.magnetic_store_write_properties
      );
      ("RetentionProperties", option_to_yojson retention_properties_to_yojson x.retention_properties);
      ("TableName", Some (resource_name_to_yojson x.table_name));
      ("DatabaseName", Some (resource_name_to_yojson x.database_name));
    ]

let update_database_request_to_yojson (x : update_database_request) =
  assoc_to_yojson
    [
      ("KmsKeyId", Some (string_value2048_to_yojson x.kms_key_id));
      ("DatabaseName", Some (resource_name_to_yojson x.database_name));
    ]

let amazon_resource_name_to_yojson = string_to_yojson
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

let batch_load_task_id_to_yojson = string_to_yojson

let resume_batch_load_task_request_to_yojson (x : resume_batch_load_task_request) =
  assoc_to_yojson [ ("TaskId", Some (batch_load_task_id_to_yojson x.task_id)) ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n)) ]

let pagination_limit_to_yojson = int_to_yojson

let list_tables_request_to_yojson (x : list_tables_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson pagination_limit_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("DatabaseName", option_to_yojson resource_name_to_yojson x.database_name);
    ]

let list_databases_request_to_yojson (x : list_databases_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson pagination_limit_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
    ]

let batch_load_status_to_yojson (x : batch_load_status) =
  match x with
  | PENDING_RESUME -> `String "PENDING_RESUME"
  | PROGRESS_STOPPED -> `String "PROGRESS_STOPPED"
  | SUCCEEDED -> `String "SUCCEEDED"
  | FAILED -> `String "FAILED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | CREATED -> `String "CREATED"
  | Unknown_value v -> `String v

let page_limit_to_yojson = int_to_yojson

let list_batch_load_tasks_request_to_yojson (x : list_batch_load_tasks_request) =
  assoc_to_yojson
    [
      ("TaskStatus", option_to_yojson batch_load_status_to_yojson x.task_status);
      ("MaxResults", option_to_yojson page_limit_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
    ]

let describe_table_request_to_yojson (x : describe_table_request) =
  assoc_to_yojson
    [
      ("TableName", Some (resource_name_to_yojson x.table_name));
      ("DatabaseName", Some (resource_name_to_yojson x.database_name));
    ]

let describe_endpoints_request_to_yojson = unit_to_yojson

let describe_database_request_to_yojson (x : describe_database_request) =
  assoc_to_yojson [ ("DatabaseName", Some (resource_name_to_yojson x.database_name)) ]

let s3_object_key_to_yojson = string_to_yojson

let data_source_s3_configuration_to_yojson (x : data_source_s3_configuration) =
  assoc_to_yojson
    [
      ("ObjectKeyPrefix", option_to_yojson s3_object_key_to_yojson x.object_key_prefix);
      ("BucketName", Some (s3_bucket_name_to_yojson x.bucket_name));
    ]

let string_value1_to_yojson = string_to_yojson

let csv_configuration_to_yojson (x : csv_configuration) =
  assoc_to_yojson
    [
      ("TrimWhiteSpace", option_to_yojson boolean__to_yojson x.trim_white_space);
      ("NullValue", option_to_yojson string_value256_to_yojson x.null_value);
      ("QuoteChar", option_to_yojson string_value1_to_yojson x.quote_char);
      ("EscapeChar", option_to_yojson string_value1_to_yojson x.escape_char);
      ("ColumnSeparator", option_to_yojson string_value1_to_yojson x.column_separator);
    ]

let batch_load_data_format_to_yojson (x : batch_load_data_format) =
  match x with CSV -> `String "CSV" | Unknown_value v -> `String v

let data_source_configuration_to_yojson (x : data_source_configuration) =
  assoc_to_yojson
    [
      ("DataFormat", Some (batch_load_data_format_to_yojson x.data_format));
      ("CsvConfiguration", option_to_yojson csv_configuration_to_yojson x.csv_configuration);
      ( "DataSourceS3Configuration",
        Some (data_source_s3_configuration_to_yojson x.data_source_s3_configuration) );
    ]

let report_s3_configuration_to_yojson (x : report_s3_configuration) =
  assoc_to_yojson
    [
      ("KmsKeyId", option_to_yojson string_value2048_to_yojson x.kms_key_id);
      ("EncryptionOption", option_to_yojson s3_encryption_option_to_yojson x.encryption_option);
      ("ObjectKeyPrefix", option_to_yojson s3_object_key_prefix_to_yojson x.object_key_prefix);
      ("BucketName", Some (s3_bucket_name_to_yojson x.bucket_name));
    ]

let report_configuration_to_yojson (x : report_configuration) =
  assoc_to_yojson
    [
      ( "ReportS3Configuration",
        option_to_yojson report_s3_configuration_to_yojson x.report_s3_configuration );
    ]

let dimension_mapping_to_yojson (x : dimension_mapping) =
  assoc_to_yojson
    [
      ("DestinationColumn", option_to_yojson schema_name_to_yojson x.destination_column);
      ("SourceColumn", option_to_yojson schema_name_to_yojson x.source_column);
    ]

let dimension_mappings_to_yojson tree = list_to_yojson dimension_mapping_to_yojson tree

let scalar_measure_value_type_to_yojson (x : scalar_measure_value_type) =
  match x with
  | TIMESTAMP -> `String "TIMESTAMP"
  | VARCHAR -> `String "VARCHAR"
  | BOOLEAN -> `String "BOOLEAN"
  | BIGINT -> `String "BIGINT"
  | DOUBLE -> `String "DOUBLE"
  | Unknown_value v -> `String v

let multi_measure_attribute_mapping_to_yojson (x : multi_measure_attribute_mapping) =
  assoc_to_yojson
    [
      ("MeasureValueType", option_to_yojson scalar_measure_value_type_to_yojson x.measure_value_type);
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

let data_model_to_yojson (x : data_model) =
  assoc_to_yojson
    [
      ("MeasureNameColumn", option_to_yojson string_value256_to_yojson x.measure_name_column);
      ( "MixedMeasureMappings",
        option_to_yojson mixed_measure_mapping_list_to_yojson x.mixed_measure_mappings );
      ( "MultiMeasureMappings",
        option_to_yojson multi_measure_mappings_to_yojson x.multi_measure_mappings );
      ("DimensionMappings", Some (dimension_mappings_to_yojson x.dimension_mappings));
      ("TimeUnit", option_to_yojson time_unit_to_yojson x.time_unit);
      ("TimeColumn", option_to_yojson string_value256_to_yojson x.time_column);
    ]

let data_model_s3_configuration_to_yojson (x : data_model_s3_configuration) =
  assoc_to_yojson
    [
      ("ObjectKey", option_to_yojson s3_object_key_to_yojson x.object_key);
      ("BucketName", option_to_yojson s3_bucket_name_to_yojson x.bucket_name);
    ]

let data_model_configuration_to_yojson (x : data_model_configuration) =
  assoc_to_yojson
    [
      ( "DataModelS3Configuration",
        option_to_yojson data_model_s3_configuration_to_yojson x.data_model_s3_configuration );
      ("DataModel", option_to_yojson data_model_to_yojson x.data_model);
    ]

let describe_batch_load_task_request_to_yojson (x : describe_batch_load_task_request) =
  assoc_to_yojson [ ("TaskId", Some (batch_load_task_id_to_yojson x.task_id)) ]

let delete_table_request_to_yojson (x : delete_table_request) =
  assoc_to_yojson
    [
      ("TableName", Some (resource_name_to_yojson x.table_name));
      ("DatabaseName", Some (resource_name_to_yojson x.database_name));
    ]

let delete_database_request_to_yojson (x : delete_database_request) =
  assoc_to_yojson [ ("DatabaseName", Some (resource_name_to_yojson x.database_name)) ]

let resource_create_api_name_to_yojson = string_to_yojson

let create_table_request_to_yojson (x : create_table_request) =
  assoc_to_yojson
    [
      ("Schema", option_to_yojson schema_to_yojson x.schema);
      ( "MagneticStoreWriteProperties",
        option_to_yojson magnetic_store_write_properties_to_yojson x.magnetic_store_write_properties
      );
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("RetentionProperties", option_to_yojson retention_properties_to_yojson x.retention_properties);
      ("TableName", Some (resource_create_api_name_to_yojson x.table_name));
      ("DatabaseName", Some (resource_create_api_name_to_yojson x.database_name));
    ]

let create_database_request_to_yojson (x : create_database_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("KmsKeyId", option_to_yojson string_value2048_to_yojson x.kms_key_id);
      ("DatabaseName", Some (resource_create_api_name_to_yojson x.database_name));
    ]

let client_request_token_to_yojson = string_to_yojson

let create_batch_load_task_request_to_yojson (x : create_batch_load_task_request) =
  assoc_to_yojson
    [
      ("RecordVersion", option_to_yojson record_version_to_yojson x.record_version);
      ("TargetTableName", Some (resource_create_api_name_to_yojson x.target_table_name));
      ("TargetDatabaseName", Some (resource_create_api_name_to_yojson x.target_database_name));
      ("ReportConfiguration", Some (report_configuration_to_yojson x.report_configuration));
      ( "DataSourceConfiguration",
        Some (data_source_configuration_to_yojson x.data_source_configuration) );
      ( "DataModelConfiguration",
        option_to_yojson data_model_configuration_to_yojson x.data_model_configuration );
      ( "ClientToken",
        Some
          (client_request_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]
