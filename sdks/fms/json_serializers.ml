open Smaws_Lib.Json.SerializeHelpers
open Types

let resource_arn_to_yojson = string_to_yojson
let length_bounded_string_to_yojson = string_to_yojson
let policy_id_to_yojson = string_to_yojson
let aws_account_id_to_yojson = string_to_yojson
let resource_id_to_yojson = string_to_yojson
let resource_type_to_yojson = string_to_yojson
let ip_port_number_to_yojson = long_to_yojson
let boolean__to_yojson = bool_to_yojson
let integer_object_to_yojson = int_to_yojson

let network_acl_icmp_type_code_to_yojson (x : network_acl_icmp_type_code) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson integer_object_to_yojson x.type_);
      ("Code", option_to_yojson integer_object_to_yojson x.code);
    ]

let ip_port_number_integer_to_yojson = int_to_yojson

let network_acl_port_range_to_yojson (x : network_acl_port_range) =
  assoc_to_yojson
    [
      ("To", option_to_yojson ip_port_number_integer_to_yojson x.to_);
      ("From", option_to_yojson ip_port_number_integer_to_yojson x.from_);
    ]

let length_bounded_non_empty_string_to_yojson = string_to_yojson

let network_acl_rule_action_to_yojson (x : network_acl_rule_action) =
  match x with DENY -> `String "deny" | ALLOW -> `String "allow" | Unknown_value v -> `String v

let boolean_object_to_yojson = bool_to_yojson

let network_acl_entry_to_yojson (x : network_acl_entry) =
  assoc_to_yojson
    [
      ("Egress", Some (boolean_object_to_yojson x.egress));
      ("RuleAction", Some (network_acl_rule_action_to_yojson x.rule_action));
      ("Ipv6CidrBlock", option_to_yojson length_bounded_non_empty_string_to_yojson x.ipv6_cidr_block);
      ("CidrBlock", option_to_yojson length_bounded_non_empty_string_to_yojson x.cidr_block);
      ("PortRange", option_to_yojson network_acl_port_range_to_yojson x.port_range);
      ("Protocol", Some (length_bounded_string_to_yojson x.protocol));
      ("IcmpTypeCode", option_to_yojson network_acl_icmp_type_code_to_yojson x.icmp_type_code);
    ]

let managed_service_data_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree
let update_token_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let time_stamp_to_yojson = timestamp_epoch_seconds_to_yojson

let firewall_deployment_model_to_yojson (x : firewall_deployment_model) =
  match x with
  | DISTRIBUTED -> `String "DISTRIBUTED"
  | CENTRALIZED -> `String "CENTRALIZED"
  | Unknown_value v -> `String v

let third_party_firewall_policy_to_yojson (x : third_party_firewall_policy) =
  assoc_to_yojson
    [
      ( "FirewallDeploymentModel",
        option_to_yojson firewall_deployment_model_to_yojson x.firewall_deployment_model );
    ]

