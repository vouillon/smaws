open Smaws_Lib.Json.DeserializeHelpers
open Types

let log_level_of_yojson (tree : t) path =
  ((match tree with
    | `String "DEBUG" -> DEBUG
    | `String "ERROR" -> ERROR
    | `String "WARN" -> WARN
    | `String "INFO" -> INFO
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "LogLevel")
     : log_level)
    : log_level)

let zeppelin_monitoring_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ log_level = option_of_yojson (value_for_key log_level_of_yojson "LogLevel") _list path }
    : zeppelin_monitoring_configuration_description)

let database_ar_n_of_yojson = string_of_yojson
let bucket_ar_n_of_yojson = string_of_yojson
let base_path_of_yojson = string_of_yojson

let artifact_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "DEPENDENCY_JAR" -> DEPENDENCY_JAR
    | `String "UDF" -> UDF
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ArtifactType")
     : artifact_type)
    : artifact_type)

let file_key_of_yojson = string_of_yojson
let object_version_of_yojson = string_of_yojson

let s3_content_location_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     object_version =
       option_of_yojson (value_for_key object_version_of_yojson "ObjectVersion") _list path;
     file_key = value_for_key_or ~default:"" file_key_of_yojson "FileKey" _list path;
     bucket_ar_n = value_for_key_or ~default:"" bucket_ar_n_of_yojson "BucketARN" _list path;
   }
    : s3_content_location)

let maven_group_id_of_yojson = string_of_yojson
let maven_artifact_id_of_yojson = string_of_yojson
let maven_version_of_yojson = string_of_yojson

let maven_reference_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     version = value_for_key_or ~default:"" maven_version_of_yojson "Version" _list path;
     artifact_id = value_for_key_or ~default:"" maven_artifact_id_of_yojson "ArtifactId" _list path;
     group_id = value_for_key_or ~default:"" maven_group_id_of_yojson "GroupId" _list path;
   }
    : maven_reference)

let glue_data_catalog_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ database_ar_n = value_for_key_or ~default:"" database_ar_n_of_yojson "DatabaseARN" _list path }
    : glue_data_catalog_configuration_description)

let catalog_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     glue_data_catalog_configuration_description =
       value_for_key_or
         ~default:({ database_ar_n = "" } : glue_data_catalog_configuration_description)
         glue_data_catalog_configuration_description_of_yojson
         "GlueDataCatalogConfigurationDescription" _list path;
   }
    : catalog_configuration_description)

let s3_content_base_location_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     base_path = option_of_yojson (value_for_key base_path_of_yojson "BasePath") _list path;
     bucket_ar_n = value_for_key_or ~default:"" bucket_ar_n_of_yojson "BucketARN" _list path;
   }
    : s3_content_base_location_description)

let deploy_as_application_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     s3_content_location_description =
       value_for_key_or
         ~default:({ base_path = None; bucket_ar_n = "" } : s3_content_base_location_description)
         s3_content_base_location_description_of_yojson "S3ContentLocationDescription" _list path;
   }
    : deploy_as_application_configuration_description)

let custom_artifact_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     maven_reference_description =
       option_of_yojson
         (value_for_key maven_reference_of_yojson "MavenReferenceDescription")
         _list path;
     s3_content_location_description =
       option_of_yojson
         (value_for_key s3_content_location_of_yojson "S3ContentLocationDescription")
         _list path;
     artifact_type =
       option_of_yojson (value_for_key artifact_type_of_yojson "ArtifactType") _list path;
   }
    : custom_artifact_configuration_description)

let custom_artifacts_configuration_description_list_of_yojson tree path =
  list_of_yojson custom_artifact_configuration_description_of_yojson tree path

let zeppelin_application_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     custom_artifacts_configuration_description =
       option_of_yojson
         (value_for_key custom_artifacts_configuration_description_list_of_yojson
            "CustomArtifactsConfigurationDescription")
         _list path;
     deploy_as_application_configuration_description =
       option_of_yojson
         (value_for_key deploy_as_application_configuration_description_of_yojson
            "DeployAsApplicationConfigurationDescription")
         _list path;
     catalog_configuration_description =
       option_of_yojson
         (value_for_key catalog_configuration_description_of_yojson
            "CatalogConfigurationDescription")
         _list path;
     monitoring_configuration_description =
       value_for_key_or
         ~default:({ log_level = None } : zeppelin_monitoring_configuration_description)
         zeppelin_monitoring_configuration_description_of_yojson
         "MonitoringConfigurationDescription" _list path;
   }
    : zeppelin_application_configuration_description)

let vpc_id_of_yojson = string_of_yojson
let subnet_id_of_yojson = string_of_yojson
let subnet_ids_of_yojson tree path = list_of_yojson subnet_id_of_yojson tree path
let security_group_id_of_yojson = string_of_yojson
let security_group_ids_of_yojson tree path = list_of_yojson security_group_id_of_yojson tree path
let id_of_yojson = string_of_yojson

let vpc_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     security_group_ids =
       value_for_key_or ~default:[] security_group_ids_of_yojson "SecurityGroupIds" _list path;
     subnet_ids = value_for_key_or ~default:[] subnet_ids_of_yojson "SubnetIds" _list path;
     vpc_id = value_for_key_or ~default:"" vpc_id_of_yojson "VpcId" _list path;
     vpc_configuration_id =
       value_for_key_or ~default:"" id_of_yojson "VpcConfigurationId" _list path;
   }
    : vpc_configuration_description)

let vpc_configuration_descriptions_of_yojson tree path =
  list_of_yojson vpc_configuration_description_of_yojson tree path

let resource_ar_n_of_yojson = string_of_yojson
let application_description_of_yojson = string_of_yojson
let application_name_of_yojson = string_of_yojson

let runtime_environment_of_yojson (tree : t) path =
  ((match tree with
    | `String "FLINK-2_2" -> FLINK_2_2
    | `String "FLINK-1_20" -> FLINK_1_20
    | `String "FLINK-1_19" -> FLINK_1_19
    | `String "FLINK-1_18" -> FLINK_1_18
    | `String "ZEPPELIN-FLINK-3_0" -> ZEPPELIN_FLINK_3_0
    | `String "FLINK-1_15" -> FLINK_1_15
    | `String "ZEPPELIN-FLINK-2_0" -> ZEPPELIN_FLINK_2_0
    | `String "FLINK-1_13" -> FLINK_1_13
    | `String "FLINK-1_11" -> FLINK_1_11
    | `String "ZEPPELIN-FLINK-1_0" -> ZEPPELIN_FLINK_1_0
    | `String "FLINK-1_8" -> FLINK_1_8
    | `String "FLINK-1_6" -> FLINK_1_6
    | `String "SQL-1_0" -> SQL_1_0
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "RuntimeEnvironment")
     : runtime_environment)
    : runtime_environment)

