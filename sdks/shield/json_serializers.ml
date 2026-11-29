open Smaws_Lib.Json.SerializeHelpers
open Types

let auto_renew_to_yojson (x : auto_renew) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let update_subscription_request_to_yojson (x : update_subscription_request) =
  assoc_to_yojson [ ("AutoRenew", option_to_yojson auto_renew_to_yojson x.auto_renew) ]

let protection_group_id_to_yojson = string_to_yojson

let protection_group_aggregation_to_yojson (x : protection_group_aggregation) =
  match x with
  | MAX -> `String "MAX"
  | MEAN -> `String "MEAN"
  | SUM -> `String "SUM"
  | Unknown_value v -> `String v

let protection_group_pattern_to_yojson (x : protection_group_pattern) =
  match x with
  | BY_RESOURCE_TYPE -> `String "BY_RESOURCE_TYPE"
  | ARBITRARY -> `String "ARBITRARY"
  | ALL -> `String "ALL"
  | Unknown_value v -> `String v

let protected_resource_type_to_yojson (x : protected_resource_type) =
  match x with
  | GLOBAL_ACCELERATOR -> `String "GLOBAL_ACCELERATOR"
  | APPLICATION_LOAD_BALANCER -> `String "APPLICATION_LOAD_BALANCER"
  | CLASSIC_LOAD_BALANCER -> `String "CLASSIC_LOAD_BALANCER"
  | ELASTIC_IP_ALLOCATION -> `String "ELASTIC_IP_ALLOCATION"
  | ROUTE_53_HOSTED_ZONE -> `String "ROUTE_53_HOSTED_ZONE"
  | CLOUDFRONT_DISTRIBUTION -> `String "CLOUDFRONT_DISTRIBUTION"
  | Unknown_value v -> `String v

let resource_arn_to_yojson = string_to_yojson
let protection_group_members_to_yojson tree = list_to_yojson resource_arn_to_yojson tree

let update_protection_group_request_to_yojson (x : update_protection_group_request) =
  assoc_to_yojson
    [
      ("Members", option_to_yojson protection_group_members_to_yojson x.members);
      ("ResourceType", option_to_yojson protected_resource_type_to_yojson x.resource_type);
      ("Pattern", Some (protection_group_pattern_to_yojson x.pattern));
      ("Aggregation", Some (protection_group_aggregation_to_yojson x.aggregation));
      ("ProtectionGroupId", Some (protection_group_id_to_yojson x.protection_group_id));
    ]

let email_address_to_yojson = string_to_yojson
let phone_number_to_yojson = string_to_yojson
let contact_notes_to_yojson = string_to_yojson

let emergency_contact_to_yojson (x : emergency_contact) =
  assoc_to_yojson
    [
      ("ContactNotes", option_to_yojson contact_notes_to_yojson x.contact_notes);
      ("PhoneNumber", option_to_yojson phone_number_to_yojson x.phone_number);
      ("EmailAddress", Some (email_address_to_yojson x.email_address));
    ]

let emergency_contact_list_to_yojson tree = list_to_yojson emergency_contact_to_yojson tree

let update_emergency_contact_settings_request_to_yojson
    (x : update_emergency_contact_settings_request) =
  assoc_to_yojson
    [
      ( "EmergencyContactList",
        option_to_yojson emergency_contact_list_to_yojson x.emergency_contact_list );
    ]

let block_action_to_yojson = unit_to_yojson
let count_action_to_yojson = unit_to_yojson

let response_action_to_yojson (x : response_action) =
  assoc_to_yojson
    [
      ("Count", option_to_yojson count_action_to_yojson x.count);
      ("Block", option_to_yojson block_action_to_yojson x.block);
    ]

let update_application_layer_automatic_response_request_to_yojson
    (x : update_application_layer_automatic_response_request) =
  assoc_to_yojson
    [
      ("Action", Some (response_action_to_yojson x.action));
      ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceARN", Some (resource_arn_to_yojson x.resource_ar_n));
    ]

let token_to_yojson = string_to_yojson
let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson

let time_range_to_yojson (x : time_range) =
  assoc_to_yojson
    [
      ("ToExclusive", option_to_yojson timestamp_to_yojson x.to_exclusive);
      ("FromInclusive", option_to_yojson timestamp_to_yojson x.from_inclusive);
    ]

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson tag_value_to_yojson x.value);
      ("Key", option_to_yojson tag_key_to_yojson x.key);
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceARN", Some (resource_arn_to_yojson x.resource_ar_n));
    ]

let role_arn_to_yojson = string_to_yojson
let resource_arn_filters_to_yojson tree = list_to_yojson resource_arn_to_yojson tree
let resource_arn_filter_list_to_yojson tree = list_to_yojson resource_arn_to_yojson tree
let protection_id_to_yojson = string_to_yojson
let protection_name_to_yojson = string_to_yojson
let protection_name_filters_to_yojson tree = list_to_yojson protection_name_to_yojson tree

let protection_group_pattern_filters_to_yojson tree =
  list_to_yojson protection_group_pattern_to_yojson tree

let protection_group_id_filters_to_yojson tree = list_to_yojson protection_group_id_to_yojson tree

let protection_group_aggregation_filters_to_yojson tree =
  list_to_yojson protection_group_aggregation_to_yojson tree

let protected_resource_type_filters_to_yojson tree =
  list_to_yojson protected_resource_type_to_yojson tree

let max_results_to_yojson = int_to_yojson
let log_bucket_to_yojson = string_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (resource_arn_to_yojson x.resource_ar_n)) ]

let list_resources_in_protection_group_request_to_yojson
    (x : list_resources_in_protection_group_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("ProtectionGroupId", Some (protection_group_id_to_yojson x.protection_group_id));
    ]

let inclusion_protection_filters_to_yojson (x : inclusion_protection_filters) =
  assoc_to_yojson
    [
      ("ResourceTypes", option_to_yojson protected_resource_type_filters_to_yojson x.resource_types);
      ("ProtectionNames", option_to_yojson protection_name_filters_to_yojson x.protection_names);
      ("ResourceArns", option_to_yojson resource_arn_filters_to_yojson x.resource_arns);
    ]

let list_protections_request_to_yojson (x : list_protections_request) =
  assoc_to_yojson
    [
      ( "InclusionFilters",
        option_to_yojson inclusion_protection_filters_to_yojson x.inclusion_filters );
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
    ]

let inclusion_protection_group_filters_to_yojson (x : inclusion_protection_group_filters) =
  assoc_to_yojson
    [
      ( "Aggregations",
        option_to_yojson protection_group_aggregation_filters_to_yojson x.aggregations );
      ("ResourceTypes", option_to_yojson protected_resource_type_filters_to_yojson x.resource_types);
      ("Patterns", option_to_yojson protection_group_pattern_filters_to_yojson x.patterns);
      ( "ProtectionGroupIds",
        option_to_yojson protection_group_id_filters_to_yojson x.protection_group_ids );
    ]

let list_protection_groups_request_to_yojson (x : list_protection_groups_request) =
  assoc_to_yojson
    [
      ( "InclusionFilters",
        option_to_yojson inclusion_protection_group_filters_to_yojson x.inclusion_filters );
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
    ]

let list_attacks_request_to_yojson (x : list_attacks_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson token_to_yojson x.next_token);
      ("EndTime", option_to_yojson time_range_to_yojson x.end_time);
      ("StartTime", option_to_yojson time_range_to_yojson x.start_time);
      ("ResourceArns", option_to_yojson resource_arn_filter_list_to_yojson x.resource_arns);
    ]

let health_check_arn_to_yojson = string_to_yojson
let get_subscription_state_request_to_yojson = unit_to_yojson
let enable_proactive_engagement_request_to_yojson = unit_to_yojson

let enable_application_layer_automatic_response_request_to_yojson
    (x : enable_application_layer_automatic_response_request) =
  assoc_to_yojson
    [
      ("Action", Some (response_action_to_yojson x.action));
      ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let disassociate_health_check_request_to_yojson (x : disassociate_health_check_request) =
  assoc_to_yojson
    [
      ("HealthCheckArn", Some (health_check_arn_to_yojson x.health_check_arn));
      ("ProtectionId", Some (protection_id_to_yojson x.protection_id));
    ]

let disassociate_drt_role_request_to_yojson = unit_to_yojson

let disassociate_drt_log_bucket_request_to_yojson (x : disassociate_drt_log_bucket_request) =
  assoc_to_yojson [ ("LogBucket", Some (log_bucket_to_yojson x.log_bucket)) ]

let disable_proactive_engagement_request_to_yojson = unit_to_yojson

let disable_application_layer_automatic_response_request_to_yojson
    (x : disable_application_layer_automatic_response_request) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let describe_subscription_request_to_yojson = unit_to_yojson

let describe_protection_request_to_yojson (x : describe_protection_request) =
  assoc_to_yojson
    [
      ("ResourceArn", option_to_yojson resource_arn_to_yojson x.resource_arn);
      ("ProtectionId", option_to_yojson protection_id_to_yojson x.protection_id);
    ]

let describe_protection_group_request_to_yojson (x : describe_protection_group_request) =
  assoc_to_yojson
    [ ("ProtectionGroupId", Some (protection_group_id_to_yojson x.protection_group_id)) ]

let describe_emergency_contact_settings_request_to_yojson = unit_to_yojson
let describe_drt_access_request_to_yojson = unit_to_yojson
let describe_attack_statistics_request_to_yojson = unit_to_yojson
let attack_id_to_yojson = string_to_yojson

let describe_attack_request_to_yojson (x : describe_attack_request) =
  assoc_to_yojson [ ("AttackId", Some (attack_id_to_yojson x.attack_id)) ]

let delete_subscription_request_to_yojson = unit_to_yojson

let delete_protection_request_to_yojson (x : delete_protection_request) =
  assoc_to_yojson [ ("ProtectionId", Some (protection_id_to_yojson x.protection_id)) ]

let delete_protection_group_request_to_yojson (x : delete_protection_group_request) =
  assoc_to_yojson
    [ ("ProtectionGroupId", Some (protection_group_id_to_yojson x.protection_group_id)) ]

let create_subscription_request_to_yojson = unit_to_yojson

let create_protection_request_to_yojson (x : create_protection_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn));
      ("Name", Some (protection_name_to_yojson x.name));
    ]

let create_protection_group_request_to_yojson (x : create_protection_group_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Members", option_to_yojson protection_group_members_to_yojson x.members);
      ("ResourceType", option_to_yojson protected_resource_type_to_yojson x.resource_type);
      ("Pattern", Some (protection_group_pattern_to_yojson x.pattern));
      ("Aggregation", Some (protection_group_aggregation_to_yojson x.aggregation));
      ("ProtectionGroupId", Some (protection_group_id_to_yojson x.protection_group_id));
    ]

let associate_proactive_engagement_details_request_to_yojson
    (x : associate_proactive_engagement_details_request) =
  assoc_to_yojson
    [ ("EmergencyContactList", Some (emergency_contact_list_to_yojson x.emergency_contact_list)) ]

let associate_health_check_request_to_yojson (x : associate_health_check_request) =
  assoc_to_yojson
    [
      ("HealthCheckArn", Some (health_check_arn_to_yojson x.health_check_arn));
      ("ProtectionId", Some (protection_id_to_yojson x.protection_id));
    ]

let associate_drt_role_request_to_yojson (x : associate_drt_role_request) =
  assoc_to_yojson [ ("RoleArn", Some (role_arn_to_yojson x.role_arn)) ]

let associate_drt_log_bucket_request_to_yojson (x : associate_drt_log_bucket_request) =
  assoc_to_yojson [ ("LogBucket", Some (log_bucket_to_yojson x.log_bucket)) ]
