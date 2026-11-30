open Smaws_Lib.Json.SerializeHelpers
open Types

let workload_estimate_usage_max_results_to_yojson = int_to_yojson
let service_code_to_yojson = string_to_yojson
let usage_type_to_yojson = string_to_yojson
let operation_to_yojson = string_to_yojson
let resource_id_to_yojson = string_to_yojson
let account_id_to_yojson = string_to_yojson
let usage_group_to_yojson = string_to_yojson

let bill_interval_to_yojson (x : bill_interval) =
  assoc_to_yojson
    [
      ( "end",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.end_ );
      ( "start",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.start );
    ]

let string_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let expression_filter_to_yojson (x : expression_filter) =
  assoc_to_yojson
    [
      ("values", option_to_yojson string_list_to_yojson x.values);
      ("matchOptions", option_to_yojson string_list_to_yojson x.match_options);
      ("key", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.key);
    ]

let rec expression_to_yojson (x : expression) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson expression_filter_to_yojson x.tags);
      ("dimensions", option_to_yojson expression_filter_to_yojson x.dimensions);
      ("costCategories", option_to_yojson expression_filter_to_yojson x.cost_categories);
      ("not", option_to_yojson expression_to_yojson x.not);
      ("or", option_to_yojson expression_list_to_yojson x.\#or);
      ("and", option_to_yojson expression_list_to_yojson x.and_);
    ]

and expression_list_to_yojson tree = list_to_yojson expression_to_yojson tree

let historical_usage_entity_to_yojson (x : historical_usage_entity) =
  assoc_to_yojson
    [
      ("filterExpression", Some (expression_to_yojson x.filter_expression));
      ("billInterval", Some (bill_interval_to_yojson x.bill_interval));
      ("usageAccountId", Some (account_id_to_yojson x.usage_account_id));
      ( "location",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.location );
      ("operation", Some (operation_to_yojson x.operation));
      ("usageType", Some (usage_type_to_yojson x.usage_type));
      ("serviceCode", Some (service_code_to_yojson x.service_code));
    ]

let batch_update_workload_estimate_usage_entry_to_yojson
    (x : batch_update_workload_estimate_usage_entry) =
  assoc_to_yojson
    [
      ("amount", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.amount);
      ("group", option_to_yojson usage_group_to_yojson x.group);
      ("id", Some (resource_id_to_yojson x.id));
    ]

let batch_update_workload_estimate_usage_entries_to_yojson tree =
  list_to_yojson batch_update_workload_estimate_usage_entry_to_yojson tree

let batch_update_workload_estimate_usage_request_to_yojson
    (x : batch_update_workload_estimate_usage_request) =
  assoc_to_yojson
    [
      ("usage", Some (batch_update_workload_estimate_usage_entries_to_yojson x.usage));
      ("workloadEstimateId", Some (resource_id_to_yojson x.workload_estimate_id));
    ]

let batch_delete_workload_estimate_usage_entries_to_yojson tree =
  list_to_yojson resource_id_to_yojson tree

let batch_delete_workload_estimate_usage_request_to_yojson
    (x : batch_delete_workload_estimate_usage_request) =
  assoc_to_yojson
    [
      ("ids", Some (batch_delete_workload_estimate_usage_entries_to_yojson x.ids));
      ("workloadEstimateId", Some (resource_id_to_yojson x.workload_estimate_id));
    ]

let key_to_yojson = string_to_yojson

let batch_create_workload_estimate_usage_entry_to_yojson
    (x : batch_create_workload_estimate_usage_entry) =
  assoc_to_yojson
    [
      ("historicalUsage", option_to_yojson historical_usage_entity_to_yojson x.historical_usage);
      ("amount", Some (Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.amount));
      ("usageAccountId", Some (account_id_to_yojson x.usage_account_id));
      ("group", option_to_yojson usage_group_to_yojson x.group);
      ("key", Some (key_to_yojson x.key));
      ("operation", Some (operation_to_yojson x.operation));
      ("usageType", Some (usage_type_to_yojson x.usage_type));
      ("serviceCode", Some (service_code_to_yojson x.service_code));
    ]