let third_party_firewall_to_yojson (x : third_party_firewall) =
  match x with
  | FORTIGATE_CLOUD_NATIVE_FIREWALL -> `String "FORTIGATE_CLOUD_NATIVE_FIREWALL"
  | PALO_ALTO_NETWORKS_CLOUD_NGFW -> `String "PALO_ALTO_NETWORKS_CLOUD_NGFW"
  | Unknown_value v -> `String v

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("TagList", Some (tag_list_to_yojson x.tag_list));
      ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let security_service_type_to_yojson (x : security_service_type) =
  match x with
  | NETWORK_ACL_COMMON -> `String "NETWORK_ACL_COMMON"
  | IMPORT_NETWORK_FIREWALL -> `String "IMPORT_NETWORK_FIREWALL"
  | THIRD_PARTY_FIREWALL -> `String "THIRD_PARTY_FIREWALL"
  | DNS_FIREWALL -> `String "DNS_FIREWALL"
  | NETWORK_FIREWALL -> `String "NETWORK_FIREWALL"
  | SECURITY_GROUPS_USAGE_AUDIT -> `String "SECURITY_GROUPS_USAGE_AUDIT"
  | SECURITY_GROUPS_CONTENT_AUDIT -> `String "SECURITY_GROUPS_CONTENT_AUDIT"
  | SECURITY_GROUPS_COMMON -> `String "SECURITY_GROUPS_COMMON"
  | SHIELD_ADVANCED -> `String "SHIELD_ADVANCED"
  | WAFV2 -> `String "WAFV2"
  | WAF -> `String "WAF"
  | Unknown_value v -> `String v

let security_service_type_list_to_yojson tree = list_to_yojson security_service_type_to_yojson tree

let network_firewall_policy_to_yojson (x : network_firewall_policy) =
  assoc_to_yojson
    [
      ( "FirewallDeploymentModel",
        option_to_yojson firewall_deployment_model_to_yojson x.firewall_deployment_model );
    ]

let network_acl_entries_to_yojson tree = list_to_yojson network_acl_entry_to_yojson tree

let network_acl_entry_set_to_yojson (x : network_acl_entry_set) =
  assoc_to_yojson
    [
      ( "ForceRemediateForLastEntries",
        Some (boolean_object_to_yojson x.force_remediate_for_last_entries) );
      ("LastEntries", option_to_yojson network_acl_entries_to_yojson x.last_entries);
      ( "ForceRemediateForFirstEntries",
        Some (boolean_object_to_yojson x.force_remediate_for_first_entries) );
      ("FirstEntries", option_to_yojson network_acl_entries_to_yojson x.first_entries);
    ]

let network_acl_common_policy_to_yojson (x : network_acl_common_policy) =
  assoc_to_yojson
    [ ("NetworkAclEntrySet", Some (network_acl_entry_set_to_yojson x.network_acl_entry_set)) ]

let policy_option_to_yojson (x : policy_option) =
  assoc_to_yojson
    [
      ( "NetworkAclCommonPolicy",
        option_to_yojson network_acl_common_policy_to_yojson x.network_acl_common_policy );
      ( "ThirdPartyFirewallPolicy",
        option_to_yojson third_party_firewall_policy_to_yojson x.third_party_firewall_policy );
      ( "NetworkFirewallPolicy",
        option_to_yojson network_firewall_policy_to_yojson x.network_firewall_policy );
    ]

let security_service_policy_data_to_yojson (x : security_service_policy_data) =
  assoc_to_yojson
    [
      ("PolicyOption", option_to_yojson policy_option_to_yojson x.policy_option);
      ("ManagedServiceData", option_to_yojson managed_service_data_to_yojson x.managed_service_data);
      ("Type", Some (security_service_type_to_yojson x.type_));
    ]

let resource_type_list_to_yojson tree = list_to_yojson resource_type_to_yojson tree
let resource_tag_key_to_yojson = string_to_yojson
let resource_tag_value_to_yojson = string_to_yojson

let resource_tag_to_yojson (x : resource_tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson resource_tag_value_to_yojson x.value);
      ("Key", Some (resource_tag_key_to_yojson x.key));
    ]

let resource_tags_to_yojson tree = list_to_yojson resource_tag_to_yojson tree

let resource_tag_logical_operator_to_yojson (x : resource_tag_logical_operator) =
  match x with OR -> `String "OR" | AND -> `String "AND" | Unknown_value v -> `String v

let base62_id_to_yojson = string_to_yojson
let name_to_yojson = string_to_yojson
let description_to_yojson = string_to_yojson

