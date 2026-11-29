open Smaws_Lib.Json.DeserializeHelpers
open Types

let untag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let service_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "DOCDB" -> DOCDB
    | `String "RDS" -> RDS
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ServiceType")
     : service_type)
    : service_type)

let tag_key_of_yojson = string_of_yojson
let error_string_of_yojson = string_of_yojson

let not_authorized_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_string_of_yojson "Message") _list path }
    : not_authorized_exception)

let invalid_argument_exception_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_string_of_yojson "Message") _list path }
    : invalid_argument_exception)

let internal_service_error_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ message = option_of_yojson (value_for_key error_string_of_yojson "Message") _list path }
    : internal_service_error)

let tag_value_of_yojson = string_of_yojson

let tag_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let tag_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = value_for_key_or ~default:"" tag_value_of_yojson "Value" _list path;
     key = value_for_key_or ~default:"" tag_key_of_yojson "Key" _list path;
   }
    : tag)

let tag_list_of_yojson tree path = list_of_yojson tag_of_yojson tree path
let string__of_yojson = string_of_yojson

let severity_of_yojson (tree : t) path =
  ((match tree with
    | `String "HIGH" -> HIGH
    | `String "MEDIUM" -> MEDIUM
    | `String "LOW" -> LOW
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "Severity")
     : severity)
    : severity)

let description_of_yojson = string_of_yojson

let response_resource_metric_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     unit_ = option_of_yojson (value_for_key string__of_yojson "Unit") _list path;
     description = option_of_yojson (value_for_key description_of_yojson "Description") _list path;
     metric = option_of_yojson (value_for_key string__of_yojson "Metric") _list path;
   }
    : response_resource_metric)

let response_resource_metric_list_of_yojson tree path =
  list_of_yojson response_resource_metric_of_yojson tree path

let request_string_of_yojson = string_of_yojson

let dimension_map_of_yojson tree path =
  map_of_yojson request_string_of_yojson request_string_of_yojson tree path

let response_resource_metric_key_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     dimensions = option_of_yojson (value_for_key dimension_map_of_yojson "Dimensions") _list path;
     metric = value_for_key_or ~default:"" string__of_yojson "Metric" _list path;
   }
    : response_resource_metric_key)

let response_partition_key_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ dimensions = value_for_key_or ~default:[] dimension_map_of_yojson "Dimensions" _list path }
    : response_partition_key)

let response_partition_key_list_of_yojson tree path =
  list_of_yojson response_partition_key_of_yojson tree path

let markdown_string_of_yojson = string_of_yojson

let recommendation_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     recommendation_details =
       option_of_yojson (value_for_key markdown_string_of_yojson "RecommendationDetails") _list path;
     recommendation_description =
       option_of_yojson
         (value_for_key markdown_string_of_yojson "RecommendationDescription")
         _list path;
     recommendation_id =
       option_of_yojson (value_for_key string__of_yojson "RecommendationId") _list path;
   }
    : recommendation)

let recommendation_list_of_yojson tree path = list_of_yojson recommendation_of_yojson tree path

let list_tags_for_resource_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ tags = option_of_yojson (value_for_key tag_list_of_yojson "Tags") _list path }
    : list_tags_for_resource_response)

let iso_timestamp_of_yojson = timestamp_epoch_seconds_of_yojson

let analysis_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "FAILED" -> FAILED
    | `String "SUCCEEDED" -> SUCCEEDED
    | `String "RUNNING" -> RUNNING
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "AnalysisStatus")
     : analysis_status)
    : analysis_status)

let analysis_report_summary_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     tags = option_of_yojson (value_for_key tag_list_of_yojson "Tags") _list path;
     status = option_of_yojson (value_for_key analysis_status_of_yojson "Status") _list path;
     end_time = option_of_yojson (value_for_key iso_timestamp_of_yojson "EndTime") _list path;
     start_time = option_of_yojson (value_for_key iso_timestamp_of_yojson "StartTime") _list path;
     create_time = option_of_yojson (value_for_key iso_timestamp_of_yojson "CreateTime") _list path;
     analysis_report_id =
       option_of_yojson (value_for_key string__of_yojson "AnalysisReportId") _list path;
   }
    : analysis_report_summary)

let analysis_report_summary_list_of_yojson tree path =
  list_of_yojson analysis_report_summary_of_yojson tree path

let next_token_of_yojson = string_of_yojson

let list_performance_analysis_reports_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     analysis_reports =
       option_of_yojson
         (value_for_key analysis_report_summary_list_of_yojson "AnalysisReports")
         _list path;
   }
    : list_performance_analysis_reports_response)

let identifier_string_of_yojson = string_of_yojson

let list_performance_analysis_report_recommendations_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     recommendations =
       option_of_yojson (value_for_key recommendation_list_of_yojson "Recommendations") _list path;
   }
    : list_performance_analysis_report_recommendations_response)

let analysis_report_id_of_yojson = string_of_yojson

let list_available_resource_metrics_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     metrics =
       option_of_yojson (value_for_key response_resource_metric_list_of_yojson "Metrics") _list path;
   }
    : list_available_resource_metrics_response)

