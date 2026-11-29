open Smaws_Lib.Json.SerializeHelpers
open Types

let query_alias_to_yojson = string_to_yojson
let query_statement_to_yojson = string_to_yojson
let query_parameter_to_yojson = string_to_yojson
let query_parameters_to_yojson tree = list_to_yojson query_parameter_to_yojson tree
let view_properties_value_to_yojson = string_to_yojson
let view_properties_key_to_yojson = string_to_yojson

let view_properties_map_to_yojson tree =
  map_to_yojson view_properties_key_to_yojson view_properties_value_to_yojson tree

let string__to_yojson = string_to_yojson
let boolean__to_yojson = bool_to_yojson

let update_trail_request_to_yojson (x : update_trail_request) =
  assoc_to_yojson
    [
      ("IsOrganizationTrail", option_to_yojson boolean__to_yojson x.is_organization_trail);
      ("KmsKeyId", option_to_yojson string__to_yojson x.kms_key_id);
      ("CloudWatchLogsRoleArn", option_to_yojson string__to_yojson x.cloud_watch_logs_role_arn);
      ( "CloudWatchLogsLogGroupArn",
        option_to_yojson string__to_yojson x.cloud_watch_logs_log_group_arn );
      ("EnableLogFileValidation", option_to_yojson boolean__to_yojson x.enable_log_file_validation);
      ("IsMultiRegionTrail", option_to_yojson boolean__to_yojson x.is_multi_region_trail);
      ( "IncludeGlobalServiceEvents",
        option_to_yojson boolean__to_yojson x.include_global_service_events );
      ("SnsTopicName", option_to_yojson string__to_yojson x.sns_topic_name);
      ("S3KeyPrefix", option_to_yojson string__to_yojson x.s3_key_prefix);
      ("S3BucketName", option_to_yojson string__to_yojson x.s3_bucket_name);
      ("Name", Some (string__to_yojson x.name));
    ]

let event_data_store_arn_to_yojson = string_to_yojson
let event_data_store_name_to_yojson = string_to_yojson
let selector_name_to_yojson = string_to_yojson
let selector_field_to_yojson = string_to_yojson
let operator_value_to_yojson = string_to_yojson
let operator_to_yojson tree = list_to_yojson operator_value_to_yojson tree

let advanced_field_selector_to_yojson (x : advanced_field_selector) =
  assoc_to_yojson
    [
      ("NotEndsWith", option_to_yojson operator_to_yojson x.not_ends_with);
      ("NotStartsWith", option_to_yojson operator_to_yojson x.not_starts_with);
      ("NotEquals", option_to_yojson operator_to_yojson x.not_equals);
      ("EndsWith", option_to_yojson operator_to_yojson x.ends_with);
      ("StartsWith", option_to_yojson operator_to_yojson x.starts_with);
      ("Equals", option_to_yojson operator_to_yojson x.equals);
      ("Field", Some (selector_field_to_yojson x.field));
    ]

let advanced_field_selectors_to_yojson tree = list_to_yojson advanced_field_selector_to_yojson tree

let advanced_event_selector_to_yojson (x : advanced_event_selector) =
  assoc_to_yojson
    [
      ("FieldSelectors", Some (advanced_field_selectors_to_yojson x.field_selectors));
      ("Name", option_to_yojson selector_name_to_yojson x.name);
    ]

let advanced_event_selectors_to_yojson tree = list_to_yojson advanced_event_selector_to_yojson tree
let retention_period_to_yojson = int_to_yojson
let termination_protection_enabled_to_yojson = bool_to_yojson
let date_to_yojson = timestamp_epoch_seconds_to_yojson
let event_data_store_kms_key_id_to_yojson = string_to_yojson

