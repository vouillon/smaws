open Smaws_Lib.Json.SerializeHelpers
open Types

let validation_to_yojson (x : validation) =
  match x with
  | USE_LOCAL_RESOURCE_SETTING -> `String "USE_LOCAL_RESOURCE_SETTING"
  | DISABLE -> `String "DISABLE"
  | ENABLE -> `String "ENABLE"
  | Unknown_value v -> `String v

let resource_id_to_yojson = string_to_yojson
let creator_request_id_to_yojson = string_to_yojson
let arn_to_yojson = string_to_yojson
let domain_name_to_yojson = string_to_yojson

let rule_type_option_to_yojson (x : rule_type_option) =
  match x with
  | Delegate -> `String "DELEGATE"
  | Recursive -> `String "RECURSIVE"
  | System -> `String "SYSTEM"
  | Forward -> `String "FORWARD"
  | Unknown_value v -> `String v

let name_to_yojson = string_to_yojson
let ip_to_yojson = string_to_yojson
let port_to_yojson = int_to_yojson
let ipv6_to_yojson = string_to_yojson

let protocol_to_yojson (x : protocol) =
  match x with
  | DOHFIPS -> `String "DoH-FIPS"
  | DO53 -> `String "Do53"
  | DOH -> `String "DoH"
  | Unknown_value v -> `String v

let server_name_indication_to_yojson = string_to_yojson

let target_address_to_yojson (x : target_address) =
  assoc_to_yojson
    [
      ( "ServerNameIndication",
        option_to_yojson server_name_indication_to_yojson x.server_name_indication );
      ("Protocol", option_to_yojson protocol_to_yojson x.protocol);
      ("Ipv6", option_to_yojson ipv6_to_yojson x.ipv6);
      ("Port", option_to_yojson port_to_yojson x.port);
      ("Ip", option_to_yojson ip_to_yojson x.ip);
    ]

let target_list_to_yojson tree = list_to_yojson target_address_to_yojson tree
let delegation_record_to_yojson = string_to_yojson

let resolver_rule_config_to_yojson (x : resolver_rule_config) =
  assoc_to_yojson
    [
      ("ResolverEndpointId", option_to_yojson resource_id_to_yojson x.resolver_endpoint_id);
      ("TargetIps", option_to_yojson target_list_to_yojson x.target_ips);
      ("Name", option_to_yojson name_to_yojson x.name);
    ]

let update_resolver_rule_request_to_yojson (x : update_resolver_rule_request) =
  assoc_to_yojson
    [
      ("Config", Some (resolver_rule_config_to_yojson x.config));
      ("ResolverRuleId", Some (resource_id_to_yojson x.resolver_rule_id));
    ]

let security_group_ids_to_yojson tree = list_to_yojson resource_id_to_yojson tree

let resolver_endpoint_direction_to_yojson (x : resolver_endpoint_direction) =
  match x with
  | InboundDelegation -> `String "INBOUND_DELEGATION"
  | Outbound -> `String "OUTBOUND"
  | Inbound -> `String "INBOUND"
  | Unknown_value v -> `String v

let outpost_arn_to_yojson = string_to_yojson
let outpost_instance_type_to_yojson = string_to_yojson

let resolver_endpoint_type_to_yojson (x : resolver_endpoint_type) =
  match x with
  | DUALSTACK -> `String "DUALSTACK"
  | IPV4 -> `String "IPV4"
  | IPV6 -> `String "IPV6"
  | Unknown_value v -> `String v

let protocol_list_to_yojson tree = list_to_yojson protocol_to_yojson tree
let rni_enhanced_metrics_enabled_to_yojson = bool_to_yojson
let target_name_server_metrics_enabled_to_yojson = bool_to_yojson
let dns64_enabled_to_yojson = bool_to_yojson
let ipv6_internet_access_enabled_to_yojson = bool_to_yojson

let update_ip_address_to_yojson (x : update_ip_address) =
  assoc_to_yojson
    [ ("Ipv6", Some (ipv6_to_yojson x.ipv6)); ("IpId", Some (resource_id_to_yojson x.ip_id)) ]

let update_ip_addresses_to_yojson tree = list_to_yojson update_ip_address_to_yojson tree

let update_resolver_endpoint_request_to_yojson (x : update_resolver_endpoint_request) =
  assoc_to_yojson
    [
      ( "Ipv6InternetAccessEnabled",
        option_to_yojson ipv6_internet_access_enabled_to_yojson x.ipv6_internet_access_enabled );
      ("Dns64Enabled", option_to_yojson dns64_enabled_to_yojson x.dns64_enabled);
      ( "TargetNameServerMetricsEnabled",
        option_to_yojson target_name_server_metrics_enabled_to_yojson
          x.target_name_server_metrics_enabled );
      ( "RniEnhancedMetricsEnabled",
        option_to_yojson rni_enhanced_metrics_enabled_to_yojson x.rni_enhanced_metrics_enabled );
      ("Protocols", option_to_yojson protocol_list_to_yojson x.protocols);
      ("UpdateIpAddresses", option_to_yojson update_ip_addresses_to_yojson x.update_ip_addresses);
      ( "ResolverEndpointType",
        option_to_yojson resolver_endpoint_type_to_yojson x.resolver_endpoint_type );
      ("Name", option_to_yojson name_to_yojson x.name);
      ("ResolverEndpointId", Some (resource_id_to_yojson x.resolver_endpoint_id));
    ]

let update_resolver_dnssec_config_request_to_yojson (x : update_resolver_dnssec_config_request) =
  assoc_to_yojson
    [
      ("Validation", Some (validation_to_yojson x.validation));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let autodefined_reverse_flag_to_yojson (x : autodefined_reverse_flag) =
  match x with
  | USE_LOCAL_RESOURCE_SETTING -> `String "USE_LOCAL_RESOURCE_SETTING"
  | DISABLE -> `String "DISABLE"
  | ENABLE -> `String "ENABLE"
  | Unknown_value v -> `String v

let update_resolver_config_request_to_yojson (x : update_resolver_config_request) =
  assoc_to_yojson
    [
      ( "AutodefinedReverseFlag",
        Some (autodefined_reverse_flag_to_yojson x.autodefined_reverse_flag) );
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let instance_count_to_yojson = int_to_yojson
let outpost_resolver_name_to_yojson = string_to_yojson

let update_outpost_resolver_request_to_yojson (x : update_outpost_resolver_request) =
  assoc_to_yojson
    [
      ( "PreferredInstanceType",
        option_to_yojson outpost_instance_type_to_yojson x.preferred_instance_type );
      ("InstanceCount", option_to_yojson instance_count_to_yojson x.instance_count);
      ("Name", option_to_yojson outpost_resolver_name_to_yojson x.name);
      ("Id", Some (resource_id_to_yojson x.id));
    ]

let priority_to_yojson = int_to_yojson

let action_to_yojson (x : action) =
  match x with
  | ALERT -> `String "ALERT"
  | BLOCK -> `String "BLOCK"
  | ALLOW -> `String "ALLOW"
  | Unknown_value v -> `String v

let block_response_to_yojson (x : block_response) =
  match x with
  | OVERRIDE -> `String "OVERRIDE"
  | NXDOMAIN -> `String "NXDOMAIN"
  | NODATA -> `String "NODATA"
  | Unknown_value v -> `String v

let block_override_domain_to_yojson = string_to_yojson

let block_override_dns_type_to_yojson (x : block_override_dns_type) =
  match x with CNAME -> `String "CNAME" | Unknown_value v -> `String v

let firewall_domain_redirection_action_to_yojson (x : firewall_domain_redirection_action) =
  match x with
  | TRUST_REDIRECTION_DOMAIN -> `String "TRUST_REDIRECTION_DOMAIN"
  | INSPECT_REDIRECTION_DOMAIN -> `String "INSPECT_REDIRECTION_DOMAIN"
  | Unknown_value v -> `String v