let resource_set_status_to_yojson (x : resource_set_status) =
  match x with
  | OUT_OF_ADMIN_SCOPE -> `String "OUT_OF_ADMIN_SCOPE"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let resource_set_ids_to_yojson tree = list_to_yojson base62_id_to_yojson tree

let resource_set_to_yojson (x : resource_set) =
  assoc_to_yojson
    [
      ("ResourceSetStatus", option_to_yojson resource_set_status_to_yojson x.resource_set_status);
      ("LastUpdateTime", option_to_yojson time_stamp_to_yojson x.last_update_time);
      ("ResourceTypeList", Some (resource_type_list_to_yojson x.resource_type_list));
      ("UpdateToken", option_to_yojson update_token_to_yojson x.update_token);
      ("Description", option_to_yojson description_to_yojson x.description);
      ("Name", Some (name_to_yojson x.name));
      ("Id", option_to_yojson base62_id_to_yojson x.id);
    ]

let resource_name_to_yojson = string_to_yojson
let identifier_to_yojson = string_to_yojson
let resource_description_to_yojson = string_to_yojson
let aws_region_to_yojson = string_to_yojson
let aws_region_list_to_yojson tree = list_to_yojson aws_region_to_yojson tree

let region_scope_to_yojson (x : region_scope) =
  assoc_to_yojson
    [
      ("AllRegionsEnabled", option_to_yojson boolean__to_yojson x.all_regions_enabled);
      ("Regions", option_to_yojson aws_region_list_to_yojson x.regions);
    ]

let put_resource_set_request_to_yojson (x : put_resource_set_request) =
  assoc_to_yojson
    [
      ("TagList", option_to_yojson tag_list_to_yojson x.tag_list);
      ("ResourceSet", Some (resource_set_to_yojson x.resource_set));
    ]

let list_id_to_yojson = string_to_yojson
let protocol_to_yojson = string_to_yojson
let protocols_list_to_yojson tree = list_to_yojson protocol_to_yojson tree
let previous_list_version_to_yojson = string_to_yojson

let previous_protocols_list_to_yojson tree =
  map_to_yojson previous_list_version_to_yojson protocols_list_to_yojson tree

let protocols_list_data_to_yojson (x : protocols_list_data) =
  assoc_to_yojson
    [
      ( "PreviousProtocolsList",
        option_to_yojson previous_protocols_list_to_yojson x.previous_protocols_list );
      ("ProtocolsList", Some (protocols_list_to_yojson x.protocols_list));
      ("LastUpdateTime", option_to_yojson time_stamp_to_yojson x.last_update_time);
      ("CreateTime", option_to_yojson time_stamp_to_yojson x.create_time);
      ("ListUpdateToken", option_to_yojson update_token_to_yojson x.list_update_token);
      ("ListName", Some (resource_name_to_yojson x.list_name));
      ("ListId", option_to_yojson list_id_to_yojson x.list_id);
    ]

let put_protocols_list_request_to_yojson (x : put_protocols_list_request) =
  assoc_to_yojson
    [
      ("TagList", option_to_yojson tag_list_to_yojson x.tag_list);
      ("ProtocolsList", Some (protocols_list_data_to_yojson x.protocols_list));
    ]

let policy_update_token_to_yojson = string_to_yojson
let customer_policy_scope_id_to_yojson = string_to_yojson

let customer_policy_scope_id_list_to_yojson tree =
  list_to_yojson customer_policy_scope_id_to_yojson tree

let customer_policy_scope_id_type_to_yojson (x : customer_policy_scope_id_type) =
  match x with
  | ORG_UNIT -> `String "ORG_UNIT"
  | ACCOUNT -> `String "ACCOUNT"
  | Unknown_value v -> `String v

let customer_policy_scope_map_to_yojson tree =
  map_to_yojson customer_policy_scope_id_type_to_yojson customer_policy_scope_id_list_to_yojson tree