let billing_mode_to_yojson (x : billing_mode) =
  match x with
  | FIXED_RETENTION_PRICING -> `String "FIXED_RETENTION_PRICING"
  | EXTENDABLE_RETENTION_PRICING -> `String "EXTENDABLE_RETENTION_PRICING"
  | Unknown_value v -> `String v

let federation_role_arn_to_yojson = string_to_yojson

let update_event_data_store_request_to_yojson (x : update_event_data_store_request) =
  assoc_to_yojson
    [
      ("BillingMode", option_to_yojson billing_mode_to_yojson x.billing_mode);
      ("KmsKeyId", option_to_yojson event_data_store_kms_key_id_to_yojson x.kms_key_id);
      ( "TerminationProtectionEnabled",
        option_to_yojson termination_protection_enabled_to_yojson x.termination_protection_enabled
      );
      ("RetentionPeriod", option_to_yojson retention_period_to_yojson x.retention_period);
      ("OrganizationEnabled", option_to_yojson boolean__to_yojson x.organization_enabled);
      ("MultiRegionEnabled", option_to_yojson boolean__to_yojson x.multi_region_enabled);
      ( "AdvancedEventSelectors",
        option_to_yojson advanced_event_selectors_to_yojson x.advanced_event_selectors );
      ("Name", option_to_yojson event_data_store_name_to_yojson x.name);
      ("EventDataStore", Some (event_data_store_arn_to_yojson x.event_data_store));
    ]

let dashboard_arn_to_yojson = string_to_yojson
let dashboard_name_to_yojson = string_to_yojson

let dashboard_type_to_yojson (x : dashboard_type) =
  match x with
  | CUSTOM -> `String "CUSTOM"
  | MANAGED -> `String "MANAGED"
  | Unknown_value v -> `String v

let refresh_schedule_frequency_unit_to_yojson (x : refresh_schedule_frequency_unit) =
  match x with DAYS -> `String "DAYS" | HOURS -> `String "HOURS" | Unknown_value v -> `String v

let refresh_schedule_frequency_value_to_yojson = int_to_yojson

let refresh_schedule_frequency_to_yojson (x : refresh_schedule_frequency) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson refresh_schedule_frequency_value_to_yojson x.value);
      ("Unit", option_to_yojson refresh_schedule_frequency_unit_to_yojson x.unit_);
    ]

let refresh_schedule_status_to_yojson (x : refresh_schedule_status) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let time_of_day_to_yojson = string_to_yojson

let refresh_schedule_to_yojson (x : refresh_schedule) =
  assoc_to_yojson
    [
      ("TimeOfDay", option_to_yojson time_of_day_to_yojson x.time_of_day);
      ("Status", option_to_yojson refresh_schedule_status_to_yojson x.status);
      ("Frequency", option_to_yojson refresh_schedule_frequency_to_yojson x.frequency);
    ]

let request_widget_to_yojson (x : request_widget) =
  assoc_to_yojson
    [
      ("ViewProperties", Some (view_properties_map_to_yojson x.view_properties));
      ("QueryParameters", option_to_yojson query_parameters_to_yojson x.query_parameters);
      ("QueryStatement", Some (query_statement_to_yojson x.query_statement));
    ]

let request_widget_list_to_yojson tree = list_to_yojson request_widget_to_yojson tree

let update_dashboard_request_to_yojson (x : update_dashboard_request) =
  assoc_to_yojson
    [
      ( "TerminationProtectionEnabled",
        option_to_yojson termination_protection_enabled_to_yojson x.termination_protection_enabled
      );
      ("RefreshSchedule", option_to_yojson refresh_schedule_to_yojson x.refresh_schedule);
      ("Widgets", option_to_yojson request_widget_list_to_yojson x.widgets);
      ("DashboardId", Some (dashboard_arn_to_yojson x.dashboard_id));
    ]

let channel_arn_to_yojson = string_to_yojson
let channel_name_to_yojson = string_to_yojson
let source_to_yojson = string_to_yojson

let destination_type_to_yojson (x : destination_type) =
  match x with
  | AWS_SERVICE -> `String "AWS_SERVICE"
  | EVENT_DATA_STORE -> `String "EVENT_DATA_STORE"
  | Unknown_value v -> `String v

let location_to_yojson = string_to_yojson

let destination_to_yojson (x : destination) =
  assoc_to_yojson
    [
      ("Location", Some (location_to_yojson x.location));
      ("Type", Some (destination_type_to_yojson x.type_));
    ]

let destinations_to_yojson tree = list_to_yojson destination_to_yojson tree

let update_channel_request_to_yojson (x : update_channel_request) =
  assoc_to_yojson
    [
      ("Name", option_to_yojson channel_name_to_yojson x.name);
      ("Destinations", option_to_yojson destinations_to_yojson x.destinations);
      ("Channel", Some (channel_arn_to_yojson x.channel));
    ]

let uui_d_to_yojson = string_to_yojson

