open Smaws_Lib.Json.SerializeHelpers
open Types

let operation_id_to_yojson = string_to_yojson
let arn_to_yojson = string_to_yojson
let resource_description_to_yojson = string_to_yojson

let record_type_to_yojson (x : record_type) =
  match x with
  | CNAME -> `String "CNAME"
  | AAAA -> `String "AAAA"
  | A -> `String "A"
  | SRV -> `String "SRV"
  | Unknown_value v -> `String v

let record_tt_l_to_yojson = long_to_yojson

let dns_record_to_yojson (x : dns_record) =
  assoc_to_yojson
    [ ("TTL", Some (record_tt_l_to_yojson x.tt_l)); ("Type", Some (record_type_to_yojson x.type_)) ]

let dns_record_list_to_yojson tree = list_to_yojson dns_record_to_yojson tree

let dns_config_change_to_yojson (x : dns_config_change) =
  assoc_to_yojson [ ("DnsRecords", Some (dns_record_list_to_yojson x.dns_records)) ]

let health_check_type_to_yojson (x : health_check_type) =
  match x with
  | TCP -> `String "TCP"
  | HTTPS -> `String "HTTPS"
  | HTTP -> `String "HTTP"
  | Unknown_value v -> `String v

let resource_path_to_yojson = string_to_yojson
let failure_threshold_to_yojson = int_to_yojson

let health_check_config_to_yojson (x : health_check_config) =
  assoc_to_yojson
    [
      ("FailureThreshold", option_to_yojson failure_threshold_to_yojson x.failure_threshold);
      ("ResourcePath", option_to_yojson resource_path_to_yojson x.resource_path);
      ("Type", Some (health_check_type_to_yojson x.type_));
    ]

let service_change_to_yojson (x : service_change) =
  assoc_to_yojson
    [
      ("HealthCheckConfig", option_to_yojson health_check_config_to_yojson x.health_check_config);
      ("DnsConfig", option_to_yojson dns_config_change_to_yojson x.dns_config);
      ("Description", option_to_yojson resource_description_to_yojson x.description);
    ]

let update_service_request_to_yojson (x : update_service_request) =
  assoc_to_yojson
    [ ("Service", Some (service_change_to_yojson x.service)); ("Id", Some (arn_to_yojson x.id)) ]

let service_attribute_value_to_yojson = string_to_yojson
let service_attribute_key_to_yojson = string_to_yojson

let service_attributes_map_to_yojson tree =
  map_to_yojson service_attribute_key_to_yojson service_attribute_value_to_yojson tree

let update_service_attributes_request_to_yojson (x : update_service_attributes_request) =
  assoc_to_yojson
    [
      ("Attributes", Some (service_attributes_map_to_yojson x.attributes));
      ("ServiceId", Some (arn_to_yojson x.service_id));
    ]

let resource_id_to_yojson = string_to_yojson

let soa_change_to_yojson (x : soa_change) =
  assoc_to_yojson [ ("TTL", Some (record_tt_l_to_yojson x.tt_l)) ]

let public_dns_properties_mutable_change_to_yojson (x : public_dns_properties_mutable_change) =
  assoc_to_yojson [ ("SOA", Some (soa_change_to_yojson x.so_a)) ]

let public_dns_namespace_properties_change_to_yojson (x : public_dns_namespace_properties_change) =
  assoc_to_yojson
    [ ("DnsProperties", Some (public_dns_properties_mutable_change_to_yojson x.dns_properties)) ]

let public_dns_namespace_change_to_yojson (x : public_dns_namespace_change) =
  assoc_to_yojson
    [
      ("Properties", option_to_yojson public_dns_namespace_properties_change_to_yojson x.properties);
      ("Description", option_to_yojson resource_description_to_yojson x.description);
    ]

let update_public_dns_namespace_request_to_yojson (x : update_public_dns_namespace_request) =
  assoc_to_yojson
    [
      ("Namespace", Some (public_dns_namespace_change_to_yojson x.namespace));
      ( "UpdaterRequestId",
        Some
          (resource_id_to_yojson
             (match x.updater_request_id with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Id", Some (arn_to_yojson x.id));
    ]

let private_dns_properties_mutable_change_to_yojson (x : private_dns_properties_mutable_change) =
  assoc_to_yojson [ ("SOA", Some (soa_change_to_yojson x.so_a)) ]

let private_dns_namespace_properties_change_to_yojson (x : private_dns_namespace_properties_change)
    =
  assoc_to_yojson
    [ ("DnsProperties", Some (private_dns_properties_mutable_change_to_yojson x.dns_properties)) ]

let private_dns_namespace_change_to_yojson (x : private_dns_namespace_change) =
  assoc_to_yojson
    [
      ("Properties", option_to_yojson private_dns_namespace_properties_change_to_yojson x.properties);
      ("Description", option_to_yojson resource_description_to_yojson x.description);
    ]

let update_private_dns_namespace_request_to_yojson (x : update_private_dns_namespace_request) =
  assoc_to_yojson
    [
      ("Namespace", Some (private_dns_namespace_change_to_yojson x.namespace));
      ( "UpdaterRequestId",
        Some
          (resource_id_to_yojson
             (match x.updater_request_id with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Id", Some (arn_to_yojson x.id));
    ]

let custom_health_status_to_yojson (x : custom_health_status) =
  match x with
  | UNHEALTHY -> `String "UNHEALTHY"
  | HEALTHY -> `String "HEALTHY"
  | Unknown_value v -> `String v