let role_ar_n_of_yojson = string_of_yojson

let application_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "ROLLED_BACK" -> ROLLED_BACK
    | `String "MAINTENANCE" -> MAINTENANCE
    | `String "ROLLING_BACK" -> ROLLING_BACK
    | `String "FORCE_STOPPING" -> FORCE_STOPPING
    | `String "AUTOSCALING" -> AUTOSCALING
    | `String "UPDATING" -> UPDATING
    | `String "RUNNING" -> RUNNING
    | `String "READY" -> READY
    | `String "STOPPING" -> STOPPING
    | `String "STARTING" -> STARTING
    | `String "DELETING" -> DELETING
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ApplicationStatus")
     : application_status)
    : application_status)

let application_version_id_of_yojson = long_of_yojson
let timestamp_of_yojson = timestamp_epoch_seconds_of_yojson
let in_app_stream_name_of_yojson = string_of_yojson
let in_app_stream_names_of_yojson tree path = list_of_yojson in_app_stream_name_of_yojson tree path

let input_lambda_processor_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n = value_for_key_or ~default:"" resource_ar_n_of_yojson "ResourceARN" _list path;
   }
    : input_lambda_processor_description)

let input_processing_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     input_lambda_processor_description =
       option_of_yojson
         (value_for_key input_lambda_processor_description_of_yojson
            "InputLambdaProcessorDescription")
         _list path;
   }
    : input_processing_configuration_description)

let kinesis_streams_input_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n = value_for_key_or ~default:"" resource_ar_n_of_yojson "ResourceARN" _list path;
   }
    : kinesis_streams_input_description)

let kinesis_firehose_input_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n = value_for_key_or ~default:"" resource_ar_n_of_yojson "ResourceARN" _list path;
   }
    : kinesis_firehose_input_description)

let record_format_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "CSV" -> CSV
    | `String "JSON" -> JSON
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "RecordFormatType")
     : record_format_type)
    : record_format_type)

let record_row_path_of_yojson = string_of_yojson

let json_mapping_parameters_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     record_row_path =
       value_for_key_or ~default:"" record_row_path_of_yojson "RecordRowPath" _list path;
   }
    : json_mapping_parameters)

let record_row_delimiter_of_yojson = string_of_yojson
let record_column_delimiter_of_yojson = string_of_yojson

let csv_mapping_parameters_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     record_column_delimiter =
       value_for_key_or ~default:"" record_column_delimiter_of_yojson "RecordColumnDelimiter" _list
         path;
     record_row_delimiter =
       value_for_key_or ~default:"" record_row_delimiter_of_yojson "RecordRowDelimiter" _list path;
   }
    : csv_mapping_parameters)

let mapping_parameters_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     csv_mapping_parameters =
       option_of_yojson
         (value_for_key csv_mapping_parameters_of_yojson "CSVMappingParameters")
         _list path;
     json_mapping_parameters =
       option_of_yojson
         (value_for_key json_mapping_parameters_of_yojson "JSONMappingParameters")
         _list path;
   }
    : mapping_parameters)

let record_format_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     mapping_parameters =
       option_of_yojson (value_for_key mapping_parameters_of_yojson "MappingParameters") _list path;
     record_format_type =
       value_for_key_or
         ~default:(Unknown_value "" : record_format_type)
         record_format_type_of_yojson "RecordFormatType" _list path;
   }
    : record_format)

let record_encoding_of_yojson = string_of_yojson
let record_column_name_of_yojson = string_of_yojson
let record_column_mapping_of_yojson = string_of_yojson
let record_column_sql_type_of_yojson = string_of_yojson

let record_column_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     sql_type = value_for_key_or ~default:"" record_column_sql_type_of_yojson "SqlType" _list path;
     mapping = option_of_yojson (value_for_key record_column_mapping_of_yojson "Mapping") _list path;
     name = value_for_key_or ~default:"" record_column_name_of_yojson "Name" _list path;
   }
    : record_column)

let record_columns_of_yojson tree path = list_of_yojson record_column_of_yojson tree path

let source_schema_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     record_columns =
       value_for_key_or ~default:[] record_columns_of_yojson "RecordColumns" _list path;
     record_encoding =
       option_of_yojson (value_for_key record_encoding_of_yojson "RecordEncoding") _list path;
     record_format =
       value_for_key_or
         ~default:
           ({
              mapping_parameters = None;
              record_format_type = (Unknown_value "" : record_format_type);
            }
             : record_format)
         record_format_of_yojson "RecordFormat" _list path;
   }
    : source_schema)

let input_parallelism_count_of_yojson = int_of_yojson

let input_parallelism_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ count = option_of_yojson (value_for_key input_parallelism_count_of_yojson "Count") _list path }
    : input_parallelism)

let input_starting_position_of_yojson (tree : t) path =
  ((match tree with
    | `String "LAST_STOPPED_POINT" -> LAST_STOPPED_POINT
    | `String "TRIM_HORIZON" -> TRIM_HORIZON
    | `String "NOW" -> NOW
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "InputStartingPosition")
     : input_starting_position)
    : input_starting_position)