let qtype_to_yojson = string_to_yojson

let dns_threat_protection_to_yojson (x : dns_threat_protection) =
  match x with
  | DICTIONARY_DGA -> `String "DICTIONARY_DGA"
  | DNS_TUNNELING -> `String "DNS_TUNNELING"
  | DGA -> `String "DGA"
  | Unknown_value v -> `String v

let confidence_threshold_to_yojson (x : confidence_threshold) =
  match x with
  | HIGH -> `String "HIGH"
  | MEDIUM -> `String "MEDIUM"
  | LOW -> `String "LOW"
  | Unknown_value v -> `String v

let partner_value_to_yojson = string_to_yojson

let partner_threat_protection_config_to_yojson (x : partner_threat_protection_config) =
  assoc_to_yojson [ ("Partner", Some (partner_value_to_yojson x.partner)) ]

let firewall_advanced_content_category_value_to_yojson = string_to_yojson

let firewall_advanced_content_category_config_to_yojson
    (x : firewall_advanced_content_category_config) =
  assoc_to_yojson
    [ ("Category", Some (firewall_advanced_content_category_value_to_yojson x.category)) ]

let firewall_advanced_threat_category_value_to_yojson = string_to_yojson

let firewall_advanced_threat_category_config_to_yojson
    (x : firewall_advanced_threat_category_config) =
  assoc_to_yojson
    [ ("Category", Some (firewall_advanced_threat_category_value_to_yojson x.category)) ]

let dns_threat_protection_rule_type_value_to_yojson = string_to_yojson

let dns_threat_protection_rule_type_config_to_yojson (x : dns_threat_protection_rule_type_config) =
  assoc_to_yojson
    [
      ("ConfidenceThreshold", Some (confidence_threshold_to_yojson x.confidence_threshold));
      ("Value", Some (dns_threat_protection_rule_type_value_to_yojson x.value));
    ]