let type__to_yojson (x : type_) =
  match x with
  | RequestContext -> `String "RequestContext"
  | TagContext -> `String "TagContext"
  | Unknown_value v -> `String v

let trail_name_list_to_yojson tree = list_to_yojson string__to_yojson tree

let template_to_yojson (x : template) =
  match x with
  | USER_ACTIONS -> `String "USER_ACTIONS"
  | RESOURCE_ACCESS -> `String "RESOURCE_ACCESS"
  | API_ACTIVITY -> `String "API_ACTIVITY"
  | Unknown_value v -> `String v

let templates_to_yojson tree = list_to_yojson template_to_yojson tree
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson tag_value_to_yojson x.value);
      ("Key", Some (tag_key_to_yojson x.key));
    ]

let tags_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let stop_logging_request_to_yojson (x : stop_logging_request) =
  assoc_to_yojson [ ("Name", Some (string__to_yojson x.name)) ]

let s3_import_source_to_yojson (x : s3_import_source) =
  assoc_to_yojson
    [
      ("S3BucketAccessRoleArn", Some (string__to_yojson x.s3_bucket_access_role_arn));
      ("S3BucketRegion", Some (string__to_yojson x.s3_bucket_region));
      ("S3LocationUri", Some (string__to_yojson x.s3_location_uri));
    ]

let import_source_to_yojson (x : import_source) =
  assoc_to_yojson [ ("S3", Some (s3_import_source_to_yojson x.s3)) ]

let import_destinations_to_yojson tree = list_to_yojson event_data_store_arn_to_yojson tree

let import_status_to_yojson (x : import_status) =
  match x with
  | COMPLETED -> `String "COMPLETED"
  | STOPPED -> `String "STOPPED"
  | FAILED -> `String "FAILED"
  | IN_PROGRESS -> `String "IN_PROGRESS"
  | INITIALIZING -> `String "INITIALIZING"
  | Unknown_value v -> `String v

let stop_import_request_to_yojson (x : stop_import_request) =
  assoc_to_yojson [ ("ImportId", Some (uui_d_to_yojson x.import_id)) ]

let stop_event_data_store_ingestion_request_to_yojson (x : stop_event_data_store_ingestion_request)
    =
  assoc_to_yojson [ ("EventDataStore", Some (event_data_store_arn_to_yojson x.event_data_store)) ]

let account_id_to_yojson = string_to_yojson
let delivery_s3_uri_to_yojson = string_to_yojson

let start_query_request_to_yojson (x : start_query_request) =
  assoc_to_yojson
    [
      ( "EventDataStoreOwnerAccountId",
        option_to_yojson account_id_to_yojson x.event_data_store_owner_account_id );
      ("QueryParameters", option_to_yojson query_parameters_to_yojson x.query_parameters);
      ("QueryAlias", option_to_yojson query_alias_to_yojson x.query_alias);
      ("DeliveryS3Uri", option_to_yojson delivery_s3_uri_to_yojson x.delivery_s3_uri);
      ("QueryStatement", option_to_yojson query_statement_to_yojson x.query_statement);
    ]

let start_logging_request_to_yojson (x : start_logging_request) =
  assoc_to_yojson [ ("Name", Some (string__to_yojson x.name)) ]

let start_import_request_to_yojson (x : start_import_request) =
  assoc_to_yojson
    [
      ("ImportId", option_to_yojson uui_d_to_yojson x.import_id);
      ("EndEventTime", option_to_yojson date_to_yojson x.end_event_time);
      ("StartEventTime", option_to_yojson date_to_yojson x.start_event_time);
      ("ImportSource", option_to_yojson import_source_to_yojson x.import_source);
      ("Destinations", option_to_yojson import_destinations_to_yojson x.destinations);
    ]

let start_event_data_store_ingestion_request_to_yojson
    (x : start_event_data_store_ingestion_request) =
  assoc_to_yojson [ ("EventDataStore", Some (event_data_store_arn_to_yojson x.event_data_store)) ]

let refresh_id_to_yojson = string_to_yojson
let query_parameter_value_to_yojson = string_to_yojson
let query_parameter_key_to_yojson = string_to_yojson

let query_parameter_values_to_yojson tree =
  map_to_yojson query_parameter_key_to_yojson query_parameter_value_to_yojson tree

let start_dashboard_refresh_request_to_yojson (x : start_dashboard_refresh_request) =
  assoc_to_yojson
    [
      ( "QueryParameterValues",
        option_to_yojson query_parameter_values_to_yojson x.query_parameter_values );
      ("DashboardId", Some (dashboard_arn_to_yojson x.dashboard_id));
    ]

let source_event_category_to_yojson (x : source_event_category) =
  match x with
  | Data -> `String "Data"
  | Management -> `String "Management"
  | Unknown_value v -> `String v

let source_event_categories_to_yojson tree = list_to_yojson source_event_category_to_yojson tree
let search_sample_queries_search_phrase_to_yojson = string_to_yojson
let pagination_token_to_yojson = string_to_yojson
let search_sample_queries_max_results_to_yojson = int_to_yojson