let batch_create_workload_estimate_usage_entries_to_yojson tree =
  list_to_yojson batch_create_workload_estimate_usage_entry_to_yojson tree

let client_token_to_yojson = string_to_yojson

let batch_create_workload_estimate_usage_request_to_yojson
    (x : batch_create_workload_estimate_usage_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("usage", Some (batch_create_workload_estimate_usage_entries_to_yojson x.usage));
      ("workloadEstimateId", Some (resource_id_to_yojson x.workload_estimate_id));
    ]

let next_page_token_to_yojson = string_to_yojson

let list_usage_filter_name_to_yojson (x : list_usage_filter_name) =
  match x with
  | HISTORICAL_LOCATION -> `String "HISTORICAL_LOCATION"
  | HISTORICAL_OPERATION -> `String "HISTORICAL_OPERATION"
  | HISTORICAL_USAGE_TYPE -> `String "HISTORICAL_USAGE_TYPE"
  | HISTORICAL_SERVICE_CODE -> `String "HISTORICAL_SERVICE_CODE"
  | HISTORICAL_USAGE_ACCOUNT_ID -> `String "HISTORICAL_USAGE_ACCOUNT_ID"
  | USAGE_GROUP -> `String "USAGE_GROUP"
  | LOCATION -> `String "LOCATION"
  | OPERATION -> `String "OPERATION"
  | USAGE_TYPE -> `String "USAGE_TYPE"
  | SERVICE_CODE -> `String "SERVICE_CODE"
  | USAGE_ACCOUNT_ID -> `String "USAGE_ACCOUNT_ID"
  | Unknown_value v -> `String v

let list_usage_filter_values_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let match_option_to_yojson (x : match_option) =
  match x with
  | CONTAINS -> `String "CONTAINS"
  | STARTS_WITH -> `String "STARTS_WITH"
  | EQUALS -> `String "EQUALS"
  | Unknown_value v -> `String v

let list_usage_filter_to_yojson (x : list_usage_filter) =
  assoc_to_yojson
    [
      ("matchOption", option_to_yojson match_option_to_yojson x.match_option);
      ("values", Some (list_usage_filter_values_to_yojson x.values));
      ("name", Some (list_usage_filter_name_to_yojson x.name));
    ]

let list_usage_filters_to_yojson tree = list_to_yojson list_usage_filter_to_yojson tree

let list_workload_estimate_usage_request_to_yojson (x : list_workload_estimate_usage_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson workload_estimate_usage_max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("filters", option_to_yojson list_usage_filters_to_yojson x.filters);
      ("workloadEstimateId", Some (resource_id_to_yojson x.workload_estimate_id));
    ]

let workload_estimate_name_to_yojson = string_to_yojson

let workload_estimate_rate_type_to_yojson (x : workload_estimate_rate_type) =
  match x with
  | AFTER_DISCOUNTS_AND_COMMITMENTS -> `String "AFTER_DISCOUNTS_AND_COMMITMENTS"
  | AFTER_DISCOUNTS -> `String "AFTER_DISCOUNTS"
  | BEFORE_DISCOUNTS -> `String "BEFORE_DISCOUNTS"
  | Unknown_value v -> `String v

let filter_timestamp_to_yojson (x : filter_timestamp) =
  assoc_to_yojson
    [
      ( "beforeTimestamp",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.before_timestamp );
      ( "afterTimestamp",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.after_timestamp );
    ]

