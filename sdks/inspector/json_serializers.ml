open Smaws_Lib.Json.SerializeHelpers
open Types

let attribute_key_to_yojson = string_to_yojson
let attribute_value_to_yojson = string_to_yojson

let attribute_to_yojson (x : attribute) =
  assoc_to_yojson
    [
      ("value", option_to_yojson attribute_value_to_yojson x.value);
      ("key", Some (attribute_key_to_yojson x.key));
    ]

let user_attribute_list_to_yojson tree = list_to_yojson attribute_to_yojson tree
let user_attribute_key_list_to_yojson tree = list_to_yojson attribute_key_to_yojson tree
let arn_to_yojson = string_to_yojson
let assessment_target_name_to_yojson = string_to_yojson

let update_assessment_target_request_to_yojson (x : update_assessment_target_request) =
  assoc_to_yojson
    [
      ("resourceGroupArn", option_to_yojson arn_to_yojson x.resource_group_arn);
      ("assessmentTargetName", Some (assessment_target_name_to_yojson x.assessment_target_name));
      ("assessmentTargetArn", Some (arn_to_yojson x.assessment_target_arn));
    ]

let inspector_event_to_yojson (x : inspector_event) =
  match x with
  | OTHER -> `String "OTHER"
  | FINDING_REPORTED -> `String "FINDING_REPORTED"
  | ASSESSMENT_RUN_STATE_CHANGED -> `String "ASSESSMENT_RUN_STATE_CHANGED"
  | ASSESSMENT_RUN_COMPLETED -> `String "ASSESSMENT_RUN_COMPLETED"
  | ASSESSMENT_RUN_STARTED -> `String "ASSESSMENT_RUN_STARTED"
  | Unknown_value v -> `String v