let input_starting_position_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     input_starting_position =
       option_of_yojson
         (value_for_key input_starting_position_of_yojson "InputStartingPosition")
         _list path;
   }
    : input_starting_position_configuration)

let input_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     input_starting_position_configuration =
       option_of_yojson
         (value_for_key input_starting_position_configuration_of_yojson
            "InputStartingPositionConfiguration")
         _list path;
     input_parallelism =
       option_of_yojson (value_for_key input_parallelism_of_yojson "InputParallelism") _list path;
     input_schema =
       option_of_yojson (value_for_key source_schema_of_yojson "InputSchema") _list path;
     kinesis_firehose_input_description =
       option_of_yojson
         (value_for_key kinesis_firehose_input_description_of_yojson
            "KinesisFirehoseInputDescription")
         _list path;
     kinesis_streams_input_description =
       option_of_yojson
         (value_for_key kinesis_streams_input_description_of_yojson "KinesisStreamsInputDescription")
         _list path;
     input_processing_configuration_description =
       option_of_yojson
         (value_for_key input_processing_configuration_description_of_yojson
            "InputProcessingConfigurationDescription")
         _list path;
     in_app_stream_names =
       option_of_yojson (value_for_key in_app_stream_names_of_yojson "InAppStreamNames") _list path;
     name_prefix =
       option_of_yojson (value_for_key in_app_stream_name_of_yojson "NamePrefix") _list path;
     input_id = option_of_yojson (value_for_key id_of_yojson "InputId") _list path;
   }
    : input_description)

let input_descriptions_of_yojson tree path = list_of_yojson input_description_of_yojson tree path

let kinesis_streams_output_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n = value_for_key_or ~default:"" resource_ar_n_of_yojson "ResourceARN" _list path;
   }
    : kinesis_streams_output_description)

let kinesis_firehose_output_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n = value_for_key_or ~default:"" resource_ar_n_of_yojson "ResourceARN" _list path;
   }
    : kinesis_firehose_output_description)

let lambda_output_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n = value_for_key_or ~default:"" resource_ar_n_of_yojson "ResourceARN" _list path;
   }
    : lambda_output_description)

let destination_schema_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     record_format_type =
       value_for_key_or
         ~default:(Unknown_value "" : record_format_type)
         record_format_type_of_yojson "RecordFormatType" _list path;
   }
    : destination_schema)

let output_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     destination_schema =
       option_of_yojson (value_for_key destination_schema_of_yojson "DestinationSchema") _list path;
     lambda_output_description =
       option_of_yojson
         (value_for_key lambda_output_description_of_yojson "LambdaOutputDescription")
         _list path;
     kinesis_firehose_output_description =
       option_of_yojson
         (value_for_key kinesis_firehose_output_description_of_yojson
            "KinesisFirehoseOutputDescription")
         _list path;
     kinesis_streams_output_description =
       option_of_yojson
         (value_for_key kinesis_streams_output_description_of_yojson
            "KinesisStreamsOutputDescription")
         _list path;
     name = option_of_yojson (value_for_key in_app_stream_name_of_yojson "Name") _list path;
     output_id = option_of_yojson (value_for_key id_of_yojson "OutputId") _list path;
   }
    : output_description)

let output_descriptions_of_yojson tree path = list_of_yojson output_description_of_yojson tree path
let in_app_table_name_of_yojson = string_of_yojson

let s3_reference_data_source_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reference_role_ar_n =
       option_of_yojson (value_for_key role_ar_n_of_yojson "ReferenceRoleARN") _list path;
     file_key = value_for_key_or ~default:"" file_key_of_yojson "FileKey" _list path;
     bucket_ar_n = value_for_key_or ~default:"" bucket_ar_n_of_yojson "BucketARN" _list path;
   }
    : s3_reference_data_source_description)

let reference_data_source_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reference_schema =
       option_of_yojson (value_for_key source_schema_of_yojson "ReferenceSchema") _list path;
     s3_reference_data_source_description =
       value_for_key_or
         ~default:
           ({ reference_role_ar_n = None; file_key = ""; bucket_ar_n = "" }
             : s3_reference_data_source_description)
         s3_reference_data_source_description_of_yojson "S3ReferenceDataSourceDescription" _list
         path;
     table_name = value_for_key_or ~default:"" in_app_table_name_of_yojson "TableName" _list path;
     reference_id = value_for_key_or ~default:"" id_of_yojson "ReferenceId" _list path;
   }
    : reference_data_source_description)

let reference_data_source_descriptions_of_yojson tree path =
  list_of_yojson reference_data_source_description_of_yojson tree path

let sql_application_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reference_data_source_descriptions =
       option_of_yojson
         (value_for_key reference_data_source_descriptions_of_yojson
            "ReferenceDataSourceDescriptions")
         _list path;
     output_descriptions =
       option_of_yojson
         (value_for_key output_descriptions_of_yojson "OutputDescriptions")
         _list path;
     input_descriptions =
       option_of_yojson (value_for_key input_descriptions_of_yojson "InputDescriptions") _list path;
   }
    : sql_application_configuration_description)

