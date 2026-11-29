open Smaws_Lib.Json.SerializeHelpers
open Types

let volume_arn_to_yojson = string_to_yojson
let account_id_to_yojson = string_to_yojson

let metric_statistic_to_yojson (x : metric_statistic) =
  match x with
  | AVERAGE -> `String "Average"
  | MAXIMUM -> `String "Maximum"
  | Unknown_value v -> `String v

let look_back_period_preference_to_yojson (x : look_back_period_preference) =
  match x with
  | DAYS_93 -> `String "DAYS_93"
  | DAYS_32 -> `String "DAYS_32"
  | DAYS_14 -> `String "DAYS_14"
  | Unknown_value v -> `String v

let volume_arns_to_yojson tree = list_to_yojson volume_arn_to_yojson tree

let customizable_metric_name_to_yojson (x : customizable_metric_name) =
  match x with
  | MEMORY_UTILIZATION -> `String "MemoryUtilization"
  | CPU_UTILIZATION -> `String "CpuUtilization"
  | Unknown_value v -> `String v

let customizable_metric_threshold_to_yojson (x : customizable_metric_threshold) =
  match x with
  | P99_5 -> `String "P99_5"
  | P95 -> `String "P95"
  | P90 -> `String "P90"
  | Unknown_value v -> `String v

let customizable_metric_headroom_to_yojson (x : customizable_metric_headroom) =
  match x with
  | PERCENT_0 -> `String "PERCENT_0"
  | PERCENT_10 -> `String "PERCENT_10"
  | PERCENT_20 -> `String "PERCENT_20"
  | PERCENT_30 -> `String "PERCENT_30"
  | Unknown_value v -> `String v

let customizable_metric_parameters_to_yojson (x : customizable_metric_parameters) =
  assoc_to_yojson
    [
      ("headroom", option_to_yojson customizable_metric_headroom_to_yojson x.headroom);
      ("threshold", option_to_yojson customizable_metric_threshold_to_yojson x.threshold);
    ]

let utilization_preference_to_yojson (x : utilization_preference) =
  assoc_to_yojson
    [
      ( "metricParameters",
        option_to_yojson customizable_metric_parameters_to_yojson x.metric_parameters );
      ("metricName", option_to_yojson customizable_metric_name_to_yojson x.metric_name);
    ]

let utilization_preferences_to_yojson tree = list_to_yojson utilization_preference_to_yojson tree

let status_to_yojson (x : status) =
  match x with
  | FAILED -> `String "Failed"
  | PENDING -> `String "Pending"
  | INACTIVE -> `String "Inactive"
  | ACTIVE -> `String "Active"
  | Unknown_value v -> `String v

let include_member_accounts_to_yojson = bool_to_yojson

let update_enrollment_status_request_to_yojson (x : update_enrollment_status_request) =
  assoc_to_yojson
    [
      ( "includeMemberAccounts",
        option_to_yojson include_member_accounts_to_yojson x.include_member_accounts );
      ("status", Some (status_to_yojson x.status));
    ]

let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let service_arn_to_yojson = string_to_yojson
let service_arns_to_yojson tree = list_to_yojson service_arn_to_yojson tree
let scope_value_to_yojson = string_to_yojson

let scope_name_to_yojson (x : scope_name) =
  match x with
  | RESOURCE_ARN -> `String "ResourceArn"
  | ACCOUNT_ID -> `String "AccountId"
  | ORGANIZATION -> `String "Organization"
  | Unknown_value v -> `String v

let scope_to_yojson (x : scope) =
  assoc_to_yojson
    [
      ("value", option_to_yojson scope_value_to_yojson x.value);
      ("name", option_to_yojson scope_name_to_yojson x.name);
    ]

let savings_estimation_mode_to_yojson (x : savings_estimation_mode) =
  match x with
  | BEFORE_DISCOUNTS -> `String "BeforeDiscounts"
  | AFTER_DISCOUNTS -> `String "AfterDiscounts"
  | Unknown_value v -> `String v

let destination_bucket_to_yojson = string_to_yojson
let destination_key_prefix_to_yojson = string_to_yojson

let s3_destination_config_to_yojson (x : s3_destination_config) =
  assoc_to_yojson
    [
      ("keyPrefix", option_to_yojson destination_key_prefix_to_yojson x.key_prefix);
      ("bucket", option_to_yojson destination_bucket_to_yojson x.bucket);
    ]

let resource_type_to_yojson (x : resource_type) =
  match x with
  | IDLE -> `String "Idle"
  | AURORA_DB_CLUSTER_STORAGE -> `String "AuroraDBClusterStorage"
  | RDS_DB_INSTANCE -> `String "RdsDBInstance"
  | LICENSE -> `String "License"
  | ECS_SERVICE -> `String "EcsService"
  | NOT_APPLICABLE -> `String "NotApplicable"
  | LAMBDA_FUNCTION -> `String "LambdaFunction"
  | EBS_VOLUME -> `String "EbsVolume"
  | AUTO_SCALING_GROUP -> `String "AutoScalingGroup"
  | EC2_INSTANCE -> `String "Ec2Instance"
  | Unknown_value v -> `String v

let resource_arn_to_yojson = string_to_yojson
let resource_arns_to_yojson tree = list_to_yojson resource_arn_to_yojson tree

let enhanced_infrastructure_metrics_to_yojson (x : enhanced_infrastructure_metrics) =
  match x with
  | INACTIVE -> `String "Inactive"
  | ACTIVE -> `String "Active"
  | Unknown_value v -> `String v

let inferred_workload_types_preference_to_yojson (x : inferred_workload_types_preference) =
  match x with
  | INACTIVE -> `String "Inactive"
  | ACTIVE -> `String "Active"
  | Unknown_value v -> `String v

let external_metrics_source_to_yojson (x : external_metrics_source) =
  match x with
  | INSTANA -> `String "Instana"
  | NEWRELIC -> `String "NewRelic"
  | DYNATRACE -> `String "Dynatrace"
  | DATADOG -> `String "Datadog"
  | Unknown_value v -> `String v

let external_metrics_preference_to_yojson (x : external_metrics_preference) =
  assoc_to_yojson [ ("source", option_to_yojson external_metrics_source_to_yojson x.source) ]

let preferred_resource_name_to_yojson (x : preferred_resource_name) =
  match x with EC2_INSTANCE_TYPES -> `String "Ec2InstanceTypes" | Unknown_value v -> `String v

let preferred_resource_value_to_yojson = string_to_yojson

let preferred_resource_values_to_yojson tree =
  list_to_yojson preferred_resource_value_to_yojson tree

let cpu_vendor_architecture_to_yojson (x : cpu_vendor_architecture) =
  match x with
  | CURRENT -> `String "CURRENT"
  | AWS_ARM64 -> `String "AWS_ARM64"
  | Unknown_value v -> `String v

let cpu_vendor_architectures_to_yojson tree = list_to_yojson cpu_vendor_architecture_to_yojson tree

let recommendation_preferences_to_yojson (x : recommendation_preferences) =
  assoc_to_yojson
    [
      ( "cpuVendorArchitectures",
        option_to_yojson cpu_vendor_architectures_to_yojson x.cpu_vendor_architectures );
    ]

let recommendation_preference_name_to_yojson (x : recommendation_preference_name) =
  match x with
  | UTILIZATION_PREFERENCES -> `String "UtilizationPreferences"
  | PREFERRED_RESOURCES -> `String "PreferredResources"
  | LOOKBACK_PERIOD_PREFERENCE -> `String "LookBackPeriodPreference"
  | EXTERNAL_METRICS_PREFERENCE -> `String "ExternalMetricsPreference"
  | INFERRED_WORKLOAD_TYPES -> `String "InferredWorkloadTypes"
  | ENHANCED_INFRASTRUCTURE_METRICS -> `String "EnhancedInfrastructureMetrics"
  | Unknown_value v -> `String v

let recommendation_preference_names_to_yojson tree =
  list_to_yojson recommendation_preference_name_to_yojson tree

let job_id_to_yojson = string_to_yojson

let rdsdb_recommendation_filter_name_to_yojson (x : rdsdb_recommendation_filter_name) =
  match x with
  | IDLE -> `String "Idle"
  | STORAGE_FINDING_REASON_CODE -> `String "StorageFindingReasonCode"
  | STORAGE_FINDING -> `String "StorageFinding"
  | INSTANCE_FINDING_REASON_CODE -> `String "InstanceFindingReasonCode"
  | INSTANCE_FINDING -> `String "InstanceFinding"
  | Unknown_value v -> `String v

let filter_value_to_yojson = string_to_yojson
let filter_values_to_yojson tree = list_to_yojson filter_value_to_yojson tree

let rdsdb_recommendation_filter_to_yojson (x : rdsdb_recommendation_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson filter_values_to_yojson x.values);
      ("name", option_to_yojson rdsdb_recommendation_filter_name_to_yojson x.name);
    ]

let rdsdb_recommendation_filters_to_yojson tree =
  list_to_yojson rdsdb_recommendation_filter_to_yojson tree

let preferred_resource_to_yojson (x : preferred_resource) =
  assoc_to_yojson
    [
      ("excludeList", option_to_yojson preferred_resource_values_to_yojson x.exclude_list);
      ("includeList", option_to_yojson preferred_resource_values_to_yojson x.include_list);
      ("name", option_to_yojson preferred_resource_name_to_yojson x.name);
    ]

let preferred_resources_to_yojson tree = list_to_yojson preferred_resource_to_yojson tree

let put_recommendation_preferences_request_to_yojson (x : put_recommendation_preferences_request) =
  assoc_to_yojson
    [
      ( "savingsEstimationMode",
        option_to_yojson savings_estimation_mode_to_yojson x.savings_estimation_mode );
      ("preferredResources", option_to_yojson preferred_resources_to_yojson x.preferred_resources);
      ( "utilizationPreferences",
        option_to_yojson utilization_preferences_to_yojson x.utilization_preferences );
      ("lookBackPeriod", option_to_yojson look_back_period_preference_to_yojson x.look_back_period);
      ( "externalMetricsPreference",
        option_to_yojson external_metrics_preference_to_yojson x.external_metrics_preference );
      ( "inferredWorkloadTypes",
        option_to_yojson inferred_workload_types_preference_to_yojson x.inferred_workload_types );
      ( "enhancedInfrastructureMetrics",
        option_to_yojson enhanced_infrastructure_metrics_to_yojson x.enhanced_infrastructure_metrics
      );
      ("scope", option_to_yojson scope_to_yojson x.scope);
      ("resourceType", Some (resource_type_to_yojson x.resource_type));
    ]

let period_to_yojson = int_to_yojson

let dimension_to_yojson (x : dimension) =
  match x with
  | SAVINGS_VALUE_AFTER_DISCOUNT -> `String "SavingsValueAfterDiscount"
  | SAVINGS_VALUE -> `String "SavingsValue"
  | Unknown_value v -> `String v

