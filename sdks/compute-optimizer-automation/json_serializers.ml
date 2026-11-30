open Smaws_Lib.Json.SerializeHelpers
open Types

let enrollment_status_to_yojson (x : enrollment_status) =
  match x with
  | FAILED -> `String "Failed"
  | PENDING -> `String "Pending"
  | INACTIVE -> `String "Inactive"
  | ACTIVE -> `String "Active"
  | Unknown_value v -> `String v

let client_token_to_yojson = string_to_yojson

let update_enrollment_configuration_request_to_yojson (x : update_enrollment_configuration_request)
    =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("status", Some (enrollment_status_to_yojson x.status));
    ]

let rule_arn_to_yojson = string_to_yojson
let rule_name_to_yojson = string_to_yojson

let rule_type_to_yojson (x : rule_type) =
  match x with
  | ACCOUNT_RULE -> `String "AccountRule"
  | ORGANIZATIONAL_RULE -> `String "OrganizationRule"
  | Unknown_value v -> `String v

let rule_apply_order_to_yojson (x : rule_apply_order) =
  match x with
  | AFTER_ACCOUNT_RULES -> `String "AfterAccountRules"
  | BEFORE_ACCOUNT_RULES -> `String "BeforeAccountRules"
  | Unknown_value v -> `String v

let account_id_to_yojson = string_to_yojson
let organization_configuration_account_ids_to_yojson tree = list_to_yojson account_id_to_yojson tree

let organization_configuration_to_yojson (x : organization_configuration) =
  assoc_to_yojson
    [
      ("accountIds", option_to_yojson organization_configuration_account_ids_to_yojson x.account_ids);
      ("ruleApplyOrder", option_to_yojson rule_apply_order_to_yojson x.rule_apply_order);
    ]

let recommended_action_type_to_yojson (x : recommended_action_type) =
  match x with
  | UPGRADE_EBS_VOLUME_TYPE -> `String "UpgradeEbsVolumeType"
  | SNAPSHOT_AND_DELETE_UNATTACHED_EBS_VOLUME -> `String "SnapshotAndDeleteUnattachedEbsVolume"
  | Unknown_value v -> `String v

let recommended_action_type_list_to_yojson tree =
  list_to_yojson recommended_action_type_to_yojson tree