let code_content_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "ZIPFILE" -> ZIPFILE
    | `String "PLAINTEXT" -> PLAINTEXT
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "CodeContentType")
     : code_content_type)
    : code_content_type)

let text_content_of_yojson = string_of_yojson
let code_m_d5_of_yojson = string_of_yojson
let code_size_of_yojson = long_of_yojson

let s3_application_code_location_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     object_version =
       option_of_yojson (value_for_key object_version_of_yojson "ObjectVersion") _list path;
     file_key = value_for_key_or ~default:"" file_key_of_yojson "FileKey" _list path;
     bucket_ar_n = value_for_key_or ~default:"" bucket_ar_n_of_yojson "BucketARN" _list path;
   }
    : s3_application_code_location_description)

let code_content_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     s3_application_code_location_description =
       option_of_yojson
         (value_for_key s3_application_code_location_description_of_yojson
            "S3ApplicationCodeLocationDescription")
         _list path;
     code_size = option_of_yojson (value_for_key code_size_of_yojson "CodeSize") _list path;
     code_m_d5 = option_of_yojson (value_for_key code_m_d5_of_yojson "CodeMD5") _list path;
     text_content = option_of_yojson (value_for_key text_content_of_yojson "TextContent") _list path;
   }
    : code_content_description)

let application_code_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     code_content_description =
       option_of_yojson
         (value_for_key code_content_description_of_yojson "CodeContentDescription")
         _list path;
     code_content_type =
       value_for_key_or
         ~default:(Unknown_value "" : code_content_type)
         code_content_type_of_yojson "CodeContentType" _list path;
   }
    : application_code_configuration_description)

let application_restore_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "RESTORE_FROM_CUSTOM_SNAPSHOT" -> RESTORE_FROM_CUSTOM_SNAPSHOT
    | `String "RESTORE_FROM_LATEST_SNAPSHOT" -> RESTORE_FROM_LATEST_SNAPSHOT
    | `String "SKIP_RESTORE_FROM_SNAPSHOT" -> SKIP_RESTORE_FROM_SNAPSHOT
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ApplicationRestoreType")
     : application_restore_type)
    : application_restore_type)

let snapshot_name_of_yojson = string_of_yojson

let application_restore_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     snapshot_name =
       option_of_yojson (value_for_key snapshot_name_of_yojson "SnapshotName") _list path;
     application_restore_type =
       value_for_key_or
         ~default:(Unknown_value "" : application_restore_type)
         application_restore_type_of_yojson "ApplicationRestoreType" _list path;
   }
    : application_restore_configuration)

let boolean_object_of_yojson = bool_of_yojson

let flink_run_configuration_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     allow_non_restored_state =
       option_of_yojson (value_for_key boolean_object_of_yojson "AllowNonRestoredState") _list path;
   }
    : flink_run_configuration)

let run_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     flink_run_configuration_description =
       option_of_yojson
         (value_for_key flink_run_configuration_of_yojson "FlinkRunConfigurationDescription")
         _list path;
     application_restore_configuration_description =
       option_of_yojson
         (value_for_key application_restore_configuration_of_yojson
            "ApplicationRestoreConfigurationDescription")
         _list path;
   }
    : run_configuration_description)

let configuration_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "CUSTOM" -> CUSTOM
    | `String "DEFAULT" -> DEFAULT
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ConfigurationType")
     : configuration_type)
    : configuration_type)

let checkpoint_interval_of_yojson = long_of_yojson
let min_pause_between_checkpoints_of_yojson = long_of_yojson

let checkpoint_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     min_pause_between_checkpoints =
       option_of_yojson
         (value_for_key min_pause_between_checkpoints_of_yojson "MinPauseBetweenCheckpoints")
         _list path;
     checkpoint_interval =
       option_of_yojson
         (value_for_key checkpoint_interval_of_yojson "CheckpointInterval")
         _list path;
     checkpointing_enabled =
       option_of_yojson (value_for_key boolean_object_of_yojson "CheckpointingEnabled") _list path;
     configuration_type =
       option_of_yojson (value_for_key configuration_type_of_yojson "ConfigurationType") _list path;
   }
    : checkpoint_configuration_description)

let metrics_level_of_yojson (tree : t) path =
  ((match tree with
    | `String "PARALLELISM" -> PARALLELISM
    | `String "OPERATOR" -> OPERATOR
    | `String "TASK" -> TASK
    | `String "APPLICATION" -> APPLICATION
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "MetricsLevel")
     : metrics_level)
    : metrics_level)

let monitoring_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     log_level = option_of_yojson (value_for_key log_level_of_yojson "LogLevel") _list path;
     metrics_level =
       option_of_yojson (value_for_key metrics_level_of_yojson "MetricsLevel") _list path;
     configuration_type =
       option_of_yojson (value_for_key configuration_type_of_yojson "ConfigurationType") _list path;
   }
    : monitoring_configuration_description)

let parallelism_of_yojson = int_of_yojson
let parallelism_per_kp_u_of_yojson = int_of_yojson

let parallelism_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     auto_scaling_enabled =
       option_of_yojson (value_for_key boolean_object_of_yojson "AutoScalingEnabled") _list path;
     current_parallelism =
       option_of_yojson (value_for_key parallelism_of_yojson "CurrentParallelism") _list path;
     parallelism_per_kp_u =
       option_of_yojson
         (value_for_key parallelism_per_kp_u_of_yojson "ParallelismPerKPU")
         _list path;
     parallelism = option_of_yojson (value_for_key parallelism_of_yojson "Parallelism") _list path;
     configuration_type =
       option_of_yojson (value_for_key configuration_type_of_yojson "ConfigurationType") _list path;
   }
    : parallelism_configuration_description)

let job_plan_description_of_yojson = string_of_yojson

let flink_application_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     job_plan_description =
       option_of_yojson
         (value_for_key job_plan_description_of_yojson "JobPlanDescription")
         _list path;
     parallelism_configuration_description =
       option_of_yojson
         (value_for_key parallelism_configuration_description_of_yojson
            "ParallelismConfigurationDescription")
         _list path;
     monitoring_configuration_description =
       option_of_yojson
         (value_for_key monitoring_configuration_description_of_yojson
            "MonitoringConfigurationDescription")
         _list path;
     checkpoint_configuration_description =
       option_of_yojson
         (value_for_key checkpoint_configuration_description_of_yojson
            "CheckpointConfigurationDescription")
         _list path;
   }
    : flink_application_configuration_description)

let property_value_of_yojson = string_of_yojson
let property_key_of_yojson = string_of_yojson

let property_map_of_yojson tree path =
  map_of_yojson property_key_of_yojson property_value_of_yojson tree path

let property_group_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     property_map = value_for_key_or ~default:[] property_map_of_yojson "PropertyMap" _list path;
     property_group_id = value_for_key_or ~default:"" id_of_yojson "PropertyGroupId" _list path;
   }
    : property_group)