let order_to_yojson (x : order) =
  match x with DESC -> `String "Desc" | ASC -> `String "Asc" | Unknown_value v -> `String v

let order_by_to_yojson (x : order_by) =
  assoc_to_yojson
    [
      ("order", option_to_yojson order_to_yojson x.order);
      ("dimension", option_to_yojson dimension_to_yojson x.dimension);
    ]

let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let license_recommendation_filter_name_to_yojson (x : license_recommendation_filter_name) =
  match x with
  | LICENSE_NAME -> `String "LicenseName"
  | LICENSE_FINDING_REASON_CODE -> `String "FindingReasonCode"
  | LICENSE_FINDING -> `String "Finding"
  | Unknown_value v -> `String v

let license_recommendation_filter_to_yojson (x : license_recommendation_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson filter_values_to_yojson x.values);
      ("name", option_to_yojson license_recommendation_filter_name_to_yojson x.name);
    ]

let license_recommendation_filters_to_yojson tree =
  list_to_yojson license_recommendation_filter_to_yojson tree

let function_arn_to_yojson = string_to_yojson

let lambda_function_recommendation_filter_name_to_yojson
    (x : lambda_function_recommendation_filter_name) =
  match x with
  | FINDING_REASON_CODE -> `String "FindingReasonCode"
  | FINDING -> `String "Finding"
  | Unknown_value v -> `String v

let lambda_function_recommendation_filter_to_yojson (x : lambda_function_recommendation_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson filter_values_to_yojson x.values);
      ("name", option_to_yojson lambda_function_recommendation_filter_name_to_yojson x.name);
    ]

let lambda_function_recommendation_filters_to_yojson tree =
  list_to_yojson lambda_function_recommendation_filter_to_yojson tree

let job_ids_to_yojson tree = list_to_yojson job_id_to_yojson tree

let job_filter_name_to_yojson (x : job_filter_name) =
  match x with
  | JOB_STATUS -> `String "JobStatus"
  | RESOURCE_TYPE -> `String "ResourceType"
  | Unknown_value v -> `String v

let job_filter_to_yojson (x : job_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson filter_values_to_yojson x.values);
      ("name", option_to_yojson job_filter_name_to_yojson x.name);
    ]

let job_filters_to_yojson tree = list_to_yojson job_filter_to_yojson tree
let instance_arn_to_yojson = string_to_yojson
let instance_arns_to_yojson tree = list_to_yojson instance_arn_to_yojson tree

let idle_recommendation_filter_name_to_yojson (x : idle_recommendation_filter_name) =
  match x with
  | RESOURCE_TYPE -> `String "ResourceType"
  | FINDING -> `String "Finding"
  | Unknown_value v -> `String v

let idle_recommendation_filter_to_yojson (x : idle_recommendation_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson filter_values_to_yojson x.values);
      ("name", option_to_yojson idle_recommendation_filter_name_to_yojson x.name);
    ]

let idle_recommendation_filters_to_yojson tree =
  list_to_yojson idle_recommendation_filter_to_yojson tree

let idle_max_results_to_yojson = int_to_yojson
let account_ids_to_yojson tree = list_to_yojson account_id_to_yojson tree

let get_recommendation_summaries_request_to_yojson (x : get_recommendation_summaries_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
    ]

let get_recommendation_preferences_request_to_yojson (x : get_recommendation_preferences_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("scope", option_to_yojson scope_to_yojson x.scope);
      ("resourceType", Some (resource_type_to_yojson x.resource_type));
    ]

let get_rds_database_recommendations_request_to_yojson
    (x : get_rds_database_recommendations_request) =
  assoc_to_yojson
    [
      ( "recommendationPreferences",
        option_to_yojson recommendation_preferences_to_yojson x.recommendation_preferences );
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
      ("filters", option_to_yojson rdsdb_recommendation_filters_to_yojson x.filters);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("resourceArns", option_to_yojson resource_arns_to_yojson x.resource_arns);
    ]

let get_rds_database_recommendation_projected_metrics_request_to_yojson
    (x : get_rds_database_recommendation_projected_metrics_request) =
  assoc_to_yojson
    [
      ( "recommendationPreferences",
        option_to_yojson recommendation_preferences_to_yojson x.recommendation_preferences );
      ("endTime", Some (timestamp_to_yojson x.end_time));
      ("startTime", Some (timestamp_to_yojson x.start_time));
      ("period", Some (period_to_yojson x.period));
      ("stat", Some (metric_statistic_to_yojson x.stat));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let get_license_recommendations_request_to_yojson (x : get_license_recommendations_request) =
  assoc_to_yojson
    [
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
      ("filters", option_to_yojson license_recommendation_filters_to_yojson x.filters);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("resourceArns", option_to_yojson resource_arns_to_yojson x.resource_arns);
    ]

let function_arns_to_yojson tree = list_to_yojson function_arn_to_yojson tree

let get_lambda_function_recommendations_request_to_yojson
    (x : get_lambda_function_recommendations_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filters", option_to_yojson lambda_function_recommendation_filters_to_yojson x.filters);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
      ("functionArns", option_to_yojson function_arns_to_yojson x.function_arns);
    ]

let get_idle_recommendations_request_to_yojson (x : get_idle_recommendations_request) =
  assoc_to_yojson
    [
      ("orderBy", option_to_yojson order_by_to_yojson x.order_by);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
      ("filters", option_to_yojson idle_recommendation_filters_to_yojson x.filters);
      ("maxResults", option_to_yojson idle_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("resourceArns", option_to_yojson resource_arns_to_yojson x.resource_arns);
    ]

let enrollment_filter_name_to_yojson (x : enrollment_filter_name) =
  match x with STATUS -> `String "Status" | Unknown_value v -> `String v

let enrollment_filter_to_yojson (x : enrollment_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson filter_values_to_yojson x.values);
      ("name", option_to_yojson enrollment_filter_name_to_yojson x.name);
    ]

let enrollment_filters_to_yojson tree = list_to_yojson enrollment_filter_to_yojson tree

let get_enrollment_statuses_for_organization_request_to_yojson
    (x : get_enrollment_statuses_for_organization_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filters", option_to_yojson enrollment_filters_to_yojson x.filters);
    ]

let get_enrollment_status_request_to_yojson = unit_to_yojson

let get_effective_recommendation_preferences_request_to_yojson
    (x : get_effective_recommendation_preferences_request) =
  assoc_to_yojson [ ("resourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let ecs_service_recommendation_filter_name_to_yojson (x : ecs_service_recommendation_filter_name) =
  match x with
  | FINDING_REASON_CODE -> `String "FindingReasonCode"
  | FINDING -> `String "Finding"
  | Unknown_value v -> `String v

let ecs_service_recommendation_filter_to_yojson (x : ecs_service_recommendation_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson filter_values_to_yojson x.values);
      ("name", option_to_yojson ecs_service_recommendation_filter_name_to_yojson x.name);
    ]

let ecs_service_recommendation_filters_to_yojson tree =
  list_to_yojson ecs_service_recommendation_filter_to_yojson tree

let get_ecs_service_recommendations_request_to_yojson (x : get_ecs_service_recommendations_request)
    =
  assoc_to_yojson
    [
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
      ("filters", option_to_yojson ecs_service_recommendation_filters_to_yojson x.filters);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("serviceArns", option_to_yojson service_arns_to_yojson x.service_arns);
    ]

let get_ecs_service_recommendation_projected_metrics_request_to_yojson
    (x : get_ecs_service_recommendation_projected_metrics_request) =
  assoc_to_yojson
    [
      ("endTime", Some (timestamp_to_yojson x.end_time));
      ("startTime", Some (timestamp_to_yojson x.start_time));
      ("period", Some (period_to_yojson x.period));
      ("stat", Some (metric_statistic_to_yojson x.stat));
      ("serviceArn", Some (service_arn_to_yojson x.service_arn));
    ]

let get_ec2_recommendation_projected_metrics_request_to_yojson
    (x : get_ec2_recommendation_projected_metrics_request) =
  assoc_to_yojson
    [
      ( "recommendationPreferences",
        option_to_yojson recommendation_preferences_to_yojson x.recommendation_preferences );
      ("endTime", Some (timestamp_to_yojson x.end_time));
      ("startTime", Some (timestamp_to_yojson x.start_time));
      ("period", Some (period_to_yojson x.period));
      ("stat", Some (metric_statistic_to_yojson x.stat));
      ("instanceArn", Some (instance_arn_to_yojson x.instance_arn));
    ]

let filter_name_to_yojson (x : filter_name) =
  match x with
  | INFERRED_WORKLOAD_TYPES -> `String "InferredWorkloadTypes"
  | RECOMMENDATION_SOURCE_TYPE -> `String "RecommendationSourceType"
  | FINDING_REASON_CODES -> `String "FindingReasonCodes"
  | FINDING -> `String "Finding"
  | Unknown_value v -> `String v

let filter_to_yojson (x : filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson filter_values_to_yojson x.values);
      ("name", option_to_yojson filter_name_to_yojson x.name);
    ]

let filters_to_yojson tree = list_to_yojson filter_to_yojson tree

let get_ec2_instance_recommendations_request_to_yojson
    (x : get_ec2_instance_recommendations_request) =
  assoc_to_yojson
    [
      ( "recommendationPreferences",
        option_to_yojson recommendation_preferences_to_yojson x.recommendation_preferences );
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
      ("filters", option_to_yojson filters_to_yojson x.filters);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("instanceArns", option_to_yojson instance_arns_to_yojson x.instance_arns);
    ]

let ebs_filter_name_to_yojson (x : ebs_filter_name) =
  match x with FINDING -> `String "Finding" | Unknown_value v -> `String v

let ebs_filter_to_yojson (x : ebs_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson filter_values_to_yojson x.values);
      ("name", option_to_yojson ebs_filter_name_to_yojson x.name);
    ]

let ebs_filters_to_yojson tree = list_to_yojson ebs_filter_to_yojson tree

let get_ebs_volume_recommendations_request_to_yojson (x : get_ebs_volume_recommendations_request) =
  assoc_to_yojson
    [
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
      ("filters", option_to_yojson ebs_filters_to_yojson x.filters);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("volumeArns", option_to_yojson volume_arns_to_yojson x.volume_arns);
    ]

let auto_scaling_group_arn_to_yojson = string_to_yojson
let auto_scaling_group_arns_to_yojson tree = list_to_yojson auto_scaling_group_arn_to_yojson tree

let get_auto_scaling_group_recommendations_request_to_yojson
    (x : get_auto_scaling_group_recommendations_request) =
  assoc_to_yojson
    [
      ( "recommendationPreferences",
        option_to_yojson recommendation_preferences_to_yojson x.recommendation_preferences );
      ("filters", option_to_yojson filters_to_yojson x.filters);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "autoScalingGroupArns",
        option_to_yojson auto_scaling_group_arns_to_yojson x.auto_scaling_group_arns );
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
    ]