let list_workload_estimates_filter_name_to_yojson (x : list_workload_estimates_filter_name) =
  match x with NAME -> `String "NAME" | STATUS -> `String "STATUS" | Unknown_value v -> `String v

let list_workload_estimates_filter_values_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let list_workload_estimates_filter_to_yojson (x : list_workload_estimates_filter) =
  assoc_to_yojson
    [
      ("matchOption", option_to_yojson match_option_to_yojson x.match_option);
      ("values", Some (list_workload_estimates_filter_values_to_yojson x.values));
      ("name", Some (list_workload_estimates_filter_name_to_yojson x.name));
    ]

let list_workload_estimates_filters_to_yojson tree =
  list_to_yojson list_workload_estimates_filter_to_yojson tree

let max_results_to_yojson = int_to_yojson

let list_workload_estimates_request_to_yojson (x : list_workload_estimates_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("filters", option_to_yojson list_workload_estimates_filters_to_yojson x.filters);
      ("expiresAtFilter", option_to_yojson filter_timestamp_to_yojson x.expires_at_filter);
      ("createdAtFilter", option_to_yojson filter_timestamp_to_yojson x.created_at_filter);
    ]

let delete_workload_estimate_request_to_yojson (x : delete_workload_estimate_request) =
  assoc_to_yojson [ ("identifier", Some (resource_id_to_yojson x.identifier)) ]

let update_workload_estimate_request_to_yojson (x : update_workload_estimate_request) =
  assoc_to_yojson
    [
      ( "expiresAt",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.expires_at );
      ("name", option_to_yojson workload_estimate_name_to_yojson x.name);
      ("identifier", Some (resource_id_to_yojson x.identifier));
    ]

let get_workload_estimate_request_to_yojson (x : get_workload_estimate_request) =
  assoc_to_yojson [ ("identifier", Some (resource_id_to_yojson x.identifier)) ]

let resource_tag_value_to_yojson = string_to_yojson
let resource_tag_key_to_yojson = string_to_yojson
let tags_to_yojson tree = map_to_yojson resource_tag_key_to_yojson resource_tag_value_to_yojson tree

let create_workload_estimate_request_to_yojson (x : create_workload_estimate_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ("rateType", option_to_yojson workload_estimate_rate_type_to_yojson x.rate_type);
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("name", Some (workload_estimate_name_to_yojson x.name));
    ]

let uuid_to_yojson = string_to_yojson

let usage_amount_to_yojson (x : usage_amount) =
  assoc_to_yojson
    [
      ("amount", Some (Smaws_Lib.Smithy_api.Json_serializers.double_to_yojson x.amount));
      ( "startHour",
        Some (Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson x.start_hour)
      );
    ]

let usage_amounts_to_yojson tree = list_to_yojson usage_amount_to_yojson tree

let rate_type_to_yojson (x : rate_type) =
  match x with
  | AFTER_DISCOUNTS_AND_COMMITMENTS -> `String "AFTER_DISCOUNTS_AND_COMMITMENTS"
  | AFTER_DISCOUNTS -> `String "AFTER_DISCOUNTS"
  | BEFORE_DISCOUNTS -> `String "BEFORE_DISCOUNTS"
  | Unknown_value v -> `String v

let rate_types_to_yojson tree = list_to_yojson rate_type_to_yojson tree

let update_preferences_request_to_yojson (x : update_preferences_request) =
  assoc_to_yojson
    [
      ( "standaloneAccountRateTypeSelections",
        option_to_yojson rate_types_to_yojson x.standalone_account_rate_type_selections );
      ( "memberAccountRateTypeSelections",
        option_to_yojson rate_types_to_yojson x.member_account_rate_type_selections );
      ( "managementAccountRateTypeSelections",
        option_to_yojson rate_types_to_yojson x.management_account_rate_type_selections );
    ]

let bill_scenario_name_to_yojson = string_to_yojson

let group_sharing_preference_enum_to_yojson (x : group_sharing_preference_enum) =
  match x with
  | RESTRICTED -> `String "RESTRICTED"
  | PRIORITIZED -> `String "PRIORITIZED"
  | OPEN -> `String "OPEN"
  | Unknown_value v -> `String v

let cost_category_arn_to_yojson = string_to_yojson

let update_bill_scenario_request_to_yojson (x : update_bill_scenario_request) =
  assoc_to_yojson
    [
      ( "costCategoryGroupSharingPreferenceArn",
        option_to_yojson cost_category_arn_to_yojson x.cost_category_group_sharing_preference_arn );
      ( "groupSharingPreference",
        option_to_yojson group_sharing_preference_enum_to_yojson x.group_sharing_preference );
      ( "expiresAt",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.expires_at );
      ("name", option_to_yojson bill_scenario_name_to_yojson x.name);
      ("identifier", Some (resource_id_to_yojson x.identifier));
    ]

let bill_estimate_name_to_yojson = string_to_yojson

let update_bill_estimate_request_to_yojson (x : update_bill_estimate_request) =
  assoc_to_yojson
    [
      ( "expiresAt",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.timestamp_epoch_seconds_to_yojson
          x.expires_at );
      ("name", option_to_yojson bill_estimate_name_to_yojson x.name);
      ("identifier", Some (resource_id_to_yojson x.identifier));
    ]

let arn_to_yojson = string_to_yojson
let resource_tag_keys_to_yojson tree = list_to_yojson resource_tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (resource_tag_keys_to_yojson x.tag_keys)); ("arn", Some (arn_to_yojson x.arn));
    ]

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson [ ("tags", Some (tags_to_yojson x.tags)); ("arn", Some (arn_to_yojson x.arn)) ]

let savings_plan_commitment_to_yojson = double_to_yojson
let reserved_instance_instance_count_to_yojson = int_to_yojson

let negate_savings_plan_action_to_yojson (x : negate_savings_plan_action) =
  assoc_to_yojson [ ("savingsPlanId", option_to_yojson uuid_to_yojson x.savings_plan_id) ]

let negate_reserved_instance_action_to_yojson (x : negate_reserved_instance_action) =
  assoc_to_yojson
    [ ("reservedInstancesId", option_to_yojson uuid_to_yojson x.reserved_instances_id) ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("arn", Some (arn_to_yojson x.arn)) ]

let list_bill_scenarios_filter_name_to_yojson (x : list_bill_scenarios_filter_name) =
  match x with
  | COST_CATEGORY_ARN -> `String "COST_CATEGORY_ARN"
  | GROUP_SHARING_PREFERENCE -> `String "GROUP_SHARING_PREFERENCE"
  | NAME -> `String "NAME"
  | STATUS -> `String "STATUS"
  | Unknown_value v -> `String v

