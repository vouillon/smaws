open Types

let timezone_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let wall_clock_window_to_query path (x : wall_clock_window) =
  List.concat
    [
      (match x.timezone with
      | None -> []
      | Some v -> timezone_to_query (List.append path [ "Timezone" ]) v);
    ]

let datapoint_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.float_field path v

let values_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" datapoint_value_to_query path xs

let amazon_resource_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_key_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_key_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_key_to_query path xs

let untag_resource_input_to_query path (x : untag_resource_input) =
  List.concat
    [
      tag_key_list_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      amazon_resource_name_to_query (List.append path [ "ResourceARN" ]) x.resource_ar_n;
    ]

let treat_missing_data_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let timestamp_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.timestamp_iso_field path v
let threshold_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.float_field path v
let template_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let tag_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_to_query path (x : tag) =
  List.concat
    [
      tag_value_to_query (List.append path [ "Value" ]) x.value;
      tag_key_to_query (List.append path [ "Key" ]) x.key;
    ]

let tag_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_to_query path xs

let tag_resource_input_to_query path (x : tag_resource_input) =
  List.concat
    [
      tag_list_to_query (List.append path [ "Tags" ]) x.tags;
      amazon_resource_name_to_query (List.append path [ "ResourceARN" ]) x.resource_ar_n;
    ]

let suppressor_period_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let strict_entity_validation_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let storage_resolution_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let stop_o_tel_enrichment_input_to_query path _x = []
let metric_stream_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let metric_stream_names_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" metric_stream_name_to_query path xs

let stop_metric_streams_input_to_query path (x : stop_metric_streams_input) =
  List.concat [ metric_stream_names_to_query (List.append path [ "Names" ]) x.names ]

let statistic_to_query path (x : statistic) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Maximum -> "Maximum"
    | Minimum -> "Minimum"
    | Sum -> "Sum"
    | Average -> "Average"
    | SampleCount -> "SampleCount"
    | Unknown_value v -> v)

let statistics_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" statistic_to_query path xs

let statistic_set_to_query path (x : statistic_set) =
  List.concat
    [
      datapoint_value_to_query (List.append path [ "Maximum" ]) x.maximum;
      datapoint_value_to_query (List.append path [ "Minimum" ]) x.minimum;
      datapoint_value_to_query (List.append path [ "Sum" ]) x.sum;
      datapoint_value_to_query (List.append path [ "SampleCount" ]) x.sample_count;
    ]

let state_value_to_query path (x : state_value) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | INSUFFICIENT_DATA -> "INSUFFICIENT_DATA"
    | ALARM -> "ALARM"
    | OK -> "OK"
    | Unknown_value v -> v)

let state_reason_data_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let state_reason_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let stat_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let start_time_offset_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.long_field path v
let start_o_tel_enrichment_input_to_query path _x = []

let start_metric_streams_input_to_query path (x : start_metric_streams_input) =
  List.concat [ metric_stream_names_to_query (List.append path [ "Names" ]) x.names ]

let standard_unit_to_query path (x : standard_unit) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | None_ -> "None"
    | Count_Second -> "Count/Second"
    | Terabits_Second -> "Terabits/Second"
    | Gigabits_Second -> "Gigabits/Second"
    | Megabits_Second -> "Megabits/Second"
    | Kilobits_Second -> "Kilobits/Second"
    | Bits_Second -> "Bits/Second"
    | Terabytes_Second -> "Terabytes/Second"
    | Gigabytes_Second -> "Gigabytes/Second"
    | Megabytes_Second -> "Megabytes/Second"
    | Kilobytes_Second -> "Kilobytes/Second"
    | Bytes_Second -> "Bytes/Second"
    | Count -> "Count"
    | Percent -> "Percent"
    | Terabits -> "Terabits"
    | Gigabits -> "Gigabits"
    | Megabits -> "Megabits"
    | Kilobits -> "Kilobits"
    | Bits -> "Bits"
    | Terabytes -> "Terabytes"
    | Gigabytes -> "Gigabytes"
    | Megabytes -> "Megabytes"
    | Kilobytes -> "Kilobytes"
    | Bytes -> "Bytes"
    | Milliseconds -> "Milliseconds"
    | Microseconds -> "Microseconds"
    | Seconds -> "Seconds"
    | Unknown_value v -> v)

let sliding_window_to_query path _x = []
let account_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let namespace_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let metric_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let dimension_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let dimension_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let dimension_to_query path (x : dimension) =
  List.concat
    [
      dimension_value_to_query (List.append path [ "Value" ]) x.value;
      dimension_name_to_query (List.append path [ "Name" ]) x.name;
    ]

let dimensions_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" dimension_to_query path xs

let anomaly_detector_metric_stat_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let single_metric_anomaly_detector_to_query path (x : single_metric_anomaly_detector) =
  List.concat
    [
      (match x.stat with
      | None -> []
      | Some v -> anomaly_detector_metric_stat_to_query (List.append path [ "Stat" ]) v);
      (match x.dimensions with
      | None -> []
      | Some v -> dimensions_to_query (List.append path [ "Dimensions" ]) v);
      (match x.metric_name with
      | None -> []
      | Some v -> metric_name_to_query (List.append path [ "MetricName" ]) v);
      (match x.namespace with
      | None -> []
      | Some v -> namespace_to_query (List.append path [ "Namespace" ]) v);
      (match x.account_id with
      | None -> []
      | Some v -> account_id_to_query (List.append path [ "AccountId" ]) v);
    ]

let alarm_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let set_alarm_state_input_to_query path (x : set_alarm_state_input) =
  List.concat
    [
      (match x.state_reason_data with
      | None -> []
      | Some v -> state_reason_data_to_query (List.append path [ "StateReasonData" ]) v);
      state_reason_to_query (List.append path [ "StateReason" ]) x.state_reason;
      state_value_to_query (List.append path [ "StateValue" ]) x.state_value;
      alarm_name_to_query (List.append path [ "AlarmName" ]) x.alarm_name;
    ]