let file_format_to_yojson (x : file_format) =
  match x with CSV -> `String "Csv" | Unknown_value v -> `String v

let exportable_volume_field_to_yojson (x : exportable_volume_field) =
  match x with
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_LOOKBACK_PERIOD ->
      `String "EffectiveRecommendationPreferencesLookBackPeriod"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE_AFTER_DISCOUNTS ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY_AFTER_DISCOUNTS ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_AFTER_DISCOUNTS_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_SAVINGS_ESTIMATION_MODE ->
      `String "EffectiveRecommendationPreferencesSavingsEstimationMode"
  | CURRENT_CONFIGURATION_ROOT_VOLUME -> `String "CurrentConfigurationRootVolume"
  | ROOT_VOLUME -> `String "RootVolume"
  | TAGS -> `String "Tags"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValue"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrency"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityPercentage"
  | CURRENT_PERFORMANCE_RISK -> `String "CurrentPerformanceRisk"
  | LAST_REFRESH_TIMESTAMP -> `String "LastRefreshTimestamp"
  | RECOMMENDATION_OPTIONS_PERFORMANCE_RISK -> `String "RecommendationOptionsPerformanceRisk"
  | RECOMMENDATION_OPTIONS_MONTHLY_PRICE -> `String "RecommendationOptionsMonthlyPrice"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_VOLUME_SIZE ->
      `String "RecommendationOptionsConfigurationVolumeSize"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_VOLUME_BURST_THROUGHPUT ->
      `String "RecommendationOptionsConfigurationVolumeBurstThroughput"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_VOLUME_BURST_IOPS ->
      `String "RecommendationOptionsConfigurationVolumeBurstIOPS"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_VOLUME_BASELINE_THROUGHPUT ->
      `String "RecommendationOptionsConfigurationVolumeBaselineThroughput"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_VOLUME_BASELINE_IOPS ->
      `String "RecommendationOptionsConfigurationVolumeBaselineIOPS"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_VOLUME_TYPE ->
      `String "RecommendationOptionsConfigurationVolumeType"
  | CURRENT_MONTHLY_PRICE -> `String "CurrentMonthlyPrice"
  | CURRENT_CONFIGURATION_VOLUME_SIZE -> `String "CurrentConfigurationVolumeSize"
  | CURRENT_CONFIGURATION_VOLUME_BURST_THROUGHPUT ->
      `String "CurrentConfigurationVolumeBurstThroughput"
  | CURRENT_CONFIGURATION_VOLUME_BURST_IOPS -> `String "CurrentConfigurationVolumeBurstIOPS"
  | CURRENT_CONFIGURATION_VOLUME_BASELINE_THROUGHPUT ->
      `String "CurrentConfigurationVolumeBaselineThroughput"
  | CURRENT_CONFIGURATION_VOLUME_BASELINE_IOPS -> `String "CurrentConfigurationVolumeBaselineIOPS"
  | CURRENT_CONFIGURATION_VOLUME_TYPE -> `String "CurrentConfigurationVolumeType"
  | LOOKBACK_PERIOD_IN_DAYS -> `String "LookbackPeriodInDays"
  | UTILIZATION_METRICS_VOLUME_THROUGHPUT_EXCEEDED_MAXIMUM ->
      `String "UtilizationMetricsVolumeThroughputExceededMaximum"
  | UTILIZATION_METRICS_VOLUME_IOPS_EXCEEDED_MAXIMUM ->
      `String "UtilizationMetricsVolumeIOPSExceededMaximum"
  | UTILIZATION_METRICS_VOLUME_WRITE_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsVolumeWriteBytesPerSecondMaximum"
  | UTILIZATION_METRICS_VOLUME_READ_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsVolumeReadBytesPerSecondMaximum"
  | UTILIZATION_METRICS_VOLUME_WRITE_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsVolumeWriteOpsPerSecondMaximum"
  | UTILIZATION_METRICS_VOLUME_READ_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsVolumeReadOpsPerSecondMaximum"
  | FINDING -> `String "Finding"
  | VOLUME_ARN -> `String "VolumeArn"
  | ACCOUNT_ID -> `String "AccountId"
  | Unknown_value v -> `String v

let exportable_volume_fields_to_yojson tree = list_to_yojson exportable_volume_field_to_yojson tree

let exportable_rdsdb_field_to_yojson (x : exportable_rdsdb_field) =
  match x with
  | PROMOTION_TIER -> `String "PromotionTier"
  | DB_CLUSTER_IDENTIFIER -> `String "DBClusterIdentifier"
  | TAGS -> `String "Tags"
  | LAST_REFRESH_TIMESTAMP -> `String "LastRefreshTimestamp"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_SAVINGS_ESTIMATION_MODE ->
      `String "EffectiveRecommendationPreferencesSavingsEstimationMode"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_LOOKBACK_PERIOD ->
      `String "EffectiveRecommendationPreferencesLookBackPeriod"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_ENHANCED_INFRASTRUCTURE_METRICS ->
      `String "EffectiveRecommendationPreferencesEnhancedInfrastructureMetrics"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_CPU_VENDOR_ARCHITECTURES ->
      `String "EffectiveRecommendationPreferencesCpuVendorArchitectures"
  | STORAGE_RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE_AFTER_DISCOUNTS ->
      `String "StorageRecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts"
  | STORAGE_RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY_AFTER_DISCOUNTS ->
      `String "StorageRecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts"
  | STORAGE_RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_AFTER_DISCOUNTS_PERCENTAGE ->
      `String "StorageRecommendationOptionsSavingsOpportunityAfterDiscountsPercentage"
  | STORAGE_RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE ->
      `String "StorageRecommendationOptionsEstimatedMonthlySavingsValue"
  | STORAGE_RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY ->
      `String "StorageRecommendationOptionsEstimatedMonthlySavingsCurrency"
  | STORAGE_RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_PERCENTAGE ->
      `String "StorageRecommendationOptionsSavingsOpportunityPercentage"
  | STORAGE_RECOMMENDATION_OPTIONS_ESTIMATED_CLUSTER_STORAGE_IO_ON_DEMAND_MONTHLY_COST ->
      `String "StorageRecommendationOptionsEstimatedClusterStorageIOOnDemandMonthlyCost"
  | STORAGE_RECOMMENDATION_OPTIONS_ESTIMATED_CLUSTER_STORAGE_ON_DEMAND_MONTHLY_COST ->
      `String "StorageRecommendationOptionsEstimatedClusterStorageOnDemandMonthlyCost"
  | STORAGE_RECOMMENDATION_OPTIONS_ESTIMATED_CLUSTER_INSTANCE_ON_DEMAND_MONTHLY_COST ->
      `String "StorageRecommendationOptionsEstimatedClusterInstanceOnDemandMonthlyCost"
  | STORAGE_RECOMMENDATION_OPTIONS_ON_DEMAND_MONTHLY_PRICE ->
      `String "StorageRecommendationOptionsOnDemandMonthlyPrice"
  | INSTANCE_RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE_AFTER_DISCOUNTS ->
      `String "InstanceRecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts"
  | INSTANCE_RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY_AFTER_DISCOUNTS ->
      `String "InstanceRecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts"
  | INSTANCE_RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_AFTER_DISCOUNTS_PERCENTAGE ->
      `String "InstanceRecommendationOptionsSavingsOpportunityAfterDiscountsPercentage"
  | INSTANCE_RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE ->
      `String "InstanceRecommendationOptionsEstimatedMonthlySavingsValue"
  | INSTANCE_RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY ->
      `String "InstanceRecommendationOptionsEstimatedMonthlySavingsCurrency"
  | INSTANCE_RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_PERCENTAGE ->
      `String "InstanceRecommendationOptionsSavingsOpportunityPercentage"
  | INSTANCE_RECOMMENDATION_OPTIONS_INSTANCE_ON_DEMAND_HOURLY_PRICE ->
      `String "InstanceRecommendationOptionsInstanceOnDemandHourlyPrice"
  | STORAGE_RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_VOLUME_IOPS_COST_VARIATION ->
      `String "StorageRecommendationOptionsEstimatedMonthlyVolumeIOPsCostVariation"
  | STORAGE_RECOMMENDATION_OPTIONS_RANK -> `String "StorageRecommendationOptionsRank"
  | STORAGE_RECOMMENDATION_OPTIONS_STORAGE_THROUGHPUT ->
      `String "StorageRecommendationOptionsStorageThroughput"
  | STORAGE_RECOMMENDATION_OPTIONS_IOPS -> `String "StorageRecommendationOptionsIOPS"
  | STORAGE_RECOMMENDATION_OPTIONS_MAX_ALLOCATED_STORAGE ->
      `String "StorageRecommendationOptionsMaxAllocatedStorage"
  | STORAGE_RECOMMENDATION_OPTIONS_ALLOCATED_STORAGE ->
      `String "StorageRecommendationOptionsAllocatedStorage"
  | STORAGE_RECOMMENDATION_OPTIONS_STORAGE_TYPE -> `String "StorageRecommendationOptionsStorageType"
  | INSTANCE_RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_CPU_MAXIMUM ->
      `String "InstanceRecommendationOptionsProjectedUtilizationMetricsCpuMaximum"
  | INSTANCE_RECOMMENDATION_OPTIONS_PERFORMANCE_RISK ->
      `String "InstanceRecommendationOptionsPerformanceRisk"
  | INSTANCE_RECOMMENDATION_OPTIONS_RANK -> `String "InstanceRecommendationOptionsRank"
  | INSTANCE_RECOMMENDATION_OPTIONS_DB_INSTANCE_CLASS ->
      `String "InstanceRecommendationOptionsDBInstanceClass"
  | STORAGE_FINDING_REASON_CODES -> `String "StorageFindingReasonCodes"
  | STORAGE_FINDING -> `String "StorageFinding"
  | INSTANCE_FINDING_REASON_CODES -> `String "InstanceFindingReasonCodes"
  | INSTANCE_FINDING -> `String "InstanceFinding"
  | UTILIZATION_METRICS_VOLUME_WRITE_IOPS_AVERAGE ->
      `String "UtilizationMetricsVolumeWriteIOPsAverage"
  | UTILIZATION_METRICS_VOLUME_READ_IOPS_AVERAGE ->
      `String "UtilizationMetricsVolumeReadIOPsAverage"
  | UTILIZATION_METRICS_VOLUME_BYTES_USED_AVERAGE ->
      `String "UtilizationMetricsVolumeBytesUsedAverage"
  | UTILIZATION_METRICS_WRITE_IOPS_EPHEMERAL_STORAGE_MAXIMUM ->
      `String "UtilizationMetricsWriteIOPSEphemeralStorageMaximum"
  | UTILIZATION_METRICS_READ_IOPS_EPHEMERAL_STORAGE_MAXIMUM ->
      `String "UtilizationMetricsReadIOPSEphemeralStorageMaximum"
  | UTILIZATION_METRICS_AURORA_MEMORY_NUM_KILL_QUERY_TOTAL_MAXIMUM ->
      `String "UtilizationMetricsAuroraMemoryNumKillQueryTotalMaximum"
  | UTILIZATION_METRICS_AURORA_MEMORY_NUM_KILL_CONN_TOTAL_MAXIMUM ->
      `String "UtilizationMetricsAuroraMemoryNumKillConnTotalMaximum"
  | UTILIZATION_METRICS_AURORA_MEMORY_NUM_DECLINED_SQL_TOTAL_MAXIMUM ->
      `String "UtilizationMetricsAuroraMemoryNumDeclinedSqlTotalMaximum"
  | UTILIZATION_METRICS_AURORA_MEMORY_HEALTH_STATE_MAXIMUM ->
      `String "UtilizationMetricsAuroraMemoryHealthStateMaximum"
  | UTILIZATION_METRICS_STORAGE_NETWORK_TRANSMIT_THROUGHPUT_MAXIMUM ->
      `String "UtilizationMetricsStorageNetworkTransmitThroughputMaximum"
  | UTILIZATION_METRICS_STORAGE_NETWORK_RECEIVE_THROUGHPUT_MAXIMUM ->
      `String "UtilizationMetricsStorageNetworkReceiveThroughputMaximum"
  | UTILIZATION_METRICS_DATABASE_CONNECTIONS_MAXIMUM ->
      `String "UtilizationMetricsDatabaseConnectionsMaximum"
  | UTILIZATION_METRICS_EBS_VOLUME_WRITE_THROUGHPUT_MAXIMUM ->
      `String "UtilizationMetricsEBSVolumeWriteThroughputMaximum"
  | UTILIZATION_METRICS_EBS_VOLUME_READ_THROUGHPUT_MAXIMUM ->
      `String "UtilizationMetricsEBSVolumeReadThroughputMaximum"
  | UTILIZATION_METRICS_EBS_VOLUME_WRITE_IOPS_MAXIMUM ->
      `String "UtilizationMetricsEBSVolumeWriteIOPSMaximum"
  | UTILIZATION_METRICS_EBS_VOLUME_READ_IOPS_MAXIMUM ->
      `String "UtilizationMetricsEBSVolumeReadIOPSMaximum"
  | UTILIZATION_METRICS_NETWORK_TRANSMIT_THROUGHPUT_MAXIMUM ->
      `String "UtilizationMetricsNetworkTransmitThroughputMaximum"
  | UTILIZATION_METRICS_NETWORK_RECEIVE_THROUGHPUT_MAXIMUM ->
      `String "UtilizationMetricsNetworkReceiveThroughputMaximum"
  | UTILIZATION_METRICS_EBS_VOLUME_STORAGE_SPACE_UTILIZATION_MAXIMUM ->
      `String "UtilizationMetricsEBSVolumeStorageSpaceUtilizationMaximum"
  | UTILIZATION_METRICS_MEMORY_MAXIMUM -> `String "UtilizationMetricsMemoryMaximum"
  | UTILIZATION_METRICS_CPU_MAXIMUM -> `String "UtilizationMetricsCpuMaximum"
  | CURRENT_INSTANCE_PERFORMANCE_RISK -> `String "CurrentInstancePerformanceRisk"
  | CURRENT_STORAGE_ESTIMATED_CLUSTER_STORAGE_IO_ON_DEMAND_MONTHLY_COST ->
      `String "CurrentStorageEstimatedClusterStorageIOOnDemandMonthlyCost"
  | CURRENT_STORAGE_ESTIMATED_CLUSTER_STORAGE_ON_DEMAND_MONTHLY_COST ->
      `String "CurrentStorageEstimatedClusterStorageOnDemandMonthlyCost"
  | CURRENT_STORAGE_ESTIMATED_CLUSTER_INSTANCE_ON_DEMAND_MONTHLY_COST ->
      `String "CurrentStorageEstimatedClusterInstanceOnDemandMonthlyCost"
  | LOOKBACK_PERIOD_IN_DAYS -> `String "LookbackPeriodInDays"
  | CURRENT_STORAGE_ON_DEMAND_MONTHLY_PRICE -> `String "CurrentStorageOnDemandMonthlyPrice"
  | CURRENT_INSTANCE_ON_DEMAND_HOURLY_PRICE -> `String "CurrentInstanceOnDemandHourlyPrice"
  | CURRENT_STORAGE_ESTIMATED_MONTHLY_VOLUME_IOPS_COST_VARIATION ->
      `String "CurrentStorageEstimatedMonthlyVolumeIOPsCostVariation"
  | CURRENT_STORAGE_CONFIGURATION_STORAGE_THROUGHPUT ->
      `String "CurrentStorageConfigurationStorageThroughput"
  | CURRENT_STORAGE_CONFIGURATION_IOPS -> `String "CurrentStorageConfigurationIOPS"
  | CURRENT_STORAGE_CONFIGURATION_MAX_ALLOCATED_STORAGE ->
      `String "CurrentStorageConfigurationMaxAllocatedStorage"
  | CURRENT_STORAGE_CONFIGURATION_ALLOCATED_STORAGE ->
      `String "CurrentStorageConfigurationAllocatedStorage"
  | CURRENT_STORAGE_CONFIGURATION_STORAGE_TYPE -> `String "CurrentStorageConfigurationStorageType"
  | CURRENT_DB_INSTANCE_CLASS -> `String "CurrentDBInstanceClass"
  | CLUSTER_WRITER -> `String "ClusterWriter"
  | MULTI_AZ_DB_INSTANCE -> `String "MultiAZDBInstance"
  | IDLE -> `String "Idle"
  | ENGINE_VERSION -> `String "EngineVersion"
  | ENGINE -> `String "Engine"
  | ACCOUNT_ID -> `String "AccountId"
  | RESOURCE_ARN -> `String "ResourceArn"
  | Unknown_value v -> `String v

