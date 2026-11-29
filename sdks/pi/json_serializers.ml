open Smaws_Lib.Json.SerializeHelpers
open Types

let service_type_to_yojson (x : service_type) =
  match x with DOCDB -> `String "DOCDB" | RDS -> `String "RDS" | Unknown_value v -> `String v

let amazon_resource_name_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let text_format_to_yojson (x : text_format) =
  match x with
  | MARKDOWN -> `String "MARKDOWN"
  | PLAIN_TEXT -> `String "PLAIN_TEXT"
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
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let string__to_yojson = string_to_yojson
let sanitized_string_to_yojson = string_to_yojson
let sanitized_string_list_to_yojson tree = list_to_yojson sanitized_string_to_yojson tree
let request_string_to_yojson = string_to_yojson
let requested_dimension_list_to_yojson tree = list_to_yojson sanitized_string_to_yojson tree
let recommendation_id_list_to_yojson tree = list_to_yojson string__to_yojson tree

let period_alignment_to_yojson (x : period_alignment) =
  match x with
  | START_TIME -> `String "START_TIME"
  | END_TIME -> `String "END_TIME"
  | Unknown_value v -> `String v

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let iso_timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let next_token_to_yojson = string_to_yojson
let identifier_string_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson
let boolean__to_yojson = bool_to_yojson

let list_performance_analysis_reports_request_to_yojson
    (x : list_performance_analysis_reports_request) =
  assoc_to_yojson
    [
      ("ListTags", option_to_yojson boolean__to_yojson x.list_tags);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let analysis_report_id_to_yojson = string_to_yojson

let list_performance_analysis_report_recommendations_request_to_yojson
    (x : list_performance_analysis_report_recommendations_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("RecommendationIds", option_to_yojson recommendation_id_list_to_yojson x.recommendation_ids);
      ("AnalysisReportId", Some (analysis_report_id_to_yojson x.analysis_report_id));
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let metric_type_list_to_yojson tree = list_to_yojson sanitized_string_to_yojson tree

let list_available_resource_metrics_request_to_yojson (x : list_available_resource_metrics_request)
    =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MetricTypes", Some (metric_type_list_to_yojson x.metric_types));
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let dimensions_metric_list_to_yojson tree = list_to_yojson sanitized_string_to_yojson tree

let fine_grained_action_to_yojson (x : fine_grained_action) =
  match x with
  | GET_RESOURCE_METRICS -> `String "GetResourceMetrics"
  | GET_DIMENSION_KEY_DETAILS -> `String "GetDimensionKeyDetails"
  | DESCRIBE_DIMENSION_KEYS -> `String "DescribeDimensionKeys"
  | Unknown_value v -> `String v

let authorized_actions_list_to_yojson tree = list_to_yojson fine_grained_action_to_yojson tree

let list_available_resource_dimensions_request_to_yojson
    (x : list_available_resource_dimensions_request) =
  assoc_to_yojson
    [
      ("AuthorizedActions", option_to_yojson authorized_actions_list_to_yojson x.authorized_actions);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Metrics", Some (dimensions_metric_list_to_yojson x.metrics));
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let limit_to_yojson = int_to_yojson

let dimension_group_to_yojson (x : dimension_group) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson limit_to_yojson x.limit);
      ("Dimensions", option_to_yojson sanitized_string_list_to_yojson x.dimensions);
      ("Group", Some (sanitized_string_to_yojson x.group));
    ]

let metric_query_filter_map_to_yojson tree =
  map_to_yojson sanitized_string_to_yojson request_string_to_yojson tree

let metric_query_to_yojson (x : metric_query) =
  assoc_to_yojson
    [
      ("Filter", option_to_yojson metric_query_filter_map_to_yojson x.filter);
      ("GroupBy", option_to_yojson dimension_group_to_yojson x.group_by);
      ("Metric", Some (sanitized_string_to_yojson x.metric));
    ]

let metric_query_list_to_yojson tree = list_to_yojson metric_query_to_yojson tree
let integer_to_yojson = int_to_yojson

let get_resource_metrics_request_to_yojson (x : get_resource_metrics_request) =
  assoc_to_yojson
    [
      ("PeriodAlignment", option_to_yojson period_alignment_to_yojson x.period_alignment);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("PeriodInSeconds", option_to_yojson integer_to_yojson x.period_in_seconds);
      ("EndTime", Some (iso_timestamp_to_yojson x.end_time));
      ("StartTime", Some (iso_timestamp_to_yojson x.start_time));
      ("MetricQueries", Some (metric_query_list_to_yojson x.metric_queries));
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let get_resource_metadata_request_to_yojson (x : get_resource_metadata_request) =
  assoc_to_yojson
    [
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let accept_language_to_yojson (x : accept_language) =
  match x with EN_US -> `String "EN_US" | Unknown_value v -> `String v

let get_performance_analysis_report_request_to_yojson (x : get_performance_analysis_report_request)
    =
  assoc_to_yojson
    [
      ("AcceptLanguage", option_to_yojson accept_language_to_yojson x.accept_language);
      ("TextFormat", option_to_yojson text_format_to_yojson x.text_format);
      ("AnalysisReportId", Some (analysis_report_id_to_yojson x.analysis_report_id));
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let get_dimension_key_details_request_to_yojson (x : get_dimension_key_details_request) =
  assoc_to_yojson
    [
      ( "RequestedDimensions",
        option_to_yojson requested_dimension_list_to_yojson x.requested_dimensions );
      ("GroupIdentifier", Some (request_string_to_yojson x.group_identifier));
      ("Group", Some (request_string_to_yojson x.group));
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let additional_metrics_list_to_yojson tree = list_to_yojson sanitized_string_to_yojson tree

let describe_dimension_keys_request_to_yojson (x : describe_dimension_keys_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Filter", option_to_yojson metric_query_filter_map_to_yojson x.filter);
      ("PartitionBy", option_to_yojson dimension_group_to_yojson x.partition_by);
      ("AdditionalMetrics", option_to_yojson additional_metrics_list_to_yojson x.additional_metrics);
      ("GroupBy", Some (dimension_group_to_yojson x.group_by));
      ("PeriodInSeconds", option_to_yojson integer_to_yojson x.period_in_seconds);
      ("Metric", Some (request_string_to_yojson x.metric));
      ("EndTime", Some (iso_timestamp_to_yojson x.end_time));
      ("StartTime", Some (iso_timestamp_to_yojson x.start_time));
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let delete_performance_analysis_report_request_to_yojson
    (x : delete_performance_analysis_report_request) =
  assoc_to_yojson
    [
      ("AnalysisReportId", Some (analysis_report_id_to_yojson x.analysis_report_id));
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]

let create_performance_analysis_report_request_to_yojson
    (x : create_performance_analysis_report_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("EndTime", option_to_yojson iso_timestamp_to_yojson x.end_time);
      ("StartTime", Some (iso_timestamp_to_yojson x.start_time));
      ("Identifier", Some (identifier_string_to_yojson x.identifier));
      ("ServiceType", Some (service_type_to_yojson x.service_type));
    ]
