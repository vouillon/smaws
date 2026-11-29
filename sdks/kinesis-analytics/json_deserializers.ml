open Smaws_Lib.Json.DeserializeHelpers
open Types

let update_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let application_name_of_yojson = string_of_yojson
let application_version_id_of_yojson = long_of_yojson
let id_of_yojson = string_of_yojson
let in_app_stream_name_of_yojson = string_of_yojson
let resource_ar_n_of_yojson = string_of_yojson
let role_ar_n_of_yojson = string_of_yojson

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
let input_parallelism_count_of_yojson = int_of_yojson
let application_code_of_yojson = string_of_yojson

let destination_schema_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     record_format_type =
       value_for_key_or
         ~default:(Unknown_value "" : record_format_type)
         record_format_type_of_yojson "RecordFormatType" _list path;
   }
    : destination_schema)

let in_app_table_name_of_yojson = string_of_yojson
let bucket_ar_n_of_yojson = string_of_yojson
let file_key_of_yojson = string_of_yojson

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

let log_stream_ar_n_of_yojson = string_of_yojson
let error_message_of_yojson = string_of_yojson

let unsupported_operation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : unsupported_operation_exception)

let resource_not_found_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : resource_not_found_exception)

let resource_in_use_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : resource_in_use_exception)

let invalid_argument_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : invalid_argument_exception)

let concurrent_modification_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : concurrent_modification_exception)

let code_validation_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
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
     message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path;
   }
    : unable_to_detect_schema_exception)

let timestamp_of_yojson = timestamp_epoch_seconds_of_yojson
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
  (() : unit)

let start_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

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

let invalid_application_configuration_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : invalid_application_configuration_exception)

let service_unavailable_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : service_unavailable_exception)

let s3_reference_data_source_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reference_role_ar_n =
       value_for_key_or ~default:"" role_ar_n_of_yojson "ReferenceRoleARN" _list path;
     file_key = value_for_key_or ~default:"" file_key_of_yojson "FileKey" _list path;
     bucket_ar_n = value_for_key_or ~default:"" bucket_ar_n_of_yojson "BucketARN" _list path;
   }
    : s3_reference_data_source_description)

let resource_provisioned_throughput_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : resource_provisioned_throughput_exceeded_exception)

let reference_data_source_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     reference_schema =
       option_of_yojson (value_for_key source_schema_of_yojson "ReferenceSchema") _list path;
     s3_reference_data_source_description =
       value_for_key_or
         ~default:
           ({ reference_role_ar_n = ""; file_key = ""; bucket_ar_n = "" }
             : s3_reference_data_source_description)
         s3_reference_data_source_description_of_yojson "S3ReferenceDataSourceDescription" _list
         path;
     table_name = value_for_key_or ~default:"" in_app_table_name_of_yojson "TableName" _list path;
     reference_id = value_for_key_or ~default:"" id_of_yojson "ReferenceId" _list path;
   }
    : reference_data_source_description)

let reference_data_source_descriptions_of_yojson tree path =
  list_of_yojson reference_data_source_description_of_yojson tree path

let parsed_input_record_field_of_yojson = string_of_yojson

let parsed_input_record_of_yojson tree path =
  list_of_yojson parsed_input_record_field_of_yojson tree path

let parsed_input_records_of_yojson tree path =
  list_of_yojson parsed_input_record_of_yojson tree path

let kinesis_streams_output_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ResourceARN") _list path;
   }
    : kinesis_streams_output_description)

let kinesis_firehose_output_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ResourceARN") _list path;
   }
    : kinesis_firehose_output_description)

let lambda_output_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ResourceARN") _list path;
   }
    : lambda_output_description)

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

let list_tags_for_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ tags = option_of_yojson (value_for_key tags_of_yojson "Tags") _list path }
    : list_tags_for_resource_response)

let application_status_of_yojson (tree : t) path =
  ((match tree with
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

let application_summary_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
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

let boolean_object_of_yojson = bool_of_yojson

let list_applications_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     has_more_applications =
       value_for_key_or ~default:false boolean_object_of_yojson "HasMoreApplications" _list path;
     application_summaries =
       value_for_key_or ~default:[] application_summaries_of_yojson "ApplicationSummaries" _list
         path;
   }
    : list_applications_response)