let list_bill_scenarios_filter_values_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let list_bill_scenarios_filter_to_yojson (x : list_bill_scenarios_filter) =
  assoc_to_yojson
    [
      ("matchOption", option_to_yojson match_option_to_yojson x.match_option);
      ("values", Some (list_bill_scenarios_filter_values_to_yojson x.values));
      ("name", Some (list_bill_scenarios_filter_name_to_yojson x.name));
    ]

let list_bill_scenarios_filters_to_yojson tree =
  list_to_yojson list_bill_scenarios_filter_to_yojson tree

let list_bill_scenarios_request_to_yojson (x : list_bill_scenarios_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("expiresAtFilter", option_to_yojson filter_timestamp_to_yojson x.expires_at_filter);
      ("createdAtFilter", option_to_yojson filter_timestamp_to_yojson x.created_at_filter);
      ("filters", option_to_yojson list_bill_scenarios_filters_to_yojson x.filters);
    ]

let availability_zone_to_yojson = string_to_yojson

let list_bill_scenario_usage_modifications_request_to_yojson
    (x : list_bill_scenario_usage_modifications_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("filters", option_to_yojson list_usage_filters_to_yojson x.filters);
      ("billScenarioId", Some (resource_id_to_yojson x.bill_scenario_id));
    ]

let add_reserved_instance_action_to_yojson (x : add_reserved_instance_action) =
  assoc_to_yojson
    [
      ("instanceCount", option_to_yojson reserved_instance_instance_count_to_yojson x.instance_count);
      ( "reservedInstancesOfferingId",
        option_to_yojson uuid_to_yojson x.reserved_instances_offering_id );
    ]