let property_groups_of_yojson tree path = list_of_yojson property_group_of_yojson tree path

let environment_property_descriptions_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     property_group_descriptions =
       option_of_yojson
         (value_for_key property_groups_of_yojson "PropertyGroupDescriptions")
         _list path;
   }
    : environment_property_descriptions)

let application_snapshot_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     snapshots_enabled =
       value_for_key_or ~default:false boolean_object_of_yojson "SnapshotsEnabled" _list path;
   }
    : application_snapshot_configuration_description)

let application_system_rollback_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     rollback_enabled =
       value_for_key_or ~default:false boolean_object_of_yojson "RollbackEnabled" _list path;
   }
    : application_system_rollback_configuration_description)

let key_id_of_yojson = string_of_yojson

let key_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "CUSTOMER_MANAGED_KEY" -> CUSTOMER_MANAGED_KEY
    | `String "AWS_OWNED_KEY" -> AWS_OWNED_KEY
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "KeyType")
     : key_type)
    : key_type)

let application_encryption_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     key_type =
       value_for_key_or
         ~default:(Unknown_value "" : key_type)
         key_type_of_yojson "KeyType" _list path;
     key_id = option_of_yojson (value_for_key key_id_of_yojson "KeyId") _list path;
   }
    : application_encryption_configuration_description)

let application_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_encryption_configuration_description =
       option_of_yojson
         (value_for_key application_encryption_configuration_description_of_yojson
            "ApplicationEncryptionConfigurationDescription")
         _list path;
     zeppelin_application_configuration_description =
       option_of_yojson
         (value_for_key zeppelin_application_configuration_description_of_yojson
            "ZeppelinApplicationConfigurationDescription")
         _list path;
     vpc_configuration_descriptions =
       option_of_yojson
         (value_for_key vpc_configuration_descriptions_of_yojson "VpcConfigurationDescriptions")
         _list path;
     application_system_rollback_configuration_description =
       option_of_yojson
         (value_for_key application_system_rollback_configuration_description_of_yojson
            "ApplicationSystemRollbackConfigurationDescription")
         _list path;
     application_snapshot_configuration_description =
       option_of_yojson
         (value_for_key application_snapshot_configuration_description_of_yojson
            "ApplicationSnapshotConfigurationDescription")
         _list path;
     environment_property_descriptions =
       option_of_yojson
         (value_for_key environment_property_descriptions_of_yojson
            "EnvironmentPropertyDescriptions")
         _list path;
     flink_application_configuration_description =
       option_of_yojson
         (value_for_key flink_application_configuration_description_of_yojson
            "FlinkApplicationConfigurationDescription")
         _list path;
     run_configuration_description =
       option_of_yojson
         (value_for_key run_configuration_description_of_yojson "RunConfigurationDescription")
         _list path;
     application_code_configuration_description =
       option_of_yojson
         (value_for_key application_code_configuration_description_of_yojson
            "ApplicationCodeConfigurationDescription")
         _list path;
     sql_application_configuration_description =
       option_of_yojson
         (value_for_key sql_application_configuration_description_of_yojson
            "SqlApplicationConfigurationDescription")
         _list path;
   }
    : application_configuration_description)

let log_stream_ar_n_of_yojson = string_of_yojson

let cloud_watch_logging_option_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     log_stream_ar_n =
       value_for_key_or ~default:"" log_stream_ar_n_of_yojson "LogStreamARN" _list path;
     cloud_watch_logging_option_id =
       option_of_yojson (value_for_key id_of_yojson "CloudWatchLoggingOptionId") _list path;
   }
    : cloud_watch_logging_option_description)

let cloud_watch_logging_option_descriptions_of_yojson tree path =
  list_of_yojson cloud_watch_logging_option_description_of_yojson tree path

let application_maintenance_window_start_time_of_yojson = string_of_yojson
let application_maintenance_window_end_time_of_yojson = string_of_yojson

let application_maintenance_configuration_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_maintenance_window_end_time =
       value_for_key_or ~default:"" application_maintenance_window_end_time_of_yojson
         "ApplicationMaintenanceWindowEndTime" _list path;
     application_maintenance_window_start_time =
       value_for_key_or ~default:"" application_maintenance_window_start_time_of_yojson
         "ApplicationMaintenanceWindowStartTime" _list path;
   }
    : application_maintenance_configuration_description)

let conditional_token_of_yojson = string_of_yojson

let application_mode_of_yojson (tree : t) path =
  ((match tree with
    | `String "INTERACTIVE" -> INTERACTIVE
    | `String "STREAMING" -> STREAMING
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ApplicationMode")
     : application_mode)
    : application_mode)

let application_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_mode =
       option_of_yojson (value_for_key application_mode_of_yojson "ApplicationMode") _list path;
     application_version_rolled_back_to =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionRolledBackTo")
         _list path;
     conditional_token =
       option_of_yojson (value_for_key conditional_token_of_yojson "ConditionalToken") _list path;
     application_version_create_timestamp =
       option_of_yojson
         (value_for_key timestamp_of_yojson "ApplicationVersionCreateTimestamp")
         _list path;
     application_version_rolled_back_from =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionRolledBackFrom")
         _list path;
     application_version_updated_from =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionUpdatedFrom")
         _list path;
     application_maintenance_configuration_description =
       option_of_yojson
         (value_for_key application_maintenance_configuration_description_of_yojson
            "ApplicationMaintenanceConfigurationDescription")
         _list path;
     cloud_watch_logging_option_descriptions =
       option_of_yojson
         (value_for_key cloud_watch_logging_option_descriptions_of_yojson
            "CloudWatchLoggingOptionDescriptions")
         _list path;
     application_configuration_description =
       option_of_yojson
         (value_for_key application_configuration_description_of_yojson
            "ApplicationConfigurationDescription")
         _list path;
     last_update_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "LastUpdateTimestamp") _list path;
     create_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "CreateTimestamp") _list path;
     application_version_id =
       value_for_key_or ~default:0L application_version_id_of_yojson "ApplicationVersionId" _list
         path;
     application_status =
       value_for_key_or
         ~default:(Unknown_value "" : application_status)
         application_status_of_yojson "ApplicationStatus" _list path;
     service_execution_role =
       option_of_yojson (value_for_key role_ar_n_of_yojson "ServiceExecutionRole") _list path;
     runtime_environment =
       value_for_key_or
         ~default:(Unknown_value "" : runtime_environment)
         runtime_environment_of_yojson "RuntimeEnvironment" _list path;
     application_name =
       value_for_key_or ~default:"" application_name_of_yojson "ApplicationName" _list path;
     application_description =
       option_of_yojson
         (value_for_key application_description_of_yojson "ApplicationDescription")
         _list path;
     application_ar_n =
       value_for_key_or ~default:"" resource_ar_n_of_yojson "ApplicationARN" _list path;
   }
    : application_detail)

let operation_id_of_yojson = string_of_yojson

let update_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operation_id = option_of_yojson (value_for_key operation_id_of_yojson "OperationId") _list path;
     application_detail =
       value_for_key_or
         ~default:
           ({
              application_mode = None;
              application_version_rolled_back_to = None;
              conditional_token = None;
              application_version_create_timestamp = None;
              application_version_rolled_back_from = None;
              application_version_updated_from = None;
              application_maintenance_configuration_description = None;
              cloud_watch_logging_option_descriptions = None;
              application_configuration_description = None;
              last_update_timestamp = None;
              create_timestamp = None;
              application_version_id = 0L;
              application_status = (Unknown_value "" : application_status);
              service_execution_role = None;
              runtime_environment = (Unknown_value "" : runtime_environment);
              application_name = "";
              application_description = None;
              application_ar_n = "";
            }
             : application_detail)
         application_detail_of_yojson "ApplicationDetail" _list path;
   }
    : update_application_response)

let update_application_maintenance_configuration_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_maintenance_configuration_description =
       option_of_yojson
         (value_for_key application_maintenance_configuration_description_of_yojson
            "ApplicationMaintenanceConfigurationDescription")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : update_application_maintenance_configuration_response)

let error_message_of_yojson = string_of_yojson

let unsupported_operation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : unsupported_operation_exception)

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_not_found_exception)

let resource_in_use_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_in_use_exception)

let invalid_argument_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_argument_exception)

let concurrent_modification_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : concurrent_modification_exception)

let limit_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : limit_exceeded_exception)

let invalid_request_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_request_exception)

let invalid_application_configuration_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : invalid_application_configuration_exception)

let code_validation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : code_validation_exception)

let untag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let tag_key_of_yojson = string_of_yojson

let too_many_tags_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : too_many_tags_exception)

let raw_input_record_of_yojson = string_of_yojson
let raw_input_records_of_yojson tree path = list_of_yojson raw_input_record_of_yojson tree path
let processed_input_record_of_yojson = string_of_yojson

let processed_input_records_of_yojson tree path =
  list_of_yojson processed_input_record_of_yojson tree path

let unable_to_detect_schema_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     processed_input_records =
       option_of_yojson
         (value_for_key processed_input_records_of_yojson "ProcessedInputRecords")
         _list path;
     raw_input_records =
       option_of_yojson (value_for_key raw_input_records_of_yojson "RawInputRecords") _list path;
     message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path;
   }
    : unable_to_detect_schema_exception)

let tag_value_of_yojson = string_of_yojson

let tag_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = option_of_yojson (value_for_key tag_value_of_yojson "Value") _list path;
     key = value_for_key_or ~default:"" tag_key_of_yojson "Key" _list path;
   }
    : tag)

let tags_of_yojson tree path = list_of_yojson tag_of_yojson tree path

let tag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let stop_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operation_id = option_of_yojson (value_for_key operation_id_of_yojson "OperationId") _list path;
   }
    : stop_application_response)

let start_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operation_id = option_of_yojson (value_for_key operation_id_of_yojson "OperationId") _list path;
   }
    : start_application_response)

let snapshot_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "FAILED" -> FAILED
    | `String "DELETING" -> DELETING
    | `String "READY" -> READY
    | `String "CREATING" -> CREATING
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "SnapshotStatus")
     : snapshot_status)
    : snapshot_status)