let query_string_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let log_group_identifiers_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" amazon_resource_name_to_query path
    xs

let schedule_expression_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let end_time_offset_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.long_field path v

let schedule_configuration_to_query path (x : schedule_configuration) =
  List.concat
    [
      (match x.end_time_offset with
      | None -> []
      | Some v -> end_time_offset_to_query (List.append path [ "EndTimeOffset" ]) v);
      (match x.start_time_offset with
      | None -> []
      | Some v -> start_time_offset_to_query (List.append path [ "StartTimeOffset" ]) v);
      schedule_expression_to_query (List.append path [ "ScheduleExpression" ]) x.schedule_expression;
    ]

let aggregation_expression_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let scheduled_query_configuration_to_query path (x : scheduled_query_configuration) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      aggregation_expression_to_query
        (List.append path [ "AggregationExpression" ])
        x.aggregation_expression;
      schedule_configuration_to_query
        (List.append path [ "ScheduleConfiguration" ])
        x.schedule_configuration;
      amazon_resource_name_to_query
        (List.append path [ "ScheduledQueryRoleARN" ])
        x.scheduled_query_role_ar_n;
      (match x.query_ar_n with
      | None -> []
      | Some v -> amazon_resource_name_to_query (List.append path [ "QueryARN" ]) v);
      (match x.log_group_identifiers with
      | None -> []
      | Some v -> log_group_identifiers_to_query (List.append path [ "LogGroupIdentifiers" ]) v);
      query_string_to_query (List.append path [ "QueryString" ]) x.query_string;
    ]

let expression_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let duration_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let schedule_to_query path (x : schedule) =
  List.concat
    [
      (match x.timezone with
      | None -> []
      | Some v -> timezone_to_query (List.append path [ "Timezone" ]) v);
      duration_to_query (List.append path [ "Duration" ]) x.duration;
      expression_to_query (List.append path [ "Expression" ]) x.expression;
    ]

let scan_by_to_query path (x : scan_by) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | TIMESTAMP_ASCENDING -> "TimestampAscending"
    | TIMESTAMP_DESCENDING -> "TimestampDescending"
    | Unknown_value v -> v)

let rule_to_query path (x : rule) =
  List.concat [ schedule_to_query (List.append path [ "Schedule" ]) x.schedule ]

let return_data_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v
let resource_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let resource_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" resource_name_to_query path xs

let recovery_period_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let recently_active_to_query path (x : recently_active) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with PT3H -> "PT3H" | Unknown_value v -> v)

let range_to_query path (x : range) =
  List.concat
    [
      timestamp_to_query (List.append path [ "EndTime" ]) x.end_time;
      timestamp_to_query (List.append path [ "StartTime" ]) x.start_time;
    ]

let query_results_to_evaluate_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let query_results_to_alarm_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let query_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let metric_stream_filter_metric_names_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" metric_name_to_query path xs

let metric_stream_filter_to_query path (x : metric_stream_filter) =
  List.concat
    [
      (match x.metric_names with
      | None -> []
      | Some v -> metric_stream_filter_metric_names_to_query (List.append path [ "MetricNames" ]) v);
      (match x.namespace with
      | None -> []
      | Some v -> namespace_to_query (List.append path [ "Namespace" ]) v);
    ]

let metric_stream_filters_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" metric_stream_filter_to_query path
    xs

let metric_stream_output_format_to_query path (x : metric_stream_output_format) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | OPEN_TELEMETRY_1_0 -> "opentelemetry1.0"
    | OPEN_TELEMETRY_0_7 -> "opentelemetry0.7"
    | JSON -> "json"
    | Unknown_value v -> v)

let metric_stream_statistics_metric_to_query path (x : metric_stream_statistics_metric) =
  List.concat
    [
      metric_name_to_query (List.append path [ "MetricName" ]) x.metric_name;
      namespace_to_query (List.append path [ "Namespace" ]) x.namespace;
    ]

let metric_stream_statistics_include_metrics_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    metric_stream_statistics_metric_to_query path xs

let metric_stream_statistic_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let metric_stream_statistics_additional_statistics_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" metric_stream_statistic_to_query
    path xs

let metric_stream_statistics_configuration_to_query path
    (x : metric_stream_statistics_configuration) =
  List.concat
    [
      metric_stream_statistics_additional_statistics_to_query
        (List.append path [ "AdditionalStatistics" ])
        x.additional_statistics;
      metric_stream_statistics_include_metrics_to_query
        (List.append path [ "IncludeMetrics" ])
        x.include_metrics;
    ]

let metric_stream_statistics_configurations_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    metric_stream_statistics_configuration_to_query path xs