let unsubscribe_from_event_request_to_yojson (x : unsubscribe_from_event_request) =
  assoc_to_yojson
    [
      ("topicArn", Some (arn_to_yojson x.topic_arn));
      ("event", Some (inspector_event_to_yojson x.event));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let uui_d_to_yojson = string_to_yojson
let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson

let timestamp_range_to_yojson (x : timestamp_range) =
  assoc_to_yojson
    [
      ("endDate", option_to_yojson timestamp_to_yojson x.end_date);
      ("beginDate", option_to_yojson timestamp_to_yojson x.begin_date);
    ]

let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("value", option_to_yojson tag_value_to_yojson x.value);
      ("key", Some (tag_key_to_yojson x.key));
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let subscribe_to_event_request_to_yojson (x : subscribe_to_event_request) =
  assoc_to_yojson
    [
      ("topicArn", Some (arn_to_yojson x.topic_arn));
      ("event", Some (inspector_event_to_yojson x.event));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let stop_action_to_yojson (x : stop_action) =
  match x with
  | SKIP_EVALUATION -> `String "SKIP_EVALUATION"
  | START_EVALUATION -> `String "START_EVALUATION"
  | Unknown_value v -> `String v

let stop_assessment_run_request_to_yojson (x : stop_assessment_run_request) =
  assoc_to_yojson
    [
      ("stopAction", option_to_yojson stop_action_to_yojson x.stop_action);
      ("assessmentRunArn", Some (arn_to_yojson x.assessment_run_arn));
    ]

let assessment_run_name_to_yojson = string_to_yojson

let start_assessment_run_request_to_yojson (x : start_assessment_run_request) =
  assoc_to_yojson
    [
      ("assessmentRunName", option_to_yojson assessment_run_name_to_yojson x.assessment_run_name);
      ("assessmentTemplateArn", Some (arn_to_yojson x.assessment_template_arn));
    ]

let agent_id_to_yojson = string_to_yojson

let severity_to_yojson (x : severity) =
  match x with
  | UNDEFINED -> `String "Undefined"
  | INFORMATIONAL -> `String "Informational"
  | HIGH -> `String "High"
  | MEDIUM -> `String "Medium"
  | LOW -> `String "Low"
  | Unknown_value v -> `String v

let severity_list_to_yojson tree = list_to_yojson severity_to_yojson tree

let set_tags_for_resource_request_to_yojson (x : set_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let rule_name_to_yojson = string_to_yojson
let rule_name_list_to_yojson tree = list_to_yojson rule_name_to_yojson tree

let resource_group_tag_to_yojson (x : resource_group_tag) =
  assoc_to_yojson
    [
      ("value", option_to_yojson tag_value_to_yojson x.value);
      ("key", Some (tag_key_to_yojson x.key));
    ]

let resource_group_tags_to_yojson tree = list_to_yojson resource_group_tag_to_yojson tree

let report_type_to_yojson (x : report_type) =
  match x with
  | FULL -> `String "FULL"
  | FINDING -> `String "FINDING"
  | Unknown_value v -> `String v

let report_file_format_to_yojson (x : report_file_format) =
  match x with PDF -> `String "PDF" | HTML -> `String "HTML" | Unknown_value v -> `String v

let add_remove_attributes_finding_arn_list_to_yojson tree = list_to_yojson arn_to_yojson tree

let remove_attributes_from_findings_request_to_yojson (x : remove_attributes_from_findings_request)
    =
  assoc_to_yojson
    [
      ("attributeKeys", Some (user_attribute_key_list_to_yojson x.attribute_keys));
      ("findingArns", Some (add_remove_attributes_finding_arn_list_to_yojson x.finding_arns));
    ]

let register_cross_account_access_role_request_to_yojson
    (x : register_cross_account_access_role_request) =
  assoc_to_yojson [ ("roleArn", Some (arn_to_yojson x.role_arn)) ]

let auto_scaling_group_to_yojson = string_to_yojson

let agent_health_to_yojson (x : agent_health) =
  match x with
  | UNKNOWN -> `String "UNKNOWN"
  | UNHEALTHY -> `String "UNHEALTHY"
  | HEALTHY -> `String "HEALTHY"
  | Unknown_value v -> `String v

let pagination_token_to_yojson = string_to_yojson
let preview_agents_max_results_to_yojson = int_to_yojson

let preview_agents_request_to_yojson (x : preview_agents_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson preview_agents_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("previewAgentsArn", Some (arn_to_yojson x.preview_agents_arn));
    ]

let name_pattern_to_yojson = string_to_yojson

let locale_to_yojson (x : locale) =
  match x with EN_US -> `String "EN_US" | Unknown_value v -> `String v

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (arn_to_yojson x.resource_arn)) ]

let list_max_results_to_yojson = int_to_yojson

let list_rules_packages_request_to_yojson (x : list_rules_packages_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson list_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_parent_arn_list_to_yojson tree = list_to_yojson arn_to_yojson tree
let agent_id_list_to_yojson tree = list_to_yojson agent_id_to_yojson tree
let auto_scaling_group_list_to_yojson tree = list_to_yojson auto_scaling_group_to_yojson tree
let filter_rules_package_arn_list_to_yojson tree = list_to_yojson arn_to_yojson tree
let attribute_list_to_yojson tree = list_to_yojson attribute_to_yojson tree

let finding_filter_to_yojson (x : finding_filter) =
  assoc_to_yojson
    [
      ("creationTimeRange", option_to_yojson timestamp_range_to_yojson x.creation_time_range);
      ("userAttributes", option_to_yojson attribute_list_to_yojson x.user_attributes);
      ("attributes", option_to_yojson attribute_list_to_yojson x.attributes);
      ( "rulesPackageArns",
        option_to_yojson filter_rules_package_arn_list_to_yojson x.rules_package_arns );
      ("severities", option_to_yojson severity_list_to_yojson x.severities);
      ("ruleNames", option_to_yojson rule_name_list_to_yojson x.rule_names);
      ("autoScalingGroups", option_to_yojson auto_scaling_group_list_to_yojson x.auto_scaling_groups);
      ("agentIds", option_to_yojson agent_id_list_to_yojson x.agent_ids);
    ]

let list_findings_request_to_yojson (x : list_findings_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson list_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("filter", option_to_yojson finding_filter_to_yojson x.filter);
      ("assessmentRunArns", option_to_yojson list_parent_arn_list_to_yojson x.assessment_run_arns);
    ]

let list_exclusions_request_to_yojson (x : list_exclusions_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson list_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("assessmentRunArn", Some (arn_to_yojson x.assessment_run_arn));
    ]

let list_event_subscriptions_max_results_to_yojson = int_to_yojson

let list_event_subscriptions_request_to_yojson (x : list_event_subscriptions_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson list_event_subscriptions_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("resourceArn", option_to_yojson arn_to_yojson x.resource_arn);
    ]

let assessment_run_duration_to_yojson = int_to_yojson

let duration_range_to_yojson (x : duration_range) =
  assoc_to_yojson
    [
      ("maxSeconds", option_to_yojson assessment_run_duration_to_yojson x.max_seconds);
      ("minSeconds", option_to_yojson assessment_run_duration_to_yojson x.min_seconds);
    ]

let assessment_template_filter_to_yojson (x : assessment_template_filter) =
  assoc_to_yojson
    [
      ( "rulesPackageArns",
        option_to_yojson filter_rules_package_arn_list_to_yojson x.rules_package_arns );
      ("durationRange", option_to_yojson duration_range_to_yojson x.duration_range);
      ("namePattern", option_to_yojson name_pattern_to_yojson x.name_pattern);
    ]

let list_assessment_templates_request_to_yojson (x : list_assessment_templates_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson list_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("filter", option_to_yojson assessment_template_filter_to_yojson x.filter);
      ( "assessmentTargetArns",
        option_to_yojson list_parent_arn_list_to_yojson x.assessment_target_arns );
    ]

let assessment_target_filter_to_yojson (x : assessment_target_filter) =
  assoc_to_yojson
    [
      ( "assessmentTargetNamePattern",
        option_to_yojson name_pattern_to_yojson x.assessment_target_name_pattern );
    ]

let list_assessment_targets_request_to_yojson (x : list_assessment_targets_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson list_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("filter", option_to_yojson assessment_target_filter_to_yojson x.filter);
    ]

let assessment_run_state_to_yojson (x : assessment_run_state) =
  match x with
  | CANCELED -> `String "CANCELED"
  | COMPLETED_WITH_ERRORS -> `String "COMPLETED_WITH_ERRORS"
  | COMPLETED -> `String "COMPLETED"
  | ERROR -> `String "ERROR"
  | FAILED -> `String "FAILED"
  | EVALUATING_RULES -> `String "EVALUATING_RULES"
  | START_EVALUATING_RULES_PENDING -> `String "START_EVALUATING_RULES_PENDING"
  | DATA_COLLECTED -> `String "DATA_COLLECTED"
  | STOP_DATA_COLLECTION_PENDING -> `String "STOP_DATA_COLLECTION_PENDING"
  | COLLECTING_DATA -> `String "COLLECTING_DATA"
  | START_DATA_COLLECTION_IN_PROGRESS -> `String "START_DATA_COLLECTION_IN_PROGRESS"
  | START_DATA_COLLECTION_PENDING -> `String "START_DATA_COLLECTION_PENDING"
  | CREATED -> `String "CREATED"
  | Unknown_value v -> `String v

let assessment_run_state_list_to_yojson tree = list_to_yojson assessment_run_state_to_yojson tree

let assessment_run_filter_to_yojson (x : assessment_run_filter) =
  assoc_to_yojson
    [
      ("stateChangeTimeRange", option_to_yojson timestamp_range_to_yojson x.state_change_time_range);
      ("completionTimeRange", option_to_yojson timestamp_range_to_yojson x.completion_time_range);
      ("startTimeRange", option_to_yojson timestamp_range_to_yojson x.start_time_range);
      ( "rulesPackageArns",
        option_to_yojson filter_rules_package_arn_list_to_yojson x.rules_package_arns );
      ("durationRange", option_to_yojson duration_range_to_yojson x.duration_range);
      ("states", option_to_yojson assessment_run_state_list_to_yojson x.states);
      ("namePattern", option_to_yojson name_pattern_to_yojson x.name_pattern);
    ]

let list_assessment_runs_request_to_yojson (x : list_assessment_runs_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson list_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("filter", option_to_yojson assessment_run_filter_to_yojson x.filter);
      ( "assessmentTemplateArns",
        option_to_yojson list_parent_arn_list_to_yojson x.assessment_template_arns );
    ]

let agent_health_code_to_yojson (x : agent_health_code) =
  match x with
  | UNKNOWN -> `String "UNKNOWN"
  | THROTTLED -> `String "THROTTLED"
  | UNHEALTHY -> `String "UNHEALTHY"
  | SHUTDOWN -> `String "SHUTDOWN"
  | RUNNING -> `String "RUNNING"
  | IDLE -> `String "IDLE"
  | Unknown_value v -> `String v

let agent_health_list_to_yojson tree = list_to_yojson agent_health_to_yojson tree
let agent_health_code_list_to_yojson tree = list_to_yojson agent_health_code_to_yojson tree

let agent_filter_to_yojson (x : agent_filter) =
  assoc_to_yojson
    [
      ("agentHealthCodes", Some (agent_health_code_list_to_yojson x.agent_health_codes));
      ("agentHealths", Some (agent_health_list_to_yojson x.agent_healths));
    ]

let list_assessment_run_agents_request_to_yojson (x : list_assessment_run_agents_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson list_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("filter", option_to_yojson agent_filter_to_yojson x.filter);
      ("assessmentRunArn", Some (arn_to_yojson x.assessment_run_arn));
    ]

let get_telemetry_metadata_request_to_yojson (x : get_telemetry_metadata_request) =
  assoc_to_yojson [ ("assessmentRunArn", Some (arn_to_yojson x.assessment_run_arn)) ]

let get_exclusions_preview_request_to_yojson (x : get_exclusions_preview_request) =
  assoc_to_yojson
    [
      ("locale", option_to_yojson locale_to_yojson x.locale);
      ("maxResults", option_to_yojson list_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("previewToken", Some (uui_d_to_yojson x.preview_token));
      ("assessmentTemplateArn", Some (arn_to_yojson x.assessment_template_arn));
    ]

let get_assessment_report_request_to_yojson (x : get_assessment_report_request) =
  assoc_to_yojson
    [
      ("reportType", Some (report_type_to_yojson x.report_type));
      ("reportFileFormat", Some (report_file_format_to_yojson x.report_file_format));
      ("assessmentRunArn", Some (arn_to_yojson x.assessment_run_arn));
    ]

let batch_describe_arn_list_to_yojson tree = list_to_yojson arn_to_yojson tree

let describe_rules_packages_request_to_yojson (x : describe_rules_packages_request) =
  assoc_to_yojson
    [
      ("locale", option_to_yojson locale_to_yojson x.locale);
      ("rulesPackageArns", Some (batch_describe_arn_list_to_yojson x.rules_package_arns));
    ]

let describe_resource_groups_request_to_yojson (x : describe_resource_groups_request) =
  assoc_to_yojson
    [ ("resourceGroupArns", Some (batch_describe_arn_list_to_yojson x.resource_group_arns)) ]

let describe_findings_request_to_yojson (x : describe_findings_request) =
  assoc_to_yojson
    [
      ("locale", option_to_yojson locale_to_yojson x.locale);
      ("findingArns", Some (batch_describe_arn_list_to_yojson x.finding_arns));
    ]

let batch_describe_exclusions_arn_list_to_yojson tree = list_to_yojson arn_to_yojson tree

let describe_exclusions_request_to_yojson (x : describe_exclusions_request) =
  assoc_to_yojson
    [
      ("locale", option_to_yojson locale_to_yojson x.locale);
      ("exclusionArns", Some (batch_describe_exclusions_arn_list_to_yojson x.exclusion_arns));
    ]

let assessment_template_name_to_yojson = string_to_yojson
let assessment_template_rules_package_arn_list_to_yojson tree = list_to_yojson arn_to_yojson tree

let describe_assessment_templates_request_to_yojson (x : describe_assessment_templates_request) =
  assoc_to_yojson
    [
      ("assessmentTemplateArns", Some (batch_describe_arn_list_to_yojson x.assessment_template_arns));
    ]

let describe_assessment_targets_request_to_yojson (x : describe_assessment_targets_request) =
  assoc_to_yojson
    [ ("assessmentTargetArns", Some (batch_describe_arn_list_to_yojson x.assessment_target_arns)) ]

let describe_assessment_runs_request_to_yojson (x : describe_assessment_runs_request) =
  assoc_to_yojson
    [ ("assessmentRunArns", Some (batch_describe_arn_list_to_yojson x.assessment_run_arns)) ]

let delete_assessment_template_request_to_yojson (x : delete_assessment_template_request) =
  assoc_to_yojson [ ("assessmentTemplateArn", Some (arn_to_yojson x.assessment_template_arn)) ]

let delete_assessment_target_request_to_yojson (x : delete_assessment_target_request) =
  assoc_to_yojson [ ("assessmentTargetArn", Some (arn_to_yojson x.assessment_target_arn)) ]

let delete_assessment_run_request_to_yojson (x : delete_assessment_run_request) =
  assoc_to_yojson [ ("assessmentRunArn", Some (arn_to_yojson x.assessment_run_arn)) ]

let create_resource_group_request_to_yojson (x : create_resource_group_request) =
  assoc_to_yojson
    [ ("resourceGroupTags", Some (resource_group_tags_to_yojson x.resource_group_tags)) ]

let create_exclusions_preview_request_to_yojson (x : create_exclusions_preview_request) =
  assoc_to_yojson [ ("assessmentTemplateArn", Some (arn_to_yojson x.assessment_template_arn)) ]

let create_assessment_template_request_to_yojson (x : create_assessment_template_request) =
  assoc_to_yojson
    [
      ( "userAttributesForFindings",
        option_to_yojson user_attribute_list_to_yojson x.user_attributes_for_findings );
      ( "rulesPackageArns",
        Some (assessment_template_rules_package_arn_list_to_yojson x.rules_package_arns) );
      ("durationInSeconds", Some (assessment_run_duration_to_yojson x.duration_in_seconds));
      ( "assessmentTemplateName",
        Some (assessment_template_name_to_yojson x.assessment_template_name) );
      ("assessmentTargetArn", Some (arn_to_yojson x.assessment_target_arn));
    ]

let create_assessment_target_request_to_yojson (x : create_assessment_target_request) =
  assoc_to_yojson
    [
      ("resourceGroupArn", option_to_yojson arn_to_yojson x.resource_group_arn);
      ("assessmentTargetName", Some (assessment_target_name_to_yojson x.assessment_target_name));
    ]

let add_attributes_to_findings_request_to_yojson (x : add_attributes_to_findings_request) =
  assoc_to_yojson
    [
      ("attributes", Some (user_attribute_list_to_yojson x.attributes));
      ("findingArns", Some (add_remove_attributes_finding_arn_list_to_yojson x.finding_arns));
    ]