let update_instance_custom_health_status_request_to_yojson
    (x : update_instance_custom_health_status_request) =
  assoc_to_yojson
    [
      ("Status", Some (custom_health_status_to_yojson x.status));
      ("InstanceId", Some (resource_id_to_yojson x.instance_id));
      ("ServiceId", Some (arn_to_yojson x.service_id));
    ]

let http_namespace_change_to_yojson (x : http_namespace_change) =
  assoc_to_yojson [ ("Description", Some (resource_description_to_yojson x.description)) ]

let update_http_namespace_request_to_yojson (x : update_http_namespace_request) =
  assoc_to_yojson
    [
      ("Namespace", Some (http_namespace_change_to_yojson x.namespace));
      ( "UpdaterRequestId",
        Some
          (resource_id_to_yojson
             (match x.updater_request_id with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Id", Some (arn_to_yojson x.id));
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

let service_type_option_to_yojson (x : service_type_option) =
  match x with HTTP -> `String "HTTP" | Unknown_value v -> `String v

let aws_account_id_to_yojson = string_to_yojson
let service_name_to_yojson = string_to_yojson

let routing_policy_to_yojson (x : routing_policy) =
  match x with
  | WEIGHTED -> `String "WEIGHTED"
  | MULTIVALUE -> `String "MULTIVALUE"
  | Unknown_value v -> `String v

let dns_config_to_yojson (x : dns_config) =
  assoc_to_yojson
    [
      ("DnsRecords", Some (dns_record_list_to_yojson x.dns_records));
      ("RoutingPolicy", option_to_yojson routing_policy_to_yojson x.routing_policy);
      ("NamespaceId", option_to_yojson resource_id_to_yojson x.namespace_id);
    ]

let health_check_custom_config_to_yojson (x : health_check_custom_config) =
  assoc_to_yojson
    [ ("FailureThreshold", option_to_yojson failure_threshold_to_yojson x.failure_threshold) ]

let service_filter_name_to_yojson (x : service_filter_name) =
  match x with
  | RESOURCE_OWNER -> `String "RESOURCE_OWNER"
  | NAMESPACE_ID -> `String "NAMESPACE_ID"
  | Unknown_value v -> `String v

let filter_value_to_yojson = string_to_yojson
let filter_values_to_yojson tree = list_to_yojson filter_value_to_yojson tree

let filter_condition_to_yojson (x : filter_condition) =
  match x with
  | BEGINS_WITH -> `String "BEGINS_WITH"
  | BETWEEN -> `String "BETWEEN"
  | IN -> `String "IN"
  | EQ -> `String "EQ"
  | Unknown_value v -> `String v

let service_filter_to_yojson (x : service_filter) =
  assoc_to_yojson
    [
      ("Condition", option_to_yojson filter_condition_to_yojson x.condition);
      ("Values", Some (filter_values_to_yojson x.values));
      ("Name", Some (service_filter_name_to_yojson x.name));
    ]

let service_filters_to_yojson tree = list_to_yojson service_filter_to_yojson tree
let service_attribute_key_list_to_yojson tree = list_to_yojson service_attribute_key_to_yojson tree
let so_a_to_yojson (x : so_a) = assoc_to_yojson [ ("TTL", Some (record_tt_l_to_yojson x.tt_l)) ]
let instance_id_to_yojson = string_to_yojson
let attr_value_to_yojson = string_to_yojson
let attr_key_to_yojson = string_to_yojson
let attributes_to_yojson tree = map_to_yojson attr_key_to_yojson attr_value_to_yojson tree

let register_instance_request_to_yojson (x : register_instance_request) =
  assoc_to_yojson
    [
      ("Attributes", Some (attributes_to_yojson x.attributes));
      ( "CreatorRequestId",
        Some
          (resource_id_to_yojson
             (match x.creator_request_id with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("InstanceId", Some (instance_id_to_yojson x.instance_id));
      ("ServiceId", Some (arn_to_yojson x.service_id));
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (amazon_resource_name_to_yojson x.resource_ar_n)) ]

let next_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_services_request_to_yojson (x : list_services_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson service_filters_to_yojson x.filters);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let operation_filter_name_to_yojson (x : operation_filter_name) =
  match x with
  | UPDATE_DATE -> `String "UPDATE_DATE"
  | TYPE -> `String "TYPE"
  | STATUS -> `String "STATUS"
  | SERVICE_ID -> `String "SERVICE_ID"
  | NAMESPACE_ID -> `String "NAMESPACE_ID"
  | Unknown_value v -> `String v

let operation_filter_to_yojson (x : operation_filter) =
  assoc_to_yojson
    [
      ("Condition", option_to_yojson filter_condition_to_yojson x.condition);
      ("Values", Some (filter_values_to_yojson x.values));
      ("Name", Some (operation_filter_name_to_yojson x.name));
    ]

let operation_filters_to_yojson tree = list_to_yojson operation_filter_to_yojson tree

let list_operations_request_to_yojson (x : list_operations_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson operation_filters_to_yojson x.filters);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let namespace_name_to_yojson = string_to_yojson

let namespace_filter_name_to_yojson (x : namespace_filter_name) =
  match x with
  | RESOURCE_OWNER -> `String "RESOURCE_OWNER"
  | HTTP_NAME -> `String "HTTP_NAME"
  | NAME -> `String "NAME"
  | TYPE -> `String "TYPE"
  | Unknown_value v -> `String v

let namespace_filter_to_yojson (x : namespace_filter) =
  assoc_to_yojson
    [
      ("Condition", option_to_yojson filter_condition_to_yojson x.condition);
      ("Values", Some (filter_values_to_yojson x.values));
      ("Name", Some (namespace_filter_name_to_yojson x.name));
    ]

let namespace_filters_to_yojson tree = list_to_yojson namespace_filter_to_yojson tree

let list_namespaces_request_to_yojson (x : list_namespaces_request) =
  assoc_to_yojson
    [
      ("Filters", option_to_yojson namespace_filters_to_yojson x.filters);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_instances_request_to_yojson (x : list_instances_request) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ServiceId", Some (arn_to_yojson x.service_id));
    ]

let get_service_attributes_request_to_yojson (x : get_service_attributes_request) =
  assoc_to_yojson [ ("ServiceId", Some (arn_to_yojson x.service_id)) ]

let get_service_request_to_yojson (x : get_service_request) =
  assoc_to_yojson [ ("Id", Some (arn_to_yojson x.id)) ]

let get_operation_request_to_yojson (x : get_operation_request) =
  assoc_to_yojson
    [
      ("OwnerAccount", option_to_yojson aws_account_id_to_yojson x.owner_account);
      ("OperationId", Some (operation_id_to_yojson x.operation_id));
    ]

let get_namespace_request_to_yojson (x : get_namespace_request) =
  assoc_to_yojson [ ("Id", Some (arn_to_yojson x.id)) ]

let instance_id_list_to_yojson tree = list_to_yojson resource_id_to_yojson tree

let get_instances_health_status_request_to_yojson (x : get_instances_health_status_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("Instances", option_to_yojson instance_id_list_to_yojson x.instances);
      ("ServiceId", Some (arn_to_yojson x.service_id));
    ]

let get_instance_request_to_yojson (x : get_instance_request) =
  assoc_to_yojson
    [
      ("InstanceId", Some (resource_id_to_yojson x.instance_id));
      ("ServiceId", Some (arn_to_yojson x.service_id));
    ]

let discover_instances_revision_request_to_yojson (x : discover_instances_revision_request) =
  assoc_to_yojson
    [
      ("OwnerAccount", option_to_yojson aws_account_id_to_yojson x.owner_account);
      ("ServiceName", Some (service_name_to_yojson x.service_name));
      ("NamespaceName", Some (namespace_name_to_yojson x.namespace_name));
    ]

let namespace_name_http_to_yojson = string_to_yojson
let discover_max_results_to_yojson = int_to_yojson

let health_status_filter_to_yojson (x : health_status_filter) =
  match x with
  | HEALTHY_OR_ELSE_ALL -> `String "HEALTHY_OR_ELSE_ALL"
  | ALL -> `String "ALL"
  | UNHEALTHY -> `String "UNHEALTHY"
  | HEALTHY -> `String "HEALTHY"
  | Unknown_value v -> `String v

let discover_instances_request_to_yojson (x : discover_instances_request) =
  assoc_to_yojson
    [
      ("OwnerAccount", option_to_yojson aws_account_id_to_yojson x.owner_account);
      ("HealthStatus", option_to_yojson health_status_filter_to_yojson x.health_status);
      ("OptionalParameters", option_to_yojson attributes_to_yojson x.optional_parameters);
      ("QueryParameters", option_to_yojson attributes_to_yojson x.query_parameters);
      ("MaxResults", option_to_yojson discover_max_results_to_yojson x.max_results);
      ("ServiceName", Some (service_name_to_yojson x.service_name));
      ("NamespaceName", Some (namespace_name_to_yojson x.namespace_name));
    ]

let deregister_instance_request_to_yojson (x : deregister_instance_request) =
  assoc_to_yojson
    [
      ("InstanceId", Some (resource_id_to_yojson x.instance_id));
      ("ServiceId", Some (arn_to_yojson x.service_id));
    ]

let delete_service_attributes_request_to_yojson (x : delete_service_attributes_request) =
  assoc_to_yojson
    [
      ("Attributes", Some (service_attribute_key_list_to_yojson x.attributes));
      ("ServiceId", Some (arn_to_yojson x.service_id));
    ]

let delete_service_request_to_yojson (x : delete_service_request) =
  assoc_to_yojson [ ("Id", Some (arn_to_yojson x.id)) ]

let delete_namespace_request_to_yojson (x : delete_namespace_request) =
  assoc_to_yojson [ ("Id", Some (arn_to_yojson x.id)) ]

let create_service_request_to_yojson (x : create_service_request) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson service_type_option_to_yojson x.type_);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "HealthCheckCustomConfig",
        option_to_yojson health_check_custom_config_to_yojson x.health_check_custom_config );
      ("HealthCheckConfig", option_to_yojson health_check_config_to_yojson x.health_check_config);
      ("DnsConfig", option_to_yojson dns_config_to_yojson x.dns_config);
      ("Description", option_to_yojson resource_description_to_yojson x.description);
      ( "CreatorRequestId",
        Some
          (resource_id_to_yojson
             (match x.creator_request_id with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("NamespaceId", option_to_yojson arn_to_yojson x.namespace_id);
      ("Name", Some (service_name_to_yojson x.name));
    ]

let namespace_name_public_to_yojson = string_to_yojson

let public_dns_properties_mutable_to_yojson (x : public_dns_properties_mutable) =
  assoc_to_yojson [ ("SOA", Some (so_a_to_yojson x.so_a)) ]

let public_dns_namespace_properties_to_yojson (x : public_dns_namespace_properties) =
  assoc_to_yojson
    [ ("DnsProperties", Some (public_dns_properties_mutable_to_yojson x.dns_properties)) ]

let create_public_dns_namespace_request_to_yojson (x : create_public_dns_namespace_request) =
  assoc_to_yojson
    [
      ("Properties", option_to_yojson public_dns_namespace_properties_to_yojson x.properties);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Description", option_to_yojson resource_description_to_yojson x.description);
      ( "CreatorRequestId",
        Some
          (resource_id_to_yojson
             (match x.creator_request_id with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Name", Some (namespace_name_public_to_yojson x.name));
    ]

let namespace_name_private_to_yojson = string_to_yojson

let private_dns_properties_mutable_to_yojson (x : private_dns_properties_mutable) =
  assoc_to_yojson [ ("SOA", Some (so_a_to_yojson x.so_a)) ]

let private_dns_namespace_properties_to_yojson (x : private_dns_namespace_properties) =
  assoc_to_yojson
    [ ("DnsProperties", Some (private_dns_properties_mutable_to_yojson x.dns_properties)) ]

let create_private_dns_namespace_request_to_yojson (x : create_private_dns_namespace_request) =
  assoc_to_yojson
    [
      ("Properties", option_to_yojson private_dns_namespace_properties_to_yojson x.properties);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Vpc", Some (resource_id_to_yojson x.vpc));
      ("Description", option_to_yojson resource_description_to_yojson x.description);
      ( "CreatorRequestId",
        Some
          (resource_id_to_yojson
             (match x.creator_request_id with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Name", Some (namespace_name_private_to_yojson x.name));
    ]

let create_http_namespace_request_to_yojson (x : create_http_namespace_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Description", option_to_yojson resource_description_to_yojson x.description);
      ( "CreatorRequestId",
        Some
          (resource_id_to_yojson
             (match x.creator_request_id with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("Name", Some (namespace_name_http_to_yojson x.name));
    ]