let add_savings_plan_action_to_yojson (x : add_savings_plan_action) =
  assoc_to_yojson
    [
      ("commitment", option_to_yojson savings_plan_commitment_to_yojson x.commitment);
      ("savingsPlanOfferingId", option_to_yojson uuid_to_yojson x.savings_plan_offering_id);
    ]

let bill_scenario_commitment_modification_action_to_yojson
    (x : bill_scenario_commitment_modification_action) =
  match x with
  | NegateSavingsPlanAction arg ->
      assoc_to_yojson
        [ ("negateSavingsPlanAction", Some (negate_savings_plan_action_to_yojson arg)) ]
  | NegateReservedInstanceAction arg ->
      assoc_to_yojson
        [ ("negateReservedInstanceAction", Some (negate_reserved_instance_action_to_yojson arg)) ]
  | AddSavingsPlanAction arg ->
      assoc_to_yojson [ ("addSavingsPlanAction", Some (add_savings_plan_action_to_yojson arg)) ]
  | AddReservedInstanceAction arg ->
      assoc_to_yojson
        [ ("addReservedInstanceAction", Some (add_reserved_instance_action_to_yojson arg)) ]
  | Unknown_value _ ->
      Stdlib.invalid_arg
        "bill_scenario_commitment_modification_action: Unknown_value has no value to serialise"

let list_bill_scenario_commitment_modifications_request_to_yojson
    (x : list_bill_scenario_commitment_modifications_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("billScenarioId", Some (resource_id_to_yojson x.bill_scenario_id));
    ]

let list_bill_estimates_filter_name_to_yojson (x : list_bill_estimates_filter_name) =
  match x with NAME -> `String "NAME" | STATUS -> `String "STATUS" | Unknown_value v -> `String v

let list_bill_estimates_filter_values_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let list_bill_estimates_filter_to_yojson (x : list_bill_estimates_filter) =
  assoc_to_yojson
    [
      ("matchOption", option_to_yojson match_option_to_yojson x.match_option);
      ("values", Some (list_bill_estimates_filter_values_to_yojson x.values));
      ("name", Some (list_bill_estimates_filter_name_to_yojson x.name));
    ]

let list_bill_estimates_filters_to_yojson tree =
  list_to_yojson list_bill_estimates_filter_to_yojson tree

let list_bill_estimates_request_to_yojson (x : list_bill_estimates_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("expiresAtFilter", option_to_yojson filter_timestamp_to_yojson x.expires_at_filter);
      ("createdAtFilter", option_to_yojson filter_timestamp_to_yojson x.created_at_filter);
      ("filters", option_to_yojson list_bill_estimates_filters_to_yojson x.filters);
    ]

let list_bill_estimate_line_items_filter_name_to_yojson
    (x : list_bill_estimate_line_items_filter_name) =
  match x with
  | LINE_ITEM_TYPE -> `String "LINE_ITEM_TYPE"
  | LOCATION -> `String "LOCATION"
  | OPERATION -> `String "OPERATION"
  | USAGE_TYPE -> `String "USAGE_TYPE"
  | SERVICE_CODE -> `String "SERVICE_CODE"
  | USAGE_ACCOUNT_ID -> `String "USAGE_ACCOUNT_ID"
  | Unknown_value v -> `String v

let list_bill_estimate_line_items_filter_values_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let list_bill_estimate_line_items_filter_to_yojson (x : list_bill_estimate_line_items_filter) =
  assoc_to_yojson
    [
      ("matchOption", option_to_yojson match_option_to_yojson x.match_option);
      ("values", Some (list_bill_estimate_line_items_filter_values_to_yojson x.values));
      ("name", Some (list_bill_estimate_line_items_filter_name_to_yojson x.name));
    ]

let list_bill_estimate_line_items_filters_to_yojson tree =
  list_to_yojson list_bill_estimate_line_items_filter_to_yojson tree