let firewall_rule_type_to_yojson (x : firewall_rule_type) =
  assoc_to_yojson
    [
      ( "DnsThreatProtection",
        option_to_yojson dns_threat_protection_rule_type_config_to_yojson x.dns_threat_protection );
      ( "FirewallAdvancedThreatCategory",
        option_to_yojson firewall_advanced_threat_category_config_to_yojson
          x.firewall_advanced_threat_category );
      ( "FirewallAdvancedContentCategory",
        option_to_yojson firewall_advanced_content_category_config_to_yojson
          x.firewall_advanced_content_category );
      ( "PartnerThreatProtection",
        option_to_yojson partner_threat_protection_config_to_yojson x.partner_threat_protection );
    ]

let block_override_ttl_to_yojson = int_to_yojson

let update_firewall_rule_request_to_yojson (x : update_firewall_rule_request) =
  assoc_to_yojson
    [
      ("FirewallRuleType", option_to_yojson firewall_rule_type_to_yojson x.firewall_rule_type);
      ("ConfidenceThreshold", option_to_yojson confidence_threshold_to_yojson x.confidence_threshold);
      ( "DnsThreatProtection",
        option_to_yojson dns_threat_protection_to_yojson x.dns_threat_protection );
      ("Qtype", option_to_yojson qtype_to_yojson x.qtype);
      ( "FirewallDomainRedirectionAction",
        option_to_yojson firewall_domain_redirection_action_to_yojson
          x.firewall_domain_redirection_action );
      ("Name", option_to_yojson name_to_yojson x.name);
      ("BlockOverrideTtl", option_to_yojson block_override_ttl_to_yojson x.block_override_ttl);
      ( "BlockOverrideDnsType",
        option_to_yojson block_override_dns_type_to_yojson x.block_override_dns_type );
      ( "BlockOverrideDomain",
        option_to_yojson block_override_domain_to_yojson x.block_override_domain );
      ("BlockResponse", option_to_yojson block_response_to_yojson x.block_response);
      ("Action", option_to_yojson action_to_yojson x.action);
      ("Priority", option_to_yojson priority_to_yojson x.priority);
      ( "FirewallThreatProtectionId",
        option_to_yojson resource_id_to_yojson x.firewall_threat_protection_id );
      ("FirewallDomainListId", option_to_yojson resource_id_to_yojson x.firewall_domain_list_id);
      ("FirewallRuleGroupId", Some (resource_id_to_yojson x.firewall_rule_group_id));
    ]

let mutation_protection_status_to_yojson (x : mutation_protection_status) =
  match x with
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let firewall_rule_group_association_status_to_yojson (x : firewall_rule_group_association_status) =
  match x with
  | UPDATING -> `String "UPDATING"
  | DELETING -> `String "DELETING"
  | COMPLETE -> `String "COMPLETE"
  | Unknown_value v -> `String v

let update_firewall_rule_group_association_request_to_yojson
    (x : update_firewall_rule_group_association_request) =
  assoc_to_yojson
    [
      ("Name", option_to_yojson name_to_yojson x.name);
      ( "MutationProtection",
        option_to_yojson mutation_protection_status_to_yojson x.mutation_protection );
      ("Priority", option_to_yojson priority_to_yojson x.priority);
      ( "FirewallRuleGroupAssociationId",
        Some (resource_id_to_yojson x.firewall_rule_group_association_id) );
    ]

let update_firewall_rule_entry_to_yojson (x : update_firewall_rule_entry) =
  assoc_to_yojson
    [
      ("FirewallRuleType", option_to_yojson firewall_rule_type_to_yojson x.firewall_rule_type);
      ("ConfidenceThreshold", option_to_yojson confidence_threshold_to_yojson x.confidence_threshold);
      ( "DnsThreatProtection",
        option_to_yojson dns_threat_protection_to_yojson x.dns_threat_protection );
      ("Qtype", option_to_yojson qtype_to_yojson x.qtype);
      ( "FirewallDomainRedirectionAction",
        option_to_yojson firewall_domain_redirection_action_to_yojson
          x.firewall_domain_redirection_action );
      ("Name", option_to_yojson name_to_yojson x.name);
      ("BlockOverrideTtl", option_to_yojson block_override_ttl_to_yojson x.block_override_ttl);
      ( "BlockOverrideDnsType",
        option_to_yojson block_override_dns_type_to_yojson x.block_override_dns_type );
      ( "BlockOverrideDomain",
        option_to_yojson block_override_domain_to_yojson x.block_override_domain );
      ("BlockResponse", option_to_yojson block_response_to_yojson x.block_response);
      ("Action", option_to_yojson action_to_yojson x.action);
      ("Priority", option_to_yojson priority_to_yojson x.priority);
      ( "FirewallThreatProtectionId",
        option_to_yojson resource_id_to_yojson x.firewall_threat_protection_id );
      ("FirewallDomainListId", option_to_yojson resource_id_to_yojson x.firewall_domain_list_id);
      ("FirewallRuleGroupId", Some (resource_id_to_yojson x.firewall_rule_group_id));
    ]

let update_firewall_rule_entries_to_yojson tree =
  list_to_yojson update_firewall_rule_entry_to_yojson tree

