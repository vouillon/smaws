open Smaws_Lib.Json.SerializeHelpers
open Types

let generic_string_to_yojson = string_to_yojson
let arn_to_yojson = string_to_yojson
let export_name_to_yojson = string_to_yojson
let query_statement_to_yojson = string_to_yojson
let table_property_generic_string_to_yojson = string_to_yojson
let table_property_to_yojson = string_to_yojson

let table_properties_to_yojson tree =
  map_to_yojson table_property_to_yojson table_property_generic_string_to_yojson tree

let table_name_to_yojson = string_to_yojson

let table_configurations_to_yojson tree =
  map_to_yojson table_name_to_yojson table_properties_to_yojson tree

let data_query_to_yojson (x : data_query) =
  assoc_to_yojson
    [
      ("TableConfigurations", option_to_yojson table_configurations_to_yojson x.table_configurations);
      ("QueryStatement", Some (query_statement_to_yojson x.query_statement));
    ]

let account_id_to_yojson = string_to_yojson

let s3_output_type_to_yojson (x : s3_output_type) =
  match x with
  | REDSHIFT -> `String "REDSHIFT"
  | ATHENA -> `String "ATHENA"
  | CUSTOM -> `String "CUSTOM"
  | Unknown_value v -> `String v

let format_option_to_yojson (x : format_option) =
  match x with
  | PARQUET -> `String "PARQUET"
  | TEXT_OR_CSV -> `String "TEXT_OR_CSV"
  | Unknown_value v -> `String v

let compression_option_to_yojson (x : compression_option) =
  match x with
  | PARQUET -> `String "PARQUET"
  | GZIP -> `String "GZIP"
  | Unknown_value v -> `String v

let overwrite_option_to_yojson (x : overwrite_option) =
  match x with
  | OVERWRITE_REPORT -> `String "OVERWRITE_REPORT"
  | CREATE_NEW_REPORT -> `String "CREATE_NEW_REPORT"
  | Unknown_value v -> `String v

let s3_output_configurations_to_yojson (x : s3_output_configurations) =
  assoc_to_yojson
    [
      ("Overwrite", Some (overwrite_option_to_yojson x.overwrite));
      ("Compression", Some (compression_option_to_yojson x.compression));
      ("Format", Some (format_option_to_yojson x.format));
      ("OutputType", Some (s3_output_type_to_yojson x.output_type));
    ]

let s3_destination_to_yojson (x : s3_destination) =
  assoc_to_yojson
    [
      ( "S3OutputConfigurations",
        Some (s3_output_configurations_to_yojson x.s3_output_configurations) );
      ("S3Region", Some (generic_string_to_yojson x.s3_region));
      ("S3Prefix", Some (generic_string_to_yojson x.s3_prefix));
      ("S3BucketOwner", option_to_yojson account_id_to_yojson x.s3_bucket_owner);
      ("S3Bucket", Some (generic_string_to_yojson x.s3_bucket));
    ]

let destination_configurations_to_yojson (x : destination_configurations) =
  assoc_to_yojson [ ("S3Destination", Some (s3_destination_to_yojson x.s3_destination)) ]

let frequency_option_to_yojson (x : frequency_option) =
  match x with SYNCHRONOUS -> `String "SYNCHRONOUS" | Unknown_value v -> `String v

let refresh_cadence_to_yojson (x : refresh_cadence) =
  assoc_to_yojson [ ("Frequency", Some (frequency_option_to_yojson x.frequency)) ]

let export__to_yojson (x : export_) =
  assoc_to_yojson
    [
      ("RefreshCadence", Some (refresh_cadence_to_yojson x.refresh_cadence));
      ( "DestinationConfigurations",
        Some (destination_configurations_to_yojson x.destination_configurations) );
      ("DataQuery", Some (data_query_to_yojson x.data_query));
      ("Description", option_to_yojson generic_string_to_yojson x.description);
      ("Name", Some (export_name_to_yojson x.name));
      ("ExportArn", option_to_yojson arn_to_yojson x.export_arn);
    ]

let update_export_request_to_yojson (x : update_export_request) =
  assoc_to_yojson
    [
      ("Export", Some (export__to_yojson x.export_));
      ("ExportArn", Some (arn_to_yojson x.export_arn));
    ]

let resource_tag_key_to_yojson = string_to_yojson
let resource_tag_key_list_to_yojson tree = list_to_yojson resource_tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("ResourceTagKeys", Some (resource_tag_key_list_to_yojson x.resource_tag_keys));
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let resource_tag_value_to_yojson = string_to_yojson

let resource_tag_to_yojson (x : resource_tag) =
  assoc_to_yojson
    [
      ("Value", Some (resource_tag_value_to_yojson x.value));
      ("Key", Some (resource_tag_key_to_yojson x.key));
    ]

let resource_tag_list_to_yojson tree = list_to_yojson resource_tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("ResourceTags", Some (resource_tag_list_to_yojson x.resource_tags));
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let next_page_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let list_tables_request_to_yojson (x : list_tables_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_page_token_to_yojson x.next_token);
    ]

let list_exports_request_to_yojson (x : list_exports_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_executions_request_to_yojson (x : list_executions_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("ExportArn", Some (arn_to_yojson x.export_arn));
    ]

let get_table_request_to_yojson (x : get_table_request) =
  assoc_to_yojson
    [
      ("TableProperties", option_to_yojson table_properties_to_yojson x.table_properties);
      ("TableName", Some (table_name_to_yojson x.table_name));
    ]

let get_export_request_to_yojson (x : get_export_request) =
  assoc_to_yojson [ ("ExportArn", Some (arn_to_yojson x.export_arn)) ]

let get_execution_request_to_yojson (x : get_execution_request) =
  assoc_to_yojson
    [
      ("ExecutionId", Some (generic_string_to_yojson x.execution_id));
      ("ExportArn", Some (arn_to_yojson x.export_arn));
    ]

let delete_export_request_to_yojson (x : delete_export_request) =
  assoc_to_yojson [ ("ExportArn", Some (arn_to_yojson x.export_arn)) ]

let create_export_request_to_yojson (x : create_export_request) =
  assoc_to_yojson
    [
      ("ResourceTags", option_to_yojson resource_tag_list_to_yojson x.resource_tags);
      ("Export", Some (export__to_yojson x.export_));
    ]