let dimension_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ identifier = option_of_yojson (value_for_key string__of_yojson "Identifier") _list path }
    : dimension_detail)

let dimension_detail_list_of_yojson tree path = list_of_yojson dimension_detail_of_yojson tree path

let dimension_group_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     dimensions =
       option_of_yojson (value_for_key dimension_detail_list_of_yojson "Dimensions") _list path;
     group = option_of_yojson (value_for_key string__of_yojson "Group") _list path;
   }
    : dimension_group_detail)

let dimension_group_detail_list_of_yojson tree path =
  list_of_yojson dimension_group_detail_of_yojson tree path

let metric_dimension_groups_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     groups =
       option_of_yojson (value_for_key dimension_group_detail_list_of_yojson "Groups") _list path;
     metric = option_of_yojson (value_for_key string__of_yojson "Metric") _list path;
   }
    : metric_dimension_groups)

let metric_dimensions_list_of_yojson tree path =
  list_of_yojson metric_dimension_groups_of_yojson tree path

let list_available_resource_dimensions_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     metric_dimensions =
       option_of_yojson
         (value_for_key metric_dimensions_list_of_yojson "MetricDimensions")
         _list path;
   }
    : list_available_resource_dimensions_response)

let double_of_yojson = double_of_yojson

let data_point_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = value_for_key_or ~default:0. double_of_yojson "Value" _list path;
     timestamp =
       value_for_key_or
         ~default:(Stdlib.Option.get (Smaws_Lib.CoreTypes.Timestamp.of_float_s 0.))
         iso_timestamp_of_yojson "Timestamp" _list path;
   }
    : data_point)

let data_points_list_of_yojson tree path = list_of_yojson data_point_of_yojson tree path

let metric_key_data_points_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     data_points =
       option_of_yojson (value_for_key data_points_list_of_yojson "DataPoints") _list path;
     key = option_of_yojson (value_for_key response_resource_metric_key_of_yojson "Key") _list path;
   }
    : metric_key_data_points)

let metric_key_data_points_list_of_yojson tree path =
  list_of_yojson metric_key_data_points_of_yojson tree path

let get_resource_metrics_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     metric_list =
       option_of_yojson
         (value_for_key metric_key_data_points_list_of_yojson "MetricList")
         _list path;
     identifier = option_of_yojson (value_for_key string__of_yojson "Identifier") _list path;
     aligned_end_time =
       option_of_yojson (value_for_key iso_timestamp_of_yojson "AlignedEndTime") _list path;
     aligned_start_time =
       option_of_yojson (value_for_key iso_timestamp_of_yojson "AlignedStartTime") _list path;
   }
    : get_resource_metrics_response)