let firewall_domain_update_operation_to_yojson (x : firewall_domain_update_operation) =
  match x with
  | REPLACE -> `String "REPLACE"
  | REMOVE -> `String "REMOVE"
  | ADD -> `String "ADD"
  | Unknown_value v -> `String v

let firewall_domain_name_to_yojson = string_to_yojson
let firewall_domains_to_yojson tree = list_to_yojson firewall_domain_name_to_yojson tree

let update_firewall_domains_request_to_yojson (x : update_firewall_domains_request) =
  assoc_to_yojson
    [
      ("Domains", Some (firewall_domains_to_yojson x.domains));
      ("Operation", Some (firewall_domain_update_operation_to_yojson x.operation));
      ("FirewallDomainListId", Some (resource_id_to_yojson x.firewall_domain_list_id));
    ]

let firewall_fail_open_status_to_yojson (x : firewall_fail_open_status) =
  match x with
  | USE_LOCAL_RESOURCE_SETTING -> `String "USE_LOCAL_RESOURCE_SETTING"
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let update_firewall_config_request_to_yojson (x : update_firewall_config_request) =
  assoc_to_yojson
    [
      ("FirewallFailOpen", Some (firewall_fail_open_status_to_yojson x.firewall_fail_open));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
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
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let subnet_id_to_yojson = string_to_yojson

let sort_order_to_yojson (x : sort_order) =
  match x with
  | Descending -> `String "DESCENDING"
  | Ascending -> `String "ASCENDING"
  | Unknown_value v -> `String v

let sort_by_key_to_yojson = string_to_yojson
let rule_type_name_to_yojson = string_to_yojson
let resolver_rule_policy_to_yojson = string_to_yojson

let put_resolver_rule_policy_request_to_yojson (x : put_resolver_rule_policy_request) =
  assoc_to_yojson
    [
      ("ResolverRulePolicy", Some (resolver_rule_policy_to_yojson x.resolver_rule_policy));
      ("Arn", Some (arn_to_yojson x.arn));
    ]

let resolver_query_log_config_policy_to_yojson = string_to_yojson

let put_resolver_query_log_config_policy_request_to_yojson
    (x : put_resolver_query_log_config_policy_request) =
  assoc_to_yojson
    [
      ( "ResolverQueryLogConfigPolicy",
        Some (resolver_query_log_config_policy_to_yojson x.resolver_query_log_config_policy) );
      ("Arn", Some (arn_to_yojson x.arn));
    ]

let firewall_rule_group_policy_to_yojson = string_to_yojson

let put_firewall_rule_group_policy_request_to_yojson (x : put_firewall_rule_group_policy_request) =
  assoc_to_yojson
    [
      ( "FirewallRuleGroupPolicy",
        Some (firewall_rule_group_policy_to_yojson x.firewall_rule_group_policy) );
      ("Arn", Some (arn_to_yojson x.arn));
    ]

let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let filter_name_to_yojson = string_to_yojson
let filter_value_to_yojson = string_to_yojson
let filter_values_to_yojson tree = list_to_yojson filter_value_to_yojson tree

let filter_to_yojson (x : filter) =
  assoc_to_yojson
    [
      ("Values", option_to_yojson filter_values_to_yojson x.values);
      ("Name", option_to_yojson filter_name_to_yojson x.name);
    ]

let filters_to_yojson tree = list_to_yojson filter_to_yojson tree

let list_resolver_rules_request_to_yojson (x : list_resolver_rules_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson filters_to_yojson x.filters);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_resolver_rule_associations_request_to_yojson (x : list_resolver_rule_associations_request)
    =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson filters_to_yojson x.filters);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let resolver_query_log_config_name_to_yojson = string_to_yojson
let destination_arn_to_yojson = string_to_yojson