let search_sample_queries_request_to_yojson (x : search_sample_queries_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson search_sample_queries_max_results_to_yojson x.max_results);
      ("SearchPhrase", Some (search_sample_queries_search_phrase_to_yojson x.search_phrase));
    ]

let restore_event_data_store_request_to_yojson (x : restore_event_data_store_request) =
  assoc_to_yojson [ ("EventDataStore", Some (event_data_store_arn_to_yojson x.event_data_store)) ]

let resource_policy_to_yojson = string_to_yojson
let resource_id_list_to_yojson tree = list_to_yojson string__to_yojson tree
let resource_arn_to_yojson = string_to_yojson

let remove_tags_request_to_yojson (x : remove_tags_request) =
  assoc_to_yojson
    [
      ("TagsList", Some (tags_list_to_yojson x.tags_list));
      ("ResourceId", Some (string__to_yojson x.resource_id));
    ]

let register_organization_delegated_admin_request_to_yojson
    (x : register_organization_delegated_admin_request) =
  assoc_to_yojson [ ("MemberAccountId", Some (account_id_to_yojson x.member_account_id)) ]

let read_write_type_to_yojson (x : read_write_type) =
  match x with
  | All -> `String "All"
  | WriteOnly -> `String "WriteOnly"
  | ReadOnly -> `String "ReadOnly"
  | Unknown_value v -> `String v

let query_status_to_yojson (x : query_status) =
  match x with
  | TIMED_OUT -> `String "TIMED_OUT"
  | CANCELLED -> `String "CANCELLED"
  | FAILED -> `String "FAILED"
  | FINISHED -> `String "FINISHED"
  | RUNNING -> `String "RUNNING"
  | QUEUED -> `String "QUEUED"
  | Unknown_value v -> `String v

let put_resource_policy_request_to_yojson (x : put_resource_policy_request) =
  assoc_to_yojson
    [
      ("ResourcePolicy", Some (resource_policy_to_yojson x.resource_policy));
      ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let insight_type_to_yojson (x : insight_type) =
  match x with
  | ApiErrorRateInsight -> `String "ApiErrorRateInsight"
  | ApiCallRateInsight -> `String "ApiCallRateInsight"
  | Unknown_value v -> `String v

let insight_selector_to_yojson (x : insight_selector) =
  assoc_to_yojson
    [
      ("EventCategories", option_to_yojson source_event_categories_to_yojson x.event_categories);
      ("InsightType", option_to_yojson insight_type_to_yojson x.insight_type);
    ]

let insight_selectors_to_yojson tree = list_to_yojson insight_selector_to_yojson tree

let put_insight_selectors_request_to_yojson (x : put_insight_selectors_request) =
  assoc_to_yojson
    [
      ("InsightsDestination", option_to_yojson event_data_store_arn_to_yojson x.insights_destination);
      ("EventDataStore", option_to_yojson event_data_store_arn_to_yojson x.event_data_store);
      ("InsightSelectors", Some (insight_selectors_to_yojson x.insight_selectors));
      ("TrailName", option_to_yojson string__to_yojson x.trail_name);
    ]

let data_resource_values_to_yojson tree = list_to_yojson string__to_yojson tree

let data_resource_to_yojson (x : data_resource) =
  assoc_to_yojson
    [
      ("Values", option_to_yojson data_resource_values_to_yojson x.values);
      ("Type", option_to_yojson string__to_yojson x.type_);
    ]

let data_resources_to_yojson tree = list_to_yojson data_resource_to_yojson tree
let exclude_management_event_sources_to_yojson tree = list_to_yojson string__to_yojson tree

let event_selector_to_yojson (x : event_selector) =
  assoc_to_yojson
    [
      ( "ExcludeManagementEventSources",
        option_to_yojson exclude_management_event_sources_to_yojson
          x.exclude_management_event_sources );
      ("DataResources", option_to_yojson data_resources_to_yojson x.data_resources);
      ("IncludeManagementEvents", option_to_yojson boolean__to_yojson x.include_management_events);
      ("ReadWriteType", option_to_yojson read_write_type_to_yojson x.read_write_type);
    ]

let event_selectors_to_yojson tree = list_to_yojson event_selector_to_yojson tree

let put_event_selectors_request_to_yojson (x : put_event_selectors_request) =
  assoc_to_yojson
    [
      ( "AdvancedEventSelectors",
        option_to_yojson advanced_event_selectors_to_yojson x.advanced_event_selectors );
      ("EventSelectors", option_to_yojson event_selectors_to_yojson x.event_selectors);
      ("TrailName", Some (string__to_yojson x.trail_name));
    ]