let customer_policy_status_to_yojson (x : customer_policy_status) =
  match x with
  | OUT_OF_ADMIN_SCOPE -> `String "OUT_OF_ADMIN_SCOPE"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let policy_to_yojson (x : policy) =
  assoc_to_yojson
    [
      ( "ResourceTagLogicalOperator",
        option_to_yojson resource_tag_logical_operator_to_yojson x.resource_tag_logical_operator );
      ("PolicyStatus", option_to_yojson customer_policy_status_to_yojson x.policy_status);
      ("PolicyDescription", option_to_yojson resource_description_to_yojson x.policy_description);
      ("ResourceSetIds", option_to_yojson resource_set_ids_to_yojson x.resource_set_ids);
      ("ExcludeMap", option_to_yojson customer_policy_scope_map_to_yojson x.exclude_map);
      ("IncludeMap", option_to_yojson customer_policy_scope_map_to_yojson x.include_map);
      ( "DeleteUnusedFMManagedResources",
        option_to_yojson boolean__to_yojson x.delete_unused_fm_managed_resources );
      ("RemediationEnabled", Some (boolean__to_yojson x.remediation_enabled));
      ("ExcludeResourceTags", Some (boolean__to_yojson x.exclude_resource_tags));
      ("ResourceTags", option_to_yojson resource_tags_to_yojson x.resource_tags);
      ("ResourceTypeList", option_to_yojson resource_type_list_to_yojson x.resource_type_list);
      ("ResourceType", Some (resource_type_to_yojson x.resource_type));
      ( "SecurityServicePolicyData",
        Some (security_service_policy_data_to_yojson x.security_service_policy_data) );
      ("PolicyUpdateToken", option_to_yojson policy_update_token_to_yojson x.policy_update_token);
      ("PolicyName", Some (resource_name_to_yojson x.policy_name));
      ("PolicyId", option_to_yojson policy_id_to_yojson x.policy_id);
    ]

let put_policy_request_to_yojson (x : put_policy_request) =
  assoc_to_yojson
    [
      ("TagList", option_to_yojson tag_list_to_yojson x.tag_list);
      ("Policy", Some (policy_to_yojson x.policy));
    ]

let put_notification_channel_request_to_yojson (x : put_notification_channel_request) =
  assoc_to_yojson
    [
      ("SnsRoleName", Some (resource_arn_to_yojson x.sns_role_name));
      ("SnsTopicArn", Some (resource_arn_to_yojson x.sns_topic_arn));
    ]

let app_to_yojson (x : app) =
  assoc_to_yojson
    [
      ("Port", Some (ip_port_number_to_yojson x.port));
      ("Protocol", Some (protocol_to_yojson x.protocol));
      ("AppName", Some (resource_name_to_yojson x.app_name));
    ]

let apps_list_to_yojson tree = list_to_yojson app_to_yojson tree

let previous_apps_list_to_yojson tree =
  map_to_yojson previous_list_version_to_yojson apps_list_to_yojson tree

let apps_list_data_to_yojson (x : apps_list_data) =
  assoc_to_yojson
    [
      ("PreviousAppsList", option_to_yojson previous_apps_list_to_yojson x.previous_apps_list);
      ("AppsList", Some (apps_list_to_yojson x.apps_list));
      ("LastUpdateTime", option_to_yojson time_stamp_to_yojson x.last_update_time);
      ("CreateTime", option_to_yojson time_stamp_to_yojson x.create_time);
      ("ListUpdateToken", option_to_yojson update_token_to_yojson x.list_update_token);
      ("ListName", Some (resource_name_to_yojson x.list_name));
      ("ListId", option_to_yojson list_id_to_yojson x.list_id);
    ]

let put_apps_list_request_to_yojson (x : put_apps_list_request) =
  assoc_to_yojson
    [
      ("TagList", option_to_yojson tag_list_to_yojson x.tag_list);
      ("AppsList", Some (apps_list_data_to_yojson x.apps_list));
    ]

let account_id_list_to_yojson tree = list_to_yojson aws_account_id_to_yojson tree

let account_scope_to_yojson (x : account_scope) =
  assoc_to_yojson
    [
      ("ExcludeSpecifiedAccounts", option_to_yojson boolean__to_yojson x.exclude_specified_accounts);
      ("AllAccountsEnabled", option_to_yojson boolean__to_yojson x.all_accounts_enabled);
      ("Accounts", option_to_yojson account_id_list_to_yojson x.accounts);
    ]

let organizational_unit_id_to_yojson = string_to_yojson

let organizational_unit_id_list_to_yojson tree =
  list_to_yojson organizational_unit_id_to_yojson tree

let organizational_unit_scope_to_yojson (x : organizational_unit_scope) =
  assoc_to_yojson
    [
      ( "ExcludeSpecifiedOrganizationalUnits",
        option_to_yojson boolean__to_yojson x.exclude_specified_organizational_units );
      ( "AllOrganizationalUnitsEnabled",
        option_to_yojson boolean__to_yojson x.all_organizational_units_enabled );
      ( "OrganizationalUnits",
        option_to_yojson organizational_unit_id_list_to_yojson x.organizational_units );
    ]

let policy_type_scope_to_yojson (x : policy_type_scope) =
  assoc_to_yojson
    [
      ("AllPolicyTypesEnabled", option_to_yojson boolean__to_yojson x.all_policy_types_enabled);
      ("PolicyTypes", option_to_yojson security_service_type_list_to_yojson x.policy_types);
    ]

let admin_scope_to_yojson (x : admin_scope) =
  assoc_to_yojson
    [
      ("PolicyTypeScope", option_to_yojson policy_type_scope_to_yojson x.policy_type_scope);
      ("RegionScope", option_to_yojson region_scope_to_yojson x.region_scope);
      ( "OrganizationalUnitScope",
        option_to_yojson organizational_unit_scope_to_yojson x.organizational_unit_scope );
      ("AccountScope", option_to_yojson account_scope_to_yojson x.account_scope);
    ]

let put_admin_account_request_to_yojson (x : put_admin_account_request) =
  assoc_to_yojson
    [
      ("AdminScope", option_to_yojson admin_scope_to_yojson x.admin_scope);
      ("AdminAccount", Some (aws_account_id_to_yojson x.admin_account));
    ]

let pagination_token_to_yojson = string_to_yojson
let pagination_max_results_to_yojson = int_to_yojson

let list_third_party_firewall_firewall_policies_request_to_yojson
    (x : list_third_party_firewall_firewall_policies_request) =
  assoc_to_yojson
    [
      ("MaxResults", Some (pagination_max_results_to_yojson x.max_results));
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("ThirdPartyFirewall", Some (third_party_firewall_to_yojson x.third_party_firewall));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_to_yojson x.resource_arn)) ]

let list_resource_sets_request_to_yojson (x : list_resource_sets_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson pagination_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_resource_set_resources_request_to_yojson (x : list_resource_set_resources_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson pagination_max_results_to_yojson x.max_results);
      ("Identifier", Some (resource_id_to_yojson x.identifier));
    ]

let list_protocols_lists_request_to_yojson (x : list_protocols_lists_request) =
  assoc_to_yojson
    [
      ("MaxResults", Some (pagination_max_results_to_yojson x.max_results));
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("DefaultLists", option_to_yojson boolean__to_yojson x.default_lists);
    ]

let list_policies_request_to_yojson (x : list_policies_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson pagination_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_member_accounts_request_to_yojson (x : list_member_accounts_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson pagination_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let aws_account_id_list_to_yojson tree = list_to_yojson aws_account_id_to_yojson tree

let list_discovered_resources_request_to_yojson (x : list_discovered_resources_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson pagination_max_results_to_yojson x.max_results);
      ("ResourceType", Some (resource_type_to_yojson x.resource_type));
      ("MemberAccountIds", Some (aws_account_id_list_to_yojson x.member_account_ids));
    ]

let list_compliance_status_request_to_yojson (x : list_compliance_status_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson pagination_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("PolicyId", Some (policy_id_to_yojson x.policy_id));
    ]

let list_apps_lists_request_to_yojson (x : list_apps_lists_request) =
  assoc_to_yojson
    [
      ("MaxResults", Some (pagination_max_results_to_yojson x.max_results));
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("DefaultLists", option_to_yojson boolean__to_yojson x.default_lists);
    ]

let list_admins_managing_account_request_to_yojson (x : list_admins_managing_account_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson pagination_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_admin_accounts_for_organization_request_to_yojson
    (x : list_admin_accounts_for_organization_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson pagination_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let identifier_list_to_yojson tree = list_to_yojson identifier_to_yojson tree

let get_violation_details_request_to_yojson (x : get_violation_details_request) =
  assoc_to_yojson
    [
      ("ResourceType", Some (resource_type_to_yojson x.resource_type));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
      ("MemberAccount", Some (aws_account_id_to_yojson x.member_account));
      ("PolicyId", Some (policy_id_to_yojson x.policy_id));
    ]

let get_third_party_firewall_association_status_request_to_yojson
    (x : get_third_party_firewall_association_status_request) =
  assoc_to_yojson
    [ ("ThirdPartyFirewall", Some (third_party_firewall_to_yojson x.third_party_firewall)) ]

let get_resource_set_request_to_yojson (x : get_resource_set_request) =
  assoc_to_yojson [ ("Identifier", Some (base62_id_to_yojson x.identifier)) ]

let get_protocols_list_request_to_yojson (x : get_protocols_list_request) =
  assoc_to_yojson
    [
      ("DefaultList", option_to_yojson boolean__to_yojson x.default_list);
      ("ListId", Some (list_id_to_yojson x.list_id));
    ]

let get_protection_status_request_to_yojson (x : get_protection_status_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson pagination_max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("EndTime", option_to_yojson time_stamp_to_yojson x.end_time);
      ("StartTime", option_to_yojson time_stamp_to_yojson x.start_time);
      ("MemberAccountId", option_to_yojson aws_account_id_to_yojson x.member_account_id);
      ("PolicyId", Some (policy_id_to_yojson x.policy_id));
    ]

let get_policy_request_to_yojson (x : get_policy_request) =
  assoc_to_yojson [ ("PolicyId", Some (policy_id_to_yojson x.policy_id)) ]

let get_notification_channel_request_to_yojson = unit_to_yojson

let get_compliance_detail_request_to_yojson (x : get_compliance_detail_request) =
  assoc_to_yojson
    [
      ("MemberAccount", Some (aws_account_id_to_yojson x.member_account));
      ("PolicyId", Some (policy_id_to_yojson x.policy_id));
    ]

let get_apps_list_request_to_yojson (x : get_apps_list_request) =
  assoc_to_yojson
    [
      ("DefaultList", option_to_yojson boolean__to_yojson x.default_list);
      ("ListId", Some (list_id_to_yojson x.list_id));
    ]

let get_admin_scope_request_to_yojson (x : get_admin_scope_request) =
  assoc_to_yojson [ ("AdminAccount", Some (aws_account_id_to_yojson x.admin_account)) ]

let get_admin_account_request_to_yojson = unit_to_yojson

let disassociate_third_party_firewall_request_to_yojson
    (x : disassociate_third_party_firewall_request) =
  assoc_to_yojson
    [ ("ThirdPartyFirewall", Some (third_party_firewall_to_yojson x.third_party_firewall)) ]

let disassociate_admin_account_request_to_yojson = unit_to_yojson

let delete_resource_set_request_to_yojson (x : delete_resource_set_request) =
  assoc_to_yojson [ ("Identifier", Some (base62_id_to_yojson x.identifier)) ]

let delete_protocols_list_request_to_yojson (x : delete_protocols_list_request) =
  assoc_to_yojson [ ("ListId", Some (list_id_to_yojson x.list_id)) ]

let delete_policy_request_to_yojson (x : delete_policy_request) =
  assoc_to_yojson
    [
      ("DeleteAllPolicyResources", option_to_yojson boolean__to_yojson x.delete_all_policy_resources);
      ("PolicyId", Some (policy_id_to_yojson x.policy_id));
    ]

let delete_notification_channel_request_to_yojson = unit_to_yojson

let delete_apps_list_request_to_yojson (x : delete_apps_list_request) =
  assoc_to_yojson [ ("ListId", Some (list_id_to_yojson x.list_id)) ]

let batch_disassociate_resource_request_to_yojson (x : batch_disassociate_resource_request) =
  assoc_to_yojson
    [
      ("Items", Some (identifier_list_to_yojson x.items));
      ("ResourceSetIdentifier", Some (identifier_to_yojson x.resource_set_identifier));
    ]

let batch_associate_resource_request_to_yojson (x : batch_associate_resource_request) =
  assoc_to_yojson
    [
      ("Items", Some (identifier_list_to_yojson x.items));
      ("ResourceSetIdentifier", Some (identifier_to_yojson x.resource_set_identifier));
    ]

let associate_third_party_firewall_request_to_yojson (x : associate_third_party_firewall_request) =
  assoc_to_yojson
    [ ("ThirdPartyFirewall", Some (third_party_firewall_to_yojson x.third_party_firewall)) ]

let associate_admin_account_request_to_yojson (x : associate_admin_account_request) =
  assoc_to_yojson [ ("AdminAccount", Some (aws_account_id_to_yojson x.admin_account)) ]