let list_resolver_query_log_configs_request_to_yojson (x : list_resolver_query_log_configs_request)
    =
  assoc_to_yojson
    [
      ("SortOrder", option_to_yojson sort_order_to_yojson x.sort_order);
      ("SortBy", option_to_yojson sort_by_key_to_yojson x.sort_by);
      ("Filters", option_to_yojson filters_to_yojson x.filters);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_resolver_query_log_config_associations_request_to_yojson
    (x : list_resolver_query_log_config_associations_request) =
  assoc_to_yojson
    [
      ("SortOrder", option_to_yojson sort_order_to_yojson x.sort_order);
      ("SortBy", option_to_yojson sort_by_key_to_yojson x.sort_by);
      ("Filters", option_to_yojson filters_to_yojson x.filters);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_resolver_endpoints_request_to_yojson (x : list_resolver_endpoints_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson filters_to_yojson x.filters);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_resolver_endpoint_ip_addresses_request_to_yojson
    (x : list_resolver_endpoint_ip_addresses_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("ResolverEndpointId", Some (resource_id_to_yojson x.resolver_endpoint_id));
    ]

let list_resolver_dnssec_configs_request_to_yojson (x : list_resolver_dnssec_configs_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson filters_to_yojson x.filters);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_resolver_configs_max_result_to_yojson = int_to_yojson

let list_resolver_configs_request_to_yojson (x : list_resolver_configs_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson list_resolver_configs_max_result_to_yojson x.max_results);
    ]

let list_outpost_resolvers_request_to_yojson (x : list_outpost_resolvers_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("OutpostArn", option_to_yojson outpost_arn_to_yojson x.outpost_arn);
    ]

let list_firewall_rule_types_request_to_yojson (x : list_firewall_rule_types_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("RuleType", option_to_yojson rule_type_name_to_yojson x.rule_type);
    ]

let list_firewall_rules_request_to_yojson (x : list_firewall_rules_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Action", option_to_yojson action_to_yojson x.action);
      ("Priority", option_to_yojson priority_to_yojson x.priority);
      ("FirewallRuleGroupId", Some (resource_id_to_yojson x.firewall_rule_group_id));
    ]

let list_firewall_rule_groups_request_to_yojson (x : list_firewall_rule_groups_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_firewall_rule_group_associations_request_to_yojson
    (x : list_firewall_rule_group_associations_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Status", option_to_yojson firewall_rule_group_association_status_to_yojson x.status);
      ("Priority", option_to_yojson priority_to_yojson x.priority);
      ("VpcId", option_to_yojson resource_id_to_yojson x.vpc_id);
      ("FirewallRuleGroupId", option_to_yojson resource_id_to_yojson x.firewall_rule_group_id);
    ]

let list_domain_max_results_to_yojson = int_to_yojson

let list_firewall_domains_request_to_yojson (x : list_firewall_domains_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson list_domain_max_results_to_yojson x.max_results);
      ("FirewallDomainListId", Some (resource_id_to_yojson x.firewall_domain_list_id));
    ]

let list_firewall_domain_lists_request_to_yojson (x : list_firewall_domain_lists_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
    ]

let list_firewall_configs_max_result_to_yojson = int_to_yojson

let list_firewall_configs_request_to_yojson (x : list_firewall_configs_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson list_firewall_configs_max_result_to_yojson x.max_results);
    ]

let firewall_domain_import_operation_to_yojson (x : firewall_domain_import_operation) =
  match x with REPLACE -> `String "REPLACE" | Unknown_value v -> `String v

let domain_list_file_url_to_yojson = string_to_yojson

let import_firewall_domains_request_to_yojson (x : import_firewall_domains_request) =
  assoc_to_yojson
    [
      ("DomainFileUrl", Some (domain_list_file_url_to_yojson x.domain_file_url));
      ("Operation", Some (firewall_domain_import_operation_to_yojson x.operation));
      ("FirewallDomainListId", Some (resource_id_to_yojson x.firewall_domain_list_id));
    ]

let get_resolver_rule_policy_request_to_yojson (x : get_resolver_rule_policy_request) =
  assoc_to_yojson [ ("Arn", Some (arn_to_yojson x.arn)) ]

let get_resolver_rule_association_request_to_yojson (x : get_resolver_rule_association_request) =
  assoc_to_yojson
    [ ("ResolverRuleAssociationId", Some (resource_id_to_yojson x.resolver_rule_association_id)) ]

let get_resolver_rule_request_to_yojson (x : get_resolver_rule_request) =
  assoc_to_yojson [ ("ResolverRuleId", Some (resource_id_to_yojson x.resolver_rule_id)) ]

let get_resolver_query_log_config_policy_request_to_yojson
    (x : get_resolver_query_log_config_policy_request) =
  assoc_to_yojson [ ("Arn", Some (arn_to_yojson x.arn)) ]

let get_resolver_query_log_config_association_request_to_yojson
    (x : get_resolver_query_log_config_association_request) =
  assoc_to_yojson
    [
      ( "ResolverQueryLogConfigAssociationId",
        Some (resource_id_to_yojson x.resolver_query_log_config_association_id) );
    ]

let get_resolver_query_log_config_request_to_yojson (x : get_resolver_query_log_config_request) =
  assoc_to_yojson
    [ ("ResolverQueryLogConfigId", Some (resource_id_to_yojson x.resolver_query_log_config_id)) ]

let get_resolver_endpoint_request_to_yojson (x : get_resolver_endpoint_request) =
  assoc_to_yojson [ ("ResolverEndpointId", Some (resource_id_to_yojson x.resolver_endpoint_id)) ]

let get_resolver_dnssec_config_request_to_yojson (x : get_resolver_dnssec_config_request) =
  assoc_to_yojson [ ("ResourceId", Some (resource_id_to_yojson x.resource_id)) ]

let get_resolver_config_request_to_yojson (x : get_resolver_config_request) =
  assoc_to_yojson [ ("ResourceId", Some (resource_id_to_yojson x.resource_id)) ]

let get_outpost_resolver_request_to_yojson (x : get_outpost_resolver_request) =
  assoc_to_yojson [ ("Id", Some (resource_id_to_yojson x.id)) ]

let get_firewall_rule_group_policy_request_to_yojson (x : get_firewall_rule_group_policy_request) =
  assoc_to_yojson [ ("Arn", Some (arn_to_yojson x.arn)) ]