let include_linked_accounts_metrics_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let put_metric_stream_input_to_query path (x : put_metric_stream_input) =
  List.concat
    [
      (match x.include_linked_accounts_metrics with
      | None -> []
      | Some v ->
          include_linked_accounts_metrics_to_query
            (List.append path [ "IncludeLinkedAccountsMetrics" ])
            v);
      (match x.statistics_configurations with
      | None -> []
      | Some v ->
          metric_stream_statistics_configurations_to_query
            (List.append path [ "StatisticsConfigurations" ])
            v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      metric_stream_output_format_to_query (List.append path [ "OutputFormat" ]) x.output_format;
      amazon_resource_name_to_query (List.append path [ "RoleArn" ]) x.role_arn;
      amazon_resource_name_to_query (List.append path [ "FirehoseArn" ]) x.firehose_arn;
      (match x.exclude_filters with
      | None -> []
      | Some v -> metric_stream_filters_to_query (List.append path [ "ExcludeFilters" ]) v);
      (match x.include_filters with
      | None -> []
      | Some v -> metric_stream_filters_to_query (List.append path [ "IncludeFilters" ]) v);
      metric_stream_name_to_query (List.append path [ "Name" ]) x.name;
    ]

let counts_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" datapoint_value_to_query path xs

let metric_datum_to_query path (x : metric_datum) =
  List.concat
    [
      (match x.storage_resolution with
      | None -> []
      | Some v -> storage_resolution_to_query (List.append path [ "StorageResolution" ]) v);
      (match x.unit_ with
      | None -> []
      | Some v -> standard_unit_to_query (List.append path [ "Unit" ]) v);
      (match x.counts with
      | None -> []
      | Some v -> counts_to_query (List.append path [ "Counts" ]) v);
      (match x.values with
      | None -> []
      | Some v -> values_to_query (List.append path [ "Values" ]) v);
      (match x.statistic_values with
      | None -> []
      | Some v -> statistic_set_to_query (List.append path [ "StatisticValues" ]) v);
      (match x.value with
      | None -> []
      | Some v -> datapoint_value_to_query (List.append path [ "Value" ]) v);
      (match x.timestamp with
      | None -> []
      | Some v -> timestamp_to_query (List.append path [ "Timestamp" ]) v);
      (match x.dimensions with
      | None -> []
      | Some v -> dimensions_to_query (List.append path [ "Dimensions" ]) v);
      metric_name_to_query (List.append path [ "MetricName" ]) x.metric_name;
    ]

let metric_data_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" metric_datum_to_query path xs

let entity_key_attributes_map_value_string_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let entity_key_attributes_map_key_string_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let entity_key_attributes_map_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value"
    entity_key_attributes_map_key_string_to_query entity_key_attributes_map_value_string_to_query
    path pairs

let entity_attributes_map_value_string_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let entity_attributes_map_key_string_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let entity_attributes_map_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value"
    entity_attributes_map_key_string_to_query entity_attributes_map_value_string_to_query path pairs

let entity_to_query path (x : entity) =
  List.concat
    [
      (match x.attributes with
      | None -> []
      | Some v -> entity_attributes_map_to_query (List.append path [ "Attributes" ]) v);
      (match x.key_attributes with
      | None -> []
      | Some v -> entity_key_attributes_map_to_query (List.append path [ "KeyAttributes" ]) v);
    ]

let entity_metric_data_to_query path (x : entity_metric_data) =
  List.concat
    [
      (match x.metric_data with
      | None -> []
      | Some v -> metric_data_to_query (List.append path [ "MetricData" ]) v);
      (match x.entity with
      | None -> []
      | Some v -> entity_to_query (List.append path [ "Entity" ]) v);
    ]

let entity_metric_data_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" entity_metric_data_to_query path xs

let put_metric_data_input_to_query path (x : put_metric_data_input) =
  List.concat
    [
      (match x.strict_entity_validation with
      | None -> []
      | Some v ->
          strict_entity_validation_to_query (List.append path [ "StrictEntityValidation" ]) v);
      (match x.entity_metric_data with
      | None -> []
      | Some v -> entity_metric_data_list_to_query (List.append path [ "EntityMetricData" ]) v);
      (match x.metric_data with
      | None -> []
      | Some v -> metric_data_to_query (List.append path [ "MetricData" ]) v);
      namespace_to_query (List.append path [ "Namespace" ]) x.namespace;
    ]

let alarm_description_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let actions_enabled_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v
let extended_statistic_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let period_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let evaluation_periods_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let datapoints_to_alarm_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let comparison_operator_to_query path (x : comparison_operator) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | GreaterThanUpperThreshold -> "GreaterThanUpperThreshold"
    | LessThanLowerThreshold -> "LessThanLowerThreshold"
    | LessThanLowerOrGreaterThanUpperThreshold -> "LessThanLowerOrGreaterThanUpperThreshold"
    | LessThanOrEqualToThreshold -> "LessThanOrEqualToThreshold"
    | LessThanThreshold -> "LessThanThreshold"
    | GreaterThanThreshold -> "GreaterThanThreshold"
    | GreaterThanOrEqualToThreshold -> "GreaterThanOrEqualToThreshold"
    | Unknown_value v -> v)

let evaluate_low_sample_count_percentile_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let metric_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let metric_to_query path (x : metric) =
  List.concat
    [
      (match x.dimensions with
      | None -> []
      | Some v -> dimensions_to_query (List.append path [ "Dimensions" ]) v);
      (match x.metric_name with
      | None -> []
      | Some v -> metric_name_to_query (List.append path [ "MetricName" ]) v);
      (match x.namespace with
      | None -> []
      | Some v -> namespace_to_query (List.append path [ "Namespace" ]) v);
    ]

let metric_stat_to_query path (x : metric_stat) =
  List.concat
    [
      (match x.unit_ with
      | None -> []
      | Some v -> standard_unit_to_query (List.append path [ "Unit" ]) v);
      stat_to_query (List.append path [ "Stat" ]) x.stat;
      period_to_query (List.append path [ "Period" ]) x.period;
      metric_to_query (List.append path [ "Metric" ]) x.metric;
    ]

let metric_expression_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let metric_label_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let metric_data_query_to_query path (x : metric_data_query) =
  List.concat
    [
      (match x.account_id with
      | None -> []
      | Some v -> account_id_to_query (List.append path [ "AccountId" ]) v);
      (match x.period with
      | None -> []
      | Some v -> period_to_query (List.append path [ "Period" ]) v);
      (match x.return_data with
      | None -> []
      | Some v -> return_data_to_query (List.append path [ "ReturnData" ]) v);
      (match x.label with
      | None -> []
      | Some v -> metric_label_to_query (List.append path [ "Label" ]) v);
      (match x.expression with
      | None -> []
      | Some v -> metric_expression_to_query (List.append path [ "Expression" ]) v);
      (match x.metric_stat with
      | None -> []
      | Some v -> metric_stat_to_query (List.append path [ "MetricStat" ]) v);
      metric_id_to_query (List.append path [ "Id" ]) x.id;
    ]

let metric_data_queries_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" metric_data_query_to_query path xs