let max_event_size_to_yojson (x : max_event_size) =
  match x with
  | Large -> `String "Large"
  | Standard -> `String "Standard"
  | Unknown_value v -> `String v

let operator_target_list_member_to_yojson = string_to_yojson
let operator_target_list_to_yojson tree = list_to_yojson operator_target_list_member_to_yojson tree

let context_key_selector_to_yojson (x : context_key_selector) =
  assoc_to_yojson
    [
      ("Equals", Some (operator_target_list_to_yojson x.equals));
      ("Type", Some (type__to_yojson x.type_));
    ]

let context_key_selectors_to_yojson tree = list_to_yojson context_key_selector_to_yojson tree

let event_category_aggregation_to_yojson (x : event_category_aggregation) =
  match x with Data -> `String "Data" | Unknown_value v -> `String v

let aggregation_configuration_to_yojson (x : aggregation_configuration) =
  assoc_to_yojson
    [
      ("EventCategory", Some (event_category_aggregation_to_yojson x.event_category));
      ("Templates", Some (templates_to_yojson x.templates));
    ]

let aggregation_configurations_to_yojson tree =
  list_to_yojson aggregation_configuration_to_yojson tree

let put_event_configuration_request_to_yojson (x : put_event_configuration_request) =
  assoc_to_yojson
    [
      ( "AggregationConfigurations",
        option_to_yojson aggregation_configurations_to_yojson x.aggregation_configurations );
      ( "ContextKeySelectors",
        option_to_yojson context_key_selectors_to_yojson x.context_key_selectors );
      ("MaxEventSize", option_to_yojson max_event_size_to_yojson x.max_event_size);
      ("EventDataStore", option_to_yojson string__to_yojson x.event_data_store);
      ("TrailName", option_to_yojson string__to_yojson x.trail_name);
    ]

let prompt_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson
let max_query_results_to_yojson = int_to_yojson

let lookup_attribute_key_to_yojson (x : lookup_attribute_key) =
  match x with
  | ACCESS_KEY_ID -> `String "AccessKeyId"
  | EVENT_SOURCE -> `String "EventSource"
  | RESOURCE_NAME -> `String "ResourceName"
  | RESOURCE_TYPE -> `String "ResourceType"
  | USERNAME -> `String "Username"
  | READ_ONLY -> `String "ReadOnly"
  | EVENT_NAME -> `String "EventName"
  | EVENT_ID -> `String "EventId"
  | Unknown_value v -> `String v

let lookup_attribute_value_to_yojson = string_to_yojson

let lookup_attribute_to_yojson (x : lookup_attribute) =
  assoc_to_yojson
    [
      ("AttributeValue", Some (lookup_attribute_value_to_yojson x.attribute_value));
      ("AttributeKey", Some (lookup_attribute_key_to_yojson x.attribute_key));
    ]

let lookup_attributes_list_to_yojson tree = list_to_yojson lookup_attribute_to_yojson tree

let event_category_to_yojson (x : event_category) =
  match x with Insight -> `String "insight" | Unknown_value v -> `String v

let lookup_events_request_to_yojson (x : lookup_events_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("EventCategory", option_to_yojson event_category_to_yojson x.event_category);
      ("EndTime", option_to_yojson date_to_yojson x.end_time);
      ("StartTime", option_to_yojson date_to_yojson x.start_time);
      ("LookupAttributes", option_to_yojson lookup_attributes_list_to_yojson x.lookup_attributes);
    ]

let list_trails_request_to_yojson (x : list_trails_request) =
  assoc_to_yojson [ ("NextToken", option_to_yojson string__to_yojson x.next_token) ]

let list_tags_request_to_yojson (x : list_tags_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("ResourceIdList", Some (resource_id_list_to_yojson x.resource_id_list));
    ]

let list_queries_max_results_count_to_yojson = int_to_yojson