let get_firewall_rule_group_association_request_to_yojson
    (x : get_firewall_rule_group_association_request) =
  assoc_to_yojson
    [
      ( "FirewallRuleGroupAssociationId",
        Some (resource_id_to_yojson x.firewall_rule_group_association_id) );
    ]

let get_firewall_rule_group_request_to_yojson (x : get_firewall_rule_group_request) =
  assoc_to_yojson [ ("FirewallRuleGroupId", Some (resource_id_to_yojson x.firewall_rule_group_id)) ]

let get_firewall_domain_list_request_to_yojson (x : get_firewall_domain_list_request) =
  assoc_to_yojson
    [ ("FirewallDomainListId", Some (resource_id_to_yojson x.firewall_domain_list_id)) ]

let get_firewall_config_request_to_yojson (x : get_firewall_config_request) =
  assoc_to_yojson [ ("ResourceId", Some (resource_id_to_yojson x.resource_id)) ]

let disassociate_resolver_rule_request_to_yojson (x : disassociate_resolver_rule_request) =
  assoc_to_yojson
    [
      ("ResolverRuleId", Some (resource_id_to_yojson x.resolver_rule_id));
      ("VPCId", Some (resource_id_to_yojson x.vpc_id));
    ]

let disassociate_resolver_query_log_config_request_to_yojson
    (x : disassociate_resolver_query_log_config_request) =
  assoc_to_yojson
    [
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
      ("ResolverQueryLogConfigId", Some (resource_id_to_yojson x.resolver_query_log_config_id));
    ]

let ip_address_update_to_yojson (x : ip_address_update) =
  assoc_to_yojson
    [
      ("Ipv6", option_to_yojson ipv6_to_yojson x.ipv6);
      ("Ip", option_to_yojson ip_to_yojson x.ip);
      ("SubnetId", option_to_yojson subnet_id_to_yojson x.subnet_id);
      ("IpId", option_to_yojson resource_id_to_yojson x.ip_id);
    ]

let disassociate_resolver_endpoint_ip_address_request_to_yojson
    (x : disassociate_resolver_endpoint_ip_address_request) =
  assoc_to_yojson
    [
      ("IpAddress", Some (ip_address_update_to_yojson x.ip_address));
      ("ResolverEndpointId", Some (resource_id_to_yojson x.resolver_endpoint_id));
    ]

let disassociate_firewall_rule_group_request_to_yojson
    (x : disassociate_firewall_rule_group_request) =
  assoc_to_yojson
    [
      ( "FirewallRuleGroupAssociationId",
        Some (resource_id_to_yojson x.firewall_rule_group_association_id) );
    ]

let delete_resolver_rule_request_to_yojson (x : delete_resolver_rule_request) =
  assoc_to_yojson [ ("ResolverRuleId", Some (resource_id_to_yojson x.resolver_rule_id)) ]

let delete_resolver_query_log_config_request_to_yojson
    (x : delete_resolver_query_log_config_request) =
  assoc_to_yojson
    [ ("ResolverQueryLogConfigId", Some (resource_id_to_yojson x.resolver_query_log_config_id)) ]

let delete_resolver_endpoint_request_to_yojson (x : delete_resolver_endpoint_request) =
  assoc_to_yojson [ ("ResolverEndpointId", Some (resource_id_to_yojson x.resolver_endpoint_id)) ]

let delete_outpost_resolver_request_to_yojson (x : delete_outpost_resolver_request) =
  assoc_to_yojson [ ("Id", Some (resource_id_to_yojson x.id)) ]

let delete_firewall_rule_group_request_to_yojson (x : delete_firewall_rule_group_request) =
  assoc_to_yojson [ ("FirewallRuleGroupId", Some (resource_id_to_yojson x.firewall_rule_group_id)) ]

let delete_firewall_rule_request_to_yojson (x : delete_firewall_rule_request) =
  assoc_to_yojson
    [
      ("Qtype", option_to_yojson qtype_to_yojson x.qtype);
      ( "FirewallThreatProtectionId",
        option_to_yojson resource_id_to_yojson x.firewall_threat_protection_id );
      ("FirewallDomainListId", option_to_yojson resource_id_to_yojson x.firewall_domain_list_id);
      ("FirewallRuleGroupId", Some (resource_id_to_yojson x.firewall_rule_group_id));
    ]

let delete_firewall_domain_list_request_to_yojson (x : delete_firewall_domain_list_request) =
  assoc_to_yojson
    [ ("FirewallDomainListId", Some (resource_id_to_yojson x.firewall_domain_list_id)) ]

let create_resolver_rule_request_to_yojson (x : create_resolver_rule_request) =
  assoc_to_yojson
    [
      ("DelegationRecord", option_to_yojson delegation_record_to_yojson x.delegation_record);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ResolverEndpointId", option_to_yojson resource_id_to_yojson x.resolver_endpoint_id);
      ("TargetIps", option_to_yojson target_list_to_yojson x.target_ips);
      ("DomainName", option_to_yojson domain_name_to_yojson x.domain_name);
      ("RuleType", Some (rule_type_option_to_yojson x.rule_type));
      ("Name", option_to_yojson name_to_yojson x.name);
      ("CreatorRequestId", Some (creator_request_id_to_yojson x.creator_request_id));
    ]