let snapshot_details_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_encryption_configuration_description =
       option_of_yojson
         (value_for_key application_encryption_configuration_description_of_yojson
            "ApplicationEncryptionConfigurationDescription")
         _list path;
     runtime_environment =
       option_of_yojson
         (value_for_key runtime_environment_of_yojson "RuntimeEnvironment")
         _list path;
     snapshot_creation_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "SnapshotCreationTimestamp") _list path;
     application_version_id =
       value_for_key_or ~default:0L application_version_id_of_yojson "ApplicationVersionId" _list
         path;
     snapshot_status =
       value_for_key_or
         ~default:(Unknown_value "" : snapshot_status)
         snapshot_status_of_yojson "SnapshotStatus" _list path;
     snapshot_name = value_for_key_or ~default:"" snapshot_name_of_yojson "SnapshotName" _list path;
   }
    : snapshot_details)

let snapshot_summaries_of_yojson tree path = list_of_yojson snapshot_details_of_yojson tree path

let service_unavailable_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : service_unavailable_exception)

let rollback_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operation_id = option_of_yojson (value_for_key operation_id_of_yojson "OperationId") _list path;
     application_detail =
       value_for_key_or
         ~default:
           ({
              application_mode = None;
              application_version_rolled_back_to = None;
              conditional_token = None;
              application_version_create_timestamp = None;
              application_version_rolled_back_from = None;
              application_version_updated_from = None;
              application_maintenance_configuration_description = None;
              cloud_watch_logging_option_descriptions = None;
              application_configuration_description = None;
              last_update_timestamp = None;
              create_timestamp = None;
              application_version_id = 0L;
              application_status = (Unknown_value "" : application_status);
              service_execution_role = None;
              runtime_environment = (Unknown_value "" : runtime_environment);
              application_name = "";
              application_description = None;
              application_ar_n = "";
            }
             : application_detail)
         application_detail_of_yojson "ApplicationDetail" _list path;
   }
    : rollback_application_response)