let evaluation_window_to_query path (x : evaluation_window) =
  match x with
  | SlidingWindow v -> sliding_window_to_query (List.append path [ "SlidingWindow" ]) v
  | WallClockWindow v -> wall_clock_window_to_query (List.append path [ "WallClockWindow" ]) v
  | Unknown_value _ ->
      Stdlib.invalid_arg "evaluation_window: Unknown_value has no value to serialise"

let pending_period_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let alarm_prom_ql_criteria_to_query path (x : alarm_prom_ql_criteria) =
  List.concat
    [
      (match x.recovery_period with
      | None -> []
      | Some v -> recovery_period_to_query (List.append path [ "RecoveryPeriod" ]) v);
      (match x.pending_period with
      | None -> []
      | Some v -> pending_period_to_query (List.append path [ "PendingPeriod" ]) v);
      query_to_query (List.append path [ "Query" ]) x.query;
    ]

let evaluation_criteria_to_query path (x : evaluation_criteria) =
  match x with
  | PromQLCriteria v -> alarm_prom_ql_criteria_to_query (List.append path [ "PromQLCriteria" ]) v
  | Unknown_value _ ->
      Stdlib.invalid_arg "evaluation_criteria: Unknown_value has no value to serialise"

let evaluation_interval_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let put_metric_alarm_input_to_query path (x : put_metric_alarm_input) =
  List.concat
    [
      (match x.evaluation_interval with
      | None -> []
      | Some v -> evaluation_interval_to_query (List.append path [ "EvaluationInterval" ]) v);
      (match x.evaluation_criteria with
      | None -> []
      | Some v -> evaluation_criteria_to_query (List.append path [ "EvaluationCriteria" ]) v);
      (match x.evaluation_window with
      | None -> []
      | Some v -> evaluation_window_to_query (List.append path [ "EvaluationWindow" ]) v);
      (match x.threshold_metric_id with
      | None -> []
      | Some v -> metric_id_to_query (List.append path [ "ThresholdMetricId" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.metrics with
      | None -> []
      | Some v -> metric_data_queries_to_query (List.append path [ "Metrics" ]) v);
      (match x.evaluate_low_sample_count_percentile with
      | None -> []
      | Some v ->
          evaluate_low_sample_count_percentile_to_query
            (List.append path [ "EvaluateLowSampleCountPercentile" ])
            v);
      (match x.treat_missing_data with
      | None -> []
      | Some v -> treat_missing_data_to_query (List.append path [ "TreatMissingData" ]) v);
      (match x.comparison_operator with
      | None -> []
      | Some v -> comparison_operator_to_query (List.append path [ "ComparisonOperator" ]) v);
      (match x.threshold with
      | None -> []
      | Some v -> threshold_to_query (List.append path [ "Threshold" ]) v);
      (match x.datapoints_to_alarm with
      | None -> []
      | Some v -> datapoints_to_alarm_to_query (List.append path [ "DatapointsToAlarm" ]) v);
      (match x.evaluation_periods with
      | None -> []
      | Some v -> evaluation_periods_to_query (List.append path [ "EvaluationPeriods" ]) v);
      (match x.unit_ with
      | None -> []
      | Some v -> standard_unit_to_query (List.append path [ "Unit" ]) v);
      (match x.period with
      | None -> []
      | Some v -> period_to_query (List.append path [ "Period" ]) v);
      (match x.dimensions with
      | None -> []
      | Some v -> dimensions_to_query (List.append path [ "Dimensions" ]) v);
      (match x.extended_statistic with
      | None -> []
      | Some v -> extended_statistic_to_query (List.append path [ "ExtendedStatistic" ]) v);
      (match x.statistic with
      | None -> []
      | Some v -> statistic_to_query (List.append path [ "Statistic" ]) v);
      (match x.namespace with
      | None -> []
      | Some v -> namespace_to_query (List.append path [ "Namespace" ]) v);
      (match x.metric_name with
      | None -> []
      | Some v -> metric_name_to_query (List.append path [ "MetricName" ]) v);
      (match x.insufficient_data_actions with
      | None -> []
      | Some v -> resource_list_to_query (List.append path [ "InsufficientDataActions" ]) v);
      (match x.alarm_actions with
      | None -> []
      | Some v -> resource_list_to_query (List.append path [ "AlarmActions" ]) v);
      (match x.ok_actions with
      | None -> []
      | Some v -> resource_list_to_query (List.append path [ "OKActions" ]) v);
      (match x.actions_enabled with
      | None -> []
      | Some v -> actions_enabled_to_query (List.append path [ "ActionsEnabled" ]) v);
      (match x.alarm_description with
      | None -> []
      | Some v -> alarm_description_to_query (List.append path [ "AlarmDescription" ]) v);
      alarm_name_to_query (List.append path [ "AlarmName" ]) x.alarm_name;
    ]

let managed_rule_to_query path (x : managed_rule) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      amazon_resource_name_to_query (List.append path [ "ResourceARN" ]) x.resource_ar_n;
      template_name_to_query (List.append path [ "TemplateName" ]) x.template_name;
    ]

let managed_rules_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" managed_rule_to_query path xs

let put_managed_insight_rules_input_to_query path (x : put_managed_insight_rules_input) =
  List.concat [ managed_rules_to_query (List.append path [ "ManagedRules" ]) x.managed_rules ]

let action_log_line_count_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let action_log_line_role_arn_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let put_log_alarm_input_to_query path (x : put_log_alarm_input) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.treat_missing_data with
      | None -> []
      | Some v -> treat_missing_data_to_query (List.append path [ "TreatMissingData" ]) v);
      comparison_operator_to_query (List.append path [ "ComparisonOperator" ]) x.comparison_operator;
      threshold_to_query (List.append path [ "Threshold" ]) x.threshold;
      query_results_to_alarm_to_query
        (List.append path [ "QueryResultsToAlarm" ])
        x.query_results_to_alarm;
      query_results_to_evaluate_to_query
        (List.append path [ "QueryResultsToEvaluate" ])
        x.query_results_to_evaluate;
      (match x.insufficient_data_actions with
      | None -> []
      | Some v -> resource_list_to_query (List.append path [ "InsufficientDataActions" ]) v);
      (match x.alarm_actions with
      | None -> []
      | Some v -> resource_list_to_query (List.append path [ "AlarmActions" ]) v);
      (match x.ok_actions with
      | None -> []
      | Some v -> resource_list_to_query (List.append path [ "OKActions" ]) v);
      (match x.actions_enabled with
      | None -> []
      | Some v -> actions_enabled_to_query (List.append path [ "ActionsEnabled" ]) v);
      (match x.action_log_line_role_arn with
      | None -> []
      | Some v -> action_log_line_role_arn_to_query (List.append path [ "ActionLogLineRoleArn" ]) v);
      (match x.action_log_line_count with
      | None -> []
      | Some v -> action_log_line_count_to_query (List.append path [ "ActionLogLineCount" ]) v);
      scheduled_query_configuration_to_query
        (List.append path [ "ScheduledQueryConfiguration" ])
        x.scheduled_query_configuration;
      (match x.alarm_description with
      | None -> []
      | Some v -> alarm_description_to_query (List.append path [ "AlarmDescription" ]) v);
      alarm_name_to_query (List.append path [ "AlarmName" ]) x.alarm_name;
    ]