let comparison_operator_to_yojson (x : comparison_operator) =
  match x with
  | NUMERIC_GREATER_THAN_EQUALS_IF_EXISTS -> `String "NumericGreaterThanEqualsIfExists"
  | NUMERIC_GREATER_THAN_IF_EXISTS -> `String "NumericGreaterThanIfExists"
  | NUMERIC_LESS_THAN_EQUALS_IF_EXISTS -> `String "NumericLessThanEqualsIfExists"
  | NUMERIC_LESS_THAN_IF_EXISTS -> `String "NumericLessThanIfExists"
  | NUMERIC_NOT_EQUALS_IF_EXISTS -> `String "NumericNotEqualsIfExists"
  | NUMERIC_EQUALS_IF_EXISTS -> `String "NumericEqualsIfExists"
  | STRING_NOT_LIKE_IF_EXISTS -> `String "StringNotLikeIfExists"
  | STRING_LIKE_IF_EXISTS -> `String "StringLikeIfExists"
  | STRING_NOT_EQUALS_IGNORE_CASE_IF_EXISTS -> `String "StringNotEqualsIgnoreCaseIfExists"
  | STRING_EQUALS_IGNORE_CASE_IF_EXISTS -> `String "StringEqualsIgnoreCaseIfExists"
  | STRING_NOT_EQUALS_IF_EXISTS -> `String "StringNotEqualsIfExists"
  | STRING_EQUALS_IF_EXISTS -> `String "StringEqualsIfExists"
  | NUMERIC_GREATER_THAN_EQUALS -> `String "NumericGreaterThanEquals"
  | NUMERIC_GREATER_THAN -> `String "NumericGreaterThan"
  | NUMERIC_LESS_THAN_EQUALS -> `String "NumericLessThanEquals"
  | NUMERIC_LESS_THAN -> `String "NumericLessThan"
  | NUMERIC_NOT_EQUALS -> `String "NumericNotEquals"
  | NUMERIC_EQUALS -> `String "NumericEquals"
  | STRING_NOT_LIKE -> `String "StringNotLike"
  | STRING_LIKE -> `String "StringLike"
  | STRING_NOT_EQUALS_IGNORE_CASE -> `String "StringNotEqualsIgnoreCase"
  | STRING_EQUALS_IGNORE_CASE -> `String "StringEqualsIgnoreCase"
  | STRING_NOT_EQUALS -> `String "StringNotEquals"
  | STRING_EQUALS -> `String "StringEquals"
  | Unknown_value v -> `String v

let string_criteria_value_to_yojson = string_to_yojson
let string_criteria_values_to_yojson tree = list_to_yojson string_criteria_value_to_yojson tree

let string_criteria_condition_to_yojson (x : string_criteria_condition) =
  assoc_to_yojson
    [
      ("values", option_to_yojson string_criteria_values_to_yojson x.values);
      ("comparison", option_to_yojson comparison_operator_to_yojson x.comparison);
    ]

let string_criteria_condition_list_to_yojson tree =
  list_to_yojson string_criteria_condition_to_yojson tree

let integer_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson tree

let integer_criteria_condition_to_yojson (x : integer_criteria_condition) =
  assoc_to_yojson
    [
      ("values", option_to_yojson integer_list_to_yojson x.values);
      ("comparison", option_to_yojson comparison_operator_to_yojson x.comparison);
    ]

let integer_criteria_condition_list_to_yojson tree =
  list_to_yojson integer_criteria_condition_to_yojson tree

let double_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson tree

let double_criteria_condition_to_yojson (x : double_criteria_condition) =
  assoc_to_yojson
    [
      ("values", option_to_yojson double_list_to_yojson x.values);
      ("comparison", option_to_yojson comparison_operator_to_yojson x.comparison);
    ]

let double_criteria_condition_list_to_yojson tree =
  list_to_yojson double_criteria_condition_to_yojson tree

let resource_tags_criteria_condition_to_yojson (x : resource_tags_criteria_condition) =
  assoc_to_yojson
    [
      ("values", option_to_yojson string_criteria_values_to_yojson x.values);
      ("key", option_to_yojson string_criteria_value_to_yojson x.key);
      ("comparison", option_to_yojson comparison_operator_to_yojson x.comparison);
    ]

let resource_tags_criteria_condition_list_to_yojson tree =
  list_to_yojson resource_tags_criteria_condition_to_yojson tree

let criteria_to_yojson (x : criteria) =
  assoc_to_yojson
    [
      ("restartNeeded", option_to_yojson string_criteria_condition_list_to_yojson x.restart_needed);
      ( "lookBackPeriodInDays",
        option_to_yojson integer_criteria_condition_list_to_yojson x.look_back_period_in_days );
      ( "resourceTag",
        option_to_yojson resource_tags_criteria_condition_list_to_yojson x.resource_tag );
      ( "estimatedMonthlySavings",
        option_to_yojson double_criteria_condition_list_to_yojson x.estimated_monthly_savings );
      ( "ebsVolumeSizeInGib",
        option_to_yojson integer_criteria_condition_list_to_yojson x.ebs_volume_size_in_gib );
      ("ebsVolumeType", option_to_yojson string_criteria_condition_list_to_yojson x.ebs_volume_type);
      ("resourceArn", option_to_yojson string_criteria_condition_list_to_yojson x.resource_arn);
      ("region", option_to_yojson string_criteria_condition_list_to_yojson x.region);
    ]

let schedule_to_yojson (x : schedule) =
  assoc_to_yojson
    [
      ( "executionWindowInMinutes",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.execution_window_in_minutes );
      ( "scheduleExpressionTimezone",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.schedule_expression_timezone );
      ( "scheduleExpression",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.schedule_expression );
    ]

let rule_status_to_yojson (x : rule_status) =
  match x with
  | INACTIVE -> `String "Inactive"
  | ACTIVE -> `String "Active"
  | Unknown_value v -> `String v

let rule_description_to_yojson = string_to_yojson