let exportable_rdsdb_fields_to_yojson tree = list_to_yojson exportable_rdsdb_field_to_yojson tree

let exportable_license_field_to_yojson (x : exportable_license_field) =
  match x with
  | TAGS -> `String "Tags"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValue"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrency"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityPercentage"
  | RECOMMENDATION_OPTIONS_LICENSE_MODEL -> `String "RecommendationOptionsLicenseModel"
  | RECOMMENDATION_OPTIONS_LICENSE_EDITION -> `String "RecommendationOptionsLicenseEdition"
  | RECOMMENDATION_OPTIONS_OPERATING_SYSTEM -> `String "RecommendationOptionsOperatingSystem"
  | CURRENT_LICENSE_CONFIGURATION_METRICS_SOURCE ->
      `String "CurrentLicenseConfigurationMetricsSource"
  | CURRENT_LICENSE_CONFIGURATION_LICENSE_VERSION ->
      `String "CurrentLicenseConfigurationLicenseVersion"
  | CURRENT_LICENSE_CONFIGURATION_LICENSE_MODEL -> `String "CurrentLicenseConfigurationLicenseModel"
  | CURRENT_LICENSE_CONFIGURATION_LICENSE_EDITION ->
      `String "CurrentLicenseConfigurationLicenseEdition"
  | CURRENT_LICENSE_CONFIGURATION_LICENSE_NAME -> `String "CurrentLicenseConfigurationLicenseName"
  | CURRENT_LICENSE_CONFIGURATION_OPERATING_SYSTEM ->
      `String "CurrentLicenseConfigurationOperatingSystem"
  | CURRENT_LICENSE_CONFIGURATION_INSTANCE_TYPE -> `String "CurrentLicenseConfigurationInstanceType"
  | CURRENT_LICENSE_CONFIGURATION_NUMBER_OF_CORES ->
      `String "CurrentLicenseConfigurationNumberOfCores"
  | LICENSE_FINDING_REASON_CODES -> `String "FindingReasonCodes"
  | LICENSE_FINDING -> `String "Finding"
  | LAST_REFRESH_TIMESTAMP -> `String "LastRefreshTimestamp"
  | LOOKBACK_PERIOD_IN_DAYS -> `String "LookbackPeriodInDays"
  | RESOURCE_ARN -> `String "ResourceArn"
  | ACCOUNT_ID -> `String "AccountId"
  | Unknown_value v -> `String v

let exportable_license_fields_to_yojson tree =
  list_to_yojson exportable_license_field_to_yojson tree

let exportable_lambda_function_field_to_yojson (x : exportable_lambda_function_field) =
  match x with
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE_AFTER_DISCOUNTS ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY_AFTER_DISCOUNTS ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_AFTER_DISCOUNTS_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_SAVINGS_ESTIMATION_MODE ->
      `String "EffectiveRecommendationPreferencesSavingsEstimationMode"
  | TAGS -> `String "Tags"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValue"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrency"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityPercentage"
  | CURRENT_PERFORMANCE_RISK -> `String "CurrentPerformanceRisk"
  | LAST_REFRESH_TIMESTAMP -> `String "LastRefreshTimestamp"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_DURATION_EXPECTED ->
      `String "RecommendationOptionsProjectedUtilizationMetricsDurationExpected"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_DURATION_UPPER_BOUND ->
      `String "RecommendationOptionsProjectedUtilizationMetricsDurationUpperBound"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_DURATION_LOWER_BOUND ->
      `String "RecommendationOptionsProjectedUtilizationMetricsDurationLowerBound"
  | RECOMMENDATION_OPTIONS_COST_HIGH -> `String "RecommendationOptionsCostHigh"
  | RECOMMENDATION_OPTIONS_COST_LOW -> `String "RecommendationOptionsCostLow"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_MEMORY_SIZE ->
      `String "RecommendationOptionsConfigurationMemorySize"
  | CURRENT_COST_AVERAGE -> `String "CurrentCostAverage"
  | CURRENT_COST_TOTAL -> `String "CurrentCostTotal"
  | CURRENT_CONFIGURATION_TIMEOUT -> `String "CurrentConfigurationTimeout"
  | CURRENT_CONFIGURATION_MEMORY_SIZE -> `String "CurrentConfigurationMemorySize"
  | LOOKBACK_PERIOD_IN_DAYS -> `String "LookbackPeriodInDays"
  | UTILIZATION_METRICS_MEMORY_AVERAGE -> `String "UtilizationMetricsMemoryAverage"
  | UTILIZATION_METRICS_MEMORY_MAXIMUM -> `String "UtilizationMetricsMemoryMaximum"
  | UTILIZATION_METRICS_DURATION_AVERAGE -> `String "UtilizationMetricsDurationAverage"
  | UTILIZATION_METRICS_DURATION_MAXIMUM -> `String "UtilizationMetricsDurationMaximum"
  | NUMBER_OF_INVOCATIONS -> `String "NumberOfInvocations"
  | FINDING_REASON_CODES -> `String "FindingReasonCodes"
  | FINDING -> `String "Finding"
  | FUNCTION_VERSION -> `String "FunctionVersion"
  | FUNCTION_ARN -> `String "FunctionArn"
  | ACCOUNT_ID -> `String "AccountId"
  | Unknown_value v -> `String v

let exportable_lambda_function_fields_to_yojson tree =
  list_to_yojson exportable_lambda_function_field_to_yojson tree

let exportable_instance_field_to_yojson (x : exportable_instance_field) =
  match x with
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE_AFTER_DISCOUNTS ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY_AFTER_DISCOUNTS ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_AFTER_DISCOUNTS_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_SAVINGS_ESTIMATION_MODE ->
      `String "EffectiveRecommendationPreferencesSavingsEstimationMode"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_UTILIZATION_PREFERENCES ->
      `String "EffectiveRecommendationPreferencesUtilizationPreferences"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_LOOKBACK_PERIOD ->
      `String "EffectiveRecommendationPreferencesLookBackPeriod"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_PREFERRED_RESOURCES ->
      `String "EffectiveRecommendationPreferencesPreferredResources"
  | IDLE -> `String "Idle"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_GPU_MEMORY_PERCENTAGE_MAXIMUM ->
      `String "RecommendationOptionsProjectedUtilizationMetricsGpuMemoryPercentageMaximum"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_GPU_PERCENTAGE_MAXIMUM ->
      `String "RecommendationOptionsProjectedUtilizationMetricsGpuPercentageMaximum"
  | UTILIZATION_METRICS_GPU_MEMORY_PERCENTAGE_MAXIMUM ->
      `String "UtilizationMetricsGpuMemoryPercentageMaximum"
  | UTILIZATION_METRICS_GPU_PERCENTAGE_MAXIMUM -> `String "UtilizationMetricsGpuPercentageMaximum"
  | RECOMMENDATION_OPTIONS_INSTANCE_GPU_INFO -> `String "RecommendationOptionsInstanceGpuInfo"
  | CURRENT_INSTANCE_GPU_INFO -> `String "CurrentInstanceGpuInfo"
  | EXTERNAL_METRIC_STATUS_REASON -> `String "ExternalMetricStatusReason"
  | EXTERNAL_METRIC_STATUS_CODE -> `String "ExternalMetricStatusCode"
  | INSTANCE_STATE -> `String "InstanceState"
  | TAGS -> `String "Tags"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_EXTERNAL_METRICS_SOURCE ->
      `String "EffectiveRecommendationPreferencesExternalMetricsSource"
  | RECOMMENDATION_OPTIONS_MIGRATION_EFFORT -> `String "RecommendationOptionsMigrationEffort"
  | INFERRED_WORKLOAD_TYPES -> `String "InferredWorkloadTypes"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_INFERRED_WORKLOAD_TYPES ->
      `String "EffectiveRecommendationPreferencesInferredWorkloadTypes"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_ENHANCED_INFRASTRUCTURE_METRICS ->
      `String "EffectiveRecommendationPreferencesEnhancedInfrastructureMetrics"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_CPU_VENDOR_ARCHITECTURES ->
      `String "EffectiveRecommendationPreferencesCpuVendorArchitectures"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValue"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrency"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityPercentage"
  | CURRENT_PERFORMANCE_RISK -> `String "CurrentPerformanceRisk"
  | LAST_REFRESH_TIMESTAMP -> `String "LastRefreshTimestamp"
  | RECOMMENDATIONS_SOURCES_RECOMMENDATION_SOURCE_TYPE ->
      `String "RecommendationsSourcesRecommendationSourceType"
  | RECOMMENDATIONS_SOURCES_RECOMMENDATION_SOURCE_ARN ->
      `String "RecommendationsSourcesRecommendationSourceArn"
  | RECOMMENDATION_OPTIONS_STANDARD_THREE_YEAR_NO_UPFRONT_RESERVED_PRICE ->
      `String "RecommendationOptionsStandardThreeYearNoUpfrontReservedPrice"
  | RECOMMENDATION_OPTIONS_STANDARD_ONE_YEAR_NO_UPFRONT_RESERVED_PRICE ->
      `String "RecommendationOptionsStandardOneYearNoUpfrontReservedPrice"
  | RECOMMENDATION_OPTIONS_ON_DEMAND_PRICE -> `String "RecommendationOptionsOnDemandPrice"
  | RECOMMENDATION_OPTIONS_NETWORK -> `String "RecommendationOptionsNetwork"
  | RECOMMENDATION_OPTIONS_STORAGE -> `String "RecommendationOptionsStorage"
  | RECOMMENDATION_OPTIONS_MEMORY -> `String "RecommendationOptionsMemory"
  | RECOMMENDATION_OPTIONS_VCPUS -> `String "RecommendationOptionsVcpus"
  | RECOMMENDATION_OPTIONS_PERFORMANCE_RISK -> `String "RecommendationOptionsPerformanceRisk"
  | RECOMMENDATION_OPTIONS_PLATFORM_DIFFERENCES ->
      `String "RecommendationOptionsPlatformDifferences"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_MEMORY_MAXIMUM ->
      `String "RecommendationOptionsProjectedUtilizationMetricsMemoryMaximum"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_CPU_MAXIMUM ->
      `String "RecommendationOptionsProjectedUtilizationMetricsCpuMaximum"
  | RECOMMENDATION_OPTIONS_INSTANCE_TYPE -> `String "RecommendationOptionsInstanceType"
  | CURRENT_NETWORK -> `String "CurrentNetwork"
  | CURRENT_STORAGE -> `String "CurrentStorage"
  | CURRENT_MEMORY -> `String "CurrentMemory"
  | CURRENT_VCPUS -> `String "CurrentVCpus"
  | CURRENT_STANDARD_THREE_YEAR_NO_UPFRONT_RESERVED_PRICE ->
      `String "CurrentStandardThreeYearNoUpfrontReservedPrice"
  | CURRENT_STANDARD_ONE_YEAR_NO_UPFRONT_RESERVED_PRICE ->
      `String "CurrentStandardOneYearNoUpfrontReservedPrice"
  | CURRENT_ON_DEMAND_PRICE -> `String "CurrentOnDemandPrice"
  | UTILIZATION_METRICS_NETWORK_PACKETS_OUT_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsNetworkPacketsOutPerSecondMaximum"
  | UTILIZATION_METRICS_NETWORK_PACKETS_IN_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsNetworkPacketsInPerSecondMaximum"
  | UTILIZATION_METRICS_NETWORK_OUT_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsNetworkOutBytesPerSecondMaximum"
  | UTILIZATION_METRICS_NETWORK_IN_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsNetworkInBytesPerSecondMaximum"
  | UTILIZATION_METRICS_DISK_WRITE_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsDiskWriteBytesPerSecondMaximum"
  | UTILIZATION_METRICS_DISK_READ_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsDiskReadBytesPerSecondMaximum"
  | UTILIZATION_METRICS_DISK_WRITE_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsDiskWriteOpsPerSecondMaximum"
  | UTILIZATION_METRICS_DISK_READ_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsDiskReadOpsPerSecondMaximum"
  | UTILIZATION_METRICS_EBS_WRITE_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsEbsWriteBytesPerSecondMaximum"
  | UTILIZATION_METRICS_EBS_READ_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsEbsReadBytesPerSecondMaximum"
  | UTILIZATION_METRICS_EBS_WRITE_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsEbsWriteOpsPerSecondMaximum"
  | UTILIZATION_METRICS_EBS_READ_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsEbsReadOpsPerSecondMaximum"
  | UTILIZATION_METRICS_MEMORY_MAXIMUM -> `String "UtilizationMetricsMemoryMaximum"
  | UTILIZATION_METRICS_CPU_MAXIMUM -> `String "UtilizationMetricsCpuMaximum"
  | CURRENT_INSTANCE_TYPE -> `String "CurrentInstanceType"
  | LOOKBACK_PERIOD_IN_DAYS -> `String "LookbackPeriodInDays"
  | Finding_Reason_Codes -> `String "FindingReasonCodes"
  | FINDING -> `String "Finding"
  | INSTANCE_NAME -> `String "InstanceName"
  | INSTANCE_ARN -> `String "InstanceArn"
  | ACCOUNT_ID -> `String "AccountId"
  | Unknown_value v -> `String v

let exportable_instance_fields_to_yojson tree =
  list_to_yojson exportable_instance_field_to_yojson tree

let exportable_idle_field_to_yojson (x : exportable_idle_field) =
  match x with
  | TAGS -> `String "Tags"
  | FINDING_DESCRIPTION -> `String "FindingDescription"
  | FINDING -> `String "Finding"
  | UTILIZATION_METRICS_DATABASE_CONNECTIONS_SUM ->
      `String "UtilizationMetricsDatabaseConnectionsSum"
  | UTILIZATION_METRICS_CURR_CONNECTIONS_SUM -> `String "UtilizationMetricsCurrConnectionsSum"
  | UTILIZATION_METRICS_ELASTI_CACHE_PROCESSING_UNITS_SUM ->
      `String "UtilizationMetricsElastiCacheProcessingUnitsSum"
  | UTILIZATION_METRICS_SET_TYPE_CMDS_SUM -> `String "UtilizationMetricsSetTypeCmdsSum"
  | UTILIZATION_METRICS_GET_TYPE_CMDS_SUM -> `String "UtilizationMetricsGetTypeCmdsSum"
  | UTILIZATION_METRICS_INVOCATIONS_SUM -> `String "UtilizationMetricsInvocationsSum"
  | UTILIZATION_METRICS_USER_CONNECTED_SUM -> `String "UtilizationMetricsUserConnectedSum"
  | UTILIZATION_METRICS_IS_IDLE_MINIMUM -> `String "UtilizationMetricsIsIdleMinimum"
  | UTILIZATION_METRICS_KEYSPACE_MISSES_SUM -> `String "UtilizationMetricsKeyspaceMissesSum"
  | UTILIZATION_METRICS_KEYSPACE_HITS_SUM -> `String "UtilizationMetricsKeyspaceHitsSum"
  | UTILIZATION_METRICS_CACHE_MISSES_SUM -> `String "UtilizationMetricsCacheMissesSum"
  | UTILIZATION_METRICS_CACHE_HITS_SUM -> `String "UtilizationMetricsCacheHitsSum"
  | UTILIZATION_METRICS_ENGINE_CPU_UTILIZATION_MAXIMUM ->
      `String "UtilizationMetricsEngineCPUUtilizationMaximum"
  | UTILIZATION_METRICS_NEW_CONNECTIONS_SUM -> `String "UtilizationMetricsNewConnectionsSum"
  | UTILIZATION_METRICS_CONSUMED_WRITE_CAPACITY_UNITS_SUM ->
      `String "UtilizationMetricsConsumedWriteCapacityUnitsSum"
  | UTILIZATION_METRICS_CONSUMED_READ_CAPACITY_UNITS_SUM ->
      `String "UtilizationMetricsConsumedReadCapacityUnitsSum"
  | UTILIZATION_METRICS_PACKETS_IN_FROM_DESTINATION_MAXIMUM ->
      `String "UtilizationMetricsPacketsInFromDestinationMaximum"
  | UTILIZATION_METRICS_PACKETS_IN_FROM_SOURCE_MAXIMUM ->
      `String "UtilizationMetricsPacketsInFromSourceMaximum"
  | UTILIZATION_METRICS_ACTIVE_CONNECTION_COUNT_MAXIMUM ->
      `String "UtilizationMetricsActiveConnectionCountMaximum"
  | UTILIZATION_METRICS_VOLUME_WRITE_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsVolumeWriteOpsPerSecondMaximum"
  | UTILIZATION_METRICS_VOLUME_READ_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsVolumeReadOpsPerSecondMaximum"
  | UTILIZATION_METRICS_EBS_VOLUME_WRITE_IOPS_MAXIMUM ->
      `String "UtilizationMetricsEBSVolumeWriteIOPSMaximum"
  | UTILIZATION_METRICS_EBS_VOLUME_READ_IOPS_MAXIMUM ->
      `String "UtilizationMetricsEBSVolumeReadIOPSMaximum"
  | UTILIZATION_METRICS_DATABASE_CONNECTIONS_MAXIMUM ->
      `String "UtilizationMetricsDatabaseConnectionsMaximum"
  | UTILIZATION_METRICS_NETWORK_IN_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsNetworkInBytesPerSecondMaximum"
  | UTILIZATION_METRICS_NETWORK_OUT_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsNetworkOutBytesPerSecondMaximum"
  | UTILIZATION_METRICS_MEMORY_MAXIMUM -> `String "UtilizationMetricsMemoryMaximum"
  | UTILIZATION_METRICS_CPU_MAXIMUM -> `String "UtilizationMetricsCpuMaximum"
  | SAVINGS_OPPORTUNITY_AFTER_DISCOUNT -> `String "SavingsOpportunityAfterDiscount"
  | SAVINGS_OPPORTUNITY -> `String "SavingsOpportunity"
  | LOOKBACK_PERIOD_IN_DAYS -> `String "LookbackPeriodInDays"
  | LAST_REFRESH_TIMESTAMP -> `String "LastRefreshTimestamp"
  | RESOURCE_TYPE -> `String "ResourceType"
  | RESOURCE_ID -> `String "ResourceId"
  | RESOURCE_ARN -> `String "ResourceArn"
  | ACCOUNT_ID -> `String "AccountId"
  | Unknown_value v -> `String v

let exportable_idle_fields_to_yojson tree = list_to_yojson exportable_idle_field_to_yojson tree

let exportable_ecs_service_field_to_yojson (x : exportable_ecs_service_field) =
  match x with
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_LOOKBACK_PERIOD ->
      `String "EffectiveRecommendationPreferencesLookBackPeriod"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE_AFTER_DISCOUNTS ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY_AFTER_DISCOUNTS ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_AFTER_DISCOUNTS_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_SAVINGS_ESTIMATION_MODE ->
      `String "EffectiveRecommendationPreferencesSavingsEstimationMode"
  | TAGS -> `String "Tags"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_MEMORY_MAXIMUM ->
      `String "RecommendationOptionsProjectedUtilizationMetricsMemoryMaximum"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_CPU_MAXIMUM ->
      `String "RecommendationOptionsProjectedUtilizationMetricsCpuMaximum"
  | RECOMMENDATION_OPTIONS_CONTAINER_RECOMMENDATIONS ->
      `String "RecommendationOptionsContainerRecommendations"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValue"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrency"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityPercentage"
  | RECOMMENDATION_OPTIONS_CPU -> `String "RecommendationOptionsCpu"
  | RECOMMENDATION_OPTIONS_MEMORY -> `String "RecommendationOptionsMemory"
  | FINDING_REASON_CODES -> `String "FindingReasonCodes"
  | FINDING -> `String "Finding"
  | UTILIZATION_METRICS_MEMORY_MAXIMUM -> `String "UtilizationMetricsMemoryMaximum"
  | UTILIZATION_METRICS_CPU_MAXIMUM -> `String "UtilizationMetricsCpuMaximum"
  | CURRENT_SERVICE_CONTAINER_CONFIGURATIONS -> `String "CurrentServiceContainerConfigurations"
  | CURRENT_SERVICE_CONFIGURATION_AUTO_SCALING_CONFIGURATION ->
      `String "CurrentServiceConfigurationAutoScalingConfiguration"
  | CURRENT_SERVICE_CONFIGURATION_TASK_DEFINITION_ARN ->
      `String "CurrentServiceConfigurationTaskDefinitionArn"
  | CURRENT_SERVICE_CONFIGURATION_CPU -> `String "CurrentServiceConfigurationCpu"
  | CURRENT_SERVICE_CONFIGURATION_MEMORY -> `String "CurrentServiceConfigurationMemory"
  | CURRENT_PERFORMANCE_RISK -> `String "CurrentPerformanceRisk"
  | LAUNCH_TYPE -> `String "LaunchType"
  | LAST_REFRESH_TIMESTAMP -> `String "LastRefreshTimestamp"
  | LOOKBACK_PERIOD_IN_DAYS -> `String "LookbackPeriodInDays"
  | SERVICE_ARN -> `String "ServiceArn"
  | ACCOUNT_ID -> `String "AccountId"
  | Unknown_value v -> `String v

let exportable_ecs_service_fields_to_yojson tree =
  list_to_yojson exportable_ecs_service_field_to_yojson tree

let exportable_auto_scaling_group_field_to_yojson (x : exportable_auto_scaling_group_field) =
  match x with
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE_AFTER_DISCOUNTS ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY_AFTER_DISCOUNTS ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_AFTER_DISCOUNTS_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_SAVINGS_ESTIMATION_MODE ->
      `String "EffectiveRecommendationPreferencesSavingsEstimationMode"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_GPU_MEMORY_MAXIMUM ->
      `String "RecommendationOptionsProjectedUtilizationMetricsGpuMemoryPercentageMaximum"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_GPU_MAXIMUM ->
      `String "RecommendationOptionsProjectedUtilizationMetricsGpuPercentageMaximum"
  | UTILIZATION_METRICS_GPU_MEMORY_PERCENTAGE_MAXIMUM ->
      `String "UtilizationMetricsGpuMemoryPercentageMaximum"
  | UTILIZATION_METRICS_GPU_PERCENTAGE_MAXIMUM -> `String "UtilizationMetricsGpuPercentageMaximum"
  | RECOMMENDATION_OPTIONS_INSTANCE_GPU_INFO -> `String "RecommendationOptionsInstanceGpuInfo"
  | CURRENT_INSTANCE_GPU_INFO -> `String "CurrentInstanceGpuInfo"
  | RECOMMENDATION_OPTIONS_MIGRATION_EFFORT -> `String "RecommendationOptionsMigrationEffort"
  | INFERRED_WORKLOAD_TYPES -> `String "InferredWorkloadTypes"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_LOOKBACK_PERIOD ->
      `String "EffectiveRecommendationPreferencesLookBackPeriod"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_PREFERRED_RESOURCES ->
      `String "EffectiveRecommendationPreferencesPreferredResources"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_INFERRED_WORKLOAD_TYPES ->
      `String "EffectiveRecommendationPreferencesInferredWorkloadTypes"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_ENHANCED_INFRASTRUCTURE_METRICS ->
      `String "EffectiveRecommendationPreferencesEnhancedInfrastructureMetrics"
  | EFFECTIVE_RECOMMENDATION_PREFERENCES_CPU_VENDOR_ARCHITECTURES ->
      `String "EffectiveRecommendationPreferencesCpuVendorArchitectures"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_VALUE ->
      `String "RecommendationOptionsEstimatedMonthlySavingsValue"
  | RECOMMENDATION_OPTIONS_ESTIMATED_MONTHLY_SAVINGS_CURRENCY ->
      `String "RecommendationOptionsEstimatedMonthlySavingsCurrency"
  | RECOMMENDATION_OPTIONS_SAVINGS_OPPORTUNITY_PERCENTAGE ->
      `String "RecommendationOptionsSavingsOpportunityPercentage"
  | CURRENT_PERFORMANCE_RISK -> `String "CurrentPerformanceRisk"
  | LAST_REFRESH_TIMESTAMP -> `String "LastRefreshTimestamp"
  | RECOMMENDATION_OPTIONS_NETWORK -> `String "RecommendationOptionsNetwork"
  | RECOMMENDATION_OPTIONS_STORAGE -> `String "RecommendationOptionsStorage"
  | RECOMMENDATION_OPTIONS_MEMORY -> `String "RecommendationOptionsMemory"
  | RECOMMENDATION_OPTIONS_VCPUS -> `String "RecommendationOptionsVcpus"
  | RECOMMENDATION_OPTIONS_STANDARD_THREE_YEAR_NO_UPFRONT_RESERVED_PRICE ->
      `String "RecommendationOptionsStandardThreeYearNoUpfrontReservedPrice"
  | RECOMMENDATION_OPTIONS_STANDARD_ONE_YEAR_NO_UPFRONT_RESERVED_PRICE ->
      `String "RecommendationOptionsStandardOneYearNoUpfrontReservedPrice"
  | RECOMMENDATION_OPTIONS_ON_DEMAND_PRICE -> `String "RecommendationOptionsOnDemandPrice"
  | RECOMMENDATION_OPTIONS_PERFORMANCE_RISK -> `String "RecommendationOptionsPerformanceRisk"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_MEMORY_MAXIMUM ->
      `String "RecommendationOptionsProjectedUtilizationMetricsMemoryMaximum"
  | RECOMMENDATION_OPTIONS_PROJECTED_UTILIZATION_METRICS_CPU_MAXIMUM ->
      `String "RecommendationOptionsProjectedUtilizationMetricsCpuMaximum"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_TYPE -> `String "RecommendationOptionsConfigurationType"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_MIXED_INSTANCE_TYPES ->
      `String "RecommendationOptionsConfigurationMixedInstanceTypes"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_ALLOCATION_STRATEGY ->
      `String "RecommendationOptionsConfigurationAllocationStrategy"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_ESTIMATED_INSTANCE_HOUR_REDUCTION_PERCENTAGE ->
      `String "RecommendationOptionsConfigurationEstimatedInstanceHourReductionPercentage"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_MAX_SIZE ->
      `String "RecommendationOptionsConfigurationMaxSize"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_MIN_SIZE ->
      `String "RecommendationOptionsConfigurationMinSize"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_DESIRED_CAPACITY ->
      `String "RecommendationOptionsConfigurationDesiredCapacity"
  | RECOMMENDATION_OPTIONS_CONFIGURATION_INSTANCE_TYPE ->
      `String "RecommendationOptionsConfigurationInstanceType"
  | CURRENT_NETWORK -> `String "CurrentNetwork"
  | CURRENT_STORAGE -> `String "CurrentStorage"
  | CURRENT_MEMORY -> `String "CurrentMemory"
  | CURRENT_VCPUS -> `String "CurrentVCpus"
  | CURRENT_STANDARD_THREE_YEAR_NO_UPFRONT_RESERVED_PRICE ->
      `String "CurrentStandardThreeYearNoUpfrontReservedPrice"
  | CURRENT_STANDARD_ONE_YEAR_NO_UPFRONT_RESERVED_PRICE ->
      `String "CurrentStandardOneYearNoUpfrontReservedPrice"
  | CURRENT_ON_DEMAND_PRICE -> `String "CurrentOnDemandPrice"
  | CURRENT_CONFIGURATION_TYPE -> `String "CurrentConfigurationType"
  | CURRENT_CONFIGURATION_MIXED_INSTANCE_TYPES -> `String "CurrentConfigurationMixedInstanceTypes"
  | CURRENT_CONFIGURATION_ALLOCATION_STRATEGY -> `String "CurrentConfigurationAllocationStrategy"
  | CURRENT_CONFIGURATION_MAX_SIZE -> `String "CurrentConfigurationMaxSize"
  | CURRENT_CONFIGURATION_MIN_SIZE -> `String "CurrentConfigurationMinSize"
  | CURRENT_CONFIGURATION_DESIRED_CAPACITY -> `String "CurrentConfigurationDesiredCapacity"
  | CURRENT_CONFIGURATION_INSTANCE_TYPE -> `String "CurrentConfigurationInstanceType"
  | LOOKBACK_PERIOD_IN_DAYS -> `String "LookbackPeriodInDays"
  | UTILIZATION_METRICS_NETWORK_PACKETS_OUT_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsNetworkPacketsOutPerSecondMaximum"
  | UTILIZATION_METRICS_NETWORK_PACKETS_IN_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsNetworkPacketsInPerSecondMaximum"
  | UTILIZATION_METRICS_NETWORK_OUT_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsNetworkOutBytesPerSecondMaximum"
  | UTILIZATION_METRICS_NETWORK_IN_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsNetworkInBytesPerSecondMaximum"
  | UTILIZATION_METRICS_DISK_WRITE_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsDiskWriteBytesPerSecondMaximum"
  | UTILIZATION_METRICS_DISK_READ_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsDiskReadBytesPerSecondMaximum"
  | UTILIZATION_METRICS_DISK_WRITE_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsDiskWriteOpsPerSecondMaximum"
  | UTILIZATION_METRICS_DISK_READ_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsDiskReadOpsPerSecondMaximum"
  | UTILIZATION_METRICS_EBS_WRITE_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsEbsWriteBytesPerSecondMaximum"
  | UTILIZATION_METRICS_EBS_READ_BYTES_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsEbsReadBytesPerSecondMaximum"
  | UTILIZATION_METRICS_EBS_WRITE_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsEbsWriteOpsPerSecondMaximum"
  | UTILIZATION_METRICS_EBS_READ_OPS_PER_SECOND_MAXIMUM ->
      `String "UtilizationMetricsEbsReadOpsPerSecondMaximum"
  | UTILIZATION_METRICS_MEMORY_MAXIMUM -> `String "UtilizationMetricsMemoryMaximum"
  | UTILIZATION_METRICS_CPU_MAXIMUM -> `String "UtilizationMetricsCpuMaximum"
  | FINDING -> `String "Finding"
  | AUTO_SCALING_GROUP_NAME -> `String "AutoScalingGroupName"
  | AUTO_SCALING_GROUP_ARN -> `String "AutoScalingGroupArn"
  | ACCOUNT_ID -> `String "AccountId"
  | Unknown_value v -> `String v

let exportable_auto_scaling_group_fields_to_yojson tree =
  list_to_yojson exportable_auto_scaling_group_field_to_yojson tree

let export_rds_database_recommendations_request_to_yojson
    (x : export_rds_database_recommendations_request) =
  assoc_to_yojson
    [
      ( "recommendationPreferences",
        option_to_yojson recommendation_preferences_to_yojson x.recommendation_preferences );
      ( "includeMemberAccounts",
        option_to_yojson include_member_accounts_to_yojson x.include_member_accounts );
      ("fileFormat", option_to_yojson file_format_to_yojson x.file_format);
      ("s3DestinationConfig", Some (s3_destination_config_to_yojson x.s3_destination_config));
      ("fieldsToExport", option_to_yojson exportable_rdsdb_fields_to_yojson x.fields_to_export);
      ("filters", option_to_yojson rdsdb_recommendation_filters_to_yojson x.filters);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
    ]

let export_license_recommendations_request_to_yojson (x : export_license_recommendations_request) =
  assoc_to_yojson
    [
      ( "includeMemberAccounts",
        option_to_yojson include_member_accounts_to_yojson x.include_member_accounts );
      ("fileFormat", option_to_yojson file_format_to_yojson x.file_format);
      ("s3DestinationConfig", Some (s3_destination_config_to_yojson x.s3_destination_config));
      ("fieldsToExport", option_to_yojson exportable_license_fields_to_yojson x.fields_to_export);
      ("filters", option_to_yojson license_recommendation_filters_to_yojson x.filters);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
    ]

let export_lambda_function_recommendations_request_to_yojson
    (x : export_lambda_function_recommendations_request) =
  assoc_to_yojson
    [
      ( "includeMemberAccounts",
        option_to_yojson include_member_accounts_to_yojson x.include_member_accounts );
      ("fileFormat", option_to_yojson file_format_to_yojson x.file_format);
      ("s3DestinationConfig", Some (s3_destination_config_to_yojson x.s3_destination_config));
      ( "fieldsToExport",
        option_to_yojson exportable_lambda_function_fields_to_yojson x.fields_to_export );
      ("filters", option_to_yojson lambda_function_recommendation_filters_to_yojson x.filters);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
    ]

let export_idle_recommendations_request_to_yojson (x : export_idle_recommendations_request) =
  assoc_to_yojson
    [
      ( "includeMemberAccounts",
        option_to_yojson include_member_accounts_to_yojson x.include_member_accounts );
      ("fileFormat", option_to_yojson file_format_to_yojson x.file_format);
      ("s3DestinationConfig", Some (s3_destination_config_to_yojson x.s3_destination_config));
      ("fieldsToExport", option_to_yojson exportable_idle_fields_to_yojson x.fields_to_export);
      ("filters", option_to_yojson idle_recommendation_filters_to_yojson x.filters);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
    ]

let export_ecs_service_recommendations_request_to_yojson
    (x : export_ecs_service_recommendations_request) =
  assoc_to_yojson
    [
      ( "includeMemberAccounts",
        option_to_yojson include_member_accounts_to_yojson x.include_member_accounts );
      ("fileFormat", option_to_yojson file_format_to_yojson x.file_format);
      ("s3DestinationConfig", Some (s3_destination_config_to_yojson x.s3_destination_config));
      ("fieldsToExport", option_to_yojson exportable_ecs_service_fields_to_yojson x.fields_to_export);
      ("filters", option_to_yojson ecs_service_recommendation_filters_to_yojson x.filters);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
    ]

let export_ec2_instance_recommendations_request_to_yojson
    (x : export_ec2_instance_recommendations_request) =
  assoc_to_yojson
    [
      ( "recommendationPreferences",
        option_to_yojson recommendation_preferences_to_yojson x.recommendation_preferences );
      ( "includeMemberAccounts",
        option_to_yojson include_member_accounts_to_yojson x.include_member_accounts );
      ("fileFormat", option_to_yojson file_format_to_yojson x.file_format);
      ("s3DestinationConfig", Some (s3_destination_config_to_yojson x.s3_destination_config));
      ("fieldsToExport", option_to_yojson exportable_instance_fields_to_yojson x.fields_to_export);
      ("filters", option_to_yojson filters_to_yojson x.filters);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
    ]

let export_ebs_volume_recommendations_request_to_yojson
    (x : export_ebs_volume_recommendations_request) =
  assoc_to_yojson
    [
      ( "includeMemberAccounts",
        option_to_yojson include_member_accounts_to_yojson x.include_member_accounts );
      ("fileFormat", option_to_yojson file_format_to_yojson x.file_format);
      ("s3DestinationConfig", Some (s3_destination_config_to_yojson x.s3_destination_config));
      ("fieldsToExport", option_to_yojson exportable_volume_fields_to_yojson x.fields_to_export);
      ("filters", option_to_yojson ebs_filters_to_yojson x.filters);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
    ]

let export_auto_scaling_group_recommendations_request_to_yojson
    (x : export_auto_scaling_group_recommendations_request) =
  assoc_to_yojson
    [
      ( "recommendationPreferences",
        option_to_yojson recommendation_preferences_to_yojson x.recommendation_preferences );
      ( "includeMemberAccounts",
        option_to_yojson include_member_accounts_to_yojson x.include_member_accounts );
      ("fileFormat", option_to_yojson file_format_to_yojson x.file_format);
      ("s3DestinationConfig", Some (s3_destination_config_to_yojson x.s3_destination_config));
      ( "fieldsToExport",
        option_to_yojson exportable_auto_scaling_group_fields_to_yojson x.fields_to_export );
      ("filters", option_to_yojson filters_to_yojson x.filters);
      ("accountIds", option_to_yojson account_ids_to_yojson x.account_ids);
    ]

let describe_recommendation_export_jobs_request_to_yojson
    (x : describe_recommendation_export_jobs_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("filters", option_to_yojson job_filters_to_yojson x.filters);
      ("jobIds", option_to_yojson job_ids_to_yojson x.job_ids);
    ]

let delete_recommendation_preferences_request_to_yojson
    (x : delete_recommendation_preferences_request) =
  assoc_to_yojson
    [
      ( "recommendationPreferenceNames",
        Some (recommendation_preference_names_to_yojson x.recommendation_preference_names) );
      ("scope", option_to_yojson scope_to_yojson x.scope);
      ("resourceType", Some (resource_type_to_yojson x.resource_type));
    ]
