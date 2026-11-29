open Smaws_Lib.Json.SerializeHelpers
open Types

let owner_account_to_yojson = string_to_yojson
let virtual_interface_id_to_yojson = string_to_yojson
let location_code_to_yojson = string_to_yojson
let connection_id_to_yojson = string_to_yojson
let virtual_interface_name_to_yojson = string_to_yojson
let vla_n_to_yojson = int_to_yojson
let as_n_to_yojson = int_to_yojson
let long_asn_to_yojson = long_to_yojson
let bgp_auth_key_to_yojson = string_to_yojson
let amazon_address_to_yojson = string_to_yojson
let customer_address_to_yojson = string_to_yojson

let address_family_to_yojson (x : address_family) =
  match x with IPv6 -> `String "ipv6" | IPv4 -> `String "ipv4" | Unknown_value v -> `String v

let mt_u_to_yojson = int_to_yojson
let virtual_gateway_id_to_yojson = string_to_yojson
let direct_connect_gateway_id_to_yojson = string_to_yojson
let cid_r_to_yojson = string_to_yojson

let route_filter_prefix_to_yojson (x : route_filter_prefix) =
  assoc_to_yojson [ ("cidr", option_to_yojson cid_r_to_yojson x.cidr) ]

let route_filter_prefix_list_to_yojson tree = list_to_yojson route_filter_prefix_to_yojson tree
let bgp_peer_id_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("value", option_to_yojson tag_value_to_yojson x.value);
      ("key", Some (tag_key_to_yojson x.key));
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree
let rate_limit_to_yojson = string_to_yojson
let pagination_token_to_yojson = string_to_yojson
let test_id_to_yojson = string_to_yojson
let bgp_peer_id_list_to_yojson tree = list_to_yojson bgp_peer_id_to_yojson tree
let failure_test_history_status_to_yojson = string_to_yojson
let test_duration_to_yojson = int_to_yojson
let enable_site_link_to_yojson = bool_to_yojson

let update_virtual_interface_attributes_request_to_yojson
    (x : update_virtual_interface_attributes_request) =
  assoc_to_yojson
    [
      ("rateLimit", option_to_yojson rate_limit_to_yojson x.rate_limit);
      ( "virtualInterfaceName",
        option_to_yojson virtual_interface_name_to_yojson x.virtual_interface_name );
      ("enableSiteLink", option_to_yojson enable_site_link_to_yojson x.enable_site_link);
      ("mtu", option_to_yojson mt_u_to_yojson x.mtu);
      ("virtualInterfaceId", Some (virtual_interface_id_to_yojson x.virtual_interface_id));
    ]

let lag_id_to_yojson = string_to_yojson
let lag_name_to_yojson = string_to_yojson
let count_to_yojson = int_to_yojson
let encryption_mode_to_yojson = string_to_yojson

let update_lag_request_to_yojson (x : update_lag_request) =
  assoc_to_yojson
    [
      ("encryptionMode", option_to_yojson encryption_mode_to_yojson x.encryption_mode);
      ("minimumLinks", option_to_yojson count_to_yojson x.minimum_links);
      ("lagName", option_to_yojson lag_name_to_yojson x.lag_name);
      ("lagId", Some (lag_id_to_yojson x.lag_id));
    ]

let bandwidth_to_yojson = string_to_yojson
let connection_name_to_yojson = string_to_yojson
let provider_name_to_yojson = string_to_yojson
let secret_ar_n_to_yojson = string_to_yojson
let ckn_to_yojson = string_to_yojson
let direct_connect_gateway_name_to_yojson = string_to_yojson

let update_direct_connect_gateway_request_to_yojson (x : update_direct_connect_gateway_request) =
  assoc_to_yojson
    [
      ( "newDirectConnectGatewayName",
        Some (direct_connect_gateway_name_to_yojson x.new_direct_connect_gateway_name) );
      ( "directConnectGatewayId",
        Some (direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id) );
    ]

let direct_connect_gateway_association_id_to_yojson = string_to_yojson

let update_direct_connect_gateway_association_request_to_yojson
    (x : update_direct_connect_gateway_association_request) =
  assoc_to_yojson
    [
      ( "removeAllowedPrefixesToDirectConnectGateway",
        option_to_yojson route_filter_prefix_list_to_yojson
          x.remove_allowed_prefixes_to_direct_connect_gateway );
      ( "addAllowedPrefixesToDirectConnectGateway",
        option_to_yojson route_filter_prefix_list_to_yojson
          x.add_allowed_prefixes_to_direct_connect_gateway );
      ( "associationId",
        option_to_yojson direct_connect_gateway_association_id_to_yojson x.association_id );
    ]

let update_connection_request_to_yojson (x : update_connection_request) =
  assoc_to_yojson
    [
      ("encryptionMode", option_to_yojson encryption_mode_to_yojson x.encryption_mode);
      ("connectionName", option_to_yojson connection_name_to_yojson x.connection_name);
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let resource_arn_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let stop_bgp_failover_test_request_to_yojson (x : stop_bgp_failover_test_request) =
  assoc_to_yojson
    [ ("virtualInterfaceId", Some (virtual_interface_id_to_yojson x.virtual_interface_id)) ]

let start_bgp_failover_test_request_to_yojson (x : start_bgp_failover_test_request) =
  assoc_to_yojson
    [
      ("testDurationInMinutes", option_to_yojson test_duration_to_yojson x.test_duration_in_minutes);
      ("bgpPeers", option_to_yojson bgp_peer_id_list_to_yojson x.bgp_peers);
      ("virtualInterfaceId", Some (virtual_interface_id_to_yojson x.virtual_interface_id));
    ]

let router_type_identifier_to_yojson = string_to_yojson
let resource_arn_list_to_yojson tree = list_to_yojson resource_arn_to_yojson tree
let request_mac_sec_to_yojson = bool_to_yojson
let max_result_set_size_to_yojson = int_to_yojson

let list_virtual_interface_test_history_request_to_yojson
    (x : list_virtual_interface_test_history_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_result_set_size_to_yojson x.max_results);
      ("status", option_to_yojson failure_test_history_status_to_yojson x.status);
      ("bgpPeers", option_to_yojson bgp_peer_id_list_to_yojson x.bgp_peers);
      ("virtualInterfaceId", option_to_yojson virtual_interface_id_to_yojson x.virtual_interface_id);
      ("testId", option_to_yojson test_id_to_yojson x.test_id);
    ]

let disassociate_mac_sec_key_request_to_yojson (x : disassociate_mac_sec_key_request) =
  assoc_to_yojson
    [
      ("secretARN", Some (secret_ar_n_to_yojson x.secret_ar_n));
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let disassociate_connection_from_lag_request_to_yojson
    (x : disassociate_connection_from_lag_request) =
  assoc_to_yojson
    [
      ("lagId", Some (lag_id_to_yojson x.lag_id));
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let describe_virtual_interfaces_request_to_yojson (x : describe_virtual_interfaces_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_result_set_size_to_yojson x.max_results);
      ("virtualInterfaceId", option_to_yojson virtual_interface_id_to_yojson x.virtual_interface_id);
      ("connectionId", option_to_yojson connection_id_to_yojson x.connection_id);
    ]

let describe_tags_request_to_yojson (x : describe_tags_request) =
  assoc_to_yojson [ ("resourceArns", Some (resource_arn_list_to_yojson x.resource_arns)) ]

let describe_router_configuration_request_to_yojson (x : describe_router_configuration_request) =
  assoc_to_yojson
    [
      ( "routerTypeIdentifier",
        option_to_yojson router_type_identifier_to_yojson x.router_type_identifier );
      ("virtualInterfaceId", Some (virtual_interface_id_to_yojson x.virtual_interface_id));
    ]

let loa_content_type_to_yojson (x : loa_content_type) =
  match x with PDF -> `String "application/pdf" | Unknown_value v -> `String v

let describe_loa_request_to_yojson (x : describe_loa_request) =
  assoc_to_yojson
    [
      ("loaContentType", option_to_yojson loa_content_type_to_yojson x.loa_content_type);
      ("providerName", option_to_yojson provider_name_to_yojson x.provider_name);
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let describe_lags_request_to_yojson (x : describe_lags_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_result_set_size_to_yojson x.max_results);
      ("lagId", option_to_yojson lag_id_to_yojson x.lag_id);
    ]

let interconnect_id_to_yojson = string_to_yojson
let interconnect_name_to_yojson = string_to_yojson

let describe_interconnects_request_to_yojson (x : describe_interconnects_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_result_set_size_to_yojson x.max_results);
      ("interconnectId", option_to_yojson interconnect_id_to_yojson x.interconnect_id);
    ]

let describe_interconnect_loa_request_to_yojson (x : describe_interconnect_loa_request) =
  assoc_to_yojson
    [
      ("loaContentType", option_to_yojson loa_content_type_to_yojson x.loa_content_type);
      ("providerName", option_to_yojson provider_name_to_yojson x.provider_name);
      ("interconnectId", Some (interconnect_id_to_yojson x.interconnect_id));
    ]

let describe_hosted_connections_request_to_yojson (x : describe_hosted_connections_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_result_set_size_to_yojson x.max_results);
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let describe_direct_connect_gateways_request_to_yojson
    (x : describe_direct_connect_gateways_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_result_set_size_to_yojson x.max_results);
      ( "directConnectGatewayId",
        option_to_yojson direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id );
    ]

let describe_direct_connect_gateway_attachments_request_to_yojson
    (x : describe_direct_connect_gateway_attachments_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_result_set_size_to_yojson x.max_results);
      ("virtualInterfaceId", option_to_yojson virtual_interface_id_to_yojson x.virtual_interface_id);
      ( "directConnectGatewayId",
        option_to_yojson direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id );
    ]

let associated_gateway_id_to_yojson = string_to_yojson

let describe_direct_connect_gateway_associations_request_to_yojson
    (x : describe_direct_connect_gateway_associations_request) =
  assoc_to_yojson
    [
      ("virtualGatewayId", option_to_yojson virtual_gateway_id_to_yojson x.virtual_gateway_id);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_result_set_size_to_yojson x.max_results);
      ( "directConnectGatewayId",
        option_to_yojson direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id );
      ( "associatedGatewayId",
        option_to_yojson associated_gateway_id_to_yojson x.associated_gateway_id );
      ( "associationId",
        option_to_yojson direct_connect_gateway_association_id_to_yojson x.association_id );
    ]

let direct_connect_gateway_association_proposal_id_to_yojson = string_to_yojson

let describe_direct_connect_gateway_association_proposals_request_to_yojson
    (x : describe_direct_connect_gateway_association_proposals_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_result_set_size_to_yojson x.max_results);
      ( "associatedGatewayId",
        option_to_yojson associated_gateway_id_to_yojson x.associated_gateway_id );
      ( "proposalId",
        option_to_yojson direct_connect_gateway_association_proposal_id_to_yojson x.proposal_id );
      ( "directConnectGatewayId",
        option_to_yojson direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id );
    ]

let agreement_name_to_yojson = string_to_yojson

let describe_connections_on_interconnect_request_to_yojson
    (x : describe_connections_on_interconnect_request) =
  assoc_to_yojson [ ("interconnectId", Some (interconnect_id_to_yojson x.interconnect_id)) ]

let describe_connections_request_to_yojson (x : describe_connections_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson max_result_set_size_to_yojson x.max_results);
      ("connectionId", option_to_yojson connection_id_to_yojson x.connection_id);
    ]

let describe_connection_loa_request_to_yojson (x : describe_connection_loa_request) =
  assoc_to_yojson
    [
      ("loaContentType", option_to_yojson loa_content_type_to_yojson x.loa_content_type);
      ("providerName", option_to_yojson provider_name_to_yojson x.provider_name);
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let delete_virtual_interface_request_to_yojson (x : delete_virtual_interface_request) =
  assoc_to_yojson
    [ ("virtualInterfaceId", Some (virtual_interface_id_to_yojson x.virtual_interface_id)) ]

let delete_lag_request_to_yojson (x : delete_lag_request) =
  assoc_to_yojson [ ("lagId", Some (lag_id_to_yojson x.lag_id)) ]

let delete_interconnect_request_to_yojson (x : delete_interconnect_request) =
  assoc_to_yojson [ ("interconnectId", Some (interconnect_id_to_yojson x.interconnect_id)) ]

let delete_direct_connect_gateway_association_proposal_request_to_yojson
    (x : delete_direct_connect_gateway_association_proposal_request) =
  assoc_to_yojson
    [
      ("proposalId", Some (direct_connect_gateway_association_proposal_id_to_yojson x.proposal_id));
    ]

let delete_direct_connect_gateway_association_request_to_yojson
    (x : delete_direct_connect_gateway_association_request) =
  assoc_to_yojson
    [
      ("virtualGatewayId", option_to_yojson virtual_gateway_id_to_yojson x.virtual_gateway_id);
      ( "directConnectGatewayId",
        option_to_yojson direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id );
      ( "associationId",
        option_to_yojson direct_connect_gateway_association_id_to_yojson x.association_id );
    ]

let delete_direct_connect_gateway_request_to_yojson (x : delete_direct_connect_gateway_request) =
  assoc_to_yojson
    [
      ( "directConnectGatewayId",
        Some (direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id) );
    ]

let delete_connection_request_to_yojson (x : delete_connection_request) =
  assoc_to_yojson [ ("connectionId", Some (connection_id_to_yojson x.connection_id)) ]

let delete_bgp_peer_request_to_yojson (x : delete_bgp_peer_request) =
  assoc_to_yojson
    [
      ("bgpPeerId", option_to_yojson bgp_peer_id_to_yojson x.bgp_peer_id);
      ("customerAddress", option_to_yojson customer_address_to_yojson x.customer_address);
      ("asnLong", option_to_yojson long_asn_to_yojson x.asn_long);
      ("asn", option_to_yojson as_n_to_yojson x.asn);
      ("virtualInterfaceId", option_to_yojson virtual_interface_id_to_yojson x.virtual_interface_id);
    ]

let new_transit_virtual_interface_to_yojson (x : new_transit_virtual_interface) =
  assoc_to_yojson
    [
      ("rateLimit", option_to_yojson rate_limit_to_yojson x.rate_limit);
      ("enableSiteLink", option_to_yojson enable_site_link_to_yojson x.enable_site_link);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "directConnectGatewayId",
        option_to_yojson direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id );
      ("addressFamily", option_to_yojson address_family_to_yojson x.address_family);
      ("customerAddress", option_to_yojson customer_address_to_yojson x.customer_address);
      ("amazonAddress", option_to_yojson amazon_address_to_yojson x.amazon_address);
      ("authKey", option_to_yojson bgp_auth_key_to_yojson x.auth_key);
      ("mtu", option_to_yojson mt_u_to_yojson x.mtu);
      ("asnLong", option_to_yojson long_asn_to_yojson x.asn_long);
      ("asn", option_to_yojson as_n_to_yojson x.asn);
      ("vlan", option_to_yojson vla_n_to_yojson x.vlan);
      ( "virtualInterfaceName",
        option_to_yojson virtual_interface_name_to_yojson x.virtual_interface_name );
    ]

let create_transit_virtual_interface_request_to_yojson
    (x : create_transit_virtual_interface_request) =
  assoc_to_yojson
    [
      ( "newTransitVirtualInterface",
        Some (new_transit_virtual_interface_to_yojson x.new_transit_virtual_interface) );
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let new_public_virtual_interface_to_yojson (x : new_public_virtual_interface) =
  assoc_to_yojson
    [
      ("rateLimit", option_to_yojson rate_limit_to_yojson x.rate_limit);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "routeFilterPrefixes",
        option_to_yojson route_filter_prefix_list_to_yojson x.route_filter_prefixes );
      ("addressFamily", option_to_yojson address_family_to_yojson x.address_family);
      ("customerAddress", option_to_yojson customer_address_to_yojson x.customer_address);
      ("amazonAddress", option_to_yojson amazon_address_to_yojson x.amazon_address);
      ("authKey", option_to_yojson bgp_auth_key_to_yojson x.auth_key);
      ("asnLong", option_to_yojson long_asn_to_yojson x.asn_long);
      ("asn", option_to_yojson as_n_to_yojson x.asn);
      ("vlan", Some (vla_n_to_yojson x.vlan));
      ("virtualInterfaceName", Some (virtual_interface_name_to_yojson x.virtual_interface_name));
    ]

let create_public_virtual_interface_request_to_yojson (x : create_public_virtual_interface_request)
    =
  assoc_to_yojson
    [
      ( "newPublicVirtualInterface",
        Some (new_public_virtual_interface_to_yojson x.new_public_virtual_interface) );
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let new_private_virtual_interface_to_yojson (x : new_private_virtual_interface) =
  assoc_to_yojson
    [
      ("rateLimit", option_to_yojson rate_limit_to_yojson x.rate_limit);
      ("enableSiteLink", option_to_yojson enable_site_link_to_yojson x.enable_site_link);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "directConnectGatewayId",
        option_to_yojson direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id );
      ("virtualGatewayId", option_to_yojson virtual_gateway_id_to_yojson x.virtual_gateway_id);
      ("addressFamily", option_to_yojson address_family_to_yojson x.address_family);
      ("customerAddress", option_to_yojson customer_address_to_yojson x.customer_address);
      ("amazonAddress", option_to_yojson amazon_address_to_yojson x.amazon_address);
      ("authKey", option_to_yojson bgp_auth_key_to_yojson x.auth_key);
      ("mtu", option_to_yojson mt_u_to_yojson x.mtu);
      ("asnLong", option_to_yojson long_asn_to_yojson x.asn_long);
      ("asn", option_to_yojson as_n_to_yojson x.asn);
      ("vlan", Some (vla_n_to_yojson x.vlan));
      ("virtualInterfaceName", Some (virtual_interface_name_to_yojson x.virtual_interface_name));
    ]

let create_private_virtual_interface_request_to_yojson
    (x : create_private_virtual_interface_request) =
  assoc_to_yojson
    [
      ( "newPrivateVirtualInterface",
        Some (new_private_virtual_interface_to_yojson x.new_private_virtual_interface) );
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let create_lag_request_to_yojson (x : create_lag_request) =
  assoc_to_yojson
    [
      ("requestMACSec", option_to_yojson request_mac_sec_to_yojson x.request_mac_sec);
      ("providerName", option_to_yojson provider_name_to_yojson x.provider_name);
      ("childConnectionTags", option_to_yojson tag_list_to_yojson x.child_connection_tags);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("connectionId", option_to_yojson connection_id_to_yojson x.connection_id);
      ("lagName", Some (lag_name_to_yojson x.lag_name));
      ("connectionsBandwidth", Some (bandwidth_to_yojson x.connections_bandwidth));
      ("location", Some (location_code_to_yojson x.location));
      ("numberOfConnections", Some (count_to_yojson x.number_of_connections));
    ]

let create_interconnect_request_to_yojson (x : create_interconnect_request) =
  assoc_to_yojson
    [
      ("requestMACSec", option_to_yojson request_mac_sec_to_yojson x.request_mac_sec);
      ("providerName", option_to_yojson provider_name_to_yojson x.provider_name);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("lagId", option_to_yojson lag_id_to_yojson x.lag_id);
      ("location", Some (location_code_to_yojson x.location));
      ("bandwidth", Some (bandwidth_to_yojson x.bandwidth));
      ("interconnectName", Some (interconnect_name_to_yojson x.interconnect_name));
    ]

let gateway_id_to_associate_to_yojson = string_to_yojson

let create_direct_connect_gateway_association_proposal_request_to_yojson
    (x : create_direct_connect_gateway_association_proposal_request) =
  assoc_to_yojson
    [
      ( "removeAllowedPrefixesToDirectConnectGateway",
        option_to_yojson route_filter_prefix_list_to_yojson
          x.remove_allowed_prefixes_to_direct_connect_gateway );
      ( "addAllowedPrefixesToDirectConnectGateway",
        option_to_yojson route_filter_prefix_list_to_yojson
          x.add_allowed_prefixes_to_direct_connect_gateway );
      ("gatewayId", Some (gateway_id_to_associate_to_yojson x.gateway_id));
      ( "directConnectGatewayOwnerAccount",
        Some (owner_account_to_yojson x.direct_connect_gateway_owner_account) );
      ( "directConnectGatewayId",
        Some (direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id) );
    ]

let create_direct_connect_gateway_association_request_to_yojson
    (x : create_direct_connect_gateway_association_request) =
  assoc_to_yojson
    [
      ("virtualGatewayId", option_to_yojson virtual_gateway_id_to_yojson x.virtual_gateway_id);
      ( "addAllowedPrefixesToDirectConnectGateway",
        option_to_yojson route_filter_prefix_list_to_yojson
          x.add_allowed_prefixes_to_direct_connect_gateway );
      ("gatewayId", option_to_yojson gateway_id_to_associate_to_yojson x.gateway_id);
      ( "directConnectGatewayId",
        Some (direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id) );
    ]

let create_direct_connect_gateway_request_to_yojson (x : create_direct_connect_gateway_request) =
  assoc_to_yojson
    [
      ("amazonSideAsn", option_to_yojson long_asn_to_yojson x.amazon_side_asn);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "directConnectGatewayName",
        Some (direct_connect_gateway_name_to_yojson x.direct_connect_gateway_name) );
    ]

let create_connection_request_to_yojson (x : create_connection_request) =
  assoc_to_yojson
    [
      ("requestMACSec", option_to_yojson request_mac_sec_to_yojson x.request_mac_sec);
      ("providerName", option_to_yojson provider_name_to_yojson x.provider_name);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("lagId", option_to_yojson lag_id_to_yojson x.lag_id);
      ("connectionName", Some (connection_name_to_yojson x.connection_name));
      ("bandwidth", Some (bandwidth_to_yojson x.bandwidth));
      ("location", Some (location_code_to_yojson x.location));
    ]

let new_bgp_peer_to_yojson (x : new_bgp_peer) =
  assoc_to_yojson
    [
      ("customerAddress", option_to_yojson customer_address_to_yojson x.customer_address);
      ("amazonAddress", option_to_yojson amazon_address_to_yojson x.amazon_address);
      ("addressFamily", option_to_yojson address_family_to_yojson x.address_family);
      ("authKey", option_to_yojson bgp_auth_key_to_yojson x.auth_key);
      ("asnLong", option_to_yojson long_asn_to_yojson x.asn_long);
      ("asn", option_to_yojson as_n_to_yojson x.asn);
    ]

let create_bgp_peer_request_to_yojson (x : create_bgp_peer_request) =
  assoc_to_yojson
    [
      ("newBGPPeer", option_to_yojson new_bgp_peer_to_yojson x.new_bgp_peer);
      ("virtualInterfaceId", option_to_yojson virtual_interface_id_to_yojson x.virtual_interface_id);
    ]

let confirm_transit_virtual_interface_request_to_yojson
    (x : confirm_transit_virtual_interface_request) =
  assoc_to_yojson
    [
      ( "directConnectGatewayId",
        Some (direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id) );
      ("virtualInterfaceId", Some (virtual_interface_id_to_yojson x.virtual_interface_id));
    ]

let confirm_public_virtual_interface_request_to_yojson
    (x : confirm_public_virtual_interface_request) =
  assoc_to_yojson
    [ ("virtualInterfaceId", Some (virtual_interface_id_to_yojson x.virtual_interface_id)) ]

let confirm_private_virtual_interface_request_to_yojson
    (x : confirm_private_virtual_interface_request) =
  assoc_to_yojson
    [
      ( "directConnectGatewayId",
        option_to_yojson direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id );
      ("virtualGatewayId", option_to_yojson virtual_gateway_id_to_yojson x.virtual_gateway_id);
      ("virtualInterfaceId", Some (virtual_interface_id_to_yojson x.virtual_interface_id));
    ]

let confirm_customer_agreement_request_to_yojson (x : confirm_customer_agreement_request) =
  assoc_to_yojson [ ("agreementName", option_to_yojson agreement_name_to_yojson x.agreement_name) ]

let confirm_connection_request_to_yojson (x : confirm_connection_request) =
  assoc_to_yojson [ ("connectionId", Some (connection_id_to_yojson x.connection_id)) ]

let associate_virtual_interface_request_to_yojson (x : associate_virtual_interface_request) =
  assoc_to_yojson
    [
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
      ("virtualInterfaceId", Some (virtual_interface_id_to_yojson x.virtual_interface_id));
    ]

let cak_to_yojson = string_to_yojson

let associate_mac_sec_key_request_to_yojson (x : associate_mac_sec_key_request) =
  assoc_to_yojson
    [
      ("cak", option_to_yojson cak_to_yojson x.cak);
      ("ckn", option_to_yojson ckn_to_yojson x.ckn);
      ("secretARN", option_to_yojson secret_ar_n_to_yojson x.secret_ar_n);
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let associate_hosted_connection_request_to_yojson (x : associate_hosted_connection_request) =
  assoc_to_yojson
    [
      ("parentConnectionId", Some (connection_id_to_yojson x.parent_connection_id));
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let associate_connection_with_lag_request_to_yojson (x : associate_connection_with_lag_request) =
  assoc_to_yojson
    [
      ("lagId", Some (lag_id_to_yojson x.lag_id));
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let new_transit_virtual_interface_allocation_to_yojson
    (x : new_transit_virtual_interface_allocation) =
  assoc_to_yojson
    [
      ("rateLimit", option_to_yojson rate_limit_to_yojson x.rate_limit);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("addressFamily", option_to_yojson address_family_to_yojson x.address_family);
      ("customerAddress", option_to_yojson customer_address_to_yojson x.customer_address);
      ("amazonAddress", option_to_yojson amazon_address_to_yojson x.amazon_address);
      ("authKey", option_to_yojson bgp_auth_key_to_yojson x.auth_key);
      ("mtu", option_to_yojson mt_u_to_yojson x.mtu);
      ("asnLong", option_to_yojson long_asn_to_yojson x.asn_long);
      ("asn", option_to_yojson as_n_to_yojson x.asn);
      ("vlan", option_to_yojson vla_n_to_yojson x.vlan);
      ( "virtualInterfaceName",
        option_to_yojson virtual_interface_name_to_yojson x.virtual_interface_name );
    ]

let allocate_transit_virtual_interface_request_to_yojson
    (x : allocate_transit_virtual_interface_request) =
  assoc_to_yojson
    [
      ( "newTransitVirtualInterfaceAllocation",
        Some
          (new_transit_virtual_interface_allocation_to_yojson
             x.new_transit_virtual_interface_allocation) );
      ("ownerAccount", Some (owner_account_to_yojson x.owner_account));
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let new_public_virtual_interface_allocation_to_yojson (x : new_public_virtual_interface_allocation)
    =
  assoc_to_yojson
    [
      ("rateLimit", option_to_yojson rate_limit_to_yojson x.rate_limit);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "routeFilterPrefixes",
        option_to_yojson route_filter_prefix_list_to_yojson x.route_filter_prefixes );
      ("addressFamily", option_to_yojson address_family_to_yojson x.address_family);
      ("customerAddress", option_to_yojson customer_address_to_yojson x.customer_address);
      ("amazonAddress", option_to_yojson amazon_address_to_yojson x.amazon_address);
      ("authKey", option_to_yojson bgp_auth_key_to_yojson x.auth_key);
      ("asnLong", option_to_yojson long_asn_to_yojson x.asn_long);
      ("asn", option_to_yojson as_n_to_yojson x.asn);
      ("vlan", Some (vla_n_to_yojson x.vlan));
      ("virtualInterfaceName", Some (virtual_interface_name_to_yojson x.virtual_interface_name));
    ]

let allocate_public_virtual_interface_request_to_yojson
    (x : allocate_public_virtual_interface_request) =
  assoc_to_yojson
    [
      ( "newPublicVirtualInterfaceAllocation",
        Some
          (new_public_virtual_interface_allocation_to_yojson
             x.new_public_virtual_interface_allocation) );
      ("ownerAccount", Some (owner_account_to_yojson x.owner_account));
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let new_private_virtual_interface_allocation_to_yojson
    (x : new_private_virtual_interface_allocation) =
  assoc_to_yojson
    [
      ("rateLimit", option_to_yojson rate_limit_to_yojson x.rate_limit);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("customerAddress", option_to_yojson customer_address_to_yojson x.customer_address);
      ("addressFamily", option_to_yojson address_family_to_yojson x.address_family);
      ("amazonAddress", option_to_yojson amazon_address_to_yojson x.amazon_address);
      ("authKey", option_to_yojson bgp_auth_key_to_yojson x.auth_key);
      ("mtu", option_to_yojson mt_u_to_yojson x.mtu);
      ("asnLong", option_to_yojson long_asn_to_yojson x.asn_long);
      ("asn", option_to_yojson as_n_to_yojson x.asn);
      ("vlan", Some (vla_n_to_yojson x.vlan));
      ("virtualInterfaceName", Some (virtual_interface_name_to_yojson x.virtual_interface_name));
    ]

let allocate_private_virtual_interface_request_to_yojson
    (x : allocate_private_virtual_interface_request) =
  assoc_to_yojson
    [
      ( "newPrivateVirtualInterfaceAllocation",
        Some
          (new_private_virtual_interface_allocation_to_yojson
             x.new_private_virtual_interface_allocation) );
      ("ownerAccount", Some (owner_account_to_yojson x.owner_account));
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let allocate_hosted_connection_request_to_yojson (x : allocate_hosted_connection_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("vlan", Some (vla_n_to_yojson x.vlan));
      ("connectionName", Some (connection_name_to_yojson x.connection_name));
      ("bandwidth", Some (bandwidth_to_yojson x.bandwidth));
      ("ownerAccount", Some (owner_account_to_yojson x.owner_account));
      ("connectionId", Some (connection_id_to_yojson x.connection_id));
    ]

let allocate_connection_on_interconnect_request_to_yojson
    (x : allocate_connection_on_interconnect_request) =
  assoc_to_yojson
    [
      ("vlan", Some (vla_n_to_yojson x.vlan));
      ("interconnectId", Some (interconnect_id_to_yojson x.interconnect_id));
      ("ownerAccount", Some (owner_account_to_yojson x.owner_account));
      ("connectionName", Some (connection_name_to_yojson x.connection_name));
      ("bandwidth", Some (bandwidth_to_yojson x.bandwidth));
    ]

let accept_direct_connect_gateway_association_proposal_request_to_yojson
    (x : accept_direct_connect_gateway_association_proposal_request) =
  assoc_to_yojson
    [
      ( "overrideAllowedPrefixesToDirectConnectGateway",
        option_to_yojson route_filter_prefix_list_to_yojson
          x.override_allowed_prefixes_to_direct_connect_gateway );
      ( "associatedGatewayOwnerAccount",
        Some (owner_account_to_yojson x.associated_gateway_owner_account) );
      ("proposalId", Some (direct_connect_gateway_association_proposal_id_to_yojson x.proposal_id));
      ( "directConnectGatewayId",
        Some (direct_connect_gateway_id_to_yojson x.direct_connect_gateway_id) );
    ]