let list_bill_estimate_line_items_request_to_yojson (x : list_bill_estimate_line_items_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("filters", option_to_yojson list_bill_estimate_line_items_filters_to_yojson x.filters);
      ("billEstimateId", Some (resource_id_to_yojson x.bill_estimate_id));
    ]

let list_bill_estimate_input_usage_modifications_request_to_yojson
    (x : list_bill_estimate_input_usage_modifications_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("filters", option_to_yojson list_usage_filters_to_yojson x.filters);
      ("billEstimateId", Some (resource_id_to_yojson x.bill_estimate_id));
    ]

let list_bill_estimate_input_commitment_modifications_request_to_yojson
    (x : list_bill_estimate_input_commitment_modifications_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("billEstimateId", Some (resource_id_to_yojson x.bill_estimate_id));
    ]

let list_bill_estimate_commitments_request_to_yojson (x : list_bill_estimate_commitments_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_page_token_to_yojson x.next_token);
      ("billEstimateId", Some (resource_id_to_yojson x.bill_estimate_id));
    ]

let get_preferences_request_to_yojson = unit_to_yojson

let get_bill_scenario_request_to_yojson (x : get_bill_scenario_request) =
  assoc_to_yojson [ ("identifier", Some (resource_id_to_yojson x.identifier)) ]

let get_bill_estimate_request_to_yojson (x : get_bill_estimate_request) =
  assoc_to_yojson [ ("identifier", Some (resource_id_to_yojson x.identifier)) ]

let delete_bill_scenario_request_to_yojson (x : delete_bill_scenario_request) =
  assoc_to_yojson [ ("identifier", Some (resource_id_to_yojson x.identifier)) ]

let delete_bill_estimate_request_to_yojson (x : delete_bill_estimate_request) =
  assoc_to_yojson [ ("identifier", Some (resource_id_to_yojson x.identifier)) ]

let create_bill_scenario_request_to_yojson (x : create_bill_scenario_request) =
  assoc_to_yojson
    [
      ( "costCategoryGroupSharingPreferenceArn",
        option_to_yojson cost_category_arn_to_yojson x.cost_category_group_sharing_preference_arn );
      ( "groupSharingPreference",
        option_to_yojson group_sharing_preference_enum_to_yojson x.group_sharing_preference );
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("name", Some (bill_scenario_name_to_yojson x.name));
    ]

let create_bill_estimate_request_to_yojson (x : create_bill_estimate_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tags_to_yojson x.tags);
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("name", Some (bill_estimate_name_to_yojson x.name));
      ("billScenarioId", Some (resource_id_to_yojson x.bill_scenario_id));
    ]

let batch_update_bill_scenario_usage_modification_entry_to_yojson
    (x : batch_update_bill_scenario_usage_modification_entry) =
  assoc_to_yojson
    [
      ("amounts", option_to_yojson usage_amounts_to_yojson x.amounts);
      ("group", option_to_yojson usage_group_to_yojson x.group);
      ("id", Some (resource_id_to_yojson x.id));
    ]

let batch_update_bill_scenario_usage_modification_entries_to_yojson tree =
  list_to_yojson batch_update_bill_scenario_usage_modification_entry_to_yojson tree

let batch_update_bill_scenario_usage_modification_request_to_yojson
    (x : batch_update_bill_scenario_usage_modification_request) =
  assoc_to_yojson
    [
      ( "usageModifications",
        Some (batch_update_bill_scenario_usage_modification_entries_to_yojson x.usage_modifications)
      );
      ("billScenarioId", Some (resource_id_to_yojson x.bill_scenario_id));
    ]

let batch_delete_bill_scenario_usage_modification_entries_to_yojson tree =
  list_to_yojson resource_id_to_yojson tree

let batch_delete_bill_scenario_usage_modification_request_to_yojson
    (x : batch_delete_bill_scenario_usage_modification_request) =
  assoc_to_yojson
    [
      ("ids", Some (batch_delete_bill_scenario_usage_modification_entries_to_yojson x.ids));
      ("billScenarioId", Some (resource_id_to_yojson x.bill_scenario_id));
    ]