let insight_rule_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let insight_rule_state_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let insight_rule_definition_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let insight_rule_on_transformed_logs_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let put_insight_rule_input_to_query path (x : put_insight_rule_input) =
  List.concat
    [
      (match x.apply_on_transformed_logs with
      | None -> []
      | Some v ->
          insight_rule_on_transformed_logs_to_query
            (List.append path [ "ApplyOnTransformedLogs" ])
            v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      insight_rule_definition_to_query (List.append path [ "RuleDefinition" ]) x.rule_definition;
      (match x.rule_state with
      | None -> []
      | Some v -> insight_rule_state_to_query (List.append path [ "RuleState" ]) v);
      insight_rule_name_to_query (List.append path [ "RuleName" ]) x.rule_name;
    ]

let dashboard_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let dashboard_body_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let put_dashboard_input_to_query path (x : put_dashboard_input) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      dashboard_body_to_query (List.append path [ "DashboardBody" ]) x.dashboard_body;
      dashboard_name_to_query (List.append path [ "DashboardName" ]) x.dashboard_name;
    ]

let alarm_rule_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let alarm_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let put_composite_alarm_input_to_query path (x : put_composite_alarm_input) =
  List.concat
    [
      (match x.actions_suppressor_extension_period with
      | None -> []
      | Some v ->
          suppressor_period_to_query (List.append path [ "ActionsSuppressorExtensionPeriod" ]) v);
      (match x.actions_suppressor_wait_period with
      | None -> []
      | Some v -> suppressor_period_to_query (List.append path [ "ActionsSuppressorWaitPeriod" ]) v);
      (match x.actions_suppressor with
      | None -> []
      | Some v -> alarm_arn_to_query (List.append path [ "ActionsSuppressor" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.ok_actions with
      | None -> []
      | Some v -> resource_list_to_query (List.append path [ "OKActions" ]) v);
      (match x.insufficient_data_actions with
      | None -> []
      | Some v -> resource_list_to_query (List.append path [ "InsufficientDataActions" ]) v);
      alarm_rule_to_query (List.append path [ "AlarmRule" ]) x.alarm_rule;
      alarm_name_to_query (List.append path [ "AlarmName" ]) x.alarm_name;
      (match x.alarm_description with
      | None -> []
      | Some v -> alarm_description_to_query (List.append path [ "AlarmDescription" ]) v);
      (match x.alarm_actions with
      | None -> []
      | Some v -> resource_list_to_query (List.append path [ "AlarmActions" ]) v);
      (match x.actions_enabled with
      | None -> []
      | Some v -> actions_enabled_to_query (List.append path [ "ActionsEnabled" ]) v);
    ]

let anomaly_detector_excluded_time_ranges_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" range_to_query path xs

let anomaly_detector_metric_timezone_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let anomaly_detector_configuration_to_query path (x : anomaly_detector_configuration) =
  List.concat
    [
      (match x.metric_timezone with
      | None -> []
      | Some v ->
          anomaly_detector_metric_timezone_to_query (List.append path [ "MetricTimezone" ]) v);
      (match x.excluded_time_ranges with
      | None -> []
      | Some v ->
          anomaly_detector_excluded_time_ranges_to_query
            (List.append path [ "ExcludedTimeRanges" ])
            v);
    ]

let periodic_spikes_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let metric_characteristics_to_query path (x : metric_characteristics) =
  List.concat
    [
      (match x.periodic_spikes with
      | None -> []
      | Some v -> periodic_spikes_to_query (List.append path [ "PeriodicSpikes" ]) v);
    ]

let metric_math_anomaly_detector_to_query path (x : metric_math_anomaly_detector) =
  List.concat
    [
      (match x.metric_data_queries with
      | None -> []
      | Some v -> metric_data_queries_to_query (List.append path [ "MetricDataQueries" ]) v);
    ]

let put_anomaly_detector_input_to_query path (x : put_anomaly_detector_input) =
  List.concat
    [
      (match x.metric_math_anomaly_detector with
      | None -> []
      | Some v ->
          metric_math_anomaly_detector_to_query (List.append path [ "MetricMathAnomalyDetector" ]) v);
      (match x.single_metric_anomaly_detector with
      | None -> []
      | Some v ->
          single_metric_anomaly_detector_to_query
            (List.append path [ "SingleMetricAnomalyDetector" ])
            v);
      (match x.metric_characteristics with
      | None -> []
      | Some v -> metric_characteristics_to_query (List.append path [ "MetricCharacteristics" ]) v);
      (match x.configuration with
      | None -> []
      | Some v -> anomaly_detector_configuration_to_query (List.append path [ "Configuration" ]) v);
      (match x.stat with
      | None -> []
      | Some v -> anomaly_detector_metric_stat_to_query (List.append path [ "Stat" ]) v);
      (match x.dimensions with
      | None -> []
      | Some v -> dimensions_to_query (List.append path [ "Dimensions" ]) v);
      (match x.metric_name with
      | None -> []
      | Some v -> metric_name_to_query (List.append path [ "MetricName" ]) v);
      (match x.namespace with
      | None -> []
      | Some v -> namespace_to_query (List.append path [ "Namespace" ]) v);
    ]

let name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let mute_target_alarm_name_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" name_to_query path xs

let mute_targets_to_query path (x : mute_targets) =
  List.concat
    [ mute_target_alarm_name_list_to_query (List.append path [ "AlarmNames" ]) x.alarm_names ]

let put_alarm_mute_rule_input_to_query path (x : put_alarm_mute_rule_input) =
  List.concat
    [
      (match x.expire_date with
      | None -> []
      | Some v -> timestamp_to_query (List.append path [ "ExpireDate" ]) v);
      (match x.start_date with
      | None -> []
      | Some v -> timestamp_to_query (List.append path [ "StartDate" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.mute_targets with
      | None -> []
      | Some v -> mute_targets_to_query (List.append path [ "MuteTargets" ]) v);
      rule_to_query (List.append path [ "Rule" ]) x.rule;
      (match x.description with
      | None -> []
      | Some v -> alarm_description_to_query (List.append path [ "Description" ]) v);
      name_to_query (List.append path [ "Name" ]) x.name;
    ]

let output_format_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let next_token_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let metric_widget_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let max_returned_results_count_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let max_records_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let list_tags_for_resource_input_to_query path (x : list_tags_for_resource_input) =
  List.concat [ amazon_resource_name_to_query (List.append path [ "ResourceARN" ]) x.resource_ar_n ]

let dimension_filter_to_query path (x : dimension_filter) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> dimension_value_to_query (List.append path [ "Value" ]) v);
      dimension_name_to_query (List.append path [ "Name" ]) x.name;
    ]

let dimension_filters_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" dimension_filter_to_query path xs

let include_linked_accounts_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let list_metrics_input_to_query path (x : list_metrics_input) =
  List.concat
    [
      (match x.owning_account with
      | None -> []
      | Some v -> account_id_to_query (List.append path [ "OwningAccount" ]) v);
      (match x.include_linked_accounts with
      | None -> []
      | Some v -> include_linked_accounts_to_query (List.append path [ "IncludeLinkedAccounts" ]) v);
      (match x.recently_active with
      | None -> []
      | Some v -> recently_active_to_query (List.append path [ "RecentlyActive" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.dimensions with
      | None -> []
      | Some v -> dimension_filters_to_query (List.append path [ "Dimensions" ]) v);
      (match x.metric_name with
      | None -> []
      | Some v -> metric_name_to_query (List.append path [ "MetricName" ]) v);
      (match x.namespace with
      | None -> []
      | Some v -> namespace_to_query (List.append path [ "Namespace" ]) v);
    ]

let list_metric_streams_max_results_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let list_metric_streams_input_to_query path (x : list_metric_streams_input) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> list_metric_streams_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let insight_rule_max_results_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let list_managed_insight_rules_input_to_query path (x : list_managed_insight_rules_input) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> insight_rule_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      amazon_resource_name_to_query (List.append path [ "ResourceARN" ]) x.resource_ar_n;
    ]

let dashboard_name_prefix_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let list_dashboards_input_to_query path (x : list_dashboards_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.dashboard_name_prefix with
      | None -> []
      | Some v -> dashboard_name_prefix_to_query (List.append path [ "DashboardNamePrefix" ]) v);
    ]

let alarm_mute_rule_status_to_query path (x : alarm_mute_rule_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | EXPIRED -> "EXPIRED"
    | ACTIVE -> "ACTIVE"
    | SCHEDULED -> "SCHEDULED"
    | Unknown_value v -> v)

let alarm_mute_rule_statuses_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" alarm_mute_rule_status_to_query path
    xs

let list_alarm_mute_rules_input_to_query path (x : list_alarm_mute_rules_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.statuses with
      | None -> []
      | Some v -> alarm_mute_rule_statuses_to_query (List.append path [ "Statuses" ]) v);
      (match x.alarm_name with
      | None -> []
      | Some v -> name_to_query (List.append path [ "AlarmName" ]) v);
    ]

let get_metric_data_label_timezone_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let label_options_to_query path (x : label_options) =
  List.concat
    [
      (match x.timezone with
      | None -> []
      | Some v -> get_metric_data_label_timezone_to_query (List.append path [ "Timezone" ]) v);
    ]

let kms_key_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let insight_rule_unbound_integer_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let insight_rule_order_by_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let insight_rule_names_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" insight_rule_name_to_query path xs

let insight_rule_metric_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let insight_rule_metric_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" insight_rule_metric_name_to_query
    path xs

let history_item_type_to_query path (x : history_item_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | AlarmContributorAction -> "AlarmContributorAction"
    | AlarmContributorStateUpdate -> "AlarmContributorStateUpdate"
    | Action -> "Action"
    | StateUpdate -> "StateUpdate"
    | ConfigurationUpdate -> "ConfigurationUpdate"
    | Unknown_value v -> v)

let get_o_tel_enrichment_input_to_query path _x = []

let get_metric_widget_image_input_to_query path (x : get_metric_widget_image_input) =
  List.concat
    [
      (match x.output_format with
      | None -> []
      | Some v -> output_format_to_query (List.append path [ "OutputFormat" ]) v);
      metric_widget_to_query (List.append path [ "MetricWidget" ]) x.metric_widget;
    ]

let get_metric_stream_input_to_query path (x : get_metric_stream_input) =
  List.concat [ metric_stream_name_to_query (List.append path [ "Name" ]) x.name ]

let extended_statistics_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" extended_statistic_to_query path xs

let get_metric_statistics_input_to_query path (x : get_metric_statistics_input) =
  List.concat
    [
      (match x.unit_ with
      | None -> []
      | Some v -> standard_unit_to_query (List.append path [ "Unit" ]) v);
      (match x.extended_statistics with
      | None -> []
      | Some v -> extended_statistics_to_query (List.append path [ "ExtendedStatistics" ]) v);
      (match x.statistics with
      | None -> []
      | Some v -> statistics_to_query (List.append path [ "Statistics" ]) v);
      period_to_query (List.append path [ "Period" ]) x.period;
      timestamp_to_query (List.append path [ "EndTime" ]) x.end_time;
      timestamp_to_query (List.append path [ "StartTime" ]) x.start_time;
      (match x.dimensions with
      | None -> []
      | Some v -> dimensions_to_query (List.append path [ "Dimensions" ]) v);
      metric_name_to_query (List.append path [ "MetricName" ]) x.metric_name;
      namespace_to_query (List.append path [ "Namespace" ]) x.namespace;
    ]

let get_metric_data_max_datapoints_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let get_metric_data_input_to_query path (x : get_metric_data_input) =
  List.concat
    [
      (match x.label_options with
      | None -> []
      | Some v -> label_options_to_query (List.append path [ "LabelOptions" ]) v);
      (match x.max_datapoints with
      | None -> []
      | Some v -> get_metric_data_max_datapoints_to_query (List.append path [ "MaxDatapoints" ]) v);
      (match x.scan_by with
      | None -> []
      | Some v -> scan_by_to_query (List.append path [ "ScanBy" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      timestamp_to_query (List.append path [ "EndTime" ]) x.end_time;
      timestamp_to_query (List.append path [ "StartTime" ]) x.start_time;
      metric_data_queries_to_query (List.append path [ "MetricDataQueries" ]) x.metric_data_queries;
    ]

let get_insight_rule_report_input_to_query path (x : get_insight_rule_report_input) =
  List.concat
    [
      (match x.order_by with
      | None -> []
      | Some v -> insight_rule_order_by_to_query (List.append path [ "OrderBy" ]) v);
      (match x.metrics with
      | None -> []
      | Some v -> insight_rule_metric_list_to_query (List.append path [ "Metrics" ]) v);
      (match x.max_contributor_count with
      | None -> []
      | Some v ->
          insight_rule_unbound_integer_to_query (List.append path [ "MaxContributorCount" ]) v);
      period_to_query (List.append path [ "Period" ]) x.period;
      timestamp_to_query (List.append path [ "EndTime" ]) x.end_time;
      timestamp_to_query (List.append path [ "StartTime" ]) x.start_time;
      insight_rule_name_to_query (List.append path [ "RuleName" ]) x.rule_name;
    ]

let dataset_identifier_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let get_dataset_input_to_query path (x : get_dataset_input) =
  List.concat
    [ dataset_identifier_to_query (List.append path [ "DatasetIdentifier" ]) x.dataset_identifier ]

let get_dashboard_input_to_query path (x : get_dashboard_input) =
  List.concat [ dashboard_name_to_query (List.append path [ "DashboardName" ]) x.dashboard_name ]

let get_alarm_mute_rule_input_to_query path (x : get_alarm_mute_rule_input) =
  List.concat [ name_to_query (List.append path [ "AlarmMuteRuleName" ]) x.alarm_mute_rule_name ]

let enable_insight_rules_input_to_query path (x : enable_insight_rules_input) =
  List.concat [ insight_rule_names_to_query (List.append path [ "RuleNames" ]) x.rule_names ]

let alarm_names_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" alarm_name_to_query path xs

let enable_alarm_actions_input_to_query path (x : enable_alarm_actions_input) =
  List.concat [ alarm_names_to_query (List.append path [ "AlarmNames" ]) x.alarm_names ]

let disassociate_dataset_kms_key_input_to_query path (x : disassociate_dataset_kms_key_input) =
  List.concat
    [ dataset_identifier_to_query (List.append path [ "DatasetIdentifier" ]) x.dataset_identifier ]

let disable_insight_rules_input_to_query path (x : disable_insight_rules_input) =
  List.concat [ insight_rule_names_to_query (List.append path [ "RuleNames" ]) x.rule_names ]

let disable_alarm_actions_input_to_query path (x : disable_alarm_actions_input) =
  List.concat [ alarm_names_to_query (List.append path [ "AlarmNames" ]) x.alarm_names ]

let describe_insight_rules_input_to_query path (x : describe_insight_rules_input) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> insight_rule_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let anomaly_detector_type_to_query path (x : anomaly_detector_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | METRIC_MATH -> "METRIC_MATH"
    | SINGLE_METRIC -> "SINGLE_METRIC"
    | Unknown_value v -> v)

let anomaly_detector_types_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" anomaly_detector_type_to_query path
    xs

let describe_anomaly_detectors_input_to_query path (x : describe_anomaly_detectors_input) =
  List.concat
    [
      (match x.anomaly_detector_types with
      | None -> []
      | Some v -> anomaly_detector_types_to_query (List.append path [ "AnomalyDetectorTypes" ]) v);
      (match x.dimensions with
      | None -> []
      | Some v -> dimensions_to_query (List.append path [ "Dimensions" ]) v);
      (match x.metric_name with
      | None -> []
      | Some v -> metric_name_to_query (List.append path [ "MetricName" ]) v);
      (match x.namespace with
      | None -> []
      | Some v -> namespace_to_query (List.append path [ "Namespace" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_returned_results_count_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
    ]

let describe_alarms_for_metric_input_to_query path (x : describe_alarms_for_metric_input) =
  List.concat
    [
      (match x.unit_ with
      | None -> []
      | Some v -> standard_unit_to_query (List.append path [ "Unit" ]) v);
      (match x.period with
      | None -> []
      | Some v -> period_to_query (List.append path [ "Period" ]) v);
      (match x.dimensions with
      | None -> []
      | Some v -> dimensions_to_query (List.append path [ "Dimensions" ]) v);
      (match x.extended_statistic with
      | None -> []
      | Some v -> extended_statistic_to_query (List.append path [ "ExtendedStatistic" ]) v);
      (match x.statistic with
      | None -> []
      | Some v -> statistic_to_query (List.append path [ "Statistic" ]) v);
      namespace_to_query (List.append path [ "Namespace" ]) x.namespace;
      metric_name_to_query (List.append path [ "MetricName" ]) x.metric_name;
    ]

let alarm_name_prefix_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let alarm_type_to_query path (x : alarm_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | LogAlarm -> "LogAlarm"
    | MetricAlarm -> "MetricAlarm"
    | CompositeAlarm -> "CompositeAlarm"
    | Unknown_value v -> v)

let alarm_types_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" alarm_type_to_query path xs

let action_prefix_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let describe_alarms_input_to_query path (x : describe_alarms_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.action_prefix with
      | None -> []
      | Some v -> action_prefix_to_query (List.append path [ "ActionPrefix" ]) v);
      (match x.state_value with
      | None -> []
      | Some v -> state_value_to_query (List.append path [ "StateValue" ]) v);
      (match x.parents_of_alarm_name with
      | None -> []
      | Some v -> alarm_name_to_query (List.append path [ "ParentsOfAlarmName" ]) v);
      (match x.children_of_alarm_name with
      | None -> []
      | Some v -> alarm_name_to_query (List.append path [ "ChildrenOfAlarmName" ]) v);
      (match x.alarm_types with
      | None -> []
      | Some v -> alarm_types_to_query (List.append path [ "AlarmTypes" ]) v);
      (match x.alarm_name_prefix with
      | None -> []
      | Some v -> alarm_name_prefix_to_query (List.append path [ "AlarmNamePrefix" ]) v);
      (match x.alarm_names with
      | None -> []
      | Some v -> alarm_names_to_query (List.append path [ "AlarmNames" ]) v);
    ]

let contributor_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let describe_alarm_history_input_to_query path (x : describe_alarm_history_input) =
  List.concat
    [
      (match x.scan_by with
      | None -> []
      | Some v -> scan_by_to_query (List.append path [ "ScanBy" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.end_date with
      | None -> []
      | Some v -> timestamp_to_query (List.append path [ "EndDate" ]) v);
      (match x.start_date with
      | None -> []
      | Some v -> timestamp_to_query (List.append path [ "StartDate" ]) v);
      (match x.history_item_type with
      | None -> []
      | Some v -> history_item_type_to_query (List.append path [ "HistoryItemType" ]) v);
      (match x.alarm_types with
      | None -> []
      | Some v -> alarm_types_to_query (List.append path [ "AlarmTypes" ]) v);
      (match x.alarm_contributor_id with
      | None -> []
      | Some v -> contributor_id_to_query (List.append path [ "AlarmContributorId" ]) v);
      (match x.alarm_name with
      | None -> []
      | Some v -> alarm_name_to_query (List.append path [ "AlarmName" ]) v);
    ]

let describe_alarm_contributors_input_to_query path (x : describe_alarm_contributors_input) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      alarm_name_to_query (List.append path [ "AlarmName" ]) x.alarm_name;
    ]

let delete_metric_stream_input_to_query path (x : delete_metric_stream_input) =
  List.concat [ metric_stream_name_to_query (List.append path [ "Name" ]) x.name ]

let delete_insight_rules_input_to_query path (x : delete_insight_rules_input) =
  List.concat [ insight_rule_names_to_query (List.append path [ "RuleNames" ]) x.rule_names ]

let dashboard_names_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" dashboard_name_to_query path xs

let delete_dashboards_input_to_query path (x : delete_dashboards_input) =
  List.concat [ dashboard_names_to_query (List.append path [ "DashboardNames" ]) x.dashboard_names ]

let delete_anomaly_detector_input_to_query path (x : delete_anomaly_detector_input) =
  List.concat
    [
      (match x.metric_math_anomaly_detector with
      | None -> []
      | Some v ->
          metric_math_anomaly_detector_to_query (List.append path [ "MetricMathAnomalyDetector" ]) v);
      (match x.single_metric_anomaly_detector with
      | None -> []
      | Some v ->
          single_metric_anomaly_detector_to_query
            (List.append path [ "SingleMetricAnomalyDetector" ])
            v);
      (match x.stat with
      | None -> []
      | Some v -> anomaly_detector_metric_stat_to_query (List.append path [ "Stat" ]) v);
      (match x.dimensions with
      | None -> []
      | Some v -> dimensions_to_query (List.append path [ "Dimensions" ]) v);
      (match x.metric_name with
      | None -> []
      | Some v -> metric_name_to_query (List.append path [ "MetricName" ]) v);
      (match x.namespace with
      | None -> []
      | Some v -> namespace_to_query (List.append path [ "Namespace" ]) v);
    ]

let delete_alarms_input_to_query path (x : delete_alarms_input) =
  List.concat [ alarm_names_to_query (List.append path [ "AlarmNames" ]) x.alarm_names ]

let delete_alarm_mute_rule_input_to_query path (x : delete_alarm_mute_rule_input) =
  List.concat [ name_to_query (List.append path [ "AlarmMuteRuleName" ]) x.alarm_mute_rule_name ]

let associate_dataset_kms_key_input_to_query path (x : associate_dataset_kms_key_input) =
  List.concat
    [
      kms_key_arn_to_query (List.append path [ "KmsKeyArn" ]) x.kms_key_arn;
      dataset_identifier_to_query (List.append path [ "DatasetIdentifier" ]) x.dataset_identifier;
    ]