let update_automation_rule_request_to_yojson (x : update_automation_rule_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("status", option_to_yojson rule_status_to_yojson x.status);
      ("schedule", option_to_yojson schedule_to_yojson x.schedule);
      ("criteria", option_to_yojson criteria_to_yojson x.criteria);
      ( "recommendedActionTypes",
        option_to_yojson recommended_action_type_list_to_yojson x.recommended_action_types );
      ( "priority",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.priority );
      ( "organizationConfiguration",
        option_to_yojson organization_configuration_to_yojson x.organization_configuration );
      ("ruleType", option_to_yojson rule_type_to_yojson x.rule_type);
      ("description", option_to_yojson rule_description_to_yojson x.description);
      ("name", option_to_yojson rule_name_to_yojson x.name);
      ("ruleRevision", Some (Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.rule_revision));
      ("ruleArn", Some (rule_arn_to_yojson x.rule_arn));
    ]

let tag_key_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ruleRevision", Some (Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.rule_revision));
      ("resourceArn", Some (rule_arn_to_yojson x.resource_arn));
    ]

let tag_value_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("value", Some (tag_value_to_yojson x.value)); ("key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("tags", Some (tag_list_to_yojson x.tags));
      ("ruleRevision", Some (Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.rule_revision));
      ("resourceArn", Some (rule_arn_to_yojson x.resource_arn));
    ]

let recommended_action_id_to_yojson = string_to_yojson
let event_id_to_yojson = string_to_yojson

let start_automation_event_request_to_yojson (x : start_automation_event_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("recommendedActionId", Some (recommended_action_id_to_yojson x.recommended_action_id));
    ]

let rollback_automation_event_request_to_yojson (x : rollback_automation_event_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("eventId", Some (event_id_to_yojson x.event_id));
    ]

let recommended_action_filter_name_to_yojson (x : recommended_action_filter_name) =
  match x with
  | RESOURCE_TYPE -> `String "ResourceType"
  | RECOMMENDED_ACTION_TYPE -> `String "RecommendedActionType"
  | RESOURCE_ID -> `String "ResourceId"
  | LOOK_BACK_PERIOD_IN_DAYS -> `String "LookBackPeriodInDays"
  | CURRENT_RESOURCE_DETAILS_EBS_VOLUME_TYPE -> `String "CurrentResourceDetailsEbsVolumeType"
  | RESOURCE_TAGS_KEY -> `String "ResourceTagsKey"
  | RESOURCE_TAGS_VALUE -> `String "ResourceTagsValue"
  | ACCOUNT_ID -> `String "AccountId"
  | RESTART_NEEDED -> `String "RestartNeeded"
  | Unknown_value v -> `String v

let filter_value_to_yojson = string_to_yojson
let filter_values_to_yojson tree = list_to_yojson filter_value_to_yojson tree

let recommended_action_filter_to_yojson (x : recommended_action_filter) =
  assoc_to_yojson
    [
      ("values", Some (filter_values_to_yojson x.values));
      ("name", Some (recommended_action_filter_name_to_yojson x.name));
    ]

let recommended_action_filter_list_to_yojson tree =
  list_to_yojson recommended_action_filter_to_yojson tree

let organization_scope_to_yojson (x : organization_scope) =
  assoc_to_yojson
    [
      ("accountIds", option_to_yojson organization_configuration_account_ids_to_yojson x.account_ids);
    ]

let next_token_to_yojson = string_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (rule_arn_to_yojson x.resource_arn)) ]

let list_recommended_actions_request_to_yojson (x : list_recommended_actions_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("filters", option_to_yojson recommended_action_filter_list_to_yojson x.filters);
    ]

let list_recommended_action_summaries_request_to_yojson
    (x : list_recommended_action_summaries_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("filters", option_to_yojson recommended_action_filter_list_to_yojson x.filters);
    ]