let create_resolver_query_log_config_request_to_yojson
    (x : create_resolver_query_log_config_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("CreatorRequestId", Some (creator_request_id_to_yojson x.creator_request_id));
      ("DestinationArn", Some (destination_arn_to_yojson x.destination_arn));
      ("Name", Some (resolver_query_log_config_name_to_yojson x.name));
    ]

let ip_address_request_to_yojson (x : ip_address_request) =
  assoc_to_yojson
    [
      ("Ipv6", option_to_yojson ipv6_to_yojson x.ipv6);
      ("Ip", option_to_yojson ip_to_yojson x.ip);
      ("SubnetId", Some (subnet_id_to_yojson x.subnet_id));
    ]

let ip_addresses_request_to_yojson tree = list_to_yojson ip_address_request_to_yojson tree

let create_resolver_endpoint_request_to_yojson (x : create_resolver_endpoint_request) =
  assoc_to_yojson
    [
      ( "Ipv6InternetAccessEnabled",
        option_to_yojson ipv6_internet_access_enabled_to_yojson x.ipv6_internet_access_enabled );
      ("Dns64Enabled", option_to_yojson dns64_enabled_to_yojson x.dns64_enabled);
      ( "TargetNameServerMetricsEnabled",
        option_to_yojson target_name_server_metrics_enabled_to_yojson
          x.target_name_server_metrics_enabled );
      ( "RniEnhancedMetricsEnabled",
        option_to_yojson rni_enhanced_metrics_enabled_to_yojson x.rni_enhanced_metrics_enabled );
      ("Protocols", option_to_yojson protocol_list_to_yojson x.protocols);
      ( "ResolverEndpointType",
        option_to_yojson resolver_endpoint_type_to_yojson x.resolver_endpoint_type );
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "PreferredInstanceType",
        option_to_yojson outpost_instance_type_to_yojson x.preferred_instance_type );
      ("OutpostArn", option_to_yojson outpost_arn_to_yojson x.outpost_arn);
      ("IpAddresses", Some (ip_addresses_request_to_yojson x.ip_addresses));
      ("Direction", Some (resolver_endpoint_direction_to_yojson x.direction));
      ("SecurityGroupIds", Some (security_group_ids_to_yojson x.security_group_ids));
      ("Name", option_to_yojson name_to_yojson x.name);
      ("CreatorRequestId", Some (creator_request_id_to_yojson x.creator_request_id));
    ]

let create_outpost_resolver_request_to_yojson (x : create_outpost_resolver_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("OutpostArn", Some (outpost_arn_to_yojson x.outpost_arn));
      ("PreferredInstanceType", Some (outpost_instance_type_to_yojson x.preferred_instance_type));
      ("InstanceCount", option_to_yojson instance_count_to_yojson x.instance_count);
      ("Name", Some (outpost_resolver_name_to_yojson x.name));
      ("CreatorRequestId", Some (creator_request_id_to_yojson x.creator_request_id));
    ]

let create_firewall_rule_group_request_to_yojson (x : create_firewall_rule_group_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Name", Some (name_to_yojson x.name));
      ("CreatorRequestId", Some (creator_request_id_to_yojson x.creator_request_id));
    ]

let create_firewall_rule_request_to_yojson (x : create_firewall_rule_request) =
  assoc_to_yojson
    [
      ("FirewallRuleType", option_to_yojson firewall_rule_type_to_yojson x.firewall_rule_type);
      ("ConfidenceThreshold", option_to_yojson confidence_threshold_to_yojson x.confidence_threshold);
      ( "DnsThreatProtection",
        option_to_yojson dns_threat_protection_to_yojson x.dns_threat_protection );
      ("Qtype", option_to_yojson qtype_to_yojson x.qtype);
      ( "FirewallDomainRedirectionAction",
        option_to_yojson firewall_domain_redirection_action_to_yojson
          x.firewall_domain_redirection_action );
      ("Name", Some (name_to_yojson x.name));
      ("BlockOverrideTtl", option_to_yojson block_override_ttl_to_yojson x.block_override_ttl);
      ( "BlockOverrideDnsType",
        option_to_yojson block_override_dns_type_to_yojson x.block_override_dns_type );
      ( "BlockOverrideDomain",
        option_to_yojson block_override_domain_to_yojson x.block_override_domain );
      ("BlockResponse", option_to_yojson block_response_to_yojson x.block_response);
      ("Action", Some (action_to_yojson x.action));
      ("Priority", Some (priority_to_yojson x.priority));
      ("FirewallDomainListId", option_to_yojson resource_id_to_yojson x.firewall_domain_list_id);
      ("FirewallRuleGroupId", Some (resource_id_to_yojson x.firewall_rule_group_id));
      ("CreatorRequestId", Some (creator_request_id_to_yojson x.creator_request_id));
    ]

