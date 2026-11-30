open Smaws_Lib.Json.SerializeHelpers
open Types

let vpc_id_to_yojson = string_to_yojson
let vm_id_to_yojson = string_to_yojson
let vm_id_list_to_yojson tree = list_to_yojson vm_id_to_yojson tree
let environment_id_to_yojson = string_to_yojson
let connector_id_to_yojson = string_to_yojson

let entitlement_type_to_yojson (x : entitlement_type) =
  match x with WINDOWS_SERVER -> `String "WINDOWS_SERVER" | Unknown_value v -> `String v

let cidr_to_yojson = string_to_yojson
let subnet_id_to_yojson = string_to_yojson
let association_id_to_yojson = string_to_yojson
let allocation_id_to_yojson = string_to_yojson
let network_acl_id_to_yojson = string_to_yojson

let vcf_version_to_yojson (x : vcf_version) =
  match x with
  | SELF_DEPLOYED -> `String "SELF_DEPLOYED"
  | VCF_5_2_2 -> `String "VCF-5.2.2"
  | VCF_5_2_1 -> `String "VCF-5.2.1"
  | Unknown_value v -> `String v

let instance_type_to_yojson (x : instance_type) =
  match x with
  | I7I_METAL_24XL -> `String "i7i.metal-24xl"
  | I4I_METAL -> `String "i4i.metal"
  | Unknown_value v -> `String v

let host_name_to_yojson = string_to_yojson

let vcf_hostnames_to_yojson (x : vcf_hostnames) =
  assoc_to_yojson
    [
      ("cloudBuilder", Some (host_name_to_yojson x.cloud_builder));
      ("sddcManager", Some (host_name_to_yojson x.sddc_manager));
      ("nsxEdge2", Some (host_name_to_yojson x.nsx_edge2));
      ("nsxEdge1", Some (host_name_to_yojson x.nsx_edge1));
      ("nsxManager3", Some (host_name_to_yojson x.nsx_manager3));
      ("nsxManager2", Some (host_name_to_yojson x.nsx_manager2));
      ("nsxManager1", Some (host_name_to_yojson x.nsx_manager1));
      ("nsx", Some (host_name_to_yojson x.nsx));
      ("vCenter", Some (host_name_to_yojson x.v_center));
    ]

let v_san_license_key_to_yojson = string_to_yojson

let connector_type_to_yojson (x : connector_type) =
  match x with
  | VCENTER -> `String "VCENTER"
  | SDDC_MANAGER -> `String "SDDC_MANAGER"
  | OPERATIONS_MANAGER -> `String "OPERATIONS_MANAGER"
  | Unknown_value v -> `String v

let appliance_fqdn_to_yojson = string_to_yojson
let secret_identifier_to_yojson = string_to_yojson
let client_token_to_yojson = string_to_yojson

let update_environment_connector_request_to_yojson (x : update_environment_connector_request) =
  assoc_to_yojson
    [
      ("secretIdentifier", option_to_yojson secret_identifier_to_yojson x.secret_identifier);
      ("applianceFqdn", option_to_yojson appliance_fqdn_to_yojson x.appliance_fqdn);
      ("connectorId", Some (connector_id_to_yojson x.connector_id));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_keys_to_yojson x.tag_keys));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let tag_value_to_yojson = string_to_yojson
let request_tag_map_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (request_tag_map_to_yojson x.tags));
      ("resourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let solution_key_to_yojson = string_to_yojson
let security_group_id_to_yojson = string_to_yojson
let security_groups_to_yojson tree = list_to_yojson security_group_id_to_yojson tree

let service_access_security_groups_to_yojson (x : service_access_security_groups) =
  assoc_to_yojson
    [ ("securityGroups", option_to_yojson security_groups_to_yojson x.security_groups) ]

let route_server_peering_to_yojson = string_to_yojson
let route_server_peering_list_to_yojson tree = list_to_yojson route_server_peering_to_yojson tree
let placement_group_id_to_yojson = string_to_yojson
let pagination_token_to_yojson = string_to_yojson
let max_results_to_yojson = int_to_yojson

let list_vm_entitlements_request_to_yojson (x : list_vm_entitlements_request) =
  assoc_to_yojson
    [
      ("entitlementType", Some (entitlement_type_to_yojson x.entitlement_type));
      ("connectorId", Some (connector_id_to_yojson x.connector_id));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (arn_to_yojson x.resource_arn)) ]

let environment_name_to_yojson = string_to_yojson

let environment_state_to_yojson (x : environment_state) =
  match x with
  | CREATE_FAILED -> `String "CREATE_FAILED"
  | DELETED -> `String "DELETED"
  | DELETING -> `String "DELETING"
  | CREATED -> `String "CREATED"
  | CREATING -> `String "CREATING"
  | Unknown_value v -> `String v

let environment_state_list_to_yojson tree = list_to_yojson environment_state_to_yojson tree

let list_environments_request_to_yojson (x : list_environments_request) =
  assoc_to_yojson
    [
      ("state", option_to_yojson environment_state_list_to_yojson x.state);
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_environment_vlans_request_to_yojson (x : list_environment_vlans_request) =
  assoc_to_yojson
    [
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let key_name_to_yojson = string_to_yojson
let dedicated_host_id_to_yojson = string_to_yojson

let list_environment_hosts_request_to_yojson (x : list_environment_hosts_request) =
  assoc_to_yojson
    [
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let list_environment_connectors_request_to_yojson (x : list_environment_connectors_request) =
  assoc_to_yojson
    [
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
    ]

let license_info_to_yojson (x : license_info) =
  assoc_to_yojson
    [
      ("vsanKey", Some (v_san_license_key_to_yojson x.vsan_key));
      ("solutionKey", Some (solution_key_to_yojson x.solution_key));
    ]

let license_info_list_to_yojson tree = list_to_yojson license_info_to_yojson tree

let initial_vlan_info_to_yojson (x : initial_vlan_info) =
  assoc_to_yojson [ ("cidr", Some (cidr_to_yojson x.cidr)) ]

let initial_vlans_to_yojson (x : initial_vlans) =
  assoc_to_yojson
    [
      ("hcxNetworkAclId", option_to_yojson network_acl_id_to_yojson x.hcx_network_acl_id);
      ( "isHcxPublic",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.is_hcx_public );
      ("expansionVlan2", Some (initial_vlan_info_to_yojson x.expansion_vlan2));
      ("expansionVlan1", Some (initial_vlan_info_to_yojson x.expansion_vlan1));
      ("hcx", Some (initial_vlan_info_to_yojson x.hcx));
      ("nsxUplink", Some (initial_vlan_info_to_yojson x.nsx_uplink));
      ("edgeVTep", Some (initial_vlan_info_to_yojson x.edge_v_tep));
      ("vTep", Some (initial_vlan_info_to_yojson x.v_tep));
      ("vSan", Some (initial_vlan_info_to_yojson x.v_san));
      ("vMotion", Some (initial_vlan_info_to_yojson x.v_motion));
      ("vmManagement", Some (initial_vlan_info_to_yojson x.vm_management));
      ("vmkManagement", Some (initial_vlan_info_to_yojson x.vmk_management));
    ]

let host_info_for_create_to_yojson (x : host_info_for_create) =
  assoc_to_yojson
    [
      ("dedicatedHostId", option_to_yojson dedicated_host_id_to_yojson x.dedicated_host_id);
      ("placementGroupId", option_to_yojson placement_group_id_to_yojson x.placement_group_id);
      ("instanceType", Some (instance_type_to_yojson x.instance_type));
      ("keyName", Some (key_name_to_yojson x.key_name));
      ("hostName", Some (host_name_to_yojson x.host_name));
    ]

let host_info_for_create_list_to_yojson tree = list_to_yojson host_info_for_create_to_yojson tree
let get_versions_request_to_yojson = unit_to_yojson

let connectivity_info_to_yojson (x : connectivity_info) =
  assoc_to_yojson
    [
      ( "privateRouteServerPeerings",
        Some (route_server_peering_list_to_yojson x.private_route_server_peerings) );
    ]

let get_environment_request_to_yojson (x : get_environment_request) =
  assoc_to_yojson [ ("environmentId", Some (environment_id_to_yojson x.environment_id)) ]

let get_depot_url_request_to_yojson (x : get_depot_url_request) =
  assoc_to_yojson
    [
      ("rotate", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.rotate);
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
    ]

let esx_version_to_yojson = string_to_yojson

let disassociate_eip_from_vlan_request_to_yojson (x : disassociate_eip_from_vlan_request) =
  assoc_to_yojson
    [
      ("associationId", Some (association_id_to_yojson x.association_id));
      ("vlanName", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.vlan_name));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let delete_environment_host_request_to_yojson (x : delete_environment_host_request) =
  assoc_to_yojson
    [
      ("hostName", Some (host_name_to_yojson x.host_name));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let delete_environment_connector_request_to_yojson (x : delete_environment_connector_request) =
  assoc_to_yojson
    [
      ("connectorId", Some (connector_id_to_yojson x.connector_id));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let delete_entitlement_request_to_yojson (x : delete_entitlement_request) =
  assoc_to_yojson
    [
      ("vmIds", Some (vm_id_list_to_yojson x.vm_ids));
      ("entitlementType", Some (entitlement_type_to_yojson x.entitlement_type));
      ("connectorId", Some (connector_id_to_yojson x.connector_id));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let create_environment_host_request_to_yojson (x : create_environment_host_request) =
  assoc_to_yojson
    [
      ("esxVersion", option_to_yojson esx_version_to_yojson x.esx_version);
      ("host", Some (host_info_for_create_to_yojson x.host));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let create_environment_connector_request_to_yojson (x : create_environment_connector_request) =
  assoc_to_yojson
    [
      ("secretIdentifier", Some (secret_identifier_to_yojson x.secret_identifier));
      ("applianceFqdn", Some (appliance_fqdn_to_yojson x.appliance_fqdn));
      ("type", Some (connector_type_to_yojson x.type_));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let create_entitlement_request_to_yojson (x : create_entitlement_request) =
  assoc_to_yojson
    [
      ("vmIds", Some (vm_id_list_to_yojson x.vm_ids));
      ("entitlementType", Some (entitlement_type_to_yojson x.entitlement_type));
      ("connectorId", Some (connector_id_to_yojson x.connector_id));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let associate_eip_to_vlan_request_to_yojson (x : associate_eip_to_vlan_request) =
  assoc_to_yojson
    [
      ("allocationId", Some (allocation_id_to_yojson x.allocation_id));
      ("vlanName", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.vlan_name));
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let delete_environment_request_to_yojson (x : delete_environment_request) =
  assoc_to_yojson
    [
      ("environmentId", Some (environment_id_to_yojson x.environment_id));
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let create_environment_request_to_yojson (x : create_environment_request) =
  assoc_to_yojson
    [
      ("siteId", option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.site_id);
      ("vcfHostnames", option_to_yojson vcf_hostnames_to_yojson x.vcf_hostnames);
      ("hosts", option_to_yojson host_info_for_create_list_to_yojson x.hosts);
      ("licenseInfo", option_to_yojson license_info_list_to_yojson x.license_info);
      ("connectivityInfo", option_to_yojson connectivity_info_to_yojson x.connectivity_info);
      ("initialVlans", Some (initial_vlans_to_yojson x.initial_vlans));
      ( "termsAccepted",
        Some (Smaws_Lib.Smithy_api.Json_serializers.boolean__to_yojson x.terms_accepted) );
      ("vcfVersion", Some (vcf_version_to_yojson x.vcf_version));
      ("serviceAccessSubnetId", Some (subnet_id_to_yojson x.service_access_subnet_id));
      ("vpcId", Some (vpc_id_to_yojson x.vpc_id));
      ( "serviceAccessSecurityGroups",
        option_to_yojson service_access_security_groups_to_yojson x.service_access_security_groups
      );
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ( "kmsKeyId",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.kms_key_id );
      ("environmentName", option_to_yojson environment_name_to_yojson x.environment_name);
      ( "clientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]