let limit_exceeded_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_message_of_yojson "message") _list path }
    : limit_exceeded_exception)

let kinesis_streams_input_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ResourceARN") _list path;
   }
    : kinesis_streams_input_description)

let kinesis_firehose_input_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ResourceARN") _list path;
   }
    : kinesis_firehose_input_description)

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

let application_description_of_yojson = string_of_yojson
let in_app_stream_names_of_yojson tree path = list_of_yojson in_app_stream_name_of_yojson tree path

let input_lambda_processor_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = option_of_yojson (value_for_key role_ar_n_of_yojson "RoleARN") _list path;
     resource_ar_n =
       option_of_yojson (value_for_key resource_ar_n_of_yojson "ResourceARN") _list path;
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

let input_parallelism_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ count = option_of_yojson (value_for_key input_parallelism_count_of_yojson "Count") _list path }
    : input_parallelism)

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

let cloud_watch_logging_option_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     role_ar_n = value_for_key_or ~default:"" role_ar_n_of_yojson "RoleARN" _list path;
     log_stream_ar_n =
       value_for_key_or ~default:"" log_stream_ar_n_of_yojson "LogStreamARN" _list path;
     cloud_watch_logging_option_id =
       option_of_yojson (value_for_key id_of_yojson "CloudWatchLoggingOptionId") _list path;
   }
    : cloud_watch_logging_option_description)

let cloud_watch_logging_option_descriptions_of_yojson tree path =
  list_of_yojson cloud_watch_logging_option_description_of_yojson tree path

let application_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_version_id =
       value_for_key_or ~default:0L application_version_id_of_yojson "ApplicationVersionId" _list
         path;
     application_code =
       option_of_yojson (value_for_key application_code_of_yojson "ApplicationCode") _list path;
     cloud_watch_logging_option_descriptions =
       option_of_yojson
         (value_for_key cloud_watch_logging_option_descriptions_of_yojson
            "CloudWatchLoggingOptionDescriptions")
         _list path;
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
     last_update_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "LastUpdateTimestamp") _list path;
     create_timestamp =
       option_of_yojson (value_for_key timestamp_of_yojson "CreateTimestamp") _list path;
     application_status =
       value_for_key_or
         ~default:(Unknown_value "" : application_status)
         application_status_of_yojson "ApplicationStatus" _list path;
     application_ar_n =
       value_for_key_or ~default:"" resource_ar_n_of_yojson "ApplicationARN" _list path;
     application_description =
       option_of_yojson
         (value_for_key application_description_of_yojson "ApplicationDescription")
         _list path;
     application_name =
       value_for_key_or ~default:"" application_name_of_yojson "ApplicationName" _list path;
   }
    : application_detail)

let describe_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_detail =
       value_for_key_or
         ~default:
           ({
              application_version_id = 0L;
              application_code = None;
              cloud_watch_logging_option_descriptions = None;
              reference_data_source_descriptions = None;
              output_descriptions = None;
              input_descriptions = None;
              last_update_timestamp = None;
              create_timestamp = None;
              application_status = (Unknown_value "" : application_status);
              application_ar_n = "";
              application_description = None;
              application_name = "";
            }
             : application_detail)
         application_detail_of_yojson "ApplicationDetail" _list path;
   }
    : describe_application_response)

let delete_application_reference_data_source_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let delete_application_output_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let delete_application_input_processing_configuration_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let delete_application_cloud_watch_logging_option_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let delete_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let create_application_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     application_summary =
       value_for_key_or
         ~default:
           ({
              application_status = (Unknown_value "" : application_status);
              application_ar_n = "";
              application_name = "";
            }
             : application_summary)
         application_summary_of_yojson "ApplicationSummary" _list path;
   }
    : create_application_response)

let add_application_reference_data_source_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let add_application_output_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let add_application_input_processing_configuration_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let add_application_input_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let add_application_cloud_watch_logging_option_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)