let list_queries_request_to_yojson (x : list_queries_request) =
  assoc_to_yojson
    [
      ("QueryStatus", option_to_yojson query_status_to_yojson x.query_status);
      ("EndTime", option_to_yojson date_to_yojson x.end_time);
      ("StartTime", option_to_yojson date_to_yojson x.start_time);
      ("MaxResults", option_to_yojson list_queries_max_results_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("EventDataStore", Some (event_data_store_arn_to_yojson x.event_data_store));
    ]

let list_public_keys_request_to_yojson (x : list_public_keys_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("EndTime", option_to_yojson date_to_yojson x.end_time);
      ("StartTime", option_to_yojson date_to_yojson x.start_time);
    ]

let event_source_to_yojson = string_to_yojson
let event_name_to_yojson = string_to_yojson
let error_code_to_yojson = string_to_yojson
let insights_metric_next_token_to_yojson = string_to_yojson
let insights_metric_period_to_yojson = int_to_yojson

let insights_metric_data_type_to_yojson (x : insights_metric_data_type) =
  match x with
  | NON_ZERO_DATA -> `String "NonZeroData"
  | FILL_WITH_ZEROS -> `String "FillWithZeros"
  | Unknown_value v -> `String v

let insights_metric_max_results_to_yojson = int_to_yojson

let list_insights_metric_data_request_to_yojson (x : list_insights_metric_data_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson insights_metric_next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson insights_metric_max_results_to_yojson x.max_results);
      ("DataType", option_to_yojson insights_metric_data_type_to_yojson x.data_type);
      ("Period", option_to_yojson insights_metric_period_to_yojson x.period);
      ("EndTime", option_to_yojson date_to_yojson x.end_time);
      ("StartTime", option_to_yojson date_to_yojson x.start_time);
      ("ErrorCode", option_to_yojson error_code_to_yojson x.error_code);
      ("InsightType", Some (insight_type_to_yojson x.insight_type));
      ("EventName", Some (event_name_to_yojson x.event_name));
      ("EventSource", Some (event_source_to_yojson x.event_source));
      ("TrailName", option_to_yojson string__to_yojson x.trail_name);
    ]

let list_insights_data_type_to_yojson (x : list_insights_data_type) =
  match x with INSIGHTS_EVENTS -> `String "InsightsEvents" | Unknown_value v -> `String v

let list_insights_data_dimension_value_to_yojson = string_to_yojson

let list_insights_data_dimension_key_to_yojson (x : list_insights_data_dimension_key) =
  match x with
  | EVENT_SOURCE -> `String "EventSource"
  | EVENT_NAME -> `String "EventName"
  | EVENT_ID -> `String "EventId"
  | Unknown_value v -> `String v

let list_insights_data_dimensions_to_yojson tree =
  map_to_yojson list_insights_data_dimension_key_to_yojson
    list_insights_data_dimension_value_to_yojson tree

let list_insights_data_max_results_count_to_yojson = int_to_yojson

let list_insights_data_request_to_yojson (x : list_insights_data_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson list_insights_data_max_results_count_to_yojson x.max_results);
      ("EndTime", option_to_yojson date_to_yojson x.end_time);
      ("StartTime", option_to_yojson date_to_yojson x.start_time);
      ("Dimensions", option_to_yojson list_insights_data_dimensions_to_yojson x.dimensions);
      ("DataType", Some (list_insights_data_type_to_yojson x.data_type));
      ("InsightSource", Some (resource_arn_to_yojson x.insight_source));
    ]

let list_imports_max_results_count_to_yojson = int_to_yojson

let list_imports_request_to_yojson (x : list_imports_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("ImportStatus", option_to_yojson import_status_to_yojson x.import_status);
      ("Destination", option_to_yojson event_data_store_arn_to_yojson x.destination);
      ("MaxResults", option_to_yojson list_imports_max_results_count_to_yojson x.max_results);
    ]

let list_import_failures_max_results_count_to_yojson = int_to_yojson

let list_import_failures_request_to_yojson (x : list_import_failures_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson list_import_failures_max_results_count_to_yojson x.max_results);
      ("ImportId", Some (uui_d_to_yojson x.import_id));
    ]

let list_event_data_stores_max_results_count_to_yojson = int_to_yojson

let list_event_data_stores_request_to_yojson (x : list_event_data_stores_request) =
  assoc_to_yojson
    [
      ( "MaxResults",
        option_to_yojson list_event_data_stores_max_results_count_to_yojson x.max_results );
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_dashboards_max_results_count_to_yojson = int_to_yojson

let list_dashboards_request_to_yojson (x : list_dashboards_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson list_dashboards_max_results_count_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("Type", option_to_yojson dashboard_type_to_yojson x.type_);
      ("NamePrefix", option_to_yojson dashboard_name_to_yojson x.name_prefix);
    ]

let list_channels_max_results_count_to_yojson = int_to_yojson

let list_channels_request_to_yojson (x : list_channels_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson list_channels_max_results_count_to_yojson x.max_results);
    ]

let get_trail_status_request_to_yojson (x : get_trail_status_request) =
  assoc_to_yojson [ ("Name", Some (string__to_yojson x.name)) ]

let get_trail_request_to_yojson (x : get_trail_request) =
  assoc_to_yojson [ ("Name", Some (string__to_yojson x.name)) ]

let get_resource_policy_request_to_yojson (x : get_resource_policy_request) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let get_query_results_request_to_yojson (x : get_query_results_request) =
  assoc_to_yojson
    [
      ( "EventDataStoreOwnerAccountId",
        option_to_yojson account_id_to_yojson x.event_data_store_owner_account_id );
      ("MaxQueryResults", option_to_yojson max_query_results_to_yojson x.max_query_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("QueryId", Some (uui_d_to_yojson x.query_id));
      ("EventDataStore", option_to_yojson event_data_store_arn_to_yojson x.event_data_store);
    ]

let get_insight_selectors_request_to_yojson (x : get_insight_selectors_request) =
  assoc_to_yojson
    [
      ("EventDataStore", option_to_yojson event_data_store_arn_to_yojson x.event_data_store);
      ("TrailName", option_to_yojson string__to_yojson x.trail_name);
    ]

let get_import_request_to_yojson (x : get_import_request) =
  assoc_to_yojson [ ("ImportId", Some (uui_d_to_yojson x.import_id)) ]

let get_event_selectors_request_to_yojson (x : get_event_selectors_request) =
  assoc_to_yojson [ ("TrailName", Some (string__to_yojson x.trail_name)) ]

let get_event_data_store_request_to_yojson (x : get_event_data_store_request) =
  assoc_to_yojson [ ("EventDataStore", Some (event_data_store_arn_to_yojson x.event_data_store)) ]

let get_event_configuration_request_to_yojson (x : get_event_configuration_request) =
  assoc_to_yojson
    [
      ("EventDataStore", option_to_yojson string__to_yojson x.event_data_store);
      ("TrailName", option_to_yojson string__to_yojson x.trail_name);
    ]

let get_dashboard_request_to_yojson (x : get_dashboard_request) =
  assoc_to_yojson [ ("DashboardId", Some (dashboard_arn_to_yojson x.dashboard_id)) ]

let get_channel_request_to_yojson (x : get_channel_request) =
  assoc_to_yojson [ ("Channel", Some (channel_arn_to_yojson x.channel)) ]

let event_data_store_list_to_yojson tree = list_to_yojson event_data_store_arn_to_yojson tree

let generate_query_request_to_yojson (x : generate_query_request) =
  assoc_to_yojson
    [
      ("Prompt", Some (prompt_to_yojson x.prompt));
      ("EventDataStores", Some (event_data_store_list_to_yojson x.event_data_stores));
    ]

let enable_federation_request_to_yojson (x : enable_federation_request) =
  assoc_to_yojson
    [
      ("FederationRoleArn", Some (federation_role_arn_to_yojson x.federation_role_arn));
      ("EventDataStore", Some (event_data_store_arn_to_yojson x.event_data_store));
    ]

let disable_federation_request_to_yojson (x : disable_federation_request) =
  assoc_to_yojson [ ("EventDataStore", Some (event_data_store_arn_to_yojson x.event_data_store)) ]

let describe_trails_request_to_yojson (x : describe_trails_request) =
  assoc_to_yojson
    [
      ("includeShadowTrails", option_to_yojson boolean__to_yojson x.include_shadow_trails);
      ("trailNameList", option_to_yojson trail_name_list_to_yojson x.trail_name_list);
    ]

let describe_query_request_to_yojson (x : describe_query_request) =
  assoc_to_yojson
    [
      ( "EventDataStoreOwnerAccountId",
        option_to_yojson account_id_to_yojson x.event_data_store_owner_account_id );
      ("RefreshId", option_to_yojson refresh_id_to_yojson x.refresh_id);
      ("QueryAlias", option_to_yojson query_alias_to_yojson x.query_alias);
      ("QueryId", option_to_yojson uui_d_to_yojson x.query_id);
      ("EventDataStore", option_to_yojson event_data_store_arn_to_yojson x.event_data_store);
    ]

let deregister_organization_delegated_admin_request_to_yojson
    (x : deregister_organization_delegated_admin_request) =
  assoc_to_yojson
    [ ("DelegatedAdminAccountId", Some (account_id_to_yojson x.delegated_admin_account_id)) ]

let delete_trail_request_to_yojson (x : delete_trail_request) =
  assoc_to_yojson [ ("Name", Some (string__to_yojson x.name)) ]

let delete_resource_policy_request_to_yojson (x : delete_resource_policy_request) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let delete_event_data_store_request_to_yojson (x : delete_event_data_store_request) =
  assoc_to_yojson [ ("EventDataStore", Some (event_data_store_arn_to_yojson x.event_data_store)) ]

let delete_dashboard_request_to_yojson (x : delete_dashboard_request) =
  assoc_to_yojson [ ("DashboardId", Some (dashboard_arn_to_yojson x.dashboard_id)) ]

let delete_channel_request_to_yojson (x : delete_channel_request) =
  assoc_to_yojson [ ("Channel", Some (channel_arn_to_yojson x.channel)) ]

let create_trail_request_to_yojson (x : create_trail_request) =
  assoc_to_yojson
    [
      ("TagsList", option_to_yojson tags_list_to_yojson x.tags_list);
      ("IsOrganizationTrail", option_to_yojson boolean__to_yojson x.is_organization_trail);
      ("KmsKeyId", option_to_yojson string__to_yojson x.kms_key_id);
      ("CloudWatchLogsRoleArn", option_to_yojson string__to_yojson x.cloud_watch_logs_role_arn);
      ( "CloudWatchLogsLogGroupArn",
        option_to_yojson string__to_yojson x.cloud_watch_logs_log_group_arn );
      ("EnableLogFileValidation", option_to_yojson boolean__to_yojson x.enable_log_file_validation);
      ("IsMultiRegionTrail", option_to_yojson boolean__to_yojson x.is_multi_region_trail);
      ( "IncludeGlobalServiceEvents",
        option_to_yojson boolean__to_yojson x.include_global_service_events );
      ("SnsTopicName", option_to_yojson string__to_yojson x.sns_topic_name);
      ("S3KeyPrefix", option_to_yojson string__to_yojson x.s3_key_prefix);
      ("S3BucketName", Some (string__to_yojson x.s3_bucket_name));
      ("Name", Some (string__to_yojson x.name));
    ]

let create_event_data_store_request_to_yojson (x : create_event_data_store_request) =
  assoc_to_yojson
    [
      ("BillingMode", option_to_yojson billing_mode_to_yojson x.billing_mode);
      ("StartIngestion", option_to_yojson boolean__to_yojson x.start_ingestion);
      ("KmsKeyId", option_to_yojson event_data_store_kms_key_id_to_yojson x.kms_key_id);
      ("TagsList", option_to_yojson tags_list_to_yojson x.tags_list);
      ( "TerminationProtectionEnabled",
        option_to_yojson termination_protection_enabled_to_yojson x.termination_protection_enabled
      );
      ("RetentionPeriod", option_to_yojson retention_period_to_yojson x.retention_period);
      ("OrganizationEnabled", option_to_yojson boolean__to_yojson x.organization_enabled);
      ("MultiRegionEnabled", option_to_yojson boolean__to_yojson x.multi_region_enabled);
      ( "AdvancedEventSelectors",
        option_to_yojson advanced_event_selectors_to_yojson x.advanced_event_selectors );
      ("Name", Some (event_data_store_name_to_yojson x.name));
    ]

let create_dashboard_request_to_yojson (x : create_dashboard_request) =
  assoc_to_yojson
    [
      ("Widgets", option_to_yojson request_widget_list_to_yojson x.widgets);
      ( "TerminationProtectionEnabled",
        option_to_yojson termination_protection_enabled_to_yojson x.termination_protection_enabled
      );
      ("TagsList", option_to_yojson tags_list_to_yojson x.tags_list);
      ("RefreshSchedule", option_to_yojson refresh_schedule_to_yojson x.refresh_schedule);
      ("Name", Some (dashboard_name_to_yojson x.name));
    ]

let create_channel_request_to_yojson (x : create_channel_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_list_to_yojson x.tags);
      ("Destinations", Some (destinations_to_yojson x.destinations));
      ("Source", Some (source_to_yojson x.source));
      ("Name", Some (channel_name_to_yojson x.name));
    ]

let cancel_query_request_to_yojson (x : cancel_query_request) =
  assoc_to_yojson
    [
      ( "EventDataStoreOwnerAccountId",
        option_to_yojson account_id_to_yojson x.event_data_store_owner_account_id );
      ("QueryId", Some (uui_d_to_yojson x.query_id));
      ("EventDataStore", option_to_yojson event_data_store_arn_to_yojson x.event_data_store);
    ]

let add_tags_request_to_yojson (x : add_tags_request) =
  assoc_to_yojson
    [
      ("TagsList", Some (tags_list_to_yojson x.tags_list));
      ("ResourceId", Some (string__to_yojson x.resource_id));
    ]
