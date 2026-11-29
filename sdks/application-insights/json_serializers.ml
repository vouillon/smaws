open Smaws_Lib.Json.SerializeHelpers
open Types

let workload_name_to_yojson = string_to_yojson
let workload_id_to_yojson = string_to_yojson
let component_name_to_yojson = string_to_yojson

let tier_to_yojson (x : tier) =
  match x with
  | SAP_NETWEAVER_HIGH_AVAILABILITY -> `String "SAP_NETWEAVER_HIGH_AVAILABILITY"
  | SAP_NETWEAVER_DISTRIBUTED -> `String "SAP_NETWEAVER_DISTRIBUTED"
  | SAP_NETWEAVER_STANDARD -> `String "SAP_NETWEAVER_STANDARD"
  | ACTIVE_DIRECTORY -> `String "ACTIVE_DIRECTORY"
  | SHAREPOINT -> `String "SHAREPOINT"
  | SQL_SERVER_FAILOVER_CLUSTER_INSTANCE -> `String "SQL_SERVER_FAILOVER_CLUSTER_INSTANCE"
  | SAP_ASE_HIGH_AVAILABILITY -> `String "SAP_ASE_HIGH_AVAILABILITY"
  | SAP_ASE_SINGLE_NODE -> `String "SAP_ASE_SINGLE_NODE"
  | SAP_HANA_HIGH_AVAILABILITY -> `String "SAP_HANA_HIGH_AVAILABILITY"
  | SAP_HANA_SINGLE_NODE -> `String "SAP_HANA_SINGLE_NODE"
  | SAP_HANA_MULTI_NODE -> `String "SAP_HANA_MULTI_NODE"
  | ORACLE -> `String "ORACLE"
  | JAVA_JMX -> `String "JAVA_JMX"
  | POSTGRESQL -> `String "POSTGRESQL"
  | MYSQL -> `String "MYSQL"
  | SQL_SERVER_ALWAYSON_AVAILABILITY_GROUP -> `String "SQL_SERVER_ALWAYSON_AVAILABILITY_GROUP"
  | SQL_SERVER -> `String "SQL_SERVER"
  | DOT_NET_WEB -> `String "DOT_NET_WEB"
  | DOT_NET_WEB_TIER -> `String "DOT_NET_WEB_TIER"
  | DOT_NET_WORKER -> `String "DOT_NET_WORKER"
  | DOT_NET_CORE -> `String "DOT_NET_CORE"
  | DEFAULT -> `String "DEFAULT"
  | CUSTOM -> `String "CUSTOM"
  | Unknown_value v -> `String v

let component_configuration_to_yojson = string_to_yojson

let workload_configuration_to_yojson (x : workload_configuration) =
  assoc_to_yojson
    [
      ("Configuration", option_to_yojson component_configuration_to_yojson x.configuration);
      ("Tier", option_to_yojson tier_to_yojson x.tier);
      ("WorkloadName", option_to_yojson workload_name_to_yojson x.workload_name);
    ]