let feature_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "UNKNOWN" -> UNKNOWN
    | `String "DISABLED_PENDING_REBOOT" -> DISABLED_PENDING_REBOOT
    | `String "ENABLED_PENDING_REBOOT" -> ENABLED_PENDING_REBOOT
    | `String "UNSUPPORTED" -> UNSUPPORTED
    | `String "DISABLED" -> DISABLED
    | `String "ENABLED" -> ENABLED
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "FeatureStatus")
     : feature_status)
    : feature_status)

let feature_metadata_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({ status = option_of_yojson (value_for_key feature_status_of_yojson "Status") _list path }
    : feature_metadata)

let feature_metadata_map_of_yojson tree path =
  map_of_yojson string__of_yojson feature_metadata_of_yojson tree path

let get_resource_metadata_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     features =
       option_of_yojson (value_for_key feature_metadata_map_of_yojson "Features") _list path;
     identifier = option_of_yojson (value_for_key string__of_yojson "Identifier") _list path;
   }
    : get_resource_metadata_response)

let context_type_of_yojson (tree : t) path =
  ((match tree with
    | `String "CONTEXTUAL" -> CONTEXTUAL
    | `String "CAUSAL" -> CAUSAL
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "ContextType")
     : context_type)
    : context_type)

let descriptive_string_of_yojson = string_of_yojson

let descriptive_map_of_yojson tree path =
  map_of_yojson descriptive_string_of_yojson descriptive_string_of_yojson tree path

let performance_insights_metric_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     value = option_of_yojson (value_for_key double_of_yojson "Value") _list path;
     filter = option_of_yojson (value_for_key descriptive_map_of_yojson "Filter") _list path;
     dimensions = option_of_yojson (value_for_key descriptive_map_of_yojson "Dimensions") _list path;
     display_name =
       option_of_yojson (value_for_key descriptive_string_of_yojson "DisplayName") _list path;
     metric = option_of_yojson (value_for_key descriptive_string_of_yojson "Metric") _list path;
   }
    : performance_insights_metric)

let data_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     performance_insights_metric =
       option_of_yojson
         (value_for_key performance_insights_metric_of_yojson "PerformanceInsightsMetric")
         _list path;
   }
    : data)

let data_list_of_yojson tree path = list_of_yojson data_of_yojson tree path

let rec insight_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     baseline_data = option_of_yojson (value_for_key data_list_of_yojson "BaselineData") _list path;
     insight_data = option_of_yojson (value_for_key data_list_of_yojson "InsightData") _list path;
     recommendations =
       option_of_yojson (value_for_key recommendation_list_of_yojson "Recommendations") _list path;
     description =
       option_of_yojson (value_for_key markdown_string_of_yojson "Description") _list path;
     supporting_insights =
       option_of_yojson (value_for_key insight_list_of_yojson "SupportingInsights") _list path;
     severity = option_of_yojson (value_for_key severity_of_yojson "Severity") _list path;
     end_time = option_of_yojson (value_for_key iso_timestamp_of_yojson "EndTime") _list path;
     start_time = option_of_yojson (value_for_key iso_timestamp_of_yojson "StartTime") _list path;
     context = option_of_yojson (value_for_key context_type_of_yojson "Context") _list path;
     insight_type = option_of_yojson (value_for_key string__of_yojson "InsightType") _list path;
     insight_id = value_for_key_or ~default:"" string__of_yojson "InsightId" _list path;
   }
    : insight)

and insight_list_of_yojson tree path = list_of_yojson insight_of_yojson tree path

let analysis_report_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     insights = option_of_yojson (value_for_key insight_list_of_yojson "Insights") _list path;
     status = option_of_yojson (value_for_key analysis_status_of_yojson "Status") _list path;
     end_time = option_of_yojson (value_for_key iso_timestamp_of_yojson "EndTime") _list path;
     start_time = option_of_yojson (value_for_key iso_timestamp_of_yojson "StartTime") _list path;
     create_time = option_of_yojson (value_for_key iso_timestamp_of_yojson "CreateTime") _list path;
     service_type = option_of_yojson (value_for_key service_type_of_yojson "ServiceType") _list path;
     identifier =
       option_of_yojson (value_for_key identifier_string_of_yojson "Identifier") _list path;
     analysis_report_id =
       value_for_key_or ~default:"" analysis_report_id_of_yojson "AnalysisReportId" _list path;
   }
    : analysis_report)

let get_performance_analysis_report_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     analysis_report =
       option_of_yojson (value_for_key analysis_report_of_yojson "AnalysisReport") _list path;
   }
    : get_performance_analysis_report_response)

let detail_status_of_yojson (tree : t) path =
  ((match tree with
    | `String "UNAVAILABLE" -> UNAVAILABLE
    | `String "PROCESSING" -> PROCESSING
    | `String "AVAILABLE" -> AVAILABLE
    | `String value -> Unknown_value value
    | _ -> raise (deserialize_wrong_type_error path "DetailStatus")
     : detail_status)
    : detail_status)

let dimension_key_detail_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     status = option_of_yojson (value_for_key detail_status_of_yojson "Status") _list path;
     dimension = option_of_yojson (value_for_key string__of_yojson "Dimension") _list path;
     value = option_of_yojson (value_for_key string__of_yojson "Value") _list path;
   }
    : dimension_key_detail)

let dimension_key_detail_list_of_yojson tree path =
  list_of_yojson dimension_key_detail_of_yojson tree path

let get_dimension_key_details_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     dimensions =
       option_of_yojson (value_for_key dimension_key_detail_list_of_yojson "Dimensions") _list path;
   }
    : get_dimension_key_details_response)

let additional_metrics_map_of_yojson tree path =
  map_of_yojson request_string_of_yojson double_of_yojson tree path

let metric_values_list_of_yojson tree path = list_of_yojson double_of_yojson tree path

let dimension_key_description_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     partitions =
       option_of_yojson (value_for_key metric_values_list_of_yojson "Partitions") _list path;
     additional_metrics =
       option_of_yojson
         (value_for_key additional_metrics_map_of_yojson "AdditionalMetrics")
         _list path;
     total = option_of_yojson (value_for_key double_of_yojson "Total") _list path;
     dimensions = option_of_yojson (value_for_key dimension_map_of_yojson "Dimensions") _list path;
   }
    : dimension_key_description)

let dimension_key_description_list_of_yojson tree path =
  list_of_yojson dimension_key_description_of_yojson tree path

let describe_dimension_keys_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     next_token = option_of_yojson (value_for_key next_token_of_yojson "NextToken") _list path;
     keys =
       option_of_yojson (value_for_key dimension_key_description_list_of_yojson "Keys") _list path;
     partition_keys =
       option_of_yojson
         (value_for_key response_partition_key_list_of_yojson "PartitionKeys")
         _list path;
     aligned_end_time =
       option_of_yojson (value_for_key iso_timestamp_of_yojson "AlignedEndTime") _list path;
     aligned_start_time =
       option_of_yojson (value_for_key iso_timestamp_of_yojson "AlignedStartTime") _list path;
   }
    : describe_dimension_keys_response)

let delete_performance_analysis_report_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  (() : unit)

let create_performance_analysis_report_response_of_yojson tree path =
  let _list = assoc_of_yojson tree path in
  ({
     analysis_report_id =
       option_of_yojson (value_for_key analysis_report_id_of_yojson "AnalysisReportId") _list path;
   }
    : create_performance_analysis_report_response)