let create_firewall_domain_list_request_to_yojson (x : create_firewall_domain_list_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Name", Some (name_to_yojson x.name));
      ("CreatorRequestId", Some (creator_request_id_to_yojson x.creator_request_id));
    ]

let batch_update_firewall_rule_request_to_yojson (x : batch_update_firewall_rule_request) =
  assoc_to_yojson
    [
      ( "UpdateFirewallRuleEntries",
        Some (update_firewall_rule_entries_to_yojson x.update_firewall_rule_entries) );
    ]

let delete_firewall_rule_entry_to_yojson (x : delete_firewall_rule_entry) =
  assoc_to_yojson
    [
      ("Qtype", option_to_yojson qtype_to_yojson x.qtype);
      ( "FirewallThreatProtectionId",
        option_to_yojson resource_id_to_yojson x.firewall_threat_protection_id );
      ("FirewallDomainListId", option_to_yojson resource_id_to_yojson x.firewall_domain_list_id);
      ("FirewallRuleGroupId", Some (resource_id_to_yojson x.firewall_rule_group_id));
    ]

let delete_firewall_rule_entries_to_yojson tree =
  list_to_yojson delete_firewall_rule_entry_to_yojson tree

let batch_delete_firewall_rule_request_to_yojson (x : batch_delete_firewall_rule_request) =
  assoc_to_yojson
    [
      ( "DeleteFirewallRuleEntries",
        Some (delete_firewall_rule_entries_to_yojson x.delete_firewall_rule_entries) );
    ]

let create_firewall_rule_entry_to_yojson (x : create_firewall_rule_entry) =
  assoc_to_yojson
    [
      ("FirewallRuleType", option_to_yojson firewall_rule_type_to_yojson x.firewall_rule_type);
      ("ConfidenceThreshold", option_to_yojson confidence_threshold_to_yojson x.confidence_threshold);
      ( "DnsThreatProtection",
        option_to_yojson dns_threat_protection_to_yojson x.dns_threat_protection );
      ("Qtype", option_to_yojson qtype_to_yojson x.qtype);
      ( "FirewallDomainRedirectionAction",
        option_to_yojson firewall_domain_redirection_action_to_yojson
          x.firewall_domain_redirection_action );
      ("Name", Some (name_to_yojson x.name));
      ("BlockOverrideTtl", option_to_yojson block_override_ttl_to_yojson x.block_override_ttl);
      ( "BlockOverrideDnsType",
        option_to_yojson block_override_dns_type_to_yojson x.block_override_dns_type );
      ( "BlockOverrideDomain",
        option_to_yojson block_override_domain_to_yojson x.block_override_domain );
      ("BlockResponse", option_to_yojson block_response_to_yojson x.block_response);
      ("Action", Some (action_to_yojson x.action));
      ("Priority", Some (priority_to_yojson x.priority));
      ("FirewallDomainListId", option_to_yojson resource_id_to_yojson x.firewall_domain_list_id);
      ("FirewallRuleGroupId", Some (resource_id_to_yojson x.firewall_rule_group_id));
      ("CreatorRequestId", Some (creator_request_id_to_yojson x.creator_request_id));
    ]

let create_firewall_rule_entries_to_yojson tree =
  list_to_yojson create_firewall_rule_entry_to_yojson tree

let batch_create_firewall_rule_request_to_yojson (x : batch_create_firewall_rule_request) =
  assoc_to_yojson
    [
      ( "CreateFirewallRuleEntries",
        Some (create_firewall_rule_entries_to_yojson x.create_firewall_rule_entries) );
    ]

let associate_resolver_rule_request_to_yojson (x : associate_resolver_rule_request) =
  assoc_to_yojson
    [
      ("VPCId", Some (resource_id_to_yojson x.vpc_id));
      ("Name", option_to_yojson name_to_yojson x.name);
      ("ResolverRuleId", Some (resource_id_to_yojson x.resolver_rule_id));
    ]

let associate_resolver_query_log_config_request_to_yojson
    (x : associate_resolver_query_log_config_request) =
  assoc_to_yojson
    [
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
      ("ResolverQueryLogConfigId", Some (resource_id_to_yojson x.resolver_query_log_config_id));
    ]

let associate_resolver_endpoint_ip_address_request_to_yojson
    (x : associate_resolver_endpoint_ip_address_request) =
  assoc_to_yojson
    [
      ("IpAddress", Some (ip_address_update_to_yojson x.ip_address));
      ("ResolverEndpointId", Some (resource_id_to_yojson x.resolver_endpoint_id));
    ]

let associate_firewall_rule_group_request_to_yojson (x : associate_firewall_rule_group_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "MutationProtection",
        option_to_yojson mutation_protection_status_to_yojson x.mutation_protection );
      ("Name", Some (name_to_yojson x.name));
      ("Priority", Some (priority_to_yojson x.priority));
      ("VpcId", Some (resource_id_to_yojson x.vpc_id));
      ("FirewallRuleGroupId", Some (resource_id_to_yojson x.firewall_rule_group_id));
      ("CreatorRequestId", Some (creator_request_id_to_yojson x.creator_request_id));
    ]