let visibility_to_yojson (x : visibility) =
  match x with
  | VISIBLE -> `String "VISIBLE"
  | IGNORED -> `String "IGNORED"
  | Unknown_value v -> `String v

let resource_group_name_to_yojson = string_to_yojson

let update_workload_request_to_yojson (x : update_workload_request) =
  assoc_to_yojson
    [
      ("WorkloadConfiguration", Some (workload_configuration_to_yojson x.workload_configuration));
      ("WorkloadId", option_to_yojson workload_id_to_yojson x.workload_id);
      ("ComponentName", Some (component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let update_status_to_yojson (x : update_status) =
  match x with RESOLVED -> `String "RESOLVED" | Unknown_value v -> `String v

let problem_id_to_yojson = string_to_yojson

let update_problem_request_to_yojson (x : update_problem_request) =
  assoc_to_yojson
    [
      ("Visibility", option_to_yojson visibility_to_yojson x.visibility);
      ("UpdateStatus", option_to_yojson update_status_to_yojson x.update_status);
      ("ProblemId", Some (problem_id_to_yojson x.problem_id));
    ]

let log_pattern_set_name_to_yojson = string_to_yojson
let log_pattern_name_to_yojson = string_to_yojson
let log_pattern_regex_to_yojson = string_to_yojson
let log_pattern_rank_to_yojson = int_to_yojson

let update_log_pattern_request_to_yojson (x : update_log_pattern_request) =
  assoc_to_yojson
    [
      ("Rank", option_to_yojson log_pattern_rank_to_yojson x.rank);
      ("Pattern", option_to_yojson log_pattern_regex_to_yojson x.pattern);
      ("PatternName", Some (log_pattern_name_to_yojson x.pattern_name));
      ("PatternSetName", Some (log_pattern_set_name_to_yojson x.pattern_set_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let custom_component_name_to_yojson = string_to_yojson
let resource_ar_n_to_yojson = string_to_yojson
let resource_list_to_yojson tree = list_to_yojson resource_ar_n_to_yojson tree

let update_component_request_to_yojson (x : update_component_request) =
  assoc_to_yojson
    [
      ("ResourceList", option_to_yojson resource_list_to_yojson x.resource_list);
      ("NewComponentName", option_to_yojson custom_component_name_to_yojson x.new_component_name);
      ("ComponentName", Some (custom_component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let monitor_to_yojson = bool_to_yojson
let auto_config_enabled_to_yojson = bool_to_yojson

let update_component_configuration_request_to_yojson (x : update_component_configuration_request) =
  assoc_to_yojson
    [
      ("AutoConfigEnabled", option_to_yojson auto_config_enabled_to_yojson x.auto_config_enabled);
      ( "ComponentConfiguration",
        option_to_yojson component_configuration_to_yojson x.component_configuration );
      ("Tier", option_to_yojson tier_to_yojson x.tier);
      ("Monitor", option_to_yojson monitor_to_yojson x.monitor);
      ("ComponentName", Some (component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let account_id_to_yojson = string_to_yojson
let ops_item_sns_topic_arn_to_yojson = string_to_yojson
let sns_notification_arn_to_yojson = string_to_yojson
let ops_center_enabled_to_yojson = bool_to_yojson
let cwe_monitor_enabled_to_yojson = bool_to_yojson
let attach_missing_permission_to_yojson = bool_to_yojson
let remove_sns_topic_to_yojson = bool_to_yojson

let update_application_request_to_yojson (x : update_application_request) =
  assoc_to_yojson
    [
      ( "AttachMissingPermission",
        option_to_yojson attach_missing_permission_to_yojson x.attach_missing_permission );
      ("AutoConfigEnabled", option_to_yojson auto_config_enabled_to_yojson x.auto_config_enabled);
      ("RemoveSNSTopic", option_to_yojson remove_sns_topic_to_yojson x.remove_sns_topic);
      ("SNSNotificationArn", option_to_yojson sns_notification_arn_to_yojson x.sns_notification_arn);
      ( "OpsItemSNSTopicArn",
        option_to_yojson ops_item_sns_topic_arn_to_yojson x.ops_item_sns_topic_arn );
      ("CWEMonitorEnabled", option_to_yojson cwe_monitor_enabled_to_yojson x.cwe_monitor_enabled);
      ("OpsCenterEnabled", option_to_yojson ops_center_enabled_to_yojson x.ops_center_enabled);
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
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

let start_time_to_yojson = timestamp_epoch_seconds_to_yojson

let remove_workload_request_to_yojson (x : remove_workload_request) =
  assoc_to_yojson
    [
      ("WorkloadId", Some (workload_id_to_yojson x.workload_id));
      ("ComponentName", Some (component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let observation_id_to_yojson = string_to_yojson
let end_time_to_yojson = timestamp_epoch_seconds_to_yojson

let recommendation_type_to_yojson (x : recommendation_type) =
  match x with
  | ALL -> `String "ALL"
  | WORKLOAD_ONLY -> `String "WORKLOAD_ONLY"
  | INFRA_ONLY -> `String "INFRA_ONLY"
  | Unknown_value v -> `String v

let pagination_token_to_yojson = string_to_yojson
let max_entities_to_yojson = int_to_yojson

let list_workloads_request_to_yojson (x : list_workloads_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_entities_to_yojson x.max_results);
      ("ComponentName", Some (component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n)) ]

let list_problems_request_to_yojson (x : list_problems_request) =
  assoc_to_yojson
    [
      ("Visibility", option_to_yojson visibility_to_yojson x.visibility);
      ("ComponentName", option_to_yojson component_name_to_yojson x.component_name);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_entities_to_yojson x.max_results);
      ("EndTime", option_to_yojson end_time_to_yojson x.end_time);
      ("StartTime", option_to_yojson start_time_to_yojson x.start_time);
      ("ResourceGroupName", option_to_yojson resource_group_name_to_yojson x.resource_group_name);
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
    ]

let list_log_patterns_request_to_yojson (x : list_log_patterns_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_entities_to_yojson x.max_results);
      ("PatternSetName", option_to_yojson log_pattern_set_name_to_yojson x.pattern_set_name);
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let list_log_pattern_sets_request_to_yojson (x : list_log_pattern_sets_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_entities_to_yojson x.max_results);
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let configuration_event_status_to_yojson (x : configuration_event_status) =
  match x with
  | ERROR -> `String "ERROR"
  | WARN -> `String "WARN"
  | INFO -> `String "INFO"
  | Unknown_value v -> `String v

let list_configuration_history_request_to_yojson (x : list_configuration_history_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_entities_to_yojson x.max_results);
      ("EventStatus", option_to_yojson configuration_event_status_to_yojson x.event_status);
      ("EndTime", option_to_yojson end_time_to_yojson x.end_time);
      ("StartTime", option_to_yojson start_time_to_yojson x.start_time);
      ("ResourceGroupName", option_to_yojson resource_group_name_to_yojson x.resource_group_name);
    ]

let list_components_request_to_yojson (x : list_components_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_entities_to_yojson x.max_results);
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let list_applications_request_to_yojson (x : list_applications_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_entities_to_yojson x.max_results);
    ]

let grouping_type_to_yojson (x : grouping_type) =
  match x with ACCOUNT_BASED -> `String "ACCOUNT_BASED" | Unknown_value v -> `String v

let describe_workload_request_to_yojson (x : describe_workload_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("WorkloadId", Some (workload_id_to_yojson x.workload_id));
      ("ComponentName", Some (component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let describe_problem_observations_request_to_yojson (x : describe_problem_observations_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("ProblemId", Some (problem_id_to_yojson x.problem_id));
    ]

let describe_problem_request_to_yojson (x : describe_problem_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("ProblemId", Some (problem_id_to_yojson x.problem_id));
    ]

let describe_observation_request_to_yojson (x : describe_observation_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("ObservationId", Some (observation_id_to_yojson x.observation_id));
    ]

let describe_log_pattern_request_to_yojson (x : describe_log_pattern_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("PatternName", Some (log_pattern_name_to_yojson x.pattern_name));
      ("PatternSetName", Some (log_pattern_set_name_to_yojson x.pattern_set_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let describe_component_configuration_recommendation_request_to_yojson
    (x : describe_component_configuration_recommendation_request) =
  assoc_to_yojson
    [
      ("RecommendationType", option_to_yojson recommendation_type_to_yojson x.recommendation_type);
      ("WorkloadName", option_to_yojson workload_name_to_yojson x.workload_name);
      ("Tier", Some (tier_to_yojson x.tier));
      ("ComponentName", Some (component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let describe_component_configuration_request_to_yojson
    (x : describe_component_configuration_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("ComponentName", Some (component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let describe_component_request_to_yojson (x : describe_component_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("ComponentName", Some (component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let describe_application_request_to_yojson (x : describe_application_request) =
  assoc_to_yojson
    [
      ("AccountId", option_to_yojson account_id_to_yojson x.account_id);
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let delete_log_pattern_request_to_yojson (x : delete_log_pattern_request) =
  assoc_to_yojson
    [
      ("PatternName", Some (log_pattern_name_to_yojson x.pattern_name));
      ("PatternSetName", Some (log_pattern_set_name_to_yojson x.pattern_set_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let delete_component_request_to_yojson (x : delete_component_request) =
  assoc_to_yojson
    [
      ("ComponentName", Some (custom_component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let delete_application_request_to_yojson (x : delete_application_request) =
  assoc_to_yojson
    [ ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name)) ]

let create_log_pattern_request_to_yojson (x : create_log_pattern_request) =
  assoc_to_yojson
    [
      ("Rank", Some (log_pattern_rank_to_yojson x.rank));
      ("Pattern", Some (log_pattern_regex_to_yojson x.pattern));
      ("PatternName", Some (log_pattern_name_to_yojson x.pattern_name));
      ("PatternSetName", Some (log_pattern_set_name_to_yojson x.pattern_set_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let create_component_request_to_yojson (x : create_component_request) =
  assoc_to_yojson
    [
      ("ResourceList", Some (resource_list_to_yojson x.resource_list));
      ("ComponentName", Some (custom_component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]

let auto_create_to_yojson = bool_to_yojson

let create_application_request_to_yojson (x : create_application_request) =
  assoc_to_yojson
    [
      ( "AttachMissingPermission",
        option_to_yojson attach_missing_permission_to_yojson x.attach_missing_permission );
      ("GroupingType", option_to_yojson grouping_type_to_yojson x.grouping_type);
      ("AutoCreate", option_to_yojson auto_create_to_yojson x.auto_create);
      ("AutoConfigEnabled", option_to_yojson auto_config_enabled_to_yojson x.auto_config_enabled);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("SNSNotificationArn", option_to_yojson sns_notification_arn_to_yojson x.sns_notification_arn);
      ( "OpsItemSNSTopicArn",
        option_to_yojson ops_item_sns_topic_arn_to_yojson x.ops_item_sns_topic_arn );
      ("CWEMonitorEnabled", option_to_yojson cwe_monitor_enabled_to_yojson x.cwe_monitor_enabled);
      ("OpsCenterEnabled", option_to_yojson ops_center_enabled_to_yojson x.ops_center_enabled);
      ("ResourceGroupName", option_to_yojson resource_group_name_to_yojson x.resource_group_name);
    ]

let add_workload_request_to_yojson (x : add_workload_request) =
  assoc_to_yojson
    [
      ("WorkloadConfiguration", Some (workload_configuration_to_yojson x.workload_configuration));
      ("ComponentName", Some (component_name_to_yojson x.component_name));
      ("ResourceGroupName", Some (resource_group_name_to_yojson x.resource_group_name));
    ]