let automation_rule_filter_name_to_yojson (x : automation_rule_filter_name) =
  match x with
  | NAME -> `String "Name"
  | RECOMMENDED_ACTION_TYPE -> `String "RecommendedActionType"
  | STATUS -> `String "Status"
  | RULE_TYPE -> `String "RuleType"
  | ORGANIZATION_CONFIGURATION_RULE_APPLY_ORDER -> `String "OrganizationConfigurationRuleApplyOrder"
  | ACCOUNT_ID -> `String "AccountId"
  | Unknown_value v -> `String v

let filter_to_yojson (x : filter) =
  assoc_to_yojson
    [
      ("values", Some (filter_values_to_yojson x.values));
      ("name", Some (automation_rule_filter_name_to_yojson x.name));
    ]

let filter_list_to_yojson tree = list_to_yojson filter_to_yojson tree

let list_automation_rules_request_to_yojson (x : list_automation_rules_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("filters", option_to_yojson filter_list_to_yojson x.filters);
    ]

let list_automation_rule_preview_summaries_request_to_yojson
    (x : list_automation_rule_preview_summaries_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("criteria", option_to_yojson criteria_to_yojson x.criteria);
      ( "recommendedActionTypes",
        Some (recommended_action_type_list_to_yojson x.recommended_action_types) );
      ("organizationScope", option_to_yojson organization_scope_to_yojson x.organization_scope);
      ("ruleType", Some (rule_type_to_yojson x.rule_type));
    ]

let list_automation_rule_preview_request_to_yojson (x : list_automation_rule_preview_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("criteria", option_to_yojson criteria_to_yojson x.criteria);
      ( "recommendedActionTypes",
        Some (recommended_action_type_list_to_yojson x.recommended_action_types) );
      ("organizationScope", option_to_yojson organization_scope_to_yojson x.organization_scope);
      ("ruleType", Some (rule_type_to_yojson x.rule_type));
    ]

let automation_event_filter_name_to_yojson (x : automation_event_filter_name) =
  match x with
  | ACCOUNT_ID -> `String "AccountId"
  | RESOURCE_TYPE -> `String "ResourceType"
  | EVENT_TYPE -> `String "EventType"
  | EVENT_STATUS -> `String "EventStatus"
  | Unknown_value v -> `String v

let automation_event_filter_to_yojson (x : automation_event_filter) =
  assoc_to_yojson
    [
      ("values", Some (filter_values_to_yojson x.values));
      ("name", Some (automation_event_filter_name_to_yojson x.name));
    ]

let automation_event_filter_list_to_yojson tree =
  list_to_yojson automation_event_filter_to_yojson tree

let list_automation_events_request_to_yojson (x : list_automation_events_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "endTimeExclusive",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.end_time_exclusive );
      ( "startTimeInclusive",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.start_time_inclusive );
      ("filters", option_to_yojson automation_event_filter_list_to_yojson x.filters);
    ]

let list_automation_event_summaries_request_to_yojson (x : list_automation_event_summaries_request)
    =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ( "endDateExclusive",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.end_date_exclusive );
      ( "startDateInclusive",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.start_date_inclusive );
      ("filters", option_to_yojson automation_event_filter_list_to_yojson x.filters);
    ]

let list_automation_event_steps_request_to_yojson (x : list_automation_event_steps_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
      ("eventId", Some (event_id_to_yojson x.event_id));
    ]

let list_accounts_request_to_yojson (x : list_accounts_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "maxResults",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_results );
    ]

let get_enrollment_configuration_request_to_yojson = unit_to_yojson

let get_automation_rule_request_to_yojson (x : get_automation_rule_request) =
  assoc_to_yojson [ ("ruleArn", Some (rule_arn_to_yojson x.rule_arn)) ]

let get_automation_event_request_to_yojson (x : get_automation_event_request) =
  assoc_to_yojson [ ("eventId", Some (event_id_to_yojson x.event_id)) ]

let account_id_list_to_yojson tree = list_to_yojson account_id_to_yojson tree

let disassociate_accounts_request_to_yojson (x : disassociate_accounts_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("accountIds", Some (account_id_list_to_yojson x.account_ids));
    ]

let delete_automation_rule_request_to_yojson (x : delete_automation_rule_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("ruleRevision", Some (Smaws_Lib.Smithy_api.Json_serializers.long_to_yojson x.rule_revision));
      ("ruleArn", Some (rule_arn_to_yojson x.rule_arn));
    ]

let create_automation_rule_request_to_yojson (x : create_automation_rule_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("status", Some (rule_status_to_yojson x.status));
      ("schedule", Some (schedule_to_yojson x.schedule));
      ("criteria", option_to_yojson criteria_to_yojson x.criteria);
      ( "recommendedActionTypes",
        Some (recommended_action_type_list_to_yojson x.recommended_action_types) );
      ( "priority",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.priority );
      ( "organizationConfiguration",
        option_to_yojson organization_configuration_to_yojson x.organization_configuration );
      ("ruleType", Some (rule_type_to_yojson x.rule_type));
      ("description", option_to_yojson rule_description_to_yojson x.description);
      ("name", Some (rule_name_to_yojson x.name));
    ]

let associate_accounts_request_to_yojson (x : associate_accounts_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("accountIds", Some (account_id_list_to_yojson x.account_ids));
    ]