let batch_create_bill_scenario_usage_modification_entry_to_yojson
    (x : batch_create_bill_scenario_usage_modification_entry) =
  assoc_to_yojson
    [
      ("historicalUsage", option_to_yojson historical_usage_entity_to_yojson x.historical_usage);
      ("amounts", option_to_yojson usage_amounts_to_yojson x.amounts);
      ("usageAccountId", Some (account_id_to_yojson x.usage_account_id));
      ("group", option_to_yojson usage_group_to_yojson x.group);
      ("key", Some (key_to_yojson x.key));
      ("availabilityZone", option_to_yojson availability_zone_to_yojson x.availability_zone);
      ("operation", Some (operation_to_yojson x.operation));
      ("usageType", Some (usage_type_to_yojson x.usage_type));
      ("serviceCode", Some (service_code_to_yojson x.service_code));
    ]

let batch_create_bill_scenario_usage_modification_entries_to_yojson tree =
  list_to_yojson batch_create_bill_scenario_usage_modification_entry_to_yojson tree

let batch_create_bill_scenario_usage_modification_request_to_yojson
    (x : batch_create_bill_scenario_usage_modification_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "usageModifications",
        Some (batch_create_bill_scenario_usage_modification_entries_to_yojson x.usage_modifications)
      );
      ("billScenarioId", Some (resource_id_to_yojson x.bill_scenario_id));
    ]

let batch_update_bill_scenario_commitment_modification_entry_to_yojson
    (x : batch_update_bill_scenario_commitment_modification_entry) =
  assoc_to_yojson
    [
      ("group", option_to_yojson usage_group_to_yojson x.group);
      ("id", Some (resource_id_to_yojson x.id));
    ]

let batch_update_bill_scenario_commitment_modification_entries_to_yojson tree =
  list_to_yojson batch_update_bill_scenario_commitment_modification_entry_to_yojson tree

let batch_update_bill_scenario_commitment_modification_request_to_yojson
    (x : batch_update_bill_scenario_commitment_modification_request) =
  assoc_to_yojson
    [
      ( "commitmentModifications",
        Some
          (batch_update_bill_scenario_commitment_modification_entries_to_yojson
             x.commitment_modifications) );
      ("billScenarioId", Some (resource_id_to_yojson x.bill_scenario_id));
    ]

let batch_delete_bill_scenario_commitment_modification_entries_to_yojson tree =
  list_to_yojson resource_id_to_yojson tree

let batch_delete_bill_scenario_commitment_modification_request_to_yojson
    (x : batch_delete_bill_scenario_commitment_modification_request) =
  assoc_to_yojson
    [
      ("ids", Some (batch_delete_bill_scenario_commitment_modification_entries_to_yojson x.ids));
      ("billScenarioId", Some (resource_id_to_yojson x.bill_scenario_id));
    ]

let batch_create_bill_scenario_commitment_modification_entry_to_yojson
    (x : batch_create_bill_scenario_commitment_modification_entry) =
  assoc_to_yojson
    [
      ( "commitmentAction",
        Some (bill_scenario_commitment_modification_action_to_yojson x.commitment_action) );
      ("usageAccountId", Some (account_id_to_yojson x.usage_account_id));
      ("group", option_to_yojson usage_group_to_yojson x.group);
      ("key", Some (key_to_yojson x.key));
    ]

let batch_create_bill_scenario_commitment_modification_entries_to_yojson tree =
  list_to_yojson batch_create_bill_scenario_commitment_modification_entry_to_yojson tree

let batch_create_bill_scenario_commitment_modification_request_to_yojson
    (x : batch_create_bill_scenario_commitment_modification_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "commitmentModifications",
        Some
          (batch_create_bill_scenario_commitment_modification_entries_to_yojson
             x.commitment_modifications) );
      ("billScenarioId", Some (resource_id_to_yojson x.bill_scenario_id));
    ]