let resource_provisioned_throughput_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "Message") _list path }
    : resource_provisioned_throughput_exceeded_exception)

let parsed_input_record_field_of_yojson = string_of_yojson

let parsed_input_record_of_yojson tree path =
  list_of_yojson parsed_input_record_field_of_yojson tree path

let parsed_input_records_of_yojson tree path =
  list_of_yojson parsed_input_record_of_yojson tree path

let operation_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "FAILED" -> FAILED
    | `String "SUCCESSFUL" -> SUCCESSFUL
    | `String "CANCELLED" -> CANCELLED
    | `String "IN_PROGRESS" -> IN_PROGRESS
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "OperationStatus")
     : operation_status)
    : operation_status)

let error_string_of_yojson = string_of_yojson

let error_info_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     error_string = option_of_yojson (value_for_key error_string_of_yojson "ErrorString") _list path;
   }
    : error_info)

let operation_failure_details_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     error_info = option_of_yojson (value_for_key error_info_of_yojson "ErrorInfo") _list path;
     rollback_operation_id =
       option_of_yojson (value_for_key operation_id_of_yojson "RollbackOperationId") _list path;
   }
    : operation_failure_details)

let operation_of_yojson = string_of_yojson
let next_token_of_yojson = string_of_yojson

let list_tags_for_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ tags = option_of_yojson (value_for_key tags_of_yojson "Tags") _list path }
    : list_tags_for_resource_response)

let application_summary_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_mode =
       option_of_yojson (value_for_key application_mode_of_yojson "ApplicationMode") _list path;
     runtime_environment =
       value_for_key_or
         ~default:(Unknown_value "" : runtime_environment)
         runtime_environment_of_yojson "RuntimeEnvironment" _list path;
     application_version_id =
       value_for_key_or ~default:0L application_version_id_of_yojson "ApplicationVersionId" _list
         path;
     application_status =
       value_for_key_or
         ~default:(Unknown_value "" : application_status)
         application_status_of_yojson "ApplicationStatus" _list path;
     application_ar_n =
       value_for_key_or ~default:"" resource_ar_n_of_yojson "ApplicationARN" _list path;
     application_name =
       value_for_key_or ~default:"" application_name_of_yojson "ApplicationName" _list path;
   }
    : application_summary)

let application_summaries_of_yojson tree path =
  list_of_yojson application_summary_of_yojson tree path

let list_applications_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key application_name_of_yojson "NextToken") _list path;
     application_summaries =
       value_for_key_or ~default:[] application_summaries_of_yojson "ApplicationSummaries" _list
         path;
   }
    : list_applications_response)

let application_version_summary_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_status =
       value_for_key_or
         ~default:(Unknown_value "" : application_status)
         application_status_of_yojson "ApplicationStatus" _list path;
     application_version_id =
       value_for_key_or ~default:0L application_version_id_of_yojson "ApplicationVersionId" _list
         path;
   }
    : application_version_summary)

let application_version_summaries_of_yojson tree path =
  list_of_yojson application_version_summary_of_yojson tree path

let list_application_versions_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     application_version_summaries =
       option_of_yojson
         (value_for_key application_version_summaries_of_yojson "ApplicationVersionSummaries")
         _list path;
   }
    : list_application_versions_response)

let list_application_snapshots_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     snapshot_summaries =
       option_of_yojson (value_for_key snapshot_summaries_of_yojson "SnapshotSummaries") _list path;
   }
    : list_application_snapshots_response)

let application_operation_info_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operation_status =
       option_of_yojson (value_for_key operation_status_of_yojson "OperationStatus") _list path;
     end_time = option_of_yojson (value_for_key timestamp_of_yojson "EndTime") _list path;
     start_time = option_of_yojson (value_for_key timestamp_of_yojson "StartTime") _list path;
     operation_id = option_of_yojson (value_for_key operation_id_of_yojson "OperationId") _list path;
     operation = option_of_yojson (value_for_key operation_of_yojson "Operation") _list path;
   }
    : application_operation_info)

let application_operation_info_list_of_yojson tree path =
  list_of_yojson application_operation_info_of_yojson tree path

let list_application_operations_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     application_operation_info_list =
       option_of_yojson
         (value_for_key application_operation_info_list_of_yojson "ApplicationOperationInfoList")
         _list path;
   }
    : list_application_operations_response)

let discover_input_schema_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     raw_input_records =
       option_of_yojson (value_for_key raw_input_records_of_yojson "RawInputRecords") _list path;
     processed_input_records =
       option_of_yojson
         (value_for_key processed_input_records_of_yojson "ProcessedInputRecords")
         _list path;
     parsed_input_records =
       option_of_yojson
         (value_for_key parsed_input_records_of_yojson "ParsedInputRecords")
         _list path;
     input_schema =
       option_of_yojson (value_for_key source_schema_of_yojson "InputSchema") _list path;
   }
    : discover_input_schema_response)

let describe_application_version_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_version_detail =
       option_of_yojson
         (value_for_key application_detail_of_yojson "ApplicationVersionDetail")
         _list path;
   }
    : describe_application_version_response)

let describe_application_snapshot_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     snapshot_details =
       value_for_key_or
         ~default:
           ({
              application_encryption_configuration_description = None;
              runtime_environment = None;
              snapshot_creation_timestamp = None;
              application_version_id = 0L;
              snapshot_status = (Unknown_value "" : snapshot_status);
              snapshot_name = "";
            }
             : snapshot_details)
         snapshot_details_of_yojson "SnapshotDetails" _list path;
   }
    : describe_application_snapshot_response)

let application_version_change_details_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_version_updated_to =
       value_for_key_or ~default:0L application_version_id_of_yojson "ApplicationVersionUpdatedTo"
         _list path;
     application_version_updated_from =
       value_for_key_or ~default:0L application_version_id_of_yojson "ApplicationVersionUpdatedFrom"
         _list path;
   }
    : application_version_change_details)

let application_operation_info_details_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operation_failure_details =
       option_of_yojson
         (value_for_key operation_failure_details_of_yojson "OperationFailureDetails")
         _list path;
     application_version_change_details =
       option_of_yojson
         (value_for_key application_version_change_details_of_yojson
            "ApplicationVersionChangeDetails")
         _list path;
     operation_status =
       value_for_key_or
         ~default:(Unknown_value "" : operation_status)
         operation_status_of_yojson "OperationStatus" _list path;
     end_time =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         timestamp_of_yojson "EndTime" _list path;
     start_time =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         timestamp_of_yojson "StartTime" _list path;
     operation = value_for_key_or ~default:"" operation_of_yojson "Operation" _list path;
   }
    : application_operation_info_details)

let describe_application_operation_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_operation_info_details =
       option_of_yojson
         (value_for_key application_operation_info_details_of_yojson
            "ApplicationOperationInfoDetails")
         _list path;
   }
    : describe_application_operation_response)

let describe_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_detail =
       value_for_key_or
         ~default:
           ({
              application_mode = None;
              application_version_rolled_back_to = None;
              conditional_token = None;
              application_version_create_timestamp = None;
              application_version_rolled_back_from = None;
              application_version_updated_from = None;
              application_maintenance_configuration_description = None;
              cloud_watch_logging_option_descriptions = None;
              application_configuration_description = None;
              last_update_timestamp = None;
              create_timestamp = None;
              application_version_id = 0L;
              application_status = (Unknown_value "" : application_status);
              service_execution_role = None;
              runtime_environment = (Unknown_value "" : runtime_environment);
              application_name = "";
              application_description = None;
              application_ar_n = "";
            }
             : application_detail)
         application_detail_of_yojson "ApplicationDetail" _list path;
   }
    : describe_application_response)

let delete_application_vpc_configuration_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operation_id = option_of_yojson (value_for_key operation_id_of_yojson "OperationId") _list path;
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : delete_application_vpc_configuration_response)

let delete_application_snapshot_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let delete_application_reference_data_source_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : delete_application_reference_data_source_response)

let delete_application_output_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : delete_application_output_response)

let delete_application_input_processing_configuration_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : delete_application_input_processing_configuration_response)

let delete_application_cloud_watch_logging_option_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operation_id = option_of_yojson (value_for_key operation_id_of_yojson "OperationId") _list path;
     cloud_watch_logging_option_descriptions =
       option_of_yojson
         (value_for_key cloud_watch_logging_option_descriptions_of_yojson
            "CloudWatchLoggingOptionDescriptions")
         _list path;
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : delete_application_cloud_watch_logging_option_response)

let delete_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let create_application_snapshot_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let authorized_url_of_yojson = string_of_yojson

let create_application_presigned_url_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     authorized_url =
       option_of_yojson (value_for_key authorized_url_of_yojson "AuthorizedUrl") _list path;
   }
    : create_application_presigned_url_response)

let create_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_detail =
       value_for_key_or
         ~default:
           ({
              application_mode = None;
              application_version_rolled_back_to = None;
              conditional_token = None;
              application_version_create_timestamp = None;
              application_version_rolled_back_from = None;
              application_version_updated_from = None;
              application_maintenance_configuration_description = None;
              cloud_watch_logging_option_descriptions = None;
              application_configuration_description = None;
              last_update_timestamp = None;
              create_timestamp = None;
              application_version_id = 0L;
              application_status = (Unknown_value "" : application_status);
              service_execution_role = None;
              runtime_environment = (Unknown_value "" : runtime_environment);
              application_name = "";
              application_description = None;
              application_ar_n = "";
            }
             : application_detail)
         application_detail_of_yojson "ApplicationDetail" _list path;
   }
    : create_application_response)

let add_application_vpc_configuration_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operation_id = option_of_yojson (value_for_key operation_id_of_yojson "OperationId") _list path;
     vpc_configuration_description =
       option_of_yojson
         (value_for_key vpc_configuration_description_of_yojson "VpcConfigurationDescription")
         _list path;
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : add_application_vpc_configuration_response)

let add_application_reference_data_source_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reference_data_source_descriptions =
       option_of_yojson
         (value_for_key reference_data_source_descriptions_of_yojson
            "ReferenceDataSourceDescriptions")
         _list path;
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : add_application_reference_data_source_response)

let add_application_output_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     output_descriptions =
       option_of_yojson
         (value_for_key output_descriptions_of_yojson "OutputDescriptions")
         _list path;
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : add_application_output_response)

let add_application_input_processing_configuration_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     input_processing_configuration_description =
       option_of_yojson
         (value_for_key input_processing_configuration_description_of_yojson
            "InputProcessingConfigurationDescription")
         _list path;
     input_id = option_of_yojson (value_for_key id_of_yojson "InputId") _list path;
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : add_application_input_processing_configuration_response)

let add_application_input_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     input_descriptions =
       option_of_yojson (value_for_key input_descriptions_of_yojson "InputDescriptions") _list path;
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : add_application_input_response)

let add_application_cloud_watch_logging_option_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     operation_id = option_of_yojson (value_for_key operation_id_of_yojson "OperationId") _list path;
     cloud_watch_logging_option_descriptions =
       option_of_yojson
         (value_for_key cloud_watch_logging_option_descriptions_of_yojson
            "CloudWatchLoggingOptionDescriptions")
         _list path;
     application_version_id =
       option_of_yojson
         (value_for_key application_version_id_of_yojson "ApplicationVersionId")
         _list path;
     application_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ApplicationARN") _list path;
   }
    : add_application_cloud_watch_logging_option_response)
