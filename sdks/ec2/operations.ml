open Types
open Service_metadata
open Query_deserializers
open Ec2_query_serializers

module AcceptAddressTransfer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : accept_address_transfer_request) -> [])
      ~input_serializer:(fun (request : accept_address_transfer_request) ->
        accept_address_transfer_request_to_query [] request)
      ~action:"AcceptAddressTransfer" ~service
      ~output_deserializer:accept_address_transfer_result_of_xml ~error_deserializer

  let request context (request : accept_address_transfer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_address_transfer_request) =
    Smaws_Lib.Direct.call context operation request
end

module AcceptCapacityReservationBillingOwnership = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : accept_capacity_reservation_billing_ownership_request) -> [])
      ~input_serializer:(fun (request : accept_capacity_reservation_billing_ownership_request) ->
        accept_capacity_reservation_billing_ownership_request_to_query [] request)
      ~action:"AcceptCapacityReservationBillingOwnership" ~service
      ~output_deserializer:accept_capacity_reservation_billing_ownership_result_of_xml
      ~error_deserializer

  let request context (request : accept_capacity_reservation_billing_ownership_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : accept_capacity_reservation_billing_ownership_request) =
    Smaws_Lib.Direct.call context operation request
end

module AcceptReservedInstancesExchangeQuote = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : accept_reserved_instances_exchange_quote_request) -> [])
      ~input_serializer:(fun (request : accept_reserved_instances_exchange_quote_request) ->
        accept_reserved_instances_exchange_quote_request_to_query [] request)
      ~action:"AcceptReservedInstancesExchangeQuote" ~service
      ~output_deserializer:accept_reserved_instances_exchange_quote_result_of_xml
      ~error_deserializer

  let request context (request : accept_reserved_instances_exchange_quote_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_reserved_instances_exchange_quote_request) =
    Smaws_Lib.Direct.call context operation request
end

module AcceptTransitGatewayClientVpnAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : accept_transit_gateway_client_vpn_attachment_request) -> [])
      ~input_serializer:(fun (request : accept_transit_gateway_client_vpn_attachment_request) ->
        accept_transit_gateway_client_vpn_attachment_request_to_query [] request)
      ~action:"AcceptTransitGatewayClientVpnAttachment" ~service
      ~output_deserializer:accept_transit_gateway_client_vpn_attachment_result_of_xml
      ~error_deserializer

  let request context (request : accept_transit_gateway_client_vpn_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_transit_gateway_client_vpn_attachment_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module AcceptTransitGatewayMulticastDomainAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : accept_transit_gateway_multicast_domain_associations_request) ->
        [])
      ~input_serializer:(fun
          (request : accept_transit_gateway_multicast_domain_associations_request) ->
        accept_transit_gateway_multicast_domain_associations_request_to_query [] request)
      ~action:"AcceptTransitGatewayMulticastDomainAssociations" ~service
      ~output_deserializer:accept_transit_gateway_multicast_domain_associations_result_of_xml
      ~error_deserializer

  let request context (request : accept_transit_gateway_multicast_domain_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : accept_transit_gateway_multicast_domain_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module AcceptTransitGatewayPeeringAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : accept_transit_gateway_peering_attachment_request) -> [])
      ~input_serializer:(fun (request : accept_transit_gateway_peering_attachment_request) ->
        accept_transit_gateway_peering_attachment_request_to_query [] request)
      ~action:"AcceptTransitGatewayPeeringAttachment" ~service
      ~output_deserializer:accept_transit_gateway_peering_attachment_result_of_xml
      ~error_deserializer

  let request context (request : accept_transit_gateway_peering_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_transit_gateway_peering_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module AcceptTransitGatewayVpcAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : accept_transit_gateway_vpc_attachment_request) -> [])
      ~input_serializer:(fun (request : accept_transit_gateway_vpc_attachment_request) ->
        accept_transit_gateway_vpc_attachment_request_to_query [] request)
      ~action:"AcceptTransitGatewayVpcAttachment" ~service
      ~output_deserializer:accept_transit_gateway_vpc_attachment_result_of_xml ~error_deserializer

  let request context (request : accept_transit_gateway_vpc_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_transit_gateway_vpc_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module AcceptVpcEndpointConnections = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : accept_vpc_endpoint_connections_request) -> [])
      ~input_serializer:(fun (request : accept_vpc_endpoint_connections_request) ->
        accept_vpc_endpoint_connections_request_to_query [] request)
      ~action:"AcceptVpcEndpointConnections" ~service
      ~output_deserializer:accept_vpc_endpoint_connections_result_of_xml ~error_deserializer

  let request context (request : accept_vpc_endpoint_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_vpc_endpoint_connections_request) =
    Smaws_Lib.Direct.call context operation request
end

module AcceptVpcPeeringConnection = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : accept_vpc_peering_connection_request) -> [])
      ~input_serializer:(fun (request : accept_vpc_peering_connection_request) ->
        accept_vpc_peering_connection_request_to_query [] request)
      ~action:"AcceptVpcPeeringConnection" ~service
      ~output_deserializer:accept_vpc_peering_connection_result_of_xml ~error_deserializer

  let request context (request : accept_vpc_peering_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_vpc_peering_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module AdvertiseByoipCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : advertise_byoip_cidr_request) -> [])
      ~input_serializer:(fun (request : advertise_byoip_cidr_request) ->
        advertise_byoip_cidr_request_to_query [] request)
      ~action:"AdvertiseByoipCidr" ~service ~output_deserializer:advertise_byoip_cidr_result_of_xml
      ~error_deserializer

  let request context (request : advertise_byoip_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : advertise_byoip_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module AllocateAddress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : allocate_address_request) -> [])
      ~input_serializer:(fun (request : allocate_address_request) ->
        allocate_address_request_to_query [] request)
      ~action:"AllocateAddress" ~service ~output_deserializer:allocate_address_result_of_xml
      ~error_deserializer

  let request context (request : allocate_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : allocate_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module AllocateHosts = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : allocate_hosts_request) -> [])
      ~input_serializer:(fun (request : allocate_hosts_request) ->
        allocate_hosts_request_to_query [] request)
      ~action:"AllocateHosts" ~service ~output_deserializer:allocate_hosts_result_of_xml
      ~error_deserializer

  let request context (request : allocate_hosts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : allocate_hosts_request) =
    Smaws_Lib.Direct.call context operation request
end

module AllocateIpamPoolCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : allocate_ipam_pool_cidr_request) -> [])
      ~input_serializer:(fun (request : allocate_ipam_pool_cidr_request) ->
        allocate_ipam_pool_cidr_request_to_query [] request)
      ~action:"AllocateIpamPoolCidr" ~service
      ~output_deserializer:allocate_ipam_pool_cidr_result_of_xml ~error_deserializer

  let request context (request : allocate_ipam_pool_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : allocate_ipam_pool_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module ApplySecurityGroupsToClientVpnTargetNetwork = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : apply_security_groups_to_client_vpn_target_network_request) -> [])
      ~input_serializer:(fun
          (request : apply_security_groups_to_client_vpn_target_network_request) ->
        apply_security_groups_to_client_vpn_target_network_request_to_query [] request)
      ~action:"ApplySecurityGroupsToClientVpnTargetNetwork" ~service
      ~output_deserializer:apply_security_groups_to_client_vpn_target_network_result_of_xml
      ~error_deserializer

  let request context (request : apply_security_groups_to_client_vpn_target_network_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : apply_security_groups_to_client_vpn_target_network_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssignIpv6Addresses = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : assign_ipv6_addresses_request) -> [])
      ~input_serializer:(fun (request : assign_ipv6_addresses_request) ->
        assign_ipv6_addresses_request_to_query [] request)
      ~action:"AssignIpv6Addresses" ~service
      ~output_deserializer:assign_ipv6_addresses_result_of_xml ~error_deserializer

  let request context (request : assign_ipv6_addresses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : assign_ipv6_addresses_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssignPrivateIpAddresses = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : assign_private_ip_addresses_request) -> [])
      ~input_serializer:(fun (request : assign_private_ip_addresses_request) ->
        assign_private_ip_addresses_request_to_query [] request)
      ~action:"AssignPrivateIpAddresses" ~service
      ~output_deserializer:assign_private_ip_addresses_result_of_xml ~error_deserializer

  let request context (request : assign_private_ip_addresses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : assign_private_ip_addresses_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssignPrivateNatGatewayAddress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : assign_private_nat_gateway_address_request) -> [])
      ~input_serializer:(fun (request : assign_private_nat_gateway_address_request) ->
        assign_private_nat_gateway_address_request_to_query [] request)
      ~action:"AssignPrivateNatGatewayAddress" ~service
      ~output_deserializer:assign_private_nat_gateway_address_result_of_xml ~error_deserializer

  let request context (request : assign_private_nat_gateway_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : assign_private_nat_gateway_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateAddress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_address_request) -> [])
      ~input_serializer:(fun (request : associate_address_request) ->
        associate_address_request_to_query [] request)
      ~action:"AssociateAddress" ~service ~output_deserializer:associate_address_result_of_xml
      ~error_deserializer

  let request context (request : associate_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateCapacityReservationBillingOwner = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_capacity_reservation_billing_owner_request) -> [])
      ~input_serializer:(fun (request : associate_capacity_reservation_billing_owner_request) ->
        associate_capacity_reservation_billing_owner_request_to_query [] request)
      ~action:"AssociateCapacityReservationBillingOwner" ~service
      ~output_deserializer:associate_capacity_reservation_billing_owner_result_of_xml
      ~error_deserializer

  let request context (request : associate_capacity_reservation_billing_owner_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_capacity_reservation_billing_owner_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module AssociateClientVpnTargetNetwork = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_client_vpn_target_network_request) -> [])
      ~input_serializer:(fun (request : associate_client_vpn_target_network_request) ->
        associate_client_vpn_target_network_request_to_query [] request)
      ~action:"AssociateClientVpnTargetNetwork" ~service
      ~output_deserializer:associate_client_vpn_target_network_result_of_xml ~error_deserializer

  let request context (request : associate_client_vpn_target_network_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_client_vpn_target_network_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateDhcpOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_dhcp_options_request) -> [])
      ~input_serializer:(fun (request : associate_dhcp_options_request) ->
        associate_dhcp_options_request_to_query [] request)
      ~action:"AssociateDhcpOptions" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : associate_dhcp_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_dhcp_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateEnclaveCertificateIamRole = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_enclave_certificate_iam_role_request) -> [])
      ~input_serializer:(fun (request : associate_enclave_certificate_iam_role_request) ->
        associate_enclave_certificate_iam_role_request_to_query [] request)
      ~action:"AssociateEnclaveCertificateIamRole" ~service
      ~output_deserializer:associate_enclave_certificate_iam_role_result_of_xml ~error_deserializer

  let request context (request : associate_enclave_certificate_iam_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_enclave_certificate_iam_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateIamInstanceProfile = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_iam_instance_profile_request) -> [])
      ~input_serializer:(fun (request : associate_iam_instance_profile_request) ->
        associate_iam_instance_profile_request_to_query [] request)
      ~action:"AssociateIamInstanceProfile" ~service
      ~output_deserializer:associate_iam_instance_profile_result_of_xml ~error_deserializer

  let request context (request : associate_iam_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_iam_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateInstanceEventWindow = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_instance_event_window_request) -> [])
      ~input_serializer:(fun (request : associate_instance_event_window_request) ->
        associate_instance_event_window_request_to_query [] request)
      ~action:"AssociateInstanceEventWindow" ~service
      ~output_deserializer:associate_instance_event_window_result_of_xml ~error_deserializer

  let request context (request : associate_instance_event_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_instance_event_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateIpamByoasn = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_ipam_byoasn_request) -> [])
      ~input_serializer:(fun (request : associate_ipam_byoasn_request) ->
        associate_ipam_byoasn_request_to_query [] request)
      ~action:"AssociateIpamByoasn" ~service
      ~output_deserializer:associate_ipam_byoasn_result_of_xml ~error_deserializer

  let request context (request : associate_ipam_byoasn_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_ipam_byoasn_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateIpamResourceDiscovery = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_ipam_resource_discovery_request) -> [])
      ~input_serializer:(fun (request : associate_ipam_resource_discovery_request) ->
        associate_ipam_resource_discovery_request_to_query [] request)
      ~action:"AssociateIpamResourceDiscovery" ~service
      ~output_deserializer:associate_ipam_resource_discovery_result_of_xml ~error_deserializer

  let request context (request : associate_ipam_resource_discovery_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_ipam_resource_discovery_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateNatGatewayAddress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_nat_gateway_address_request) -> [])
      ~input_serializer:(fun (request : associate_nat_gateway_address_request) ->
        associate_nat_gateway_address_request_to_query [] request)
      ~action:"AssociateNatGatewayAddress" ~service
      ~output_deserializer:associate_nat_gateway_address_result_of_xml ~error_deserializer

  let request context (request : associate_nat_gateway_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_nat_gateway_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateRouteServer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_route_server_request) -> [])
      ~input_serializer:(fun (request : associate_route_server_request) ->
        associate_route_server_request_to_query [] request)
      ~action:"AssociateRouteServer" ~service
      ~output_deserializer:associate_route_server_result_of_xml ~error_deserializer

  let request context (request : associate_route_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_route_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateRouteTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_route_table_request) -> [])
      ~input_serializer:(fun (request : associate_route_table_request) ->
        associate_route_table_request_to_query [] request)
      ~action:"AssociateRouteTable" ~service
      ~output_deserializer:associate_route_table_result_of_xml ~error_deserializer

  let request context (request : associate_route_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_route_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateSecurityGroupVpc = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_security_group_vpc_request) -> [])
      ~input_serializer:(fun (request : associate_security_group_vpc_request) ->
        associate_security_group_vpc_request_to_query [] request)
      ~action:"AssociateSecurityGroupVpc" ~service
      ~output_deserializer:associate_security_group_vpc_result_of_xml ~error_deserializer

  let request context (request : associate_security_group_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_security_group_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateSubnetCidrBlock = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_subnet_cidr_block_request) -> [])
      ~input_serializer:(fun (request : associate_subnet_cidr_block_request) ->
        associate_subnet_cidr_block_request_to_query [] request)
      ~action:"AssociateSubnetCidrBlock" ~service
      ~output_deserializer:associate_subnet_cidr_block_result_of_xml ~error_deserializer

  let request context (request : associate_subnet_cidr_block_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_subnet_cidr_block_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateTransitGatewayMulticastDomain = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_transit_gateway_multicast_domain_request) -> [])
      ~input_serializer:(fun (request : associate_transit_gateway_multicast_domain_request) ->
        associate_transit_gateway_multicast_domain_request_to_query [] request)
      ~action:"AssociateTransitGatewayMulticastDomain" ~service
      ~output_deserializer:associate_transit_gateway_multicast_domain_result_of_xml
      ~error_deserializer

  let request context (request : associate_transit_gateway_multicast_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_transit_gateway_multicast_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateTransitGatewayPolicyTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_transit_gateway_policy_table_request) -> [])
      ~input_serializer:(fun (request : associate_transit_gateway_policy_table_request) ->
        associate_transit_gateway_policy_table_request_to_query [] request)
      ~action:"AssociateTransitGatewayPolicyTable" ~service
      ~output_deserializer:associate_transit_gateway_policy_table_result_of_xml ~error_deserializer

  let request context (request : associate_transit_gateway_policy_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_transit_gateway_policy_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateTransitGatewayRouteTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_transit_gateway_route_table_request) -> [])
      ~input_serializer:(fun (request : associate_transit_gateway_route_table_request) ->
        associate_transit_gateway_route_table_request_to_query [] request)
      ~action:"AssociateTransitGatewayRouteTable" ~service
      ~output_deserializer:associate_transit_gateway_route_table_result_of_xml ~error_deserializer

  let request context (request : associate_transit_gateway_route_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_transit_gateway_route_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateTrunkInterface = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_trunk_interface_request) -> [])
      ~input_serializer:(fun (request : associate_trunk_interface_request) ->
        associate_trunk_interface_request_to_query [] request)
      ~action:"AssociateTrunkInterface" ~service
      ~output_deserializer:associate_trunk_interface_result_of_xml ~error_deserializer

  let request context (request : associate_trunk_interface_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_trunk_interface_request) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateVpcCidrBlock = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : associate_vpc_cidr_block_request) -> [])
      ~input_serializer:(fun (request : associate_vpc_cidr_block_request) ->
        associate_vpc_cidr_block_request_to_query [] request)
      ~action:"AssociateVpcCidrBlock" ~service
      ~output_deserializer:associate_vpc_cidr_block_result_of_xml ~error_deserializer

  let request context (request : associate_vpc_cidr_block_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_vpc_cidr_block_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachClassicLinkVpc = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : attach_classic_link_vpc_request) -> [])
      ~input_serializer:(fun (request : attach_classic_link_vpc_request) ->
        attach_classic_link_vpc_request_to_query [] request)
      ~action:"AttachClassicLinkVpc" ~service
      ~output_deserializer:attach_classic_link_vpc_result_of_xml ~error_deserializer

  let request context (request : attach_classic_link_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_classic_link_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachImageWatermark = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : attach_image_watermark_request) -> [])
      ~input_serializer:(fun (request : attach_image_watermark_request) ->
        attach_image_watermark_request_to_query [] request)
      ~action:"AttachImageWatermark" ~service
      ~output_deserializer:attach_image_watermark_result_of_xml ~error_deserializer

  let request context (request : attach_image_watermark_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_image_watermark_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachInternetGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : attach_internet_gateway_request) -> [])
      ~input_serializer:(fun (request : attach_internet_gateway_request) ->
        attach_internet_gateway_request_to_query [] request)
      ~action:"AttachInternetGateway" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : attach_internet_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_internet_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachNetworkInterface = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : attach_network_interface_request) -> [])
      ~input_serializer:(fun (request : attach_network_interface_request) ->
        attach_network_interface_request_to_query [] request)
      ~action:"AttachNetworkInterface" ~service
      ~output_deserializer:attach_network_interface_result_of_xml ~error_deserializer

  let request context (request : attach_network_interface_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_network_interface_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachVerifiedAccessTrustProvider = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : attach_verified_access_trust_provider_request) -> [])
      ~input_serializer:(fun (request : attach_verified_access_trust_provider_request) ->
        attach_verified_access_trust_provider_request_to_query [] request)
      ~action:"AttachVerifiedAccessTrustProvider" ~service
      ~output_deserializer:attach_verified_access_trust_provider_result_of_xml ~error_deserializer

  let request context (request : attach_verified_access_trust_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_verified_access_trust_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachVolume = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : attach_volume_request) -> [])
      ~input_serializer:(fun (request : attach_volume_request) ->
        attach_volume_request_to_query [] request)
      ~action:"AttachVolume" ~service ~output_deserializer:volume_attachment_of_xml
      ~error_deserializer

  let request context (request : attach_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module AttachVpnGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : attach_vpn_gateway_request) -> [])
      ~input_serializer:(fun (request : attach_vpn_gateway_request) ->
        attach_vpn_gateway_request_to_query [] request)
      ~action:"AttachVpnGateway" ~service ~output_deserializer:attach_vpn_gateway_result_of_xml
      ~error_deserializer

  let request context (request : attach_vpn_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : attach_vpn_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module AuthorizeClientVpnIngress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : authorize_client_vpn_ingress_request) -> [])
      ~input_serializer:(fun (request : authorize_client_vpn_ingress_request) ->
        authorize_client_vpn_ingress_request_to_query [] request)
      ~action:"AuthorizeClientVpnIngress" ~service
      ~output_deserializer:authorize_client_vpn_ingress_result_of_xml ~error_deserializer

  let request context (request : authorize_client_vpn_ingress_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : authorize_client_vpn_ingress_request) =
    Smaws_Lib.Direct.call context operation request
end

module AuthorizeSecurityGroupEgress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : authorize_security_group_egress_request) -> [])
      ~input_serializer:(fun (request : authorize_security_group_egress_request) ->
        authorize_security_group_egress_request_to_query [] request)
      ~action:"AuthorizeSecurityGroupEgress" ~service
      ~output_deserializer:authorize_security_group_egress_result_of_xml ~error_deserializer

  let request context (request : authorize_security_group_egress_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : authorize_security_group_egress_request) =
    Smaws_Lib.Direct.call context operation request
end

module AuthorizeSecurityGroupIngress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : authorize_security_group_ingress_request) -> [])
      ~input_serializer:(fun (request : authorize_security_group_ingress_request) ->
        authorize_security_group_ingress_request_to_query [] request)
      ~action:"AuthorizeSecurityGroupIngress" ~service
      ~output_deserializer:authorize_security_group_ingress_result_of_xml ~error_deserializer

  let request context (request : authorize_security_group_ingress_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : authorize_security_group_ingress_request) =
    Smaws_Lib.Direct.call context operation request
end

module BundleInstance = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : bundle_instance_request) -> [])
      ~input_serializer:(fun (request : bundle_instance_request) ->
        bundle_instance_request_to_query [] request)
      ~action:"BundleInstance" ~service ~output_deserializer:bundle_instance_result_of_xml
      ~error_deserializer

  let request context (request : bundle_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : bundle_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelBundleTask = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_bundle_task_request) -> [])
      ~input_serializer:(fun (request : cancel_bundle_task_request) ->
        cancel_bundle_task_request_to_query [] request)
      ~action:"CancelBundleTask" ~service ~output_deserializer:cancel_bundle_task_result_of_xml
      ~error_deserializer

  let request context (request : cancel_bundle_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_bundle_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelCapacityReservation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_capacity_reservation_request) -> [])
      ~input_serializer:(fun (request : cancel_capacity_reservation_request) ->
        cancel_capacity_reservation_request_to_query [] request)
      ~action:"CancelCapacityReservation" ~service
      ~output_deserializer:cancel_capacity_reservation_result_of_xml ~error_deserializer

  let request context (request : cancel_capacity_reservation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_capacity_reservation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelCapacityReservationFleets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_capacity_reservation_fleets_request) -> [])
      ~input_serializer:(fun (request : cancel_capacity_reservation_fleets_request) ->
        cancel_capacity_reservation_fleets_request_to_query [] request)
      ~action:"CancelCapacityReservationFleets" ~service
      ~output_deserializer:cancel_capacity_reservation_fleets_result_of_xml ~error_deserializer

  let request context (request : cancel_capacity_reservation_fleets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_capacity_reservation_fleets_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelConversionTask = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_conversion_request) -> [])
      ~input_serializer:(fun (request : cancel_conversion_request) ->
        cancel_conversion_request_to_query [] request)
      ~action:"CancelConversionTask" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : cancel_conversion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_conversion_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelDeclarativePoliciesReport = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_declarative_policies_report_request) -> [])
      ~input_serializer:(fun (request : cancel_declarative_policies_report_request) ->
        cancel_declarative_policies_report_request_to_query [] request)
      ~action:"CancelDeclarativePoliciesReport" ~service
      ~output_deserializer:cancel_declarative_policies_report_result_of_xml ~error_deserializer

  let request context (request : cancel_declarative_policies_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_declarative_policies_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelExportTask = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_export_task_request) -> [])
      ~input_serializer:(fun (request : cancel_export_task_request) ->
        cancel_export_task_request_to_query [] request)
      ~action:"CancelExportTask" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : cancel_export_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_export_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelImageLaunchPermission = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_image_launch_permission_request) -> [])
      ~input_serializer:(fun (request : cancel_image_launch_permission_request) ->
        cancel_image_launch_permission_request_to_query [] request)
      ~action:"CancelImageLaunchPermission" ~service
      ~output_deserializer:cancel_image_launch_permission_result_of_xml ~error_deserializer

  let request context (request : cancel_image_launch_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_image_launch_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelImportTask = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_import_task_request) -> [])
      ~input_serializer:(fun (request : cancel_import_task_request) ->
        cancel_import_task_request_to_query [] request)
      ~action:"CancelImportTask" ~service ~output_deserializer:cancel_import_task_result_of_xml
      ~error_deserializer

  let request context (request : cancel_import_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_import_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelReservedInstancesListing = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_reserved_instances_listing_request) -> [])
      ~input_serializer:(fun (request : cancel_reserved_instances_listing_request) ->
        cancel_reserved_instances_listing_request_to_query [] request)
      ~action:"CancelReservedInstancesListing" ~service
      ~output_deserializer:cancel_reserved_instances_listing_result_of_xml ~error_deserializer

  let request context (request : cancel_reserved_instances_listing_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_reserved_instances_listing_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelSpotFleetRequests = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_spot_fleet_requests_request) -> [])
      ~input_serializer:(fun (request : cancel_spot_fleet_requests_request) ->
        cancel_spot_fleet_requests_request_to_query [] request)
      ~action:"CancelSpotFleetRequests" ~service
      ~output_deserializer:cancel_spot_fleet_requests_response_of_xml ~error_deserializer

  let request context (request : cancel_spot_fleet_requests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_spot_fleet_requests_request) =
    Smaws_Lib.Direct.call context operation request
end

module CancelSpotInstanceRequests = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : cancel_spot_instance_requests_request) -> [])
      ~input_serializer:(fun (request : cancel_spot_instance_requests_request) ->
        cancel_spot_instance_requests_request_to_query [] request)
      ~action:"CancelSpotInstanceRequests" ~service
      ~output_deserializer:cancel_spot_instance_requests_result_of_xml ~error_deserializer

  let request context (request : cancel_spot_instance_requests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_spot_instance_requests_request) =
    Smaws_Lib.Direct.call context operation request
end

module ConfirmProductInstance = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : confirm_product_instance_request) -> [])
      ~input_serializer:(fun (request : confirm_product_instance_request) ->
        confirm_product_instance_request_to_query [] request)
      ~action:"ConfirmProductInstance" ~service
      ~output_deserializer:confirm_product_instance_result_of_xml ~error_deserializer

  let request context (request : confirm_product_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : confirm_product_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module CopyFpgaImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : copy_fpga_image_request) -> [])
      ~input_serializer:(fun (request : copy_fpga_image_request) ->
        copy_fpga_image_request_to_query [] request)
      ~action:"CopyFpgaImage" ~service ~output_deserializer:copy_fpga_image_result_of_xml
      ~error_deserializer

  let request context (request : copy_fpga_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_fpga_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module CopyImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : copy_image_request) -> [])
      ~input_serializer:(fun (request : copy_image_request) ->
        copy_image_request_to_query [] request)
      ~action:"CopyImage" ~service ~output_deserializer:copy_image_result_of_xml ~error_deserializer

  let request context (request : copy_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module CopySnapshot = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : copy_snapshot_request) -> [])
      ~input_serializer:(fun (request : copy_snapshot_request) ->
        copy_snapshot_request_to_query [] request)
      ~action:"CopySnapshot" ~service ~output_deserializer:copy_snapshot_result_of_xml
      ~error_deserializer

  let request context (request : copy_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CopyVolumes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : copy_volumes_request) -> [])
      ~input_serializer:(fun (request : copy_volumes_request) ->
        copy_volumes_request_to_query [] request)
      ~action:"CopyVolumes" ~service ~output_deserializer:copy_volumes_result_of_xml
      ~error_deserializer

  let request context (request : copy_volumes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_volumes_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCapacityManagerDataExport = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_capacity_manager_data_export_request) -> [])
      ~input_serializer:(fun (request : create_capacity_manager_data_export_request) ->
        create_capacity_manager_data_export_request_to_query [] request)
      ~action:"CreateCapacityManagerDataExport" ~service
      ~output_deserializer:create_capacity_manager_data_export_result_of_xml ~error_deserializer

  let request context (request : create_capacity_manager_data_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_capacity_manager_data_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCapacityReservation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_capacity_reservation_request) -> [])
      ~input_serializer:(fun (request : create_capacity_reservation_request) ->
        create_capacity_reservation_request_to_query [] request)
      ~action:"CreateCapacityReservation" ~service
      ~output_deserializer:create_capacity_reservation_result_of_xml ~error_deserializer

  let request context (request : create_capacity_reservation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_capacity_reservation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCapacityReservationBySplitting = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_capacity_reservation_by_splitting_request) -> [])
      ~input_serializer:(fun (request : create_capacity_reservation_by_splitting_request) ->
        create_capacity_reservation_by_splitting_request_to_query [] request)
      ~action:"CreateCapacityReservationBySplitting" ~service
      ~output_deserializer:create_capacity_reservation_by_splitting_result_of_xml
      ~error_deserializer

  let request context (request : create_capacity_reservation_by_splitting_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_capacity_reservation_by_splitting_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCapacityReservationCancellationQuote = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_capacity_reservation_cancellation_quote_request) -> [])
      ~input_serializer:(fun (request : create_capacity_reservation_cancellation_quote_request) ->
        create_capacity_reservation_cancellation_quote_request_to_query [] request)
      ~action:"CreateCapacityReservationCancellationQuote" ~service
      ~output_deserializer:create_capacity_reservation_cancellation_quote_result_of_xml
      ~error_deserializer

  let request context (request : create_capacity_reservation_cancellation_quote_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : create_capacity_reservation_cancellation_quote_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCapacityReservationFleet = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_capacity_reservation_fleet_request) -> [])
      ~input_serializer:(fun (request : create_capacity_reservation_fleet_request) ->
        create_capacity_reservation_fleet_request_to_query [] request)
      ~action:"CreateCapacityReservationFleet" ~service
      ~output_deserializer:create_capacity_reservation_fleet_result_of_xml ~error_deserializer

  let request context (request : create_capacity_reservation_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_capacity_reservation_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCarrierGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_carrier_gateway_request) -> [])
      ~input_serializer:(fun (request : create_carrier_gateway_request) ->
        create_carrier_gateway_request_to_query [] request)
      ~action:"CreateCarrierGateway" ~service
      ~output_deserializer:create_carrier_gateway_result_of_xml ~error_deserializer

  let request context (request : create_carrier_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_carrier_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateClientVpnEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_client_vpn_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_client_vpn_endpoint_request) ->
        create_client_vpn_endpoint_request_to_query [] request)
      ~action:"CreateClientVpnEndpoint" ~service
      ~output_deserializer:create_client_vpn_endpoint_result_of_xml ~error_deserializer

  let request context (request : create_client_vpn_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_client_vpn_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateClientVpnRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_client_vpn_route_request) -> [])
      ~input_serializer:(fun (request : create_client_vpn_route_request) ->
        create_client_vpn_route_request_to_query [] request)
      ~action:"CreateClientVpnRoute" ~service
      ~output_deserializer:create_client_vpn_route_result_of_xml ~error_deserializer

  let request context (request : create_client_vpn_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_client_vpn_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCoipCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_coip_cidr_request) -> [])
      ~input_serializer:(fun (request : create_coip_cidr_request) ->
        create_coip_cidr_request_to_query [] request)
      ~action:"CreateCoipCidr" ~service ~output_deserializer:create_coip_cidr_result_of_xml
      ~error_deserializer

  let request context (request : create_coip_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_coip_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCoipPool = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_coip_pool_request) -> [])
      ~input_serializer:(fun (request : create_coip_pool_request) ->
        create_coip_pool_request_to_query [] request)
      ~action:"CreateCoipPool" ~service ~output_deserializer:create_coip_pool_result_of_xml
      ~error_deserializer

  let request context (request : create_coip_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_coip_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCustomerGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_customer_gateway_request) -> [])
      ~input_serializer:(fun (request : create_customer_gateway_request) ->
        create_customer_gateway_request_to_query [] request)
      ~action:"CreateCustomerGateway" ~service
      ~output_deserializer:create_customer_gateway_result_of_xml ~error_deserializer

  let request context (request : create_customer_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_customer_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDefaultSubnet = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_default_subnet_request) -> [])
      ~input_serializer:(fun (request : create_default_subnet_request) ->
        create_default_subnet_request_to_query [] request)
      ~action:"CreateDefaultSubnet" ~service
      ~output_deserializer:create_default_subnet_result_of_xml ~error_deserializer

  let request context (request : create_default_subnet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_default_subnet_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDefaultVpc = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_default_vpc_request) -> [])
      ~input_serializer:(fun (request : create_default_vpc_request) ->
        create_default_vpc_request_to_query [] request)
      ~action:"CreateDefaultVpc" ~service ~output_deserializer:create_default_vpc_result_of_xml
      ~error_deserializer

  let request context (request : create_default_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_default_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDelegateMacVolumeOwnershipTask = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_delegate_mac_volume_ownership_task_request) -> [])
      ~input_serializer:(fun (request : create_delegate_mac_volume_ownership_task_request) ->
        create_delegate_mac_volume_ownership_task_request_to_query [] request)
      ~action:"CreateDelegateMacVolumeOwnershipTask" ~service
      ~output_deserializer:create_delegate_mac_volume_ownership_task_result_of_xml
      ~error_deserializer

  let request context (request : create_delegate_mac_volume_ownership_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_delegate_mac_volume_ownership_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDhcpOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_dhcp_options_request) -> [])
      ~input_serializer:(fun (request : create_dhcp_options_request) ->
        create_dhcp_options_request_to_query [] request)
      ~action:"CreateDhcpOptions" ~service ~output_deserializer:create_dhcp_options_result_of_xml
      ~error_deserializer

  let request context (request : create_dhcp_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_dhcp_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEgressOnlyInternetGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_egress_only_internet_gateway_request) -> [])
      ~input_serializer:(fun (request : create_egress_only_internet_gateway_request) ->
        create_egress_only_internet_gateway_request_to_query [] request)
      ~action:"CreateEgressOnlyInternetGateway" ~service
      ~output_deserializer:create_egress_only_internet_gateway_result_of_xml ~error_deserializer

  let request context (request : create_egress_only_internet_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_egress_only_internet_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFleet = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_fleet_request) -> [])
      ~input_serializer:(fun (request : create_fleet_request) ->
        create_fleet_request_to_query [] request)
      ~action:"CreateFleet" ~service ~output_deserializer:create_fleet_result_of_xml
      ~error_deserializer

  let request context (request : create_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFlowLogs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_flow_logs_request) -> [])
      ~input_serializer:(fun (request : create_flow_logs_request) ->
        create_flow_logs_request_to_query [] request)
      ~action:"CreateFlowLogs" ~service ~output_deserializer:create_flow_logs_result_of_xml
      ~error_deserializer

  let request context (request : create_flow_logs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_flow_logs_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateFpgaImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_fpga_image_request) -> [])
      ~input_serializer:(fun (request : create_fpga_image_request) ->
        create_fpga_image_request_to_query [] request)
      ~action:"CreateFpgaImage" ~service ~output_deserializer:create_fpga_image_result_of_xml
      ~error_deserializer

  let request context (request : create_fpga_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_fpga_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_image_request) -> [])
      ~input_serializer:(fun (request : create_image_request) ->
        create_image_request_to_query [] request)
      ~action:"CreateImage" ~service ~output_deserializer:create_image_result_of_xml
      ~error_deserializer

  let request context (request : create_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateImageUsageReport = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_image_usage_report_request) -> [])
      ~input_serializer:(fun (request : create_image_usage_report_request) ->
        create_image_usage_report_request_to_query [] request)
      ~action:"CreateImageUsageReport" ~service
      ~output_deserializer:create_image_usage_report_result_of_xml ~error_deserializer

  let request context (request : create_image_usage_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_image_usage_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstanceConnectEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_instance_connect_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_instance_connect_endpoint_request) ->
        create_instance_connect_endpoint_request_to_query [] request)
      ~action:"CreateInstanceConnectEndpoint" ~service
      ~output_deserializer:create_instance_connect_endpoint_result_of_xml ~error_deserializer

  let request context (request : create_instance_connect_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_instance_connect_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstanceEventWindow = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_instance_event_window_request) -> [])
      ~input_serializer:(fun (request : create_instance_event_window_request) ->
        create_instance_event_window_request_to_query [] request)
      ~action:"CreateInstanceEventWindow" ~service
      ~output_deserializer:create_instance_event_window_result_of_xml ~error_deserializer

  let request context (request : create_instance_event_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_instance_event_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInstanceExportTask = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_instance_export_task_request) -> [])
      ~input_serializer:(fun (request : create_instance_export_task_request) ->
        create_instance_export_task_request_to_query [] request)
      ~action:"CreateInstanceExportTask" ~service
      ~output_deserializer:create_instance_export_task_result_of_xml ~error_deserializer

  let request context (request : create_instance_export_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_instance_export_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInternetGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_internet_gateway_request) -> [])
      ~input_serializer:(fun (request : create_internet_gateway_request) ->
        create_internet_gateway_request_to_query [] request)
      ~action:"CreateInternetGateway" ~service
      ~output_deserializer:create_internet_gateway_result_of_xml ~error_deserializer

  let request context (request : create_internet_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_internet_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateInterruptibleCapacityReservationAllocation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_interruptible_capacity_reservation_allocation_request) ->
        [])
      ~input_serializer:(fun
          (request : create_interruptible_capacity_reservation_allocation_request) ->
        create_interruptible_capacity_reservation_allocation_request_to_query [] request)
      ~action:"CreateInterruptibleCapacityReservationAllocation" ~service
      ~output_deserializer:create_interruptible_capacity_reservation_allocation_result_of_xml
      ~error_deserializer

  let request context (request : create_interruptible_capacity_reservation_allocation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : create_interruptible_capacity_reservation_allocation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIpam = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_ipam_request) -> [])
      ~input_serializer:(fun (request : create_ipam_request) ->
        create_ipam_request_to_query [] request)
      ~action:"CreateIpam" ~service ~output_deserializer:create_ipam_result_of_xml
      ~error_deserializer

  let request context (request : create_ipam_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ipam_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIpamExternalResourceVerificationToken = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_ipam_external_resource_verification_token_request) -> [])
      ~input_serializer:(fun (request : create_ipam_external_resource_verification_token_request) ->
        create_ipam_external_resource_verification_token_request_to_query [] request)
      ~action:"CreateIpamExternalResourceVerificationToken" ~service
      ~output_deserializer:create_ipam_external_resource_verification_token_result_of_xml
      ~error_deserializer

  let request context (request : create_ipam_external_resource_verification_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : create_ipam_external_resource_verification_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIpamPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_ipam_policy_request) -> [])
      ~input_serializer:(fun (request : create_ipam_policy_request) ->
        create_ipam_policy_request_to_query [] request)
      ~action:"CreateIpamPolicy" ~service ~output_deserializer:create_ipam_policy_result_of_xml
      ~error_deserializer

  let request context (request : create_ipam_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ipam_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIpamPool = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_ipam_pool_request) -> [])
      ~input_serializer:(fun (request : create_ipam_pool_request) ->
        create_ipam_pool_request_to_query [] request)
      ~action:"CreateIpamPool" ~service ~output_deserializer:create_ipam_pool_result_of_xml
      ~error_deserializer

  let request context (request : create_ipam_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ipam_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIpamPrefixListResolver = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_ipam_prefix_list_resolver_request) -> [])
      ~input_serializer:(fun (request : create_ipam_prefix_list_resolver_request) ->
        create_ipam_prefix_list_resolver_request_to_query [] request)
      ~action:"CreateIpamPrefixListResolver" ~service
      ~output_deserializer:create_ipam_prefix_list_resolver_result_of_xml ~error_deserializer

  let request context (request : create_ipam_prefix_list_resolver_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ipam_prefix_list_resolver_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIpamPrefixListResolverTarget = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_ipam_prefix_list_resolver_target_request) -> [])
      ~input_serializer:(fun (request : create_ipam_prefix_list_resolver_target_request) ->
        create_ipam_prefix_list_resolver_target_request_to_query [] request)
      ~action:"CreateIpamPrefixListResolverTarget" ~service
      ~output_deserializer:create_ipam_prefix_list_resolver_target_result_of_xml ~error_deserializer

  let request context (request : create_ipam_prefix_list_resolver_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ipam_prefix_list_resolver_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIpamResourceDiscovery = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_ipam_resource_discovery_request) -> [])
      ~input_serializer:(fun (request : create_ipam_resource_discovery_request) ->
        create_ipam_resource_discovery_request_to_query [] request)
      ~action:"CreateIpamResourceDiscovery" ~service
      ~output_deserializer:create_ipam_resource_discovery_result_of_xml ~error_deserializer

  let request context (request : create_ipam_resource_discovery_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ipam_resource_discovery_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateIpamScope = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_ipam_scope_request) -> [])
      ~input_serializer:(fun (request : create_ipam_scope_request) ->
        create_ipam_scope_request_to_query [] request)
      ~action:"CreateIpamScope" ~service ~output_deserializer:create_ipam_scope_result_of_xml
      ~error_deserializer

  let request context (request : create_ipam_scope_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_ipam_scope_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateKeyPair = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_key_pair_request) -> [])
      ~input_serializer:(fun (request : create_key_pair_request) ->
        create_key_pair_request_to_query [] request)
      ~action:"CreateKeyPair" ~service ~output_deserializer:key_pair_of_xml ~error_deserializer

  let request context (request : create_key_pair_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_key_pair_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLaunchTemplate = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_launch_template_request) -> [])
      ~input_serializer:(fun (request : create_launch_template_request) ->
        create_launch_template_request_to_query [] request)
      ~action:"CreateLaunchTemplate" ~service
      ~output_deserializer:create_launch_template_result_of_xml ~error_deserializer

  let request context (request : create_launch_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_launch_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLaunchTemplateVersion = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_launch_template_version_request) -> [])
      ~input_serializer:(fun (request : create_launch_template_version_request) ->
        create_launch_template_version_request_to_query [] request)
      ~action:"CreateLaunchTemplateVersion" ~service
      ~output_deserializer:create_launch_template_version_result_of_xml ~error_deserializer

  let request context (request : create_launch_template_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_launch_template_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocalGatewayRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_local_gateway_route_request) -> [])
      ~input_serializer:(fun (request : create_local_gateway_route_request) ->
        create_local_gateway_route_request_to_query [] request)
      ~action:"CreateLocalGatewayRoute" ~service
      ~output_deserializer:create_local_gateway_route_result_of_xml ~error_deserializer

  let request context (request : create_local_gateway_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_local_gateway_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocalGatewayRouteTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_local_gateway_route_table_request) -> [])
      ~input_serializer:(fun (request : create_local_gateway_route_table_request) ->
        create_local_gateway_route_table_request_to_query [] request)
      ~action:"CreateLocalGatewayRouteTable" ~service
      ~output_deserializer:create_local_gateway_route_table_result_of_xml ~error_deserializer

  let request context (request : create_local_gateway_route_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_local_gateway_route_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocalGatewayRouteTableVirtualInterfaceGroupAssociation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun
          (_ : create_local_gateway_route_table_virtual_interface_group_association_request) -> [])
      ~input_serializer:(fun
          (request : create_local_gateway_route_table_virtual_interface_group_association_request)
        ->
        create_local_gateway_route_table_virtual_interface_group_association_request_to_query []
          request)
      ~action:"CreateLocalGatewayRouteTableVirtualInterfaceGroupAssociation" ~service
      ~output_deserializer:
        create_local_gateway_route_table_virtual_interface_group_association_result_of_xml
      ~error_deserializer

  let request context
      (request : create_local_gateway_route_table_virtual_interface_group_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : create_local_gateway_route_table_virtual_interface_group_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocalGatewayRouteTableVpcAssociation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_local_gateway_route_table_vpc_association_request) -> [])
      ~input_serializer:(fun (request : create_local_gateway_route_table_vpc_association_request) ->
        create_local_gateway_route_table_vpc_association_request_to_query [] request)
      ~action:"CreateLocalGatewayRouteTableVpcAssociation" ~service
      ~output_deserializer:create_local_gateway_route_table_vpc_association_result_of_xml
      ~error_deserializer

  let request context (request : create_local_gateway_route_table_vpc_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : create_local_gateway_route_table_vpc_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocalGatewayVirtualInterface = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_local_gateway_virtual_interface_request) -> [])
      ~input_serializer:(fun (request : create_local_gateway_virtual_interface_request) ->
        create_local_gateway_virtual_interface_request_to_query [] request)
      ~action:"CreateLocalGatewayVirtualInterface" ~service
      ~output_deserializer:create_local_gateway_virtual_interface_result_of_xml ~error_deserializer

  let request context (request : create_local_gateway_virtual_interface_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_local_gateway_virtual_interface_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateLocalGatewayVirtualInterfaceGroup = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_local_gateway_virtual_interface_group_request) -> [])
      ~input_serializer:(fun (request : create_local_gateway_virtual_interface_group_request) ->
        create_local_gateway_virtual_interface_group_request_to_query [] request)
      ~action:"CreateLocalGatewayVirtualInterfaceGroup" ~service
      ~output_deserializer:create_local_gateway_virtual_interface_group_result_of_xml
      ~error_deserializer

  let request context (request : create_local_gateway_virtual_interface_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_local_gateway_virtual_interface_group_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module CreateMacSystemIntegrityProtectionModificationTask = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun
          (_ : create_mac_system_integrity_protection_modification_task_request) -> [])
      ~input_serializer:(fun
          (request : create_mac_system_integrity_protection_modification_task_request) ->
        create_mac_system_integrity_protection_modification_task_request_to_query [] request)
      ~action:"CreateMacSystemIntegrityProtectionModificationTask" ~service
      ~output_deserializer:create_mac_system_integrity_protection_modification_task_result_of_xml
      ~error_deserializer

  let request context (request : create_mac_system_integrity_protection_modification_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : create_mac_system_integrity_protection_modification_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateManagedPrefixList = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_managed_prefix_list_request) -> [])
      ~input_serializer:(fun (request : create_managed_prefix_list_request) ->
        create_managed_prefix_list_request_to_query [] request)
      ~action:"CreateManagedPrefixList" ~service
      ~output_deserializer:create_managed_prefix_list_result_of_xml ~error_deserializer

  let request context (request : create_managed_prefix_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_managed_prefix_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNatGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_nat_gateway_request) -> [])
      ~input_serializer:(fun (request : create_nat_gateway_request) ->
        create_nat_gateway_request_to_query [] request)
      ~action:"CreateNatGateway" ~service ~output_deserializer:create_nat_gateway_result_of_xml
      ~error_deserializer

  let request context (request : create_nat_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_nat_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNetworkAcl = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_network_acl_request) -> [])
      ~input_serializer:(fun (request : create_network_acl_request) ->
        create_network_acl_request_to_query [] request)
      ~action:"CreateNetworkAcl" ~service ~output_deserializer:create_network_acl_result_of_xml
      ~error_deserializer

  let request context (request : create_network_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_network_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNetworkAclEntry = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_network_acl_entry_request) -> [])
      ~input_serializer:(fun (request : create_network_acl_entry_request) ->
        create_network_acl_entry_request_to_query [] request)
      ~action:"CreateNetworkAclEntry" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : create_network_acl_entry_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_network_acl_entry_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNetworkInsightsAccessScope = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_network_insights_access_scope_request) -> [])
      ~input_serializer:(fun (request : create_network_insights_access_scope_request) ->
        create_network_insights_access_scope_request_to_query [] request)
      ~action:"CreateNetworkInsightsAccessScope" ~service
      ~output_deserializer:create_network_insights_access_scope_result_of_xml ~error_deserializer

  let request context (request : create_network_insights_access_scope_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_network_insights_access_scope_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNetworkInsightsPath = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_network_insights_path_request) -> [])
      ~input_serializer:(fun (request : create_network_insights_path_request) ->
        create_network_insights_path_request_to_query [] request)
      ~action:"CreateNetworkInsightsPath" ~service
      ~output_deserializer:create_network_insights_path_result_of_xml ~error_deserializer

  let request context (request : create_network_insights_path_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_network_insights_path_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNetworkInterface = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_network_interface_request) -> [])
      ~input_serializer:(fun (request : create_network_interface_request) ->
        create_network_interface_request_to_query [] request)
      ~action:"CreateNetworkInterface" ~service
      ~output_deserializer:create_network_interface_result_of_xml ~error_deserializer

  let request context (request : create_network_interface_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_network_interface_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateNetworkInterfacePermission = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_network_interface_permission_request) -> [])
      ~input_serializer:(fun (request : create_network_interface_permission_request) ->
        create_network_interface_permission_request_to_query [] request)
      ~action:"CreateNetworkInterfacePermission" ~service
      ~output_deserializer:create_network_interface_permission_result_of_xml ~error_deserializer

  let request context (request : create_network_interface_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_network_interface_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePlacementGroup = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_placement_group_request) -> [])
      ~input_serializer:(fun (request : create_placement_group_request) ->
        create_placement_group_request_to_query [] request)
      ~action:"CreatePlacementGroup" ~service
      ~output_deserializer:create_placement_group_result_of_xml ~error_deserializer

  let request context (request : create_placement_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_placement_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreatePublicIpv4Pool = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_public_ipv4_pool_request) -> [])
      ~input_serializer:(fun (request : create_public_ipv4_pool_request) ->
        create_public_ipv4_pool_request_to_query [] request)
      ~action:"CreatePublicIpv4Pool" ~service
      ~output_deserializer:create_public_ipv4_pool_result_of_xml ~error_deserializer

  let request context (request : create_public_ipv4_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_public_ipv4_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReplaceRootVolumeTask = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_replace_root_volume_task_request) -> [])
      ~input_serializer:(fun (request : create_replace_root_volume_task_request) ->
        create_replace_root_volume_task_request_to_query [] request)
      ~action:"CreateReplaceRootVolumeTask" ~service
      ~output_deserializer:create_replace_root_volume_task_result_of_xml ~error_deserializer

  let request context (request : create_replace_root_volume_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_replace_root_volume_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReservedInstancesListing = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_reserved_instances_listing_request) -> [])
      ~input_serializer:(fun (request : create_reserved_instances_listing_request) ->
        create_reserved_instances_listing_request_to_query [] request)
      ~action:"CreateReservedInstancesListing" ~service
      ~output_deserializer:create_reserved_instances_listing_result_of_xml ~error_deserializer

  let request context (request : create_reserved_instances_listing_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_reserved_instances_listing_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRestoreImageTask = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_restore_image_task_request) -> [])
      ~input_serializer:(fun (request : create_restore_image_task_request) ->
        create_restore_image_task_request_to_query [] request)
      ~action:"CreateRestoreImageTask" ~service
      ~output_deserializer:create_restore_image_task_result_of_xml ~error_deserializer

  let request context (request : create_restore_image_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_restore_image_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_route_request) -> [])
      ~input_serializer:(fun (request : create_route_request) ->
        create_route_request_to_query [] request)
      ~action:"CreateRoute" ~service ~output_deserializer:create_route_result_of_xml
      ~error_deserializer

  let request context (request : create_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRouteServer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_route_server_request) -> [])
      ~input_serializer:(fun (request : create_route_server_request) ->
        create_route_server_request_to_query [] request)
      ~action:"CreateRouteServer" ~service ~output_deserializer:create_route_server_result_of_xml
      ~error_deserializer

  let request context (request : create_route_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_route_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRouteServerEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_route_server_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_route_server_endpoint_request) ->
        create_route_server_endpoint_request_to_query [] request)
      ~action:"CreateRouteServerEndpoint" ~service
      ~output_deserializer:create_route_server_endpoint_result_of_xml ~error_deserializer

  let request context (request : create_route_server_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_route_server_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRouteServerPeer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_route_server_peer_request) -> [])
      ~input_serializer:(fun (request : create_route_server_peer_request) ->
        create_route_server_peer_request_to_query [] request)
      ~action:"CreateRouteServerPeer" ~service
      ~output_deserializer:create_route_server_peer_result_of_xml ~error_deserializer

  let request context (request : create_route_server_peer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_route_server_peer_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateRouteTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_route_table_request) -> [])
      ~input_serializer:(fun (request : create_route_table_request) ->
        create_route_table_request_to_query [] request)
      ~action:"CreateRouteTable" ~service ~output_deserializer:create_route_table_result_of_xml
      ~error_deserializer

  let request context (request : create_route_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_route_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSecondaryNetwork = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_secondary_network_request) -> [])
      ~input_serializer:(fun (request : create_secondary_network_request) ->
        create_secondary_network_request_to_query [] request)
      ~action:"CreateSecondaryNetwork" ~service
      ~output_deserializer:create_secondary_network_result_of_xml ~error_deserializer

  let request context (request : create_secondary_network_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_secondary_network_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSecondarySubnet = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_secondary_subnet_request) -> [])
      ~input_serializer:(fun (request : create_secondary_subnet_request) ->
        create_secondary_subnet_request_to_query [] request)
      ~action:"CreateSecondarySubnet" ~service
      ~output_deserializer:create_secondary_subnet_result_of_xml ~error_deserializer

  let request context (request : create_secondary_subnet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_secondary_subnet_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSecurityGroup = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_security_group_request) -> [])
      ~input_serializer:(fun (request : create_security_group_request) ->
        create_security_group_request_to_query [] request)
      ~action:"CreateSecurityGroup" ~service
      ~output_deserializer:create_security_group_result_of_xml ~error_deserializer

  let request context (request : create_security_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_security_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSnapshot = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_snapshot_request) ->
        create_snapshot_request_to_query [] request)
      ~action:"CreateSnapshot" ~service ~output_deserializer:snapshot_of_xml ~error_deserializer

  let request context (request : create_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSnapshots = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_snapshots_request) -> [])
      ~input_serializer:(fun (request : create_snapshots_request) ->
        create_snapshots_request_to_query [] request)
      ~action:"CreateSnapshots" ~service ~output_deserializer:create_snapshots_result_of_xml
      ~error_deserializer

  let request context (request : create_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_snapshots_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSpotDatafeedSubscription = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_spot_datafeed_subscription_request) -> [])
      ~input_serializer:(fun (request : create_spot_datafeed_subscription_request) ->
        create_spot_datafeed_subscription_request_to_query [] request)
      ~action:"CreateSpotDatafeedSubscription" ~service
      ~output_deserializer:create_spot_datafeed_subscription_result_of_xml ~error_deserializer

  let request context (request : create_spot_datafeed_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_spot_datafeed_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateStoreImageTask = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_store_image_task_request) -> [])
      ~input_serializer:(fun (request : create_store_image_task_request) ->
        create_store_image_task_request_to_query [] request)
      ~action:"CreateStoreImageTask" ~service
      ~output_deserializer:create_store_image_task_result_of_xml ~error_deserializer

  let request context (request : create_store_image_task_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_store_image_task_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSubnet = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_subnet_request) -> [])
      ~input_serializer:(fun (request : create_subnet_request) ->
        create_subnet_request_to_query [] request)
      ~action:"CreateSubnet" ~service ~output_deserializer:create_subnet_result_of_xml
      ~error_deserializer

  let request context (request : create_subnet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_subnet_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSubnetCidrReservation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_subnet_cidr_reservation_request) -> [])
      ~input_serializer:(fun (request : create_subnet_cidr_reservation_request) ->
        create_subnet_cidr_reservation_request_to_query [] request)
      ~action:"CreateSubnetCidrReservation" ~service
      ~output_deserializer:create_subnet_cidr_reservation_result_of_xml ~error_deserializer

  let request context (request : create_subnet_cidr_reservation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_subnet_cidr_reservation_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTags = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_tags_request) -> [])
      ~input_serializer:(fun (request : create_tags_request) ->
        create_tags_request_to_query [] request)
      ~action:"CreateTags" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : create_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrafficMirrorFilter = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_traffic_mirror_filter_request) -> [])
      ~input_serializer:(fun (request : create_traffic_mirror_filter_request) ->
        create_traffic_mirror_filter_request_to_query [] request)
      ~action:"CreateTrafficMirrorFilter" ~service
      ~output_deserializer:create_traffic_mirror_filter_result_of_xml ~error_deserializer

  let request context (request : create_traffic_mirror_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_traffic_mirror_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrafficMirrorFilterRule = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_traffic_mirror_filter_rule_request) -> [])
      ~input_serializer:(fun (request : create_traffic_mirror_filter_rule_request) ->
        create_traffic_mirror_filter_rule_request_to_query [] request)
      ~action:"CreateTrafficMirrorFilterRule" ~service
      ~output_deserializer:create_traffic_mirror_filter_rule_result_of_xml ~error_deserializer

  let request context (request : create_traffic_mirror_filter_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_traffic_mirror_filter_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrafficMirrorSession = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_traffic_mirror_session_request) -> [])
      ~input_serializer:(fun (request : create_traffic_mirror_session_request) ->
        create_traffic_mirror_session_request_to_query [] request)
      ~action:"CreateTrafficMirrorSession" ~service
      ~output_deserializer:create_traffic_mirror_session_result_of_xml ~error_deserializer

  let request context (request : create_traffic_mirror_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_traffic_mirror_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTrafficMirrorTarget = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_traffic_mirror_target_request) -> [])
      ~input_serializer:(fun (request : create_traffic_mirror_target_request) ->
        create_traffic_mirror_target_request_to_query [] request)
      ~action:"CreateTrafficMirrorTarget" ~service
      ~output_deserializer:create_traffic_mirror_target_result_of_xml ~error_deserializer

  let request context (request : create_traffic_mirror_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_traffic_mirror_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_request) ->
        create_transit_gateway_request_to_query [] request)
      ~action:"CreateTransitGateway" ~service
      ~output_deserializer:create_transit_gateway_result_of_xml ~error_deserializer

  let request context (request : create_transit_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayConnect = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_connect_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_connect_request) ->
        create_transit_gateway_connect_request_to_query [] request)
      ~action:"CreateTransitGatewayConnect" ~service
      ~output_deserializer:create_transit_gateway_connect_result_of_xml ~error_deserializer

  let request context (request : create_transit_gateway_connect_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_connect_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayConnectPeer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_connect_peer_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_connect_peer_request) ->
        create_transit_gateway_connect_peer_request_to_query [] request)
      ~action:"CreateTransitGatewayConnectPeer" ~service
      ~output_deserializer:create_transit_gateway_connect_peer_result_of_xml ~error_deserializer

  let request context (request : create_transit_gateway_connect_peer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_connect_peer_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayMeteringPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_metering_policy_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_metering_policy_request) ->
        create_transit_gateway_metering_policy_request_to_query [] request)
      ~action:"CreateTransitGatewayMeteringPolicy" ~service
      ~output_deserializer:create_transit_gateway_metering_policy_result_of_xml ~error_deserializer

  let request context (request : create_transit_gateway_metering_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_metering_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayMeteringPolicyEntry = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_metering_policy_entry_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_metering_policy_entry_request) ->
        create_transit_gateway_metering_policy_entry_request_to_query [] request)
      ~action:"CreateTransitGatewayMeteringPolicyEntry" ~service
      ~output_deserializer:create_transit_gateway_metering_policy_entry_result_of_xml
      ~error_deserializer

  let request context (request : create_transit_gateway_metering_policy_entry_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_metering_policy_entry_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayMulticastDomain = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_multicast_domain_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_multicast_domain_request) ->
        create_transit_gateway_multicast_domain_request_to_query [] request)
      ~action:"CreateTransitGatewayMulticastDomain" ~service
      ~output_deserializer:create_transit_gateway_multicast_domain_result_of_xml ~error_deserializer

  let request context (request : create_transit_gateway_multicast_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_multicast_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayPeeringAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_peering_attachment_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_peering_attachment_request) ->
        create_transit_gateway_peering_attachment_request_to_query [] request)
      ~action:"CreateTransitGatewayPeeringAttachment" ~service
      ~output_deserializer:create_transit_gateway_peering_attachment_result_of_xml
      ~error_deserializer

  let request context (request : create_transit_gateway_peering_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_peering_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayPolicyTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_policy_table_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_policy_table_request) ->
        create_transit_gateway_policy_table_request_to_query [] request)
      ~action:"CreateTransitGatewayPolicyTable" ~service
      ~output_deserializer:create_transit_gateway_policy_table_result_of_xml ~error_deserializer

  let request context (request : create_transit_gateway_policy_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_policy_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayPrefixListReference = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_prefix_list_reference_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_prefix_list_reference_request) ->
        create_transit_gateway_prefix_list_reference_request_to_query [] request)
      ~action:"CreateTransitGatewayPrefixListReference" ~service
      ~output_deserializer:create_transit_gateway_prefix_list_reference_result_of_xml
      ~error_deserializer

  let request context (request : create_transit_gateway_prefix_list_reference_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_prefix_list_reference_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_route_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_route_request) ->
        create_transit_gateway_route_request_to_query [] request)
      ~action:"CreateTransitGatewayRoute" ~service
      ~output_deserializer:create_transit_gateway_route_result_of_xml ~error_deserializer

  let request context (request : create_transit_gateway_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayRouteTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_route_table_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_route_table_request) ->
        create_transit_gateway_route_table_request_to_query [] request)
      ~action:"CreateTransitGatewayRouteTable" ~service
      ~output_deserializer:create_transit_gateway_route_table_result_of_xml ~error_deserializer

  let request context (request : create_transit_gateway_route_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_route_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayRouteTableAnnouncement = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_route_table_announcement_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_route_table_announcement_request) ->
        create_transit_gateway_route_table_announcement_request_to_query [] request)
      ~action:"CreateTransitGatewayRouteTableAnnouncement" ~service
      ~output_deserializer:create_transit_gateway_route_table_announcement_result_of_xml
      ~error_deserializer

  let request context (request : create_transit_gateway_route_table_announcement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : create_transit_gateway_route_table_announcement_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTransitGatewayVpcAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_transit_gateway_vpc_attachment_request) -> [])
      ~input_serializer:(fun (request : create_transit_gateway_vpc_attachment_request) ->
        create_transit_gateway_vpc_attachment_request_to_query [] request)
      ~action:"CreateTransitGatewayVpcAttachment" ~service
      ~output_deserializer:create_transit_gateway_vpc_attachment_result_of_xml ~error_deserializer

  let request context (request : create_transit_gateway_vpc_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_transit_gateway_vpc_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVerifiedAccessEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_verified_access_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_verified_access_endpoint_request) ->
        create_verified_access_endpoint_request_to_query [] request)
      ~action:"CreateVerifiedAccessEndpoint" ~service
      ~output_deserializer:create_verified_access_endpoint_result_of_xml ~error_deserializer

  let request context (request : create_verified_access_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_verified_access_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVerifiedAccessGroup = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_verified_access_group_request) -> [])
      ~input_serializer:(fun (request : create_verified_access_group_request) ->
        create_verified_access_group_request_to_query [] request)
      ~action:"CreateVerifiedAccessGroup" ~service
      ~output_deserializer:create_verified_access_group_result_of_xml ~error_deserializer

  let request context (request : create_verified_access_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_verified_access_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVerifiedAccessInstance = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_verified_access_instance_request) -> [])
      ~input_serializer:(fun (request : create_verified_access_instance_request) ->
        create_verified_access_instance_request_to_query [] request)
      ~action:"CreateVerifiedAccessInstance" ~service
      ~output_deserializer:create_verified_access_instance_result_of_xml ~error_deserializer

  let request context (request : create_verified_access_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_verified_access_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVerifiedAccessTrustProvider = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_verified_access_trust_provider_request) -> [])
      ~input_serializer:(fun (request : create_verified_access_trust_provider_request) ->
        create_verified_access_trust_provider_request_to_query [] request)
      ~action:"CreateVerifiedAccessTrustProvider" ~service
      ~output_deserializer:create_verified_access_trust_provider_result_of_xml ~error_deserializer

  let request context (request : create_verified_access_trust_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_verified_access_trust_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVolume = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_volume_request) -> [])
      ~input_serializer:(fun (request : create_volume_request) ->
        create_volume_request_to_query [] request)
      ~action:"CreateVolume" ~service ~output_deserializer:volume_of_xml ~error_deserializer

  let request context (request : create_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpc = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpc_request) -> [])
      ~input_serializer:(fun (request : create_vpc_request) ->
        create_vpc_request_to_query [] request)
      ~action:"CreateVpc" ~service ~output_deserializer:create_vpc_result_of_xml ~error_deserializer

  let request context (request : create_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcBlockPublicAccessExclusion = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpc_block_public_access_exclusion_request) -> [])
      ~input_serializer:(fun (request : create_vpc_block_public_access_exclusion_request) ->
        create_vpc_block_public_access_exclusion_request_to_query [] request)
      ~action:"CreateVpcBlockPublicAccessExclusion" ~service
      ~output_deserializer:create_vpc_block_public_access_exclusion_result_of_xml
      ~error_deserializer

  let request context (request : create_vpc_block_public_access_exclusion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_block_public_access_exclusion_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcEncryptionControl = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpc_encryption_control_request) -> [])
      ~input_serializer:(fun (request : create_vpc_encryption_control_request) ->
        create_vpc_encryption_control_request_to_query [] request)
      ~action:"CreateVpcEncryptionControl" ~service
      ~output_deserializer:create_vpc_encryption_control_result_of_xml ~error_deserializer

  let request context (request : create_vpc_encryption_control_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_encryption_control_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpc_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_vpc_endpoint_request) ->
        create_vpc_endpoint_request_to_query [] request)
      ~action:"CreateVpcEndpoint" ~service ~output_deserializer:create_vpc_endpoint_result_of_xml
      ~error_deserializer

  let request context (request : create_vpc_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcEndpointConnectionNotification = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpc_endpoint_connection_notification_request) -> [])
      ~input_serializer:(fun (request : create_vpc_endpoint_connection_notification_request) ->
        create_vpc_endpoint_connection_notification_request_to_query [] request)
      ~action:"CreateVpcEndpointConnectionNotification" ~service
      ~output_deserializer:create_vpc_endpoint_connection_notification_result_of_xml
      ~error_deserializer

  let request context (request : create_vpc_endpoint_connection_notification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_endpoint_connection_notification_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcEndpointServiceConfiguration = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpc_endpoint_service_configuration_request) -> [])
      ~input_serializer:(fun (request : create_vpc_endpoint_service_configuration_request) ->
        create_vpc_endpoint_service_configuration_request_to_query [] request)
      ~action:"CreateVpcEndpointServiceConfiguration" ~service
      ~output_deserializer:create_vpc_endpoint_service_configuration_result_of_xml
      ~error_deserializer

  let request context (request : create_vpc_endpoint_service_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_endpoint_service_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpcPeeringConnection = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpc_peering_connection_request) -> [])
      ~input_serializer:(fun (request : create_vpc_peering_connection_request) ->
        create_vpc_peering_connection_request_to_query [] request)
      ~action:"CreateVpcPeeringConnection" ~service
      ~output_deserializer:create_vpc_peering_connection_result_of_xml ~error_deserializer

  let request context (request : create_vpc_peering_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpc_peering_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpnConcentrator = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpn_concentrator_request) -> [])
      ~input_serializer:(fun (request : create_vpn_concentrator_request) ->
        create_vpn_concentrator_request_to_query [] request)
      ~action:"CreateVpnConcentrator" ~service
      ~output_deserializer:create_vpn_concentrator_result_of_xml ~error_deserializer

  let request context (request : create_vpn_concentrator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpn_concentrator_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpnConnection = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpn_connection_request) -> [])
      ~input_serializer:(fun (request : create_vpn_connection_request) ->
        create_vpn_connection_request_to_query [] request)
      ~action:"CreateVpnConnection" ~service
      ~output_deserializer:create_vpn_connection_result_of_xml ~error_deserializer

  let request context (request : create_vpn_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpn_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpnConnectionRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpn_connection_route_request) -> [])
      ~input_serializer:(fun (request : create_vpn_connection_route_request) ->
        create_vpn_connection_route_request_to_query [] request)
      ~action:"CreateVpnConnectionRoute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : create_vpn_connection_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpn_connection_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateVpnGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : create_vpn_gateway_request) -> [])
      ~input_serializer:(fun (request : create_vpn_gateway_request) ->
        create_vpn_gateway_request_to_query [] request)
      ~action:"CreateVpnGateway" ~service ~output_deserializer:create_vpn_gateway_result_of_xml
      ~error_deserializer

  let request context (request : create_vpn_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_vpn_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCapacityManagerDataExport = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_capacity_manager_data_export_request) -> [])
      ~input_serializer:(fun (request : delete_capacity_manager_data_export_request) ->
        delete_capacity_manager_data_export_request_to_query [] request)
      ~action:"DeleteCapacityManagerDataExport" ~service
      ~output_deserializer:delete_capacity_manager_data_export_result_of_xml ~error_deserializer

  let request context (request : delete_capacity_manager_data_export_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_capacity_manager_data_export_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCarrierGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_carrier_gateway_request) -> [])
      ~input_serializer:(fun (request : delete_carrier_gateway_request) ->
        delete_carrier_gateway_request_to_query [] request)
      ~action:"DeleteCarrierGateway" ~service
      ~output_deserializer:delete_carrier_gateway_result_of_xml ~error_deserializer

  let request context (request : delete_carrier_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_carrier_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteClientVpnEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_client_vpn_endpoint_request) -> [])
      ~input_serializer:(fun (request : delete_client_vpn_endpoint_request) ->
        delete_client_vpn_endpoint_request_to_query [] request)
      ~action:"DeleteClientVpnEndpoint" ~service
      ~output_deserializer:delete_client_vpn_endpoint_result_of_xml ~error_deserializer

  let request context (request : delete_client_vpn_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_client_vpn_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteClientVpnRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_client_vpn_route_request) -> [])
      ~input_serializer:(fun (request : delete_client_vpn_route_request) ->
        delete_client_vpn_route_request_to_query [] request)
      ~action:"DeleteClientVpnRoute" ~service
      ~output_deserializer:delete_client_vpn_route_result_of_xml ~error_deserializer

  let request context (request : delete_client_vpn_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_client_vpn_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCoipCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_coip_cidr_request) -> [])
      ~input_serializer:(fun (request : delete_coip_cidr_request) ->
        delete_coip_cidr_request_to_query [] request)
      ~action:"DeleteCoipCidr" ~service ~output_deserializer:delete_coip_cidr_result_of_xml
      ~error_deserializer

  let request context (request : delete_coip_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_coip_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCoipPool = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_coip_pool_request) -> [])
      ~input_serializer:(fun (request : delete_coip_pool_request) ->
        delete_coip_pool_request_to_query [] request)
      ~action:"DeleteCoipPool" ~service ~output_deserializer:delete_coip_pool_result_of_xml
      ~error_deserializer

  let request context (request : delete_coip_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_coip_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCustomerGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_customer_gateway_request) -> [])
      ~input_serializer:(fun (request : delete_customer_gateway_request) ->
        delete_customer_gateway_request_to_query [] request)
      ~action:"DeleteCustomerGateway" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_customer_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_customer_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDhcpOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_dhcp_options_request) -> [])
      ~input_serializer:(fun (request : delete_dhcp_options_request) ->
        delete_dhcp_options_request_to_query [] request)
      ~action:"DeleteDhcpOptions" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_dhcp_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_dhcp_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEgressOnlyInternetGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_egress_only_internet_gateway_request) -> [])
      ~input_serializer:(fun (request : delete_egress_only_internet_gateway_request) ->
        delete_egress_only_internet_gateway_request_to_query [] request)
      ~action:"DeleteEgressOnlyInternetGateway" ~service
      ~output_deserializer:delete_egress_only_internet_gateway_result_of_xml ~error_deserializer

  let request context (request : delete_egress_only_internet_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_egress_only_internet_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFleets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_fleets_request) -> [])
      ~input_serializer:(fun (request : delete_fleets_request) ->
        delete_fleets_request_to_query [] request)
      ~action:"DeleteFleets" ~service ~output_deserializer:delete_fleets_result_of_xml
      ~error_deserializer

  let request context (request : delete_fleets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_fleets_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFlowLogs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_flow_logs_request) -> [])
      ~input_serializer:(fun (request : delete_flow_logs_request) ->
        delete_flow_logs_request_to_query [] request)
      ~action:"DeleteFlowLogs" ~service ~output_deserializer:delete_flow_logs_result_of_xml
      ~error_deserializer

  let request context (request : delete_flow_logs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_flow_logs_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteFpgaImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_fpga_image_request) -> [])
      ~input_serializer:(fun (request : delete_fpga_image_request) ->
        delete_fpga_image_request_to_query [] request)
      ~action:"DeleteFpgaImage" ~service ~output_deserializer:delete_fpga_image_result_of_xml
      ~error_deserializer

  let request context (request : delete_fpga_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_fpga_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteImageUsageReport = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_image_usage_report_request) -> [])
      ~input_serializer:(fun (request : delete_image_usage_report_request) ->
        delete_image_usage_report_request_to_query [] request)
      ~action:"DeleteImageUsageReport" ~service
      ~output_deserializer:delete_image_usage_report_result_of_xml ~error_deserializer

  let request context (request : delete_image_usage_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_image_usage_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInstanceConnectEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_instance_connect_endpoint_request) -> [])
      ~input_serializer:(fun (request : delete_instance_connect_endpoint_request) ->
        delete_instance_connect_endpoint_request_to_query [] request)
      ~action:"DeleteInstanceConnectEndpoint" ~service
      ~output_deserializer:delete_instance_connect_endpoint_result_of_xml ~error_deserializer

  let request context (request : delete_instance_connect_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_instance_connect_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInstanceEventWindow = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_instance_event_window_request) -> [])
      ~input_serializer:(fun (request : delete_instance_event_window_request) ->
        delete_instance_event_window_request_to_query [] request)
      ~action:"DeleteInstanceEventWindow" ~service
      ~output_deserializer:delete_instance_event_window_result_of_xml ~error_deserializer

  let request context (request : delete_instance_event_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_instance_event_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteInternetGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_internet_gateway_request) -> [])
      ~input_serializer:(fun (request : delete_internet_gateway_request) ->
        delete_internet_gateway_request_to_query [] request)
      ~action:"DeleteInternetGateway" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_internet_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_internet_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIpam = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_ipam_request) -> [])
      ~input_serializer:(fun (request : delete_ipam_request) ->
        delete_ipam_request_to_query [] request)
      ~action:"DeleteIpam" ~service ~output_deserializer:delete_ipam_result_of_xml
      ~error_deserializer

  let request context (request : delete_ipam_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ipam_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIpamExternalResourceVerificationToken = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_ipam_external_resource_verification_token_request) -> [])
      ~input_serializer:(fun (request : delete_ipam_external_resource_verification_token_request) ->
        delete_ipam_external_resource_verification_token_request_to_query [] request)
      ~action:"DeleteIpamExternalResourceVerificationToken" ~service
      ~output_deserializer:delete_ipam_external_resource_verification_token_result_of_xml
      ~error_deserializer

  let request context (request : delete_ipam_external_resource_verification_token_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_ipam_external_resource_verification_token_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIpamPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_ipam_policy_request) -> [])
      ~input_serializer:(fun (request : delete_ipam_policy_request) ->
        delete_ipam_policy_request_to_query [] request)
      ~action:"DeleteIpamPolicy" ~service ~output_deserializer:delete_ipam_policy_result_of_xml
      ~error_deserializer

  let request context (request : delete_ipam_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ipam_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIpamPool = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_ipam_pool_request) -> [])
      ~input_serializer:(fun (request : delete_ipam_pool_request) ->
        delete_ipam_pool_request_to_query [] request)
      ~action:"DeleteIpamPool" ~service ~output_deserializer:delete_ipam_pool_result_of_xml
      ~error_deserializer

  let request context (request : delete_ipam_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ipam_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIpamPrefixListResolver = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_ipam_prefix_list_resolver_request) -> [])
      ~input_serializer:(fun (request : delete_ipam_prefix_list_resolver_request) ->
        delete_ipam_prefix_list_resolver_request_to_query [] request)
      ~action:"DeleteIpamPrefixListResolver" ~service
      ~output_deserializer:delete_ipam_prefix_list_resolver_result_of_xml ~error_deserializer

  let request context (request : delete_ipam_prefix_list_resolver_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ipam_prefix_list_resolver_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIpamPrefixListResolverTarget = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_ipam_prefix_list_resolver_target_request) -> [])
      ~input_serializer:(fun (request : delete_ipam_prefix_list_resolver_target_request) ->
        delete_ipam_prefix_list_resolver_target_request_to_query [] request)
      ~action:"DeleteIpamPrefixListResolverTarget" ~service
      ~output_deserializer:delete_ipam_prefix_list_resolver_target_result_of_xml ~error_deserializer

  let request context (request : delete_ipam_prefix_list_resolver_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ipam_prefix_list_resolver_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIpamResourceDiscovery = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_ipam_resource_discovery_request) -> [])
      ~input_serializer:(fun (request : delete_ipam_resource_discovery_request) ->
        delete_ipam_resource_discovery_request_to_query [] request)
      ~action:"DeleteIpamResourceDiscovery" ~service
      ~output_deserializer:delete_ipam_resource_discovery_result_of_xml ~error_deserializer

  let request context (request : delete_ipam_resource_discovery_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ipam_resource_discovery_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteIpamScope = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_ipam_scope_request) -> [])
      ~input_serializer:(fun (request : delete_ipam_scope_request) ->
        delete_ipam_scope_request_to_query [] request)
      ~action:"DeleteIpamScope" ~service ~output_deserializer:delete_ipam_scope_result_of_xml
      ~error_deserializer

  let request context (request : delete_ipam_scope_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_ipam_scope_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteKeyPair = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_key_pair_request) -> [])
      ~input_serializer:(fun (request : delete_key_pair_request) ->
        delete_key_pair_request_to_query [] request)
      ~action:"DeleteKeyPair" ~service ~output_deserializer:delete_key_pair_result_of_xml
      ~error_deserializer

  let request context (request : delete_key_pair_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_key_pair_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLaunchTemplate = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_launch_template_request) -> [])
      ~input_serializer:(fun (request : delete_launch_template_request) ->
        delete_launch_template_request_to_query [] request)
      ~action:"DeleteLaunchTemplate" ~service
      ~output_deserializer:delete_launch_template_result_of_xml ~error_deserializer

  let request context (request : delete_launch_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_launch_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLaunchTemplateVersions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_launch_template_versions_request) -> [])
      ~input_serializer:(fun (request : delete_launch_template_versions_request) ->
        delete_launch_template_versions_request_to_query [] request)
      ~action:"DeleteLaunchTemplateVersions" ~service
      ~output_deserializer:delete_launch_template_versions_result_of_xml ~error_deserializer

  let request context (request : delete_launch_template_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_launch_template_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLocalGatewayRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_local_gateway_route_request) -> [])
      ~input_serializer:(fun (request : delete_local_gateway_route_request) ->
        delete_local_gateway_route_request_to_query [] request)
      ~action:"DeleteLocalGatewayRoute" ~service
      ~output_deserializer:delete_local_gateway_route_result_of_xml ~error_deserializer

  let request context (request : delete_local_gateway_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_local_gateway_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLocalGatewayRouteTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_local_gateway_route_table_request) -> [])
      ~input_serializer:(fun (request : delete_local_gateway_route_table_request) ->
        delete_local_gateway_route_table_request_to_query [] request)
      ~action:"DeleteLocalGatewayRouteTable" ~service
      ~output_deserializer:delete_local_gateway_route_table_result_of_xml ~error_deserializer

  let request context (request : delete_local_gateway_route_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_local_gateway_route_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLocalGatewayRouteTableVirtualInterfaceGroupAssociation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun
          (_ : delete_local_gateway_route_table_virtual_interface_group_association_request) -> [])
      ~input_serializer:(fun
          (request : delete_local_gateway_route_table_virtual_interface_group_association_request)
        ->
        delete_local_gateway_route_table_virtual_interface_group_association_request_to_query []
          request)
      ~action:"DeleteLocalGatewayRouteTableVirtualInterfaceGroupAssociation" ~service
      ~output_deserializer:
        delete_local_gateway_route_table_virtual_interface_group_association_result_of_xml
      ~error_deserializer

  let request context
      (request : delete_local_gateway_route_table_virtual_interface_group_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_local_gateway_route_table_virtual_interface_group_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLocalGatewayRouteTableVpcAssociation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_local_gateway_route_table_vpc_association_request) -> [])
      ~input_serializer:(fun (request : delete_local_gateway_route_table_vpc_association_request) ->
        delete_local_gateway_route_table_vpc_association_request_to_query [] request)
      ~action:"DeleteLocalGatewayRouteTableVpcAssociation" ~service
      ~output_deserializer:delete_local_gateway_route_table_vpc_association_result_of_xml
      ~error_deserializer

  let request context (request : delete_local_gateway_route_table_vpc_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_local_gateway_route_table_vpc_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLocalGatewayVirtualInterface = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_local_gateway_virtual_interface_request) -> [])
      ~input_serializer:(fun (request : delete_local_gateway_virtual_interface_request) ->
        delete_local_gateway_virtual_interface_request_to_query [] request)
      ~action:"DeleteLocalGatewayVirtualInterface" ~service
      ~output_deserializer:delete_local_gateway_virtual_interface_result_of_xml ~error_deserializer

  let request context (request : delete_local_gateway_virtual_interface_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_local_gateway_virtual_interface_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteLocalGatewayVirtualInterfaceGroup = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_local_gateway_virtual_interface_group_request) -> [])
      ~input_serializer:(fun (request : delete_local_gateway_virtual_interface_group_request) ->
        delete_local_gateway_virtual_interface_group_request_to_query [] request)
      ~action:"DeleteLocalGatewayVirtualInterfaceGroup" ~service
      ~output_deserializer:delete_local_gateway_virtual_interface_group_result_of_xml
      ~error_deserializer

  let request context (request : delete_local_gateway_virtual_interface_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_local_gateway_virtual_interface_group_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DeleteManagedPrefixList = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_managed_prefix_list_request) -> [])
      ~input_serializer:(fun (request : delete_managed_prefix_list_request) ->
        delete_managed_prefix_list_request_to_query [] request)
      ~action:"DeleteManagedPrefixList" ~service
      ~output_deserializer:delete_managed_prefix_list_result_of_xml ~error_deserializer

  let request context (request : delete_managed_prefix_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_managed_prefix_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNatGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_nat_gateway_request) -> [])
      ~input_serializer:(fun (request : delete_nat_gateway_request) ->
        delete_nat_gateway_request_to_query [] request)
      ~action:"DeleteNatGateway" ~service ~output_deserializer:delete_nat_gateway_result_of_xml
      ~error_deserializer

  let request context (request : delete_nat_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_nat_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNetworkAcl = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_network_acl_request) -> [])
      ~input_serializer:(fun (request : delete_network_acl_request) ->
        delete_network_acl_request_to_query [] request)
      ~action:"DeleteNetworkAcl" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_network_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_network_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNetworkAclEntry = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_network_acl_entry_request) -> [])
      ~input_serializer:(fun (request : delete_network_acl_entry_request) ->
        delete_network_acl_entry_request_to_query [] request)
      ~action:"DeleteNetworkAclEntry" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_network_acl_entry_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_network_acl_entry_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNetworkInsightsAccessScope = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_network_insights_access_scope_request) -> [])
      ~input_serializer:(fun (request : delete_network_insights_access_scope_request) ->
        delete_network_insights_access_scope_request_to_query [] request)
      ~action:"DeleteNetworkInsightsAccessScope" ~service
      ~output_deserializer:delete_network_insights_access_scope_result_of_xml ~error_deserializer

  let request context (request : delete_network_insights_access_scope_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_network_insights_access_scope_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNetworkInsightsAccessScopeAnalysis = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_network_insights_access_scope_analysis_request) -> [])
      ~input_serializer:(fun (request : delete_network_insights_access_scope_analysis_request) ->
        delete_network_insights_access_scope_analysis_request_to_query [] request)
      ~action:"DeleteNetworkInsightsAccessScopeAnalysis" ~service
      ~output_deserializer:delete_network_insights_access_scope_analysis_result_of_xml
      ~error_deserializer

  let request context (request : delete_network_insights_access_scope_analysis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_network_insights_access_scope_analysis_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNetworkInsightsAnalysis = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_network_insights_analysis_request) -> [])
      ~input_serializer:(fun (request : delete_network_insights_analysis_request) ->
        delete_network_insights_analysis_request_to_query [] request)
      ~action:"DeleteNetworkInsightsAnalysis" ~service
      ~output_deserializer:delete_network_insights_analysis_result_of_xml ~error_deserializer

  let request context (request : delete_network_insights_analysis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_network_insights_analysis_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNetworkInsightsPath = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_network_insights_path_request) -> [])
      ~input_serializer:(fun (request : delete_network_insights_path_request) ->
        delete_network_insights_path_request_to_query [] request)
      ~action:"DeleteNetworkInsightsPath" ~service
      ~output_deserializer:delete_network_insights_path_result_of_xml ~error_deserializer

  let request context (request : delete_network_insights_path_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_network_insights_path_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNetworkInterface = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_network_interface_request) -> [])
      ~input_serializer:(fun (request : delete_network_interface_request) ->
        delete_network_interface_request_to_query [] request)
      ~action:"DeleteNetworkInterface" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_network_interface_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_network_interface_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteNetworkInterfacePermission = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_network_interface_permission_request) -> [])
      ~input_serializer:(fun (request : delete_network_interface_permission_request) ->
        delete_network_interface_permission_request_to_query [] request)
      ~action:"DeleteNetworkInterfacePermission" ~service
      ~output_deserializer:delete_network_interface_permission_result_of_xml ~error_deserializer

  let request context (request : delete_network_interface_permission_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_network_interface_permission_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePlacementGroup = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_placement_group_request) -> [])
      ~input_serializer:(fun (request : delete_placement_group_request) ->
        delete_placement_group_request_to_query [] request)
      ~action:"DeletePlacementGroup" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_placement_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_placement_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeletePublicIpv4Pool = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_public_ipv4_pool_request) -> [])
      ~input_serializer:(fun (request : delete_public_ipv4_pool_request) ->
        delete_public_ipv4_pool_request_to_query [] request)
      ~action:"DeletePublicIpv4Pool" ~service
      ~output_deserializer:delete_public_ipv4_pool_result_of_xml ~error_deserializer

  let request context (request : delete_public_ipv4_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_public_ipv4_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteQueuedReservedInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_queued_reserved_instances_request) -> [])
      ~input_serializer:(fun (request : delete_queued_reserved_instances_request) ->
        delete_queued_reserved_instances_request_to_query [] request)
      ~action:"DeleteQueuedReservedInstances" ~service
      ~output_deserializer:delete_queued_reserved_instances_result_of_xml ~error_deserializer

  let request context (request : delete_queued_reserved_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_queued_reserved_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_route_request) -> [])
      ~input_serializer:(fun (request : delete_route_request) ->
        delete_route_request_to_query [] request)
      ~action:"DeleteRoute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRouteServer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_route_server_request) -> [])
      ~input_serializer:(fun (request : delete_route_server_request) ->
        delete_route_server_request_to_query [] request)
      ~action:"DeleteRouteServer" ~service ~output_deserializer:delete_route_server_result_of_xml
      ~error_deserializer

  let request context (request : delete_route_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_route_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRouteServerEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_route_server_endpoint_request) -> [])
      ~input_serializer:(fun (request : delete_route_server_endpoint_request) ->
        delete_route_server_endpoint_request_to_query [] request)
      ~action:"DeleteRouteServerEndpoint" ~service
      ~output_deserializer:delete_route_server_endpoint_result_of_xml ~error_deserializer

  let request context (request : delete_route_server_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_route_server_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRouteServerPeer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_route_server_peer_request) -> [])
      ~input_serializer:(fun (request : delete_route_server_peer_request) ->
        delete_route_server_peer_request_to_query [] request)
      ~action:"DeleteRouteServerPeer" ~service
      ~output_deserializer:delete_route_server_peer_result_of_xml ~error_deserializer

  let request context (request : delete_route_server_peer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_route_server_peer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteRouteTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_route_table_request) -> [])
      ~input_serializer:(fun (request : delete_route_table_request) ->
        delete_route_table_request_to_query [] request)
      ~action:"DeleteRouteTable" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_route_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_route_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSecondaryNetwork = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_secondary_network_request) -> [])
      ~input_serializer:(fun (request : delete_secondary_network_request) ->
        delete_secondary_network_request_to_query [] request)
      ~action:"DeleteSecondaryNetwork" ~service
      ~output_deserializer:delete_secondary_network_result_of_xml ~error_deserializer

  let request context (request : delete_secondary_network_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_secondary_network_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSecondarySubnet = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_secondary_subnet_request) -> [])
      ~input_serializer:(fun (request : delete_secondary_subnet_request) ->
        delete_secondary_subnet_request_to_query [] request)
      ~action:"DeleteSecondarySubnet" ~service
      ~output_deserializer:delete_secondary_subnet_result_of_xml ~error_deserializer

  let request context (request : delete_secondary_subnet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_secondary_subnet_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSecurityGroup = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_security_group_request) -> [])
      ~input_serializer:(fun (request : delete_security_group_request) ->
        delete_security_group_request_to_query [] request)
      ~action:"DeleteSecurityGroup" ~service
      ~output_deserializer:delete_security_group_result_of_xml ~error_deserializer

  let request context (request : delete_security_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_security_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSnapshot = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_snapshot_request) -> [])
      ~input_serializer:(fun (request : delete_snapshot_request) ->
        delete_snapshot_request_to_query [] request)
      ~action:"DeleteSnapshot" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSpotDatafeedSubscription = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_spot_datafeed_subscription_request) -> [])
      ~input_serializer:(fun (request : delete_spot_datafeed_subscription_request) ->
        delete_spot_datafeed_subscription_request_to_query [] request)
      ~action:"DeleteSpotDatafeedSubscription" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_spot_datafeed_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_spot_datafeed_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSubnet = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_subnet_request) -> [])
      ~input_serializer:(fun (request : delete_subnet_request) ->
        delete_subnet_request_to_query [] request)
      ~action:"DeleteSubnet" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_subnet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_subnet_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSubnetCidrReservation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_subnet_cidr_reservation_request) -> [])
      ~input_serializer:(fun (request : delete_subnet_cidr_reservation_request) ->
        delete_subnet_cidr_reservation_request_to_query [] request)
      ~action:"DeleteSubnetCidrReservation" ~service
      ~output_deserializer:delete_subnet_cidr_reservation_result_of_xml ~error_deserializer

  let request context (request : delete_subnet_cidr_reservation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_subnet_cidr_reservation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTags = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_tags_request) -> [])
      ~input_serializer:(fun (request : delete_tags_request) ->
        delete_tags_request_to_query [] request)
      ~action:"DeleteTags" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrafficMirrorFilter = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_traffic_mirror_filter_request) -> [])
      ~input_serializer:(fun (request : delete_traffic_mirror_filter_request) ->
        delete_traffic_mirror_filter_request_to_query [] request)
      ~action:"DeleteTrafficMirrorFilter" ~service
      ~output_deserializer:delete_traffic_mirror_filter_result_of_xml ~error_deserializer

  let request context (request : delete_traffic_mirror_filter_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_traffic_mirror_filter_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrafficMirrorFilterRule = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_traffic_mirror_filter_rule_request) -> [])
      ~input_serializer:(fun (request : delete_traffic_mirror_filter_rule_request) ->
        delete_traffic_mirror_filter_rule_request_to_query [] request)
      ~action:"DeleteTrafficMirrorFilterRule" ~service
      ~output_deserializer:delete_traffic_mirror_filter_rule_result_of_xml ~error_deserializer

  let request context (request : delete_traffic_mirror_filter_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_traffic_mirror_filter_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrafficMirrorSession = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_traffic_mirror_session_request) -> [])
      ~input_serializer:(fun (request : delete_traffic_mirror_session_request) ->
        delete_traffic_mirror_session_request_to_query [] request)
      ~action:"DeleteTrafficMirrorSession" ~service
      ~output_deserializer:delete_traffic_mirror_session_result_of_xml ~error_deserializer

  let request context (request : delete_traffic_mirror_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_traffic_mirror_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTrafficMirrorTarget = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_traffic_mirror_target_request) -> [])
      ~input_serializer:(fun (request : delete_traffic_mirror_target_request) ->
        delete_traffic_mirror_target_request_to_query [] request)
      ~action:"DeleteTrafficMirrorTarget" ~service
      ~output_deserializer:delete_traffic_mirror_target_result_of_xml ~error_deserializer

  let request context (request : delete_traffic_mirror_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_traffic_mirror_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_request) ->
        delete_transit_gateway_request_to_query [] request)
      ~action:"DeleteTransitGateway" ~service
      ~output_deserializer:delete_transit_gateway_result_of_xml ~error_deserializer

  let request context (request : delete_transit_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayClientVpnAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_client_vpn_attachment_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_client_vpn_attachment_request) ->
        delete_transit_gateway_client_vpn_attachment_request_to_query [] request)
      ~action:"DeleteTransitGatewayClientVpnAttachment" ~service
      ~output_deserializer:delete_transit_gateway_client_vpn_attachment_result_of_xml
      ~error_deserializer

  let request context (request : delete_transit_gateway_client_vpn_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_client_vpn_attachment_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayConnect = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_connect_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_connect_request) ->
        delete_transit_gateway_connect_request_to_query [] request)
      ~action:"DeleteTransitGatewayConnect" ~service
      ~output_deserializer:delete_transit_gateway_connect_result_of_xml ~error_deserializer

  let request context (request : delete_transit_gateway_connect_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_connect_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayConnectPeer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_connect_peer_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_connect_peer_request) ->
        delete_transit_gateway_connect_peer_request_to_query [] request)
      ~action:"DeleteTransitGatewayConnectPeer" ~service
      ~output_deserializer:delete_transit_gateway_connect_peer_result_of_xml ~error_deserializer

  let request context (request : delete_transit_gateway_connect_peer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_connect_peer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayMeteringPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_metering_policy_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_metering_policy_request) ->
        delete_transit_gateway_metering_policy_request_to_query [] request)
      ~action:"DeleteTransitGatewayMeteringPolicy" ~service
      ~output_deserializer:delete_transit_gateway_metering_policy_result_of_xml ~error_deserializer

  let request context (request : delete_transit_gateway_metering_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_metering_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayMeteringPolicyEntry = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_metering_policy_entry_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_metering_policy_entry_request) ->
        delete_transit_gateway_metering_policy_entry_request_to_query [] request)
      ~action:"DeleteTransitGatewayMeteringPolicyEntry" ~service
      ~output_deserializer:delete_transit_gateway_metering_policy_entry_result_of_xml
      ~error_deserializer

  let request context (request : delete_transit_gateway_metering_policy_entry_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_metering_policy_entry_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayMulticastDomain = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_multicast_domain_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_multicast_domain_request) ->
        delete_transit_gateway_multicast_domain_request_to_query [] request)
      ~action:"DeleteTransitGatewayMulticastDomain" ~service
      ~output_deserializer:delete_transit_gateway_multicast_domain_result_of_xml ~error_deserializer

  let request context (request : delete_transit_gateway_multicast_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_multicast_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayPeeringAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_peering_attachment_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_peering_attachment_request) ->
        delete_transit_gateway_peering_attachment_request_to_query [] request)
      ~action:"DeleteTransitGatewayPeeringAttachment" ~service
      ~output_deserializer:delete_transit_gateway_peering_attachment_result_of_xml
      ~error_deserializer

  let request context (request : delete_transit_gateway_peering_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_peering_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayPolicyTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_policy_table_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_policy_table_request) ->
        delete_transit_gateway_policy_table_request_to_query [] request)
      ~action:"DeleteTransitGatewayPolicyTable" ~service
      ~output_deserializer:delete_transit_gateway_policy_table_result_of_xml ~error_deserializer

  let request context (request : delete_transit_gateway_policy_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_policy_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayPrefixListReference = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_prefix_list_reference_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_prefix_list_reference_request) ->
        delete_transit_gateway_prefix_list_reference_request_to_query [] request)
      ~action:"DeleteTransitGatewayPrefixListReference" ~service
      ~output_deserializer:delete_transit_gateway_prefix_list_reference_result_of_xml
      ~error_deserializer

  let request context (request : delete_transit_gateway_prefix_list_reference_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_prefix_list_reference_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_route_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_route_request) ->
        delete_transit_gateway_route_request_to_query [] request)
      ~action:"DeleteTransitGatewayRoute" ~service
      ~output_deserializer:delete_transit_gateway_route_result_of_xml ~error_deserializer

  let request context (request : delete_transit_gateway_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayRouteTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_route_table_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_route_table_request) ->
        delete_transit_gateway_route_table_request_to_query [] request)
      ~action:"DeleteTransitGatewayRouteTable" ~service
      ~output_deserializer:delete_transit_gateway_route_table_result_of_xml ~error_deserializer

  let request context (request : delete_transit_gateway_route_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_route_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayRouteTableAnnouncement = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_route_table_announcement_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_route_table_announcement_request) ->
        delete_transit_gateway_route_table_announcement_request_to_query [] request)
      ~action:"DeleteTransitGatewayRouteTableAnnouncement" ~service
      ~output_deserializer:delete_transit_gateway_route_table_announcement_result_of_xml
      ~error_deserializer

  let request context (request : delete_transit_gateway_route_table_announcement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : delete_transit_gateway_route_table_announcement_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTransitGatewayVpcAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_transit_gateway_vpc_attachment_request) -> [])
      ~input_serializer:(fun (request : delete_transit_gateway_vpc_attachment_request) ->
        delete_transit_gateway_vpc_attachment_request_to_query [] request)
      ~action:"DeleteTransitGatewayVpcAttachment" ~service
      ~output_deserializer:delete_transit_gateway_vpc_attachment_result_of_xml ~error_deserializer

  let request context (request : delete_transit_gateway_vpc_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_transit_gateway_vpc_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVerifiedAccessEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_verified_access_endpoint_request) -> [])
      ~input_serializer:(fun (request : delete_verified_access_endpoint_request) ->
        delete_verified_access_endpoint_request_to_query [] request)
      ~action:"DeleteVerifiedAccessEndpoint" ~service
      ~output_deserializer:delete_verified_access_endpoint_result_of_xml ~error_deserializer

  let request context (request : delete_verified_access_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_verified_access_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVerifiedAccessGroup = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_verified_access_group_request) -> [])
      ~input_serializer:(fun (request : delete_verified_access_group_request) ->
        delete_verified_access_group_request_to_query [] request)
      ~action:"DeleteVerifiedAccessGroup" ~service
      ~output_deserializer:delete_verified_access_group_result_of_xml ~error_deserializer

  let request context (request : delete_verified_access_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_verified_access_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVerifiedAccessInstance = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_verified_access_instance_request) -> [])
      ~input_serializer:(fun (request : delete_verified_access_instance_request) ->
        delete_verified_access_instance_request_to_query [] request)
      ~action:"DeleteVerifiedAccessInstance" ~service
      ~output_deserializer:delete_verified_access_instance_result_of_xml ~error_deserializer

  let request context (request : delete_verified_access_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_verified_access_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVerifiedAccessTrustProvider = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_verified_access_trust_provider_request) -> [])
      ~input_serializer:(fun (request : delete_verified_access_trust_provider_request) ->
        delete_verified_access_trust_provider_request_to_query [] request)
      ~action:"DeleteVerifiedAccessTrustProvider" ~service
      ~output_deserializer:delete_verified_access_trust_provider_result_of_xml ~error_deserializer

  let request context (request : delete_verified_access_trust_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_verified_access_trust_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVolume = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_volume_request) -> [])
      ~input_serializer:(fun (request : delete_volume_request) ->
        delete_volume_request_to_query [] request)
      ~action:"DeleteVolume" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpc = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpc_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_request) ->
        delete_vpc_request_to_query [] request)
      ~action:"DeleteVpc" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcBlockPublicAccessExclusion = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpc_block_public_access_exclusion_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_block_public_access_exclusion_request) ->
        delete_vpc_block_public_access_exclusion_request_to_query [] request)
      ~action:"DeleteVpcBlockPublicAccessExclusion" ~service
      ~output_deserializer:delete_vpc_block_public_access_exclusion_result_of_xml
      ~error_deserializer

  let request context (request : delete_vpc_block_public_access_exclusion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_block_public_access_exclusion_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcEncryptionControl = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpc_encryption_control_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_encryption_control_request) ->
        delete_vpc_encryption_control_request_to_query [] request)
      ~action:"DeleteVpcEncryptionControl" ~service
      ~output_deserializer:delete_vpc_encryption_control_result_of_xml ~error_deserializer

  let request context (request : delete_vpc_encryption_control_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_encryption_control_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcEndpointConnectionNotifications = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpc_endpoint_connection_notifications_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_endpoint_connection_notifications_request) ->
        delete_vpc_endpoint_connection_notifications_request_to_query [] request)
      ~action:"DeleteVpcEndpointConnectionNotifications" ~service
      ~output_deserializer:delete_vpc_endpoint_connection_notifications_result_of_xml
      ~error_deserializer

  let request context (request : delete_vpc_endpoint_connection_notifications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_endpoint_connection_notifications_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcEndpointServiceConfigurations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpc_endpoint_service_configurations_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_endpoint_service_configurations_request) ->
        delete_vpc_endpoint_service_configurations_request_to_query [] request)
      ~action:"DeleteVpcEndpointServiceConfigurations" ~service
      ~output_deserializer:delete_vpc_endpoint_service_configurations_result_of_xml
      ~error_deserializer

  let request context (request : delete_vpc_endpoint_service_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_endpoint_service_configurations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcEndpoints = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpc_endpoints_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_endpoints_request) ->
        delete_vpc_endpoints_request_to_query [] request)
      ~action:"DeleteVpcEndpoints" ~service ~output_deserializer:delete_vpc_endpoints_result_of_xml
      ~error_deserializer

  let request context (request : delete_vpc_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpcPeeringConnection = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpc_peering_connection_request) -> [])
      ~input_serializer:(fun (request : delete_vpc_peering_connection_request) ->
        delete_vpc_peering_connection_request_to_query [] request)
      ~action:"DeleteVpcPeeringConnection" ~service
      ~output_deserializer:delete_vpc_peering_connection_result_of_xml ~error_deserializer

  let request context (request : delete_vpc_peering_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpc_peering_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpnConcentrator = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpn_concentrator_request) -> [])
      ~input_serializer:(fun (request : delete_vpn_concentrator_request) ->
        delete_vpn_concentrator_request_to_query [] request)
      ~action:"DeleteVpnConcentrator" ~service
      ~output_deserializer:delete_vpn_concentrator_result_of_xml ~error_deserializer

  let request context (request : delete_vpn_concentrator_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpn_concentrator_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpnConnection = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpn_connection_request) -> [])
      ~input_serializer:(fun (request : delete_vpn_connection_request) ->
        delete_vpn_connection_request_to_query [] request)
      ~action:"DeleteVpnConnection" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_vpn_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpn_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpnConnectionRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpn_connection_route_request) -> [])
      ~input_serializer:(fun (request : delete_vpn_connection_route_request) ->
        delete_vpn_connection_route_request_to_query [] request)
      ~action:"DeleteVpnConnectionRoute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_vpn_connection_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpn_connection_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteVpnGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : delete_vpn_gateway_request) -> [])
      ~input_serializer:(fun (request : delete_vpn_gateway_request) ->
        delete_vpn_gateway_request_to_query [] request)
      ~action:"DeleteVpnGateway" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_vpn_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_vpn_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeprovisionByoipCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : deprovision_byoip_cidr_request) -> [])
      ~input_serializer:(fun (request : deprovision_byoip_cidr_request) ->
        deprovision_byoip_cidr_request_to_query [] request)
      ~action:"DeprovisionByoipCidr" ~service
      ~output_deserializer:deprovision_byoip_cidr_result_of_xml ~error_deserializer

  let request context (request : deprovision_byoip_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deprovision_byoip_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeprovisionIpamByoasn = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : deprovision_ipam_byoasn_request) -> [])
      ~input_serializer:(fun (request : deprovision_ipam_byoasn_request) ->
        deprovision_ipam_byoasn_request_to_query [] request)
      ~action:"DeprovisionIpamByoasn" ~service
      ~output_deserializer:deprovision_ipam_byoasn_result_of_xml ~error_deserializer

  let request context (request : deprovision_ipam_byoasn_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deprovision_ipam_byoasn_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeprovisionIpamPoolCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : deprovision_ipam_pool_cidr_request) -> [])
      ~input_serializer:(fun (request : deprovision_ipam_pool_cidr_request) ->
        deprovision_ipam_pool_cidr_request_to_query [] request)
      ~action:"DeprovisionIpamPoolCidr" ~service
      ~output_deserializer:deprovision_ipam_pool_cidr_result_of_xml ~error_deserializer

  let request context (request : deprovision_ipam_pool_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deprovision_ipam_pool_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeprovisionPublicIpv4PoolCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : deprovision_public_ipv4_pool_cidr_request) -> [])
      ~input_serializer:(fun (request : deprovision_public_ipv4_pool_cidr_request) ->
        deprovision_public_ipv4_pool_cidr_request_to_query [] request)
      ~action:"DeprovisionPublicIpv4PoolCidr" ~service
      ~output_deserializer:deprovision_public_ipv4_pool_cidr_result_of_xml ~error_deserializer

  let request context (request : deprovision_public_ipv4_pool_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deprovision_public_ipv4_pool_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : deregister_image_request) -> [])
      ~input_serializer:(fun (request : deregister_image_request) ->
        deregister_image_request_to_query [] request)
      ~action:"DeregisterImage" ~service ~output_deserializer:deregister_image_result_of_xml
      ~error_deserializer

  let request context (request : deregister_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterInstanceEventNotificationAttributes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : deregister_instance_event_notification_attributes_request) -> [])
      ~input_serializer:(fun
          (request : deregister_instance_event_notification_attributes_request) ->
        deregister_instance_event_notification_attributes_request_to_query [] request)
      ~action:"DeregisterInstanceEventNotificationAttributes" ~service
      ~output_deserializer:deregister_instance_event_notification_attributes_result_of_xml
      ~error_deserializer

  let request context (request : deregister_instance_event_notification_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : deregister_instance_event_notification_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterTransitGatewayMulticastGroupMembers = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : deregister_transit_gateway_multicast_group_members_request) -> [])
      ~input_serializer:(fun
          (request : deregister_transit_gateway_multicast_group_members_request) ->
        deregister_transit_gateway_multicast_group_members_request_to_query [] request)
      ~action:"DeregisterTransitGatewayMulticastGroupMembers" ~service
      ~output_deserializer:deregister_transit_gateway_multicast_group_members_result_of_xml
      ~error_deserializer

  let request context (request : deregister_transit_gateway_multicast_group_members_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : deregister_transit_gateway_multicast_group_members_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterTransitGatewayMulticastGroupSources = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : deregister_transit_gateway_multicast_group_sources_request) -> [])
      ~input_serializer:(fun
          (request : deregister_transit_gateway_multicast_group_sources_request) ->
        deregister_transit_gateway_multicast_group_sources_request_to_query [] request)
      ~action:"DeregisterTransitGatewayMulticastGroupSources" ~service
      ~output_deserializer:deregister_transit_gateway_multicast_group_sources_result_of_xml
      ~error_deserializer

  let request context (request : deregister_transit_gateway_multicast_group_sources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : deregister_transit_gateway_multicast_group_sources_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountAttributes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_account_attributes_request) -> [])
      ~input_serializer:(fun (request : describe_account_attributes_request) ->
        describe_account_attributes_request_to_query [] request)
      ~action:"DescribeAccountAttributes" ~service
      ~output_deserializer:describe_account_attributes_result_of_xml ~error_deserializer

  let request context (request : describe_account_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountVpcEncryptionControl = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_account_vpc_encryption_control_request) -> [])
      ~input_serializer:(fun (request : describe_account_vpc_encryption_control_request) ->
        describe_account_vpc_encryption_control_request_to_query [] request)
      ~action:"DescribeAccountVpcEncryptionControl" ~service
      ~output_deserializer:describe_account_vpc_encryption_control_result_of_xml ~error_deserializer

  let request context (request : describe_account_vpc_encryption_control_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_vpc_encryption_control_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAddressTransfers = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_address_transfers_request) -> [])
      ~input_serializer:(fun (request : describe_address_transfers_request) ->
        describe_address_transfers_request_to_query [] request)
      ~action:"DescribeAddressTransfers" ~service
      ~output_deserializer:describe_address_transfers_result_of_xml ~error_deserializer

  let request context (request : describe_address_transfers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_address_transfers_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAddresses = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_addresses_request) -> [])
      ~input_serializer:(fun (request : describe_addresses_request) ->
        describe_addresses_request_to_query [] request)
      ~action:"DescribeAddresses" ~service ~output_deserializer:describe_addresses_result_of_xml
      ~error_deserializer

  let request context (request : describe_addresses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_addresses_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAddressesAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_addresses_attribute_request) -> [])
      ~input_serializer:(fun (request : describe_addresses_attribute_request) ->
        describe_addresses_attribute_request_to_query [] request)
      ~action:"DescribeAddressesAttribute" ~service
      ~output_deserializer:describe_addresses_attribute_result_of_xml ~error_deserializer

  let request context (request : describe_addresses_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_addresses_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAggregateIdFormat = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_aggregate_id_format_request) -> [])
      ~input_serializer:(fun (request : describe_aggregate_id_format_request) ->
        describe_aggregate_id_format_request_to_query [] request)
      ~action:"DescribeAggregateIdFormat" ~service
      ~output_deserializer:describe_aggregate_id_format_result_of_xml ~error_deserializer

  let request context (request : describe_aggregate_id_format_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_aggregate_id_format_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAvailabilityZones = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_availability_zones_request) -> [])
      ~input_serializer:(fun (request : describe_availability_zones_request) ->
        describe_availability_zones_request_to_query [] request)
      ~action:"DescribeAvailabilityZones" ~service
      ~output_deserializer:describe_availability_zones_result_of_xml ~error_deserializer

  let request context (request : describe_availability_zones_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_availability_zones_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAwsNetworkPerformanceMetricSubscriptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_aws_network_performance_metric_subscriptions_request) ->
        [])
      ~input_serializer:(fun
          (request : describe_aws_network_performance_metric_subscriptions_request) ->
        describe_aws_network_performance_metric_subscriptions_request_to_query [] request)
      ~action:"DescribeAwsNetworkPerformanceMetricSubscriptions" ~service
      ~output_deserializer:describe_aws_network_performance_metric_subscriptions_result_of_xml
      ~error_deserializer

  let request context (request : describe_aws_network_performance_metric_subscriptions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_aws_network_performance_metric_subscriptions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBundleTasks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_bundle_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_bundle_tasks_request) ->
        describe_bundle_tasks_request_to_query [] request)
      ~action:"DescribeBundleTasks" ~service
      ~output_deserializer:describe_bundle_tasks_result_of_xml ~error_deserializer

  let request context (request : describe_bundle_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_bundle_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeByoipCidrs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_byoip_cidrs_request) -> [])
      ~input_serializer:(fun (request : describe_byoip_cidrs_request) ->
        describe_byoip_cidrs_request_to_query [] request)
      ~action:"DescribeByoipCidrs" ~service ~output_deserializer:describe_byoip_cidrs_result_of_xml
      ~error_deserializer

  let request context (request : describe_byoip_cidrs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_byoip_cidrs_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityBlockExtensionHistory = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_block_extension_history_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_block_extension_history_request) ->
        describe_capacity_block_extension_history_request_to_query [] request)
      ~action:"DescribeCapacityBlockExtensionHistory" ~service
      ~output_deserializer:describe_capacity_block_extension_history_result_of_xml
      ~error_deserializer

  let request context (request : describe_capacity_block_extension_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_block_extension_history_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityBlockExtensionOfferings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_block_extension_offerings_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_block_extension_offerings_request) ->
        describe_capacity_block_extension_offerings_request_to_query [] request)
      ~action:"DescribeCapacityBlockExtensionOfferings" ~service
      ~output_deserializer:describe_capacity_block_extension_offerings_result_of_xml
      ~error_deserializer

  let request context (request : describe_capacity_block_extension_offerings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_block_extension_offerings_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityBlockOfferings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_block_offerings_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_block_offerings_request) ->
        describe_capacity_block_offerings_request_to_query [] request)
      ~action:"DescribeCapacityBlockOfferings" ~service
      ~output_deserializer:describe_capacity_block_offerings_result_of_xml ~error_deserializer

  let request context (request : describe_capacity_block_offerings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_block_offerings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityBlockStatus = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_block_status_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_block_status_request) ->
        describe_capacity_block_status_request_to_query [] request)
      ~action:"DescribeCapacityBlockStatus" ~service
      ~output_deserializer:describe_capacity_block_status_result_of_xml ~error_deserializer

  let request context (request : describe_capacity_block_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_block_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityBlocks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_blocks_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_blocks_request) ->
        describe_capacity_blocks_request_to_query [] request)
      ~action:"DescribeCapacityBlocks" ~service
      ~output_deserializer:describe_capacity_blocks_result_of_xml ~error_deserializer

  let request context (request : describe_capacity_blocks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_blocks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityManagerDataExports = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_manager_data_exports_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_manager_data_exports_request) ->
        describe_capacity_manager_data_exports_request_to_query [] request)
      ~action:"DescribeCapacityManagerDataExports" ~service
      ~output_deserializer:describe_capacity_manager_data_exports_result_of_xml ~error_deserializer

  let request context (request : describe_capacity_manager_data_exports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_manager_data_exports_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityReservationBillingRequests = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_reservation_billing_requests_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_reservation_billing_requests_request) ->
        describe_capacity_reservation_billing_requests_request_to_query [] request)
      ~action:"DescribeCapacityReservationBillingRequests" ~service
      ~output_deserializer:describe_capacity_reservation_billing_requests_result_of_xml
      ~error_deserializer

  let request context (request : describe_capacity_reservation_billing_requests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_capacity_reservation_billing_requests_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityReservationCancellationQuotes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_reservation_cancellation_quotes_request) -> [])
      ~input_serializer:(fun
          (request : describe_capacity_reservation_cancellation_quotes_request) ->
        describe_capacity_reservation_cancellation_quotes_request_to_query [] request)
      ~action:"DescribeCapacityReservationCancellationQuotes" ~service
      ~output_deserializer:describe_capacity_reservation_cancellation_quotes_result_of_xml
      ~error_deserializer

  let request context (request : describe_capacity_reservation_cancellation_quotes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_capacity_reservation_cancellation_quotes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityReservationFleets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_reservation_fleets_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_reservation_fleets_request) ->
        describe_capacity_reservation_fleets_request_to_query [] request)
      ~action:"DescribeCapacityReservationFleets" ~service
      ~output_deserializer:describe_capacity_reservation_fleets_result_of_xml ~error_deserializer

  let request context (request : describe_capacity_reservation_fleets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_reservation_fleets_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityReservationTopology = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_reservation_topology_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_reservation_topology_request) ->
        describe_capacity_reservation_topology_request_to_query [] request)
      ~action:"DescribeCapacityReservationTopology" ~service
      ~output_deserializer:describe_capacity_reservation_topology_result_of_xml ~error_deserializer

  let request context (request : describe_capacity_reservation_topology_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_reservation_topology_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCapacityReservations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_capacity_reservations_request) -> [])
      ~input_serializer:(fun (request : describe_capacity_reservations_request) ->
        describe_capacity_reservations_request_to_query [] request)
      ~action:"DescribeCapacityReservations" ~service
      ~output_deserializer:describe_capacity_reservations_result_of_xml ~error_deserializer

  let request context (request : describe_capacity_reservations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_capacity_reservations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCarrierGateways = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_carrier_gateways_request) -> [])
      ~input_serializer:(fun (request : describe_carrier_gateways_request) ->
        describe_carrier_gateways_request_to_query [] request)
      ~action:"DescribeCarrierGateways" ~service
      ~output_deserializer:describe_carrier_gateways_result_of_xml ~error_deserializer

  let request context (request : describe_carrier_gateways_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_carrier_gateways_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClassicLinkInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_classic_link_instances_request) -> [])
      ~input_serializer:(fun (request : describe_classic_link_instances_request) ->
        describe_classic_link_instances_request_to_query [] request)
      ~action:"DescribeClassicLinkInstances" ~service
      ~output_deserializer:describe_classic_link_instances_result_of_xml ~error_deserializer

  let request context (request : describe_classic_link_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_classic_link_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClientVpnAuthorizationRules = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_client_vpn_authorization_rules_request) -> [])
      ~input_serializer:(fun (request : describe_client_vpn_authorization_rules_request) ->
        describe_client_vpn_authorization_rules_request_to_query [] request)
      ~action:"DescribeClientVpnAuthorizationRules" ~service
      ~output_deserializer:describe_client_vpn_authorization_rules_result_of_xml ~error_deserializer

  let request context (request : describe_client_vpn_authorization_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_client_vpn_authorization_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClientVpnConnections = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_client_vpn_connections_request) -> [])
      ~input_serializer:(fun (request : describe_client_vpn_connections_request) ->
        describe_client_vpn_connections_request_to_query [] request)
      ~action:"DescribeClientVpnConnections" ~service
      ~output_deserializer:describe_client_vpn_connections_result_of_xml ~error_deserializer

  let request context (request : describe_client_vpn_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_client_vpn_connections_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClientVpnEndpoints = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_client_vpn_endpoints_request) -> [])
      ~input_serializer:(fun (request : describe_client_vpn_endpoints_request) ->
        describe_client_vpn_endpoints_request_to_query [] request)
      ~action:"DescribeClientVpnEndpoints" ~service
      ~output_deserializer:describe_client_vpn_endpoints_result_of_xml ~error_deserializer

  let request context (request : describe_client_vpn_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_client_vpn_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClientVpnRoutes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_client_vpn_routes_request) -> [])
      ~input_serializer:(fun (request : describe_client_vpn_routes_request) ->
        describe_client_vpn_routes_request_to_query [] request)
      ~action:"DescribeClientVpnRoutes" ~service
      ~output_deserializer:describe_client_vpn_routes_result_of_xml ~error_deserializer

  let request context (request : describe_client_vpn_routes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_client_vpn_routes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeClientVpnTargetNetworks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_client_vpn_target_networks_request) -> [])
      ~input_serializer:(fun (request : describe_client_vpn_target_networks_request) ->
        describe_client_vpn_target_networks_request_to_query [] request)
      ~action:"DescribeClientVpnTargetNetworks" ~service
      ~output_deserializer:describe_client_vpn_target_networks_result_of_xml ~error_deserializer

  let request context (request : describe_client_vpn_target_networks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_client_vpn_target_networks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCoipPools = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_coip_pools_request) -> [])
      ~input_serializer:(fun (request : describe_coip_pools_request) ->
        describe_coip_pools_request_to_query [] request)
      ~action:"DescribeCoipPools" ~service ~output_deserializer:describe_coip_pools_result_of_xml
      ~error_deserializer

  let request context (request : describe_coip_pools_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_coip_pools_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeConversionTasks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_conversion_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_conversion_tasks_request) ->
        describe_conversion_tasks_request_to_query [] request)
      ~action:"DescribeConversionTasks" ~service
      ~output_deserializer:describe_conversion_tasks_result_of_xml ~error_deserializer

  let request context (request : describe_conversion_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_conversion_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCustomerGateways = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_customer_gateways_request) -> [])
      ~input_serializer:(fun (request : describe_customer_gateways_request) ->
        describe_customer_gateways_request_to_query [] request)
      ~action:"DescribeCustomerGateways" ~service
      ~output_deserializer:describe_customer_gateways_result_of_xml ~error_deserializer

  let request context (request : describe_customer_gateways_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_customer_gateways_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDeclarativePoliciesReports = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_declarative_policies_reports_request) -> [])
      ~input_serializer:(fun (request : describe_declarative_policies_reports_request) ->
        describe_declarative_policies_reports_request_to_query [] request)
      ~action:"DescribeDeclarativePoliciesReports" ~service
      ~output_deserializer:describe_declarative_policies_reports_result_of_xml ~error_deserializer

  let request context (request : describe_declarative_policies_reports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_declarative_policies_reports_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDhcpOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_dhcp_options_request) -> [])
      ~input_serializer:(fun (request : describe_dhcp_options_request) ->
        describe_dhcp_options_request_to_query [] request)
      ~action:"DescribeDhcpOptions" ~service
      ~output_deserializer:describe_dhcp_options_result_of_xml ~error_deserializer

  let request context (request : describe_dhcp_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_dhcp_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEgressOnlyInternetGateways = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_egress_only_internet_gateways_request) -> [])
      ~input_serializer:(fun (request : describe_egress_only_internet_gateways_request) ->
        describe_egress_only_internet_gateways_request_to_query [] request)
      ~action:"DescribeEgressOnlyInternetGateways" ~service
      ~output_deserializer:describe_egress_only_internet_gateways_result_of_xml ~error_deserializer

  let request context (request : describe_egress_only_internet_gateways_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_egress_only_internet_gateways_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeElasticGpus = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_elastic_gpus_request) -> [])
      ~input_serializer:(fun (request : describe_elastic_gpus_request) ->
        describe_elastic_gpus_request_to_query [] request)
      ~action:"DescribeElasticGpus" ~service
      ~output_deserializer:describe_elastic_gpus_result_of_xml ~error_deserializer

  let request context (request : describe_elastic_gpus_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_elastic_gpus_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExportImageTasks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_export_image_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_export_image_tasks_request) ->
        describe_export_image_tasks_request_to_query [] request)
      ~action:"DescribeExportImageTasks" ~service
      ~output_deserializer:describe_export_image_tasks_result_of_xml ~error_deserializer

  let request context (request : describe_export_image_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_export_image_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeExportTasks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_export_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_export_tasks_request) ->
        describe_export_tasks_request_to_query [] request)
      ~action:"DescribeExportTasks" ~service
      ~output_deserializer:describe_export_tasks_result_of_xml ~error_deserializer

  let request context (request : describe_export_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_export_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFastLaunchImages = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_fast_launch_images_request) -> [])
      ~input_serializer:(fun (request : describe_fast_launch_images_request) ->
        describe_fast_launch_images_request_to_query [] request)
      ~action:"DescribeFastLaunchImages" ~service
      ~output_deserializer:describe_fast_launch_images_result_of_xml ~error_deserializer

  let request context (request : describe_fast_launch_images_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fast_launch_images_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFastSnapshotRestores = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_fast_snapshot_restores_request) -> [])
      ~input_serializer:(fun (request : describe_fast_snapshot_restores_request) ->
        describe_fast_snapshot_restores_request_to_query [] request)
      ~action:"DescribeFastSnapshotRestores" ~service
      ~output_deserializer:describe_fast_snapshot_restores_result_of_xml ~error_deserializer

  let request context (request : describe_fast_snapshot_restores_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fast_snapshot_restores_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFleetHistory = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_fleet_history_request) -> [])
      ~input_serializer:(fun (request : describe_fleet_history_request) ->
        describe_fleet_history_request_to_query [] request)
      ~action:"DescribeFleetHistory" ~service
      ~output_deserializer:describe_fleet_history_result_of_xml ~error_deserializer

  let request context (request : describe_fleet_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_history_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFleetInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_fleet_instances_request) -> [])
      ~input_serializer:(fun (request : describe_fleet_instances_request) ->
        describe_fleet_instances_request_to_query [] request)
      ~action:"DescribeFleetInstances" ~service
      ~output_deserializer:describe_fleet_instances_result_of_xml ~error_deserializer

  let request context (request : describe_fleet_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleet_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFleets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_fleets_request) -> [])
      ~input_serializer:(fun (request : describe_fleets_request) ->
        describe_fleets_request_to_query [] request)
      ~action:"DescribeFleets" ~service ~output_deserializer:describe_fleets_result_of_xml
      ~error_deserializer

  let request context (request : describe_fleets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fleets_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFlowLogs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_flow_logs_request) -> [])
      ~input_serializer:(fun (request : describe_flow_logs_request) ->
        describe_flow_logs_request_to_query [] request)
      ~action:"DescribeFlowLogs" ~service ~output_deserializer:describe_flow_logs_result_of_xml
      ~error_deserializer

  let request context (request : describe_flow_logs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_flow_logs_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFpgaImageAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_fpga_image_attribute_request) -> [])
      ~input_serializer:(fun (request : describe_fpga_image_attribute_request) ->
        describe_fpga_image_attribute_request_to_query [] request)
      ~action:"DescribeFpgaImageAttribute" ~service
      ~output_deserializer:describe_fpga_image_attribute_result_of_xml ~error_deserializer

  let request context (request : describe_fpga_image_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fpga_image_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeFpgaImages = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_fpga_images_request) -> [])
      ~input_serializer:(fun (request : describe_fpga_images_request) ->
        describe_fpga_images_request_to_query [] request)
      ~action:"DescribeFpgaImages" ~service ~output_deserializer:describe_fpga_images_result_of_xml
      ~error_deserializer

  let request context (request : describe_fpga_images_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_fpga_images_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHostReservationOfferings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_host_reservation_offerings_request) -> [])
      ~input_serializer:(fun (request : describe_host_reservation_offerings_request) ->
        describe_host_reservation_offerings_request_to_query [] request)
      ~action:"DescribeHostReservationOfferings" ~service
      ~output_deserializer:describe_host_reservation_offerings_result_of_xml ~error_deserializer

  let request context (request : describe_host_reservation_offerings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_host_reservation_offerings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHostReservations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_host_reservations_request) -> [])
      ~input_serializer:(fun (request : describe_host_reservations_request) ->
        describe_host_reservations_request_to_query [] request)
      ~action:"DescribeHostReservations" ~service
      ~output_deserializer:describe_host_reservations_result_of_xml ~error_deserializer

  let request context (request : describe_host_reservations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_host_reservations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeHosts = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_hosts_request) -> [])
      ~input_serializer:(fun (request : describe_hosts_request) ->
        describe_hosts_request_to_query [] request)
      ~action:"DescribeHosts" ~service ~output_deserializer:describe_hosts_result_of_xml
      ~error_deserializer

  let request context (request : describe_hosts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_hosts_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIamInstanceProfileAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_iam_instance_profile_associations_request) -> [])
      ~input_serializer:(fun (request : describe_iam_instance_profile_associations_request) ->
        describe_iam_instance_profile_associations_request_to_query [] request)
      ~action:"DescribeIamInstanceProfileAssociations" ~service
      ~output_deserializer:describe_iam_instance_profile_associations_result_of_xml
      ~error_deserializer

  let request context (request : describe_iam_instance_profile_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_iam_instance_profile_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIdFormat = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_id_format_request) -> [])
      ~input_serializer:(fun (request : describe_id_format_request) ->
        describe_id_format_request_to_query [] request)
      ~action:"DescribeIdFormat" ~service ~output_deserializer:describe_id_format_result_of_xml
      ~error_deserializer

  let request context (request : describe_id_format_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_id_format_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIdentityIdFormat = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_identity_id_format_request) -> [])
      ~input_serializer:(fun (request : describe_identity_id_format_request) ->
        describe_identity_id_format_request_to_query [] request)
      ~action:"DescribeIdentityIdFormat" ~service
      ~output_deserializer:describe_identity_id_format_result_of_xml ~error_deserializer

  let request context (request : describe_identity_id_format_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_identity_id_format_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImageAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_image_attribute_request) -> [])
      ~input_serializer:(fun (request : describe_image_attribute_request) ->
        describe_image_attribute_request_to_query [] request)
      ~action:"DescribeImageAttribute" ~service ~output_deserializer:image_attribute_of_xml
      ~error_deserializer

  let request context (request : describe_image_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImageReferences = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_image_references_request) -> [])
      ~input_serializer:(fun (request : describe_image_references_request) ->
        describe_image_references_request_to_query [] request)
      ~action:"DescribeImageReferences" ~service
      ~output_deserializer:describe_image_references_result_of_xml ~error_deserializer

  let request context (request : describe_image_references_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_references_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImageUsageReportEntries = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_image_usage_report_entries_request) -> [])
      ~input_serializer:(fun (request : describe_image_usage_report_entries_request) ->
        describe_image_usage_report_entries_request_to_query [] request)
      ~action:"DescribeImageUsageReportEntries" ~service
      ~output_deserializer:describe_image_usage_report_entries_result_of_xml ~error_deserializer

  let request context (request : describe_image_usage_report_entries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_usage_report_entries_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImageUsageReports = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_image_usage_reports_request) -> [])
      ~input_serializer:(fun (request : describe_image_usage_reports_request) ->
        describe_image_usage_reports_request_to_query [] request)
      ~action:"DescribeImageUsageReports" ~service
      ~output_deserializer:describe_image_usage_reports_result_of_xml ~error_deserializer

  let request context (request : describe_image_usage_reports_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_image_usage_reports_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImages = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_images_request) -> [])
      ~input_serializer:(fun (request : describe_images_request) ->
        describe_images_request_to_query [] request)
      ~action:"DescribeImages" ~service ~output_deserializer:describe_images_result_of_xml
      ~error_deserializer

  let request context (request : describe_images_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_images_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImportImageTasks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_import_image_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_import_image_tasks_request) ->
        describe_import_image_tasks_request_to_query [] request)
      ~action:"DescribeImportImageTasks" ~service
      ~output_deserializer:describe_import_image_tasks_result_of_xml ~error_deserializer

  let request context (request : describe_import_image_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_import_image_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeImportSnapshotTasks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_import_snapshot_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_import_snapshot_tasks_request) ->
        describe_import_snapshot_tasks_request_to_query [] request)
      ~action:"DescribeImportSnapshotTasks" ~service
      ~output_deserializer:describe_import_snapshot_tasks_result_of_xml ~error_deserializer

  let request context (request : describe_import_snapshot_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_import_snapshot_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_attribute_request) -> [])
      ~input_serializer:(fun (request : describe_instance_attribute_request) ->
        describe_instance_attribute_request_to_query [] request)
      ~action:"DescribeInstanceAttribute" ~service ~output_deserializer:instance_attribute_of_xml
      ~error_deserializer

  let request context (request : describe_instance_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceConnectEndpoints = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_connect_endpoints_request) -> [])
      ~input_serializer:(fun (request : describe_instance_connect_endpoints_request) ->
        describe_instance_connect_endpoints_request_to_query [] request)
      ~action:"DescribeInstanceConnectEndpoints" ~service
      ~output_deserializer:describe_instance_connect_endpoints_result_of_xml ~error_deserializer

  let request context (request : describe_instance_connect_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_connect_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceCreditSpecifications = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_credit_specifications_request) -> [])
      ~input_serializer:(fun (request : describe_instance_credit_specifications_request) ->
        describe_instance_credit_specifications_request_to_query [] request)
      ~action:"DescribeInstanceCreditSpecifications" ~service
      ~output_deserializer:describe_instance_credit_specifications_result_of_xml ~error_deserializer

  let request context (request : describe_instance_credit_specifications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_credit_specifications_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceEventNotificationAttributes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_event_notification_attributes_request) -> [])
      ~input_serializer:(fun (request : describe_instance_event_notification_attributes_request) ->
        describe_instance_event_notification_attributes_request_to_query [] request)
      ~action:"DescribeInstanceEventNotificationAttributes" ~service
      ~output_deserializer:describe_instance_event_notification_attributes_result_of_xml
      ~error_deserializer

  let request context (request : describe_instance_event_notification_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_instance_event_notification_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceEventWindows = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_event_windows_request) -> [])
      ~input_serializer:(fun (request : describe_instance_event_windows_request) ->
        describe_instance_event_windows_request_to_query [] request)
      ~action:"DescribeInstanceEventWindows" ~service
      ~output_deserializer:describe_instance_event_windows_result_of_xml ~error_deserializer

  let request context (request : describe_instance_event_windows_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_event_windows_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceImageMetadata = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_image_metadata_request) -> [])
      ~input_serializer:(fun (request : describe_instance_image_metadata_request) ->
        describe_instance_image_metadata_request_to_query [] request)
      ~action:"DescribeInstanceImageMetadata" ~service
      ~output_deserializer:describe_instance_image_metadata_result_of_xml ~error_deserializer

  let request context (request : describe_instance_image_metadata_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_image_metadata_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceSqlHaHistoryStates = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_sql_ha_history_states_request) -> [])
      ~input_serializer:(fun (request : describe_instance_sql_ha_history_states_request) ->
        describe_instance_sql_ha_history_states_request_to_query [] request)
      ~action:"DescribeInstanceSqlHaHistoryStates" ~service
      ~output_deserializer:describe_instance_sql_ha_history_states_result_of_xml ~error_deserializer

  let request context (request : describe_instance_sql_ha_history_states_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_sql_ha_history_states_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceSqlHaStates = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_sql_ha_states_request) -> [])
      ~input_serializer:(fun (request : describe_instance_sql_ha_states_request) ->
        describe_instance_sql_ha_states_request_to_query [] request)
      ~action:"DescribeInstanceSqlHaStates" ~service
      ~output_deserializer:describe_instance_sql_ha_states_result_of_xml ~error_deserializer

  let request context (request : describe_instance_sql_ha_states_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_sql_ha_states_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceStatus = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_status_request) -> [])
      ~input_serializer:(fun (request : describe_instance_status_request) ->
        describe_instance_status_request_to_query [] request)
      ~action:"DescribeInstanceStatus" ~service
      ~output_deserializer:describe_instance_status_result_of_xml ~error_deserializer

  let request context (request : describe_instance_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceTopology = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_topology_request) -> [])
      ~input_serializer:(fun (request : describe_instance_topology_request) ->
        describe_instance_topology_request_to_query [] request)
      ~action:"DescribeInstanceTopology" ~service
      ~output_deserializer:describe_instance_topology_result_of_xml ~error_deserializer

  let request context (request : describe_instance_topology_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_topology_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceTypeOfferings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_type_offerings_request) -> [])
      ~input_serializer:(fun (request : describe_instance_type_offerings_request) ->
        describe_instance_type_offerings_request_to_query [] request)
      ~action:"DescribeInstanceTypeOfferings" ~service
      ~output_deserializer:describe_instance_type_offerings_result_of_xml ~error_deserializer

  let request context (request : describe_instance_type_offerings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_type_offerings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstanceTypes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instance_types_request) -> [])
      ~input_serializer:(fun (request : describe_instance_types_request) ->
        describe_instance_types_request_to_query [] request)
      ~action:"DescribeInstanceTypes" ~service
      ~output_deserializer:describe_instance_types_result_of_xml ~error_deserializer

  let request context (request : describe_instance_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instance_types_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_instances_request) -> [])
      ~input_serializer:(fun (request : describe_instances_request) ->
        describe_instances_request_to_query [] request)
      ~action:"DescribeInstances" ~service ~output_deserializer:describe_instances_result_of_xml
      ~error_deserializer

  let request context (request : describe_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeInternetGateways = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_internet_gateways_request) -> [])
      ~input_serializer:(fun (request : describe_internet_gateways_request) ->
        describe_internet_gateways_request_to_query [] request)
      ~action:"DescribeInternetGateways" ~service
      ~output_deserializer:describe_internet_gateways_result_of_xml ~error_deserializer

  let request context (request : describe_internet_gateways_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_internet_gateways_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpamByoasn = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipam_byoasn_request) -> [])
      ~input_serializer:(fun (request : describe_ipam_byoasn_request) ->
        describe_ipam_byoasn_request_to_query [] request)
      ~action:"DescribeIpamByoasn" ~service ~output_deserializer:describe_ipam_byoasn_result_of_xml
      ~error_deserializer

  let request context (request : describe_ipam_byoasn_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ipam_byoasn_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpamExternalResourceVerificationTokens = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipam_external_resource_verification_tokens_request) -> [])
      ~input_serializer:(fun
          (request : describe_ipam_external_resource_verification_tokens_request) ->
        describe_ipam_external_resource_verification_tokens_request_to_query [] request)
      ~action:"DescribeIpamExternalResourceVerificationTokens" ~service
      ~output_deserializer:describe_ipam_external_resource_verification_tokens_result_of_xml
      ~error_deserializer

  let request context (request : describe_ipam_external_resource_verification_tokens_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_ipam_external_resource_verification_tokens_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpamPolicies = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipam_policies_request) -> [])
      ~input_serializer:(fun (request : describe_ipam_policies_request) ->
        describe_ipam_policies_request_to_query [] request)
      ~action:"DescribeIpamPolicies" ~service
      ~output_deserializer:describe_ipam_policies_result_of_xml ~error_deserializer

  let request context (request : describe_ipam_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ipam_policies_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpamPoolAllocations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipam_pool_allocations_request) -> [])
      ~input_serializer:(fun (request : describe_ipam_pool_allocations_request) ->
        describe_ipam_pool_allocations_request_to_query [] request)
      ~action:"DescribeIpamPoolAllocations" ~service
      ~output_deserializer:describe_ipam_pool_allocations_result_of_xml ~error_deserializer

  let request context (request : describe_ipam_pool_allocations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ipam_pool_allocations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpamPools = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipam_pools_request) -> [])
      ~input_serializer:(fun (request : describe_ipam_pools_request) ->
        describe_ipam_pools_request_to_query [] request)
      ~action:"DescribeIpamPools" ~service ~output_deserializer:describe_ipam_pools_result_of_xml
      ~error_deserializer

  let request context (request : describe_ipam_pools_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ipam_pools_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpamPrefixListResolverTargets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipam_prefix_list_resolver_targets_request) -> [])
      ~input_serializer:(fun (request : describe_ipam_prefix_list_resolver_targets_request) ->
        describe_ipam_prefix_list_resolver_targets_request_to_query [] request)
      ~action:"DescribeIpamPrefixListResolverTargets" ~service
      ~output_deserializer:describe_ipam_prefix_list_resolver_targets_result_of_xml
      ~error_deserializer

  let request context (request : describe_ipam_prefix_list_resolver_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ipam_prefix_list_resolver_targets_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpamPrefixListResolvers = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipam_prefix_list_resolvers_request) -> [])
      ~input_serializer:(fun (request : describe_ipam_prefix_list_resolvers_request) ->
        describe_ipam_prefix_list_resolvers_request_to_query [] request)
      ~action:"DescribeIpamPrefixListResolvers" ~service
      ~output_deserializer:describe_ipam_prefix_list_resolvers_result_of_xml ~error_deserializer

  let request context (request : describe_ipam_prefix_list_resolvers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ipam_prefix_list_resolvers_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpamResourceDiscoveries = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipam_resource_discoveries_request) -> [])
      ~input_serializer:(fun (request : describe_ipam_resource_discoveries_request) ->
        describe_ipam_resource_discoveries_request_to_query [] request)
      ~action:"DescribeIpamResourceDiscoveries" ~service
      ~output_deserializer:describe_ipam_resource_discoveries_result_of_xml ~error_deserializer

  let request context (request : describe_ipam_resource_discoveries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ipam_resource_discoveries_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpamResourceDiscoveryAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipam_resource_discovery_associations_request) -> [])
      ~input_serializer:(fun (request : describe_ipam_resource_discovery_associations_request) ->
        describe_ipam_resource_discovery_associations_request_to_query [] request)
      ~action:"DescribeIpamResourceDiscoveryAssociations" ~service
      ~output_deserializer:describe_ipam_resource_discovery_associations_result_of_xml
      ~error_deserializer

  let request context (request : describe_ipam_resource_discovery_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_ipam_resource_discovery_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpamScopes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipam_scopes_request) -> [])
      ~input_serializer:(fun (request : describe_ipam_scopes_request) ->
        describe_ipam_scopes_request_to_query [] request)
      ~action:"DescribeIpamScopes" ~service ~output_deserializer:describe_ipam_scopes_result_of_xml
      ~error_deserializer

  let request context (request : describe_ipam_scopes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ipam_scopes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpams = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipams_request) -> [])
      ~input_serializer:(fun (request : describe_ipams_request) ->
        describe_ipams_request_to_query [] request)
      ~action:"DescribeIpams" ~service ~output_deserializer:describe_ipams_result_of_xml
      ~error_deserializer

  let request context (request : describe_ipams_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ipams_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeIpv6Pools = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_ipv6_pools_request) -> [])
      ~input_serializer:(fun (request : describe_ipv6_pools_request) ->
        describe_ipv6_pools_request_to_query [] request)
      ~action:"DescribeIpv6Pools" ~service ~output_deserializer:describe_ipv6_pools_result_of_xml
      ~error_deserializer

  let request context (request : describe_ipv6_pools_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ipv6_pools_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeKeyPairs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_key_pairs_request) -> [])
      ~input_serializer:(fun (request : describe_key_pairs_request) ->
        describe_key_pairs_request_to_query [] request)
      ~action:"DescribeKeyPairs" ~service ~output_deserializer:describe_key_pairs_result_of_xml
      ~error_deserializer

  let request context (request : describe_key_pairs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_key_pairs_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLaunchTemplateVersions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_launch_template_versions_request) -> [])
      ~input_serializer:(fun (request : describe_launch_template_versions_request) ->
        describe_launch_template_versions_request_to_query [] request)
      ~action:"DescribeLaunchTemplateVersions" ~service
      ~output_deserializer:describe_launch_template_versions_result_of_xml ~error_deserializer

  let request context (request : describe_launch_template_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_launch_template_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLaunchTemplates = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_launch_templates_request) -> [])
      ~input_serializer:(fun (request : describe_launch_templates_request) ->
        describe_launch_templates_request_to_query [] request)
      ~action:"DescribeLaunchTemplates" ~service
      ~output_deserializer:describe_launch_templates_result_of_xml ~error_deserializer

  let request context (request : describe_launch_templates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_launch_templates_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun
          (_ : describe_local_gateway_route_table_virtual_interface_group_associations_request) ->
        [])
      ~input_serializer:(fun
          (request :
            describe_local_gateway_route_table_virtual_interface_group_associations_request)
        ->
        describe_local_gateway_route_table_virtual_interface_group_associations_request_to_query []
          request)
      ~action:"DescribeLocalGatewayRouteTableVirtualInterfaceGroupAssociations" ~service
      ~output_deserializer:
        describe_local_gateway_route_table_virtual_interface_group_associations_result_of_xml
      ~error_deserializer

  let request context
      (request : describe_local_gateway_route_table_virtual_interface_group_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_local_gateway_route_table_virtual_interface_group_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocalGatewayRouteTableVpcAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_local_gateway_route_table_vpc_associations_request) -> [])
      ~input_serializer:(fun
          (request : describe_local_gateway_route_table_vpc_associations_request) ->
        describe_local_gateway_route_table_vpc_associations_request_to_query [] request)
      ~action:"DescribeLocalGatewayRouteTableVpcAssociations" ~service
      ~output_deserializer:describe_local_gateway_route_table_vpc_associations_result_of_xml
      ~error_deserializer

  let request context (request : describe_local_gateway_route_table_vpc_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_local_gateway_route_table_vpc_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocalGatewayRouteTables = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_local_gateway_route_tables_request) -> [])
      ~input_serializer:(fun (request : describe_local_gateway_route_tables_request) ->
        describe_local_gateway_route_tables_request_to_query [] request)
      ~action:"DescribeLocalGatewayRouteTables" ~service
      ~output_deserializer:describe_local_gateway_route_tables_result_of_xml ~error_deserializer

  let request context (request : describe_local_gateway_route_tables_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_local_gateway_route_tables_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocalGatewayVirtualInterfaceGroups = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_local_gateway_virtual_interface_groups_request) -> [])
      ~input_serializer:(fun (request : describe_local_gateway_virtual_interface_groups_request) ->
        describe_local_gateway_virtual_interface_groups_request_to_query [] request)
      ~action:"DescribeLocalGatewayVirtualInterfaceGroups" ~service
      ~output_deserializer:describe_local_gateway_virtual_interface_groups_result_of_xml
      ~error_deserializer

  let request context (request : describe_local_gateway_virtual_interface_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_local_gateway_virtual_interface_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocalGatewayVirtualInterfaces = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_local_gateway_virtual_interfaces_request) -> [])
      ~input_serializer:(fun (request : describe_local_gateway_virtual_interfaces_request) ->
        describe_local_gateway_virtual_interfaces_request_to_query [] request)
      ~action:"DescribeLocalGatewayVirtualInterfaces" ~service
      ~output_deserializer:describe_local_gateway_virtual_interfaces_result_of_xml
      ~error_deserializer

  let request context (request : describe_local_gateway_virtual_interfaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_local_gateway_virtual_interfaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLocalGateways = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_local_gateways_request) -> [])
      ~input_serializer:(fun (request : describe_local_gateways_request) ->
        describe_local_gateways_request_to_query [] request)
      ~action:"DescribeLocalGateways" ~service
      ~output_deserializer:describe_local_gateways_result_of_xml ~error_deserializer

  let request context (request : describe_local_gateways_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_local_gateways_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeLockedSnapshots = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_locked_snapshots_request) -> [])
      ~input_serializer:(fun (request : describe_locked_snapshots_request) ->
        describe_locked_snapshots_request_to_query [] request)
      ~action:"DescribeLockedSnapshots" ~service
      ~output_deserializer:describe_locked_snapshots_result_of_xml ~error_deserializer

  let request context (request : describe_locked_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_locked_snapshots_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMacHosts = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_mac_hosts_request) -> [])
      ~input_serializer:(fun (request : describe_mac_hosts_request) ->
        describe_mac_hosts_request_to_query [] request)
      ~action:"DescribeMacHosts" ~service ~output_deserializer:describe_mac_hosts_result_of_xml
      ~error_deserializer

  let request context (request : describe_mac_hosts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_mac_hosts_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMacModificationTasks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_mac_modification_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_mac_modification_tasks_request) ->
        describe_mac_modification_tasks_request_to_query [] request)
      ~action:"DescribeMacModificationTasks" ~service
      ~output_deserializer:describe_mac_modification_tasks_result_of_xml ~error_deserializer

  let request context (request : describe_mac_modification_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_mac_modification_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeManagedPrefixLists = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_managed_prefix_lists_request) -> [])
      ~input_serializer:(fun (request : describe_managed_prefix_lists_request) ->
        describe_managed_prefix_lists_request_to_query [] request)
      ~action:"DescribeManagedPrefixLists" ~service
      ~output_deserializer:describe_managed_prefix_lists_result_of_xml ~error_deserializer

  let request context (request : describe_managed_prefix_lists_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_managed_prefix_lists_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMovingAddresses = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_moving_addresses_request) -> [])
      ~input_serializer:(fun (request : describe_moving_addresses_request) ->
        describe_moving_addresses_request_to_query [] request)
      ~action:"DescribeMovingAddresses" ~service
      ~output_deserializer:describe_moving_addresses_result_of_xml ~error_deserializer

  let request context (request : describe_moving_addresses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_moving_addresses_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNatGateways = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_nat_gateways_request) -> [])
      ~input_serializer:(fun (request : describe_nat_gateways_request) ->
        describe_nat_gateways_request_to_query [] request)
      ~action:"DescribeNatGateways" ~service
      ~output_deserializer:describe_nat_gateways_result_of_xml ~error_deserializer

  let request context (request : describe_nat_gateways_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_nat_gateways_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNetworkAcls = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_network_acls_request) -> [])
      ~input_serializer:(fun (request : describe_network_acls_request) ->
        describe_network_acls_request_to_query [] request)
      ~action:"DescribeNetworkAcls" ~service
      ~output_deserializer:describe_network_acls_result_of_xml ~error_deserializer

  let request context (request : describe_network_acls_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_network_acls_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNetworkInsightsAccessScopeAnalyses = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_network_insights_access_scope_analyses_request) -> [])
      ~input_serializer:(fun (request : describe_network_insights_access_scope_analyses_request) ->
        describe_network_insights_access_scope_analyses_request_to_query [] request)
      ~action:"DescribeNetworkInsightsAccessScopeAnalyses" ~service
      ~output_deserializer:describe_network_insights_access_scope_analyses_result_of_xml
      ~error_deserializer

  let request context (request : describe_network_insights_access_scope_analyses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_network_insights_access_scope_analyses_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNetworkInsightsAccessScopes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_network_insights_access_scopes_request) -> [])
      ~input_serializer:(fun (request : describe_network_insights_access_scopes_request) ->
        describe_network_insights_access_scopes_request_to_query [] request)
      ~action:"DescribeNetworkInsightsAccessScopes" ~service
      ~output_deserializer:describe_network_insights_access_scopes_result_of_xml ~error_deserializer

  let request context (request : describe_network_insights_access_scopes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_network_insights_access_scopes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNetworkInsightsAnalyses = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_network_insights_analyses_request) -> [])
      ~input_serializer:(fun (request : describe_network_insights_analyses_request) ->
        describe_network_insights_analyses_request_to_query [] request)
      ~action:"DescribeNetworkInsightsAnalyses" ~service
      ~output_deserializer:describe_network_insights_analyses_result_of_xml ~error_deserializer

  let request context (request : describe_network_insights_analyses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_network_insights_analyses_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNetworkInsightsPaths = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_network_insights_paths_request) -> [])
      ~input_serializer:(fun (request : describe_network_insights_paths_request) ->
        describe_network_insights_paths_request_to_query [] request)
      ~action:"DescribeNetworkInsightsPaths" ~service
      ~output_deserializer:describe_network_insights_paths_result_of_xml ~error_deserializer

  let request context (request : describe_network_insights_paths_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_network_insights_paths_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNetworkInterfaceAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_network_interface_attribute_request) -> [])
      ~input_serializer:(fun (request : describe_network_interface_attribute_request) ->
        describe_network_interface_attribute_request_to_query [] request)
      ~action:"DescribeNetworkInterfaceAttribute" ~service
      ~output_deserializer:describe_network_interface_attribute_result_of_xml ~error_deserializer

  let request context (request : describe_network_interface_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_network_interface_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNetworkInterfacePermissions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_network_interface_permissions_request) -> [])
      ~input_serializer:(fun (request : describe_network_interface_permissions_request) ->
        describe_network_interface_permissions_request_to_query [] request)
      ~action:"DescribeNetworkInterfacePermissions" ~service
      ~output_deserializer:describe_network_interface_permissions_result_of_xml ~error_deserializer

  let request context (request : describe_network_interface_permissions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_network_interface_permissions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeNetworkInterfaces = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_network_interfaces_request) -> [])
      ~input_serializer:(fun (request : describe_network_interfaces_request) ->
        describe_network_interfaces_request_to_query [] request)
      ~action:"DescribeNetworkInterfaces" ~service
      ~output_deserializer:describe_network_interfaces_result_of_xml ~error_deserializer

  let request context (request : describe_network_interfaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_network_interfaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeOutpostLags = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_outpost_lags_request) -> [])
      ~input_serializer:(fun (request : describe_outpost_lags_request) ->
        describe_outpost_lags_request_to_query [] request)
      ~action:"DescribeOutpostLags" ~service
      ~output_deserializer:describe_outpost_lags_result_of_xml ~error_deserializer

  let request context (request : describe_outpost_lags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_outpost_lags_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePlacementGroups = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_placement_groups_request) -> [])
      ~input_serializer:(fun (request : describe_placement_groups_request) ->
        describe_placement_groups_request_to_query [] request)
      ~action:"DescribePlacementGroups" ~service
      ~output_deserializer:describe_placement_groups_result_of_xml ~error_deserializer

  let request context (request : describe_placement_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_placement_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePrefixLists = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_prefix_lists_request) -> [])
      ~input_serializer:(fun (request : describe_prefix_lists_request) ->
        describe_prefix_lists_request_to_query [] request)
      ~action:"DescribePrefixLists" ~service
      ~output_deserializer:describe_prefix_lists_result_of_xml ~error_deserializer

  let request context (request : describe_prefix_lists_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_prefix_lists_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePrincipalIdFormat = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_principal_id_format_request) -> [])
      ~input_serializer:(fun (request : describe_principal_id_format_request) ->
        describe_principal_id_format_request_to_query [] request)
      ~action:"DescribePrincipalIdFormat" ~service
      ~output_deserializer:describe_principal_id_format_result_of_xml ~error_deserializer

  let request context (request : describe_principal_id_format_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_principal_id_format_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribePublicIpv4Pools = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_public_ipv4_pools_request) -> [])
      ~input_serializer:(fun (request : describe_public_ipv4_pools_request) ->
        describe_public_ipv4_pools_request_to_query [] request)
      ~action:"DescribePublicIpv4Pools" ~service
      ~output_deserializer:describe_public_ipv4_pools_result_of_xml ~error_deserializer

  let request context (request : describe_public_ipv4_pools_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_public_ipv4_pools_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRegions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_regions_request) -> [])
      ~input_serializer:(fun (request : describe_regions_request) ->
        describe_regions_request_to_query [] request)
      ~action:"DescribeRegions" ~service ~output_deserializer:describe_regions_result_of_xml
      ~error_deserializer

  let request context (request : describe_regions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_regions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReplaceRootVolumeTasks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_replace_root_volume_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_replace_root_volume_tasks_request) ->
        describe_replace_root_volume_tasks_request_to_query [] request)
      ~action:"DescribeReplaceRootVolumeTasks" ~service
      ~output_deserializer:describe_replace_root_volume_tasks_result_of_xml ~error_deserializer

  let request context (request : describe_replace_root_volume_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replace_root_volume_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReservedInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_reserved_instances_request) -> [])
      ~input_serializer:(fun (request : describe_reserved_instances_request) ->
        describe_reserved_instances_request_to_query [] request)
      ~action:"DescribeReservedInstances" ~service
      ~output_deserializer:describe_reserved_instances_result_of_xml ~error_deserializer

  let request context (request : describe_reserved_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReservedInstancesListings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_reserved_instances_listings_request) -> [])
      ~input_serializer:(fun (request : describe_reserved_instances_listings_request) ->
        describe_reserved_instances_listings_request_to_query [] request)
      ~action:"DescribeReservedInstancesListings" ~service
      ~output_deserializer:describe_reserved_instances_listings_result_of_xml ~error_deserializer

  let request context (request : describe_reserved_instances_listings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_instances_listings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReservedInstancesModifications = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_reserved_instances_modifications_request) -> [])
      ~input_serializer:(fun (request : describe_reserved_instances_modifications_request) ->
        describe_reserved_instances_modifications_request_to_query [] request)
      ~action:"DescribeReservedInstancesModifications" ~service
      ~output_deserializer:describe_reserved_instances_modifications_result_of_xml
      ~error_deserializer

  let request context (request : describe_reserved_instances_modifications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_instances_modifications_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeReservedInstancesOfferings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_reserved_instances_offerings_request) -> [])
      ~input_serializer:(fun (request : describe_reserved_instances_offerings_request) ->
        describe_reserved_instances_offerings_request_to_query [] request)
      ~action:"DescribeReservedInstancesOfferings" ~service
      ~output_deserializer:describe_reserved_instances_offerings_result_of_xml ~error_deserializer

  let request context (request : describe_reserved_instances_offerings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_instances_offerings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRouteServerEndpoints = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_route_server_endpoints_request) -> [])
      ~input_serializer:(fun (request : describe_route_server_endpoints_request) ->
        describe_route_server_endpoints_request_to_query [] request)
      ~action:"DescribeRouteServerEndpoints" ~service
      ~output_deserializer:describe_route_server_endpoints_result_of_xml ~error_deserializer

  let request context (request : describe_route_server_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_route_server_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRouteServerPeers = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_route_server_peers_request) -> [])
      ~input_serializer:(fun (request : describe_route_server_peers_request) ->
        describe_route_server_peers_request_to_query [] request)
      ~action:"DescribeRouteServerPeers" ~service
      ~output_deserializer:describe_route_server_peers_result_of_xml ~error_deserializer

  let request context (request : describe_route_server_peers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_route_server_peers_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRouteServers = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_route_servers_request) -> [])
      ~input_serializer:(fun (request : describe_route_servers_request) ->
        describe_route_servers_request_to_query [] request)
      ~action:"DescribeRouteServers" ~service
      ~output_deserializer:describe_route_servers_result_of_xml ~error_deserializer

  let request context (request : describe_route_servers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_route_servers_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeRouteTables = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_route_tables_request) -> [])
      ~input_serializer:(fun (request : describe_route_tables_request) ->
        describe_route_tables_request_to_query [] request)
      ~action:"DescribeRouteTables" ~service
      ~output_deserializer:describe_route_tables_result_of_xml ~error_deserializer

  let request context (request : describe_route_tables_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_route_tables_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeScheduledInstanceAvailability = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_scheduled_instance_availability_request) -> [])
      ~input_serializer:(fun (request : describe_scheduled_instance_availability_request) ->
        describe_scheduled_instance_availability_request_to_query [] request)
      ~action:"DescribeScheduledInstanceAvailability" ~service
      ~output_deserializer:describe_scheduled_instance_availability_result_of_xml
      ~error_deserializer

  let request context (request : describe_scheduled_instance_availability_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scheduled_instance_availability_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeScheduledInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_scheduled_instances_request) -> [])
      ~input_serializer:(fun (request : describe_scheduled_instances_request) ->
        describe_scheduled_instances_request_to_query [] request)
      ~action:"DescribeScheduledInstances" ~service
      ~output_deserializer:describe_scheduled_instances_result_of_xml ~error_deserializer

  let request context (request : describe_scheduled_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_scheduled_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSecondaryInterfaces = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_secondary_interfaces_request) -> [])
      ~input_serializer:(fun (request : describe_secondary_interfaces_request) ->
        describe_secondary_interfaces_request_to_query [] request)
      ~action:"DescribeSecondaryInterfaces" ~service
      ~output_deserializer:describe_secondary_interfaces_result_of_xml ~error_deserializer

  let request context (request : describe_secondary_interfaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_secondary_interfaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSecondaryNetworks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_secondary_networks_request) -> [])
      ~input_serializer:(fun (request : describe_secondary_networks_request) ->
        describe_secondary_networks_request_to_query [] request)
      ~action:"DescribeSecondaryNetworks" ~service
      ~output_deserializer:describe_secondary_networks_result_of_xml ~error_deserializer

  let request context (request : describe_secondary_networks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_secondary_networks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSecondarySubnets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_secondary_subnets_request) -> [])
      ~input_serializer:(fun (request : describe_secondary_subnets_request) ->
        describe_secondary_subnets_request_to_query [] request)
      ~action:"DescribeSecondarySubnets" ~service
      ~output_deserializer:describe_secondary_subnets_result_of_xml ~error_deserializer

  let request context (request : describe_secondary_subnets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_secondary_subnets_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSecurityGroupReferences = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_security_group_references_request) -> [])
      ~input_serializer:(fun (request : describe_security_group_references_request) ->
        describe_security_group_references_request_to_query [] request)
      ~action:"DescribeSecurityGroupReferences" ~service
      ~output_deserializer:describe_security_group_references_result_of_xml ~error_deserializer

  let request context (request : describe_security_group_references_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_security_group_references_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSecurityGroupRules = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_security_group_rules_request) -> [])
      ~input_serializer:(fun (request : describe_security_group_rules_request) ->
        describe_security_group_rules_request_to_query [] request)
      ~action:"DescribeSecurityGroupRules" ~service
      ~output_deserializer:describe_security_group_rules_result_of_xml ~error_deserializer

  let request context (request : describe_security_group_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_security_group_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSecurityGroupVpcAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_security_group_vpc_associations_request) -> [])
      ~input_serializer:(fun (request : describe_security_group_vpc_associations_request) ->
        describe_security_group_vpc_associations_request_to_query [] request)
      ~action:"DescribeSecurityGroupVpcAssociations" ~service
      ~output_deserializer:describe_security_group_vpc_associations_result_of_xml
      ~error_deserializer

  let request context (request : describe_security_group_vpc_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_security_group_vpc_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSecurityGroups = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_security_groups_request) -> [])
      ~input_serializer:(fun (request : describe_security_groups_request) ->
        describe_security_groups_request_to_query [] request)
      ~action:"DescribeSecurityGroups" ~service
      ~output_deserializer:describe_security_groups_result_of_xml ~error_deserializer

  let request context (request : describe_security_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_security_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeServiceLinkVirtualInterfaces = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_service_link_virtual_interfaces_request) -> [])
      ~input_serializer:(fun (request : describe_service_link_virtual_interfaces_request) ->
        describe_service_link_virtual_interfaces_request_to_query [] request)
      ~action:"DescribeServiceLinkVirtualInterfaces" ~service
      ~output_deserializer:describe_service_link_virtual_interfaces_result_of_xml
      ~error_deserializer

  let request context (request : describe_service_link_virtual_interfaces_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_service_link_virtual_interfaces_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSnapshotAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_snapshot_attribute_request) -> [])
      ~input_serializer:(fun (request : describe_snapshot_attribute_request) ->
        describe_snapshot_attribute_request_to_query [] request)
      ~action:"DescribeSnapshotAttribute" ~service
      ~output_deserializer:describe_snapshot_attribute_result_of_xml ~error_deserializer

  let request context (request : describe_snapshot_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_snapshot_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSnapshotTierStatus = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_snapshot_tier_status_request) -> [])
      ~input_serializer:(fun (request : describe_snapshot_tier_status_request) ->
        describe_snapshot_tier_status_request_to_query [] request)
      ~action:"DescribeSnapshotTierStatus" ~service
      ~output_deserializer:describe_snapshot_tier_status_result_of_xml ~error_deserializer

  let request context (request : describe_snapshot_tier_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_snapshot_tier_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSnapshots = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_snapshots_request) -> [])
      ~input_serializer:(fun (request : describe_snapshots_request) ->
        describe_snapshots_request_to_query [] request)
      ~action:"DescribeSnapshots" ~service ~output_deserializer:describe_snapshots_result_of_xml
      ~error_deserializer

  let request context (request : describe_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_snapshots_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSpotDatafeedSubscription = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_spot_datafeed_subscription_request) -> [])
      ~input_serializer:(fun (request : describe_spot_datafeed_subscription_request) ->
        describe_spot_datafeed_subscription_request_to_query [] request)
      ~action:"DescribeSpotDatafeedSubscription" ~service
      ~output_deserializer:describe_spot_datafeed_subscription_result_of_xml ~error_deserializer

  let request context (request : describe_spot_datafeed_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_spot_datafeed_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSpotFleetInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_spot_fleet_instances_request) -> [])
      ~input_serializer:(fun (request : describe_spot_fleet_instances_request) ->
        describe_spot_fleet_instances_request_to_query [] request)
      ~action:"DescribeSpotFleetInstances" ~service
      ~output_deserializer:describe_spot_fleet_instances_response_of_xml ~error_deserializer

  let request context (request : describe_spot_fleet_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_spot_fleet_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSpotFleetRequestHistory = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_spot_fleet_request_history_request) -> [])
      ~input_serializer:(fun (request : describe_spot_fleet_request_history_request) ->
        describe_spot_fleet_request_history_request_to_query [] request)
      ~action:"DescribeSpotFleetRequestHistory" ~service
      ~output_deserializer:describe_spot_fleet_request_history_response_of_xml ~error_deserializer

  let request context (request : describe_spot_fleet_request_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_spot_fleet_request_history_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSpotFleetRequests = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_spot_fleet_requests_request) -> [])
      ~input_serializer:(fun (request : describe_spot_fleet_requests_request) ->
        describe_spot_fleet_requests_request_to_query [] request)
      ~action:"DescribeSpotFleetRequests" ~service
      ~output_deserializer:describe_spot_fleet_requests_response_of_xml ~error_deserializer

  let request context (request : describe_spot_fleet_requests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_spot_fleet_requests_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSpotInstanceRequests = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_spot_instance_requests_request) -> [])
      ~input_serializer:(fun (request : describe_spot_instance_requests_request) ->
        describe_spot_instance_requests_request_to_query [] request)
      ~action:"DescribeSpotInstanceRequests" ~service
      ~output_deserializer:describe_spot_instance_requests_result_of_xml ~error_deserializer

  let request context (request : describe_spot_instance_requests_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_spot_instance_requests_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSpotPriceHistory = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_spot_price_history_request) -> [])
      ~input_serializer:(fun (request : describe_spot_price_history_request) ->
        describe_spot_price_history_request_to_query [] request)
      ~action:"DescribeSpotPriceHistory" ~service
      ~output_deserializer:describe_spot_price_history_result_of_xml ~error_deserializer

  let request context (request : describe_spot_price_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_spot_price_history_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStaleSecurityGroups = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_stale_security_groups_request) -> [])
      ~input_serializer:(fun (request : describe_stale_security_groups_request) ->
        describe_stale_security_groups_request_to_query [] request)
      ~action:"DescribeStaleSecurityGroups" ~service
      ~output_deserializer:describe_stale_security_groups_result_of_xml ~error_deserializer

  let request context (request : describe_stale_security_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_stale_security_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeStoreImageTasks = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_store_image_tasks_request) -> [])
      ~input_serializer:(fun (request : describe_store_image_tasks_request) ->
        describe_store_image_tasks_request_to_query [] request)
      ~action:"DescribeStoreImageTasks" ~service
      ~output_deserializer:describe_store_image_tasks_result_of_xml ~error_deserializer

  let request context (request : describe_store_image_tasks_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_store_image_tasks_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeSubnets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_subnets_request) -> [])
      ~input_serializer:(fun (request : describe_subnets_request) ->
        describe_subnets_request_to_query [] request)
      ~action:"DescribeSubnets" ~service ~output_deserializer:describe_subnets_result_of_xml
      ~error_deserializer

  let request context (request : describe_subnets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_subnets_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTags = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_tags_request) -> [])
      ~input_serializer:(fun (request : describe_tags_request) ->
        describe_tags_request_to_query [] request)
      ~action:"DescribeTags" ~service ~output_deserializer:describe_tags_result_of_xml
      ~error_deserializer

  let request context (request : describe_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrafficMirrorFilterRules = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_traffic_mirror_filter_rules_request) -> [])
      ~input_serializer:(fun (request : describe_traffic_mirror_filter_rules_request) ->
        describe_traffic_mirror_filter_rules_request_to_query [] request)
      ~action:"DescribeTrafficMirrorFilterRules" ~service
      ~output_deserializer:describe_traffic_mirror_filter_rules_result_of_xml ~error_deserializer

  let request context (request : describe_traffic_mirror_filter_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_traffic_mirror_filter_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrafficMirrorFilters = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_traffic_mirror_filters_request) -> [])
      ~input_serializer:(fun (request : describe_traffic_mirror_filters_request) ->
        describe_traffic_mirror_filters_request_to_query [] request)
      ~action:"DescribeTrafficMirrorFilters" ~service
      ~output_deserializer:describe_traffic_mirror_filters_result_of_xml ~error_deserializer

  let request context (request : describe_traffic_mirror_filters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_traffic_mirror_filters_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrafficMirrorSessions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_traffic_mirror_sessions_request) -> [])
      ~input_serializer:(fun (request : describe_traffic_mirror_sessions_request) ->
        describe_traffic_mirror_sessions_request_to_query [] request)
      ~action:"DescribeTrafficMirrorSessions" ~service
      ~output_deserializer:describe_traffic_mirror_sessions_result_of_xml ~error_deserializer

  let request context (request : describe_traffic_mirror_sessions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_traffic_mirror_sessions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrafficMirrorTargets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_traffic_mirror_targets_request) -> [])
      ~input_serializer:(fun (request : describe_traffic_mirror_targets_request) ->
        describe_traffic_mirror_targets_request_to_query [] request)
      ~action:"DescribeTrafficMirrorTargets" ~service
      ~output_deserializer:describe_traffic_mirror_targets_result_of_xml ~error_deserializer

  let request context (request : describe_traffic_mirror_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_traffic_mirror_targets_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGatewayAttachments = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateway_attachments_request) -> [])
      ~input_serializer:(fun (request : describe_transit_gateway_attachments_request) ->
        describe_transit_gateway_attachments_request_to_query [] request)
      ~action:"DescribeTransitGatewayAttachments" ~service
      ~output_deserializer:describe_transit_gateway_attachments_result_of_xml ~error_deserializer

  let request context (request : describe_transit_gateway_attachments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transit_gateway_attachments_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGatewayConnectPeers = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateway_connect_peers_request) -> [])
      ~input_serializer:(fun (request : describe_transit_gateway_connect_peers_request) ->
        describe_transit_gateway_connect_peers_request_to_query [] request)
      ~action:"DescribeTransitGatewayConnectPeers" ~service
      ~output_deserializer:describe_transit_gateway_connect_peers_result_of_xml ~error_deserializer

  let request context (request : describe_transit_gateway_connect_peers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transit_gateway_connect_peers_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGatewayConnects = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateway_connects_request) -> [])
      ~input_serializer:(fun (request : describe_transit_gateway_connects_request) ->
        describe_transit_gateway_connects_request_to_query [] request)
      ~action:"DescribeTransitGatewayConnects" ~service
      ~output_deserializer:describe_transit_gateway_connects_result_of_xml ~error_deserializer

  let request context (request : describe_transit_gateway_connects_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transit_gateway_connects_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGatewayMeteringPolicies = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateway_metering_policies_request) -> [])
      ~input_serializer:(fun (request : describe_transit_gateway_metering_policies_request) ->
        describe_transit_gateway_metering_policies_request_to_query [] request)
      ~action:"DescribeTransitGatewayMeteringPolicies" ~service
      ~output_deserializer:describe_transit_gateway_metering_policies_result_of_xml
      ~error_deserializer

  let request context (request : describe_transit_gateway_metering_policies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transit_gateway_metering_policies_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGatewayMulticastDomains = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateway_multicast_domains_request) -> [])
      ~input_serializer:(fun (request : describe_transit_gateway_multicast_domains_request) ->
        describe_transit_gateway_multicast_domains_request_to_query [] request)
      ~action:"DescribeTransitGatewayMulticastDomains" ~service
      ~output_deserializer:describe_transit_gateway_multicast_domains_result_of_xml
      ~error_deserializer

  let request context (request : describe_transit_gateway_multicast_domains_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transit_gateway_multicast_domains_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGatewayPeeringAttachments = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateway_peering_attachments_request) -> [])
      ~input_serializer:(fun (request : describe_transit_gateway_peering_attachments_request) ->
        describe_transit_gateway_peering_attachments_request_to_query [] request)
      ~action:"DescribeTransitGatewayPeeringAttachments" ~service
      ~output_deserializer:describe_transit_gateway_peering_attachments_result_of_xml
      ~error_deserializer

  let request context (request : describe_transit_gateway_peering_attachments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transit_gateway_peering_attachments_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGatewayPolicyTables = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateway_policy_tables_request) -> [])
      ~input_serializer:(fun (request : describe_transit_gateway_policy_tables_request) ->
        describe_transit_gateway_policy_tables_request_to_query [] request)
      ~action:"DescribeTransitGatewayPolicyTables" ~service
      ~output_deserializer:describe_transit_gateway_policy_tables_result_of_xml ~error_deserializer

  let request context (request : describe_transit_gateway_policy_tables_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transit_gateway_policy_tables_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGatewayRouteTableAnnouncements = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateway_route_table_announcements_request) -> [])
      ~input_serializer:(fun
          (request : describe_transit_gateway_route_table_announcements_request) ->
        describe_transit_gateway_route_table_announcements_request_to_query [] request)
      ~action:"DescribeTransitGatewayRouteTableAnnouncements" ~service
      ~output_deserializer:describe_transit_gateway_route_table_announcements_result_of_xml
      ~error_deserializer

  let request context (request : describe_transit_gateway_route_table_announcements_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_transit_gateway_route_table_announcements_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGatewayRouteTables = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateway_route_tables_request) -> [])
      ~input_serializer:(fun (request : describe_transit_gateway_route_tables_request) ->
        describe_transit_gateway_route_tables_request_to_query [] request)
      ~action:"DescribeTransitGatewayRouteTables" ~service
      ~output_deserializer:describe_transit_gateway_route_tables_result_of_xml ~error_deserializer

  let request context (request : describe_transit_gateway_route_tables_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transit_gateway_route_tables_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGatewayVpcAttachments = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateway_vpc_attachments_request) -> [])
      ~input_serializer:(fun (request : describe_transit_gateway_vpc_attachments_request) ->
        describe_transit_gateway_vpc_attachments_request_to_query [] request)
      ~action:"DescribeTransitGatewayVpcAttachments" ~service
      ~output_deserializer:describe_transit_gateway_vpc_attachments_result_of_xml
      ~error_deserializer

  let request context (request : describe_transit_gateway_vpc_attachments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transit_gateway_vpc_attachments_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTransitGateways = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_transit_gateways_request) -> [])
      ~input_serializer:(fun (request : describe_transit_gateways_request) ->
        describe_transit_gateways_request_to_query [] request)
      ~action:"DescribeTransitGateways" ~service
      ~output_deserializer:describe_transit_gateways_result_of_xml ~error_deserializer

  let request context (request : describe_transit_gateways_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_transit_gateways_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeTrunkInterfaceAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_trunk_interface_associations_request) -> [])
      ~input_serializer:(fun (request : describe_trunk_interface_associations_request) ->
        describe_trunk_interface_associations_request_to_query [] request)
      ~action:"DescribeTrunkInterfaceAssociations" ~service
      ~output_deserializer:describe_trunk_interface_associations_result_of_xml ~error_deserializer

  let request context (request : describe_trunk_interface_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_trunk_interface_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVerifiedAccessEndpoints = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_verified_access_endpoints_request) -> [])
      ~input_serializer:(fun (request : describe_verified_access_endpoints_request) ->
        describe_verified_access_endpoints_request_to_query [] request)
      ~action:"DescribeVerifiedAccessEndpoints" ~service
      ~output_deserializer:describe_verified_access_endpoints_result_of_xml ~error_deserializer

  let request context (request : describe_verified_access_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_verified_access_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVerifiedAccessGroups = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_verified_access_groups_request) -> [])
      ~input_serializer:(fun (request : describe_verified_access_groups_request) ->
        describe_verified_access_groups_request_to_query [] request)
      ~action:"DescribeVerifiedAccessGroups" ~service
      ~output_deserializer:describe_verified_access_groups_result_of_xml ~error_deserializer

  let request context (request : describe_verified_access_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_verified_access_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVerifiedAccessInstanceLoggingConfigurations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun
          (_ : describe_verified_access_instance_logging_configurations_request) -> [])
      ~input_serializer:(fun
          (request : describe_verified_access_instance_logging_configurations_request) ->
        describe_verified_access_instance_logging_configurations_request_to_query [] request)
      ~action:"DescribeVerifiedAccessInstanceLoggingConfigurations" ~service
      ~output_deserializer:describe_verified_access_instance_logging_configurations_result_of_xml
      ~error_deserializer

  let request context (request : describe_verified_access_instance_logging_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_verified_access_instance_logging_configurations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVerifiedAccessInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_verified_access_instances_request) -> [])
      ~input_serializer:(fun (request : describe_verified_access_instances_request) ->
        describe_verified_access_instances_request_to_query [] request)
      ~action:"DescribeVerifiedAccessInstances" ~service
      ~output_deserializer:describe_verified_access_instances_result_of_xml ~error_deserializer

  let request context (request : describe_verified_access_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_verified_access_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVerifiedAccessTrustProviders = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_verified_access_trust_providers_request) -> [])
      ~input_serializer:(fun (request : describe_verified_access_trust_providers_request) ->
        describe_verified_access_trust_providers_request_to_query [] request)
      ~action:"DescribeVerifiedAccessTrustProviders" ~service
      ~output_deserializer:describe_verified_access_trust_providers_result_of_xml
      ~error_deserializer

  let request context (request : describe_verified_access_trust_providers_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_verified_access_trust_providers_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVolumeAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_volume_attribute_request) -> [])
      ~input_serializer:(fun (request : describe_volume_attribute_request) ->
        describe_volume_attribute_request_to_query [] request)
      ~action:"DescribeVolumeAttribute" ~service
      ~output_deserializer:describe_volume_attribute_result_of_xml ~error_deserializer

  let request context (request : describe_volume_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_volume_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVolumeStatus = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_volume_status_request) -> [])
      ~input_serializer:(fun (request : describe_volume_status_request) ->
        describe_volume_status_request_to_query [] request)
      ~action:"DescribeVolumeStatus" ~service
      ~output_deserializer:describe_volume_status_result_of_xml ~error_deserializer

  let request context (request : describe_volume_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_volume_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVolumes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_volumes_request) -> [])
      ~input_serializer:(fun (request : describe_volumes_request) ->
        describe_volumes_request_to_query [] request)
      ~action:"DescribeVolumes" ~service ~output_deserializer:describe_volumes_result_of_xml
      ~error_deserializer

  let request context (request : describe_volumes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_volumes_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVolumesModifications = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_volumes_modifications_request) -> [])
      ~input_serializer:(fun (request : describe_volumes_modifications_request) ->
        describe_volumes_modifications_request_to_query [] request)
      ~action:"DescribeVolumesModifications" ~service
      ~output_deserializer:describe_volumes_modifications_result_of_xml ~error_deserializer

  let request context (request : describe_volumes_modifications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_volumes_modifications_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_attribute_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_attribute_request) ->
        describe_vpc_attribute_request_to_query [] request)
      ~action:"DescribeVpcAttribute" ~service
      ~output_deserializer:describe_vpc_attribute_result_of_xml ~error_deserializer

  let request context (request : describe_vpc_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcBlockPublicAccessExclusions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_block_public_access_exclusions_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_block_public_access_exclusions_request) ->
        describe_vpc_block_public_access_exclusions_request_to_query [] request)
      ~action:"DescribeVpcBlockPublicAccessExclusions" ~service
      ~output_deserializer:describe_vpc_block_public_access_exclusions_result_of_xml
      ~error_deserializer

  let request context (request : describe_vpc_block_public_access_exclusions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_block_public_access_exclusions_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcBlockPublicAccessOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_block_public_access_options_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_block_public_access_options_request) ->
        describe_vpc_block_public_access_options_request_to_query [] request)
      ~action:"DescribeVpcBlockPublicAccessOptions" ~service
      ~output_deserializer:describe_vpc_block_public_access_options_result_of_xml
      ~error_deserializer

  let request context (request : describe_vpc_block_public_access_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_block_public_access_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcClassicLink = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_classic_link_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_classic_link_request) ->
        describe_vpc_classic_link_request_to_query [] request)
      ~action:"DescribeVpcClassicLink" ~service
      ~output_deserializer:describe_vpc_classic_link_result_of_xml ~error_deserializer

  let request context (request : describe_vpc_classic_link_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_classic_link_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcClassicLinkDnsSupport = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_classic_link_dns_support_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_classic_link_dns_support_request) ->
        describe_vpc_classic_link_dns_support_request_to_query [] request)
      ~action:"DescribeVpcClassicLinkDnsSupport" ~service
      ~output_deserializer:describe_vpc_classic_link_dns_support_result_of_xml ~error_deserializer

  let request context (request : describe_vpc_classic_link_dns_support_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_classic_link_dns_support_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcEncryptionControls = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_encryption_controls_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_encryption_controls_request) ->
        describe_vpc_encryption_controls_request_to_query [] request)
      ~action:"DescribeVpcEncryptionControls" ~service
      ~output_deserializer:describe_vpc_encryption_controls_result_of_xml ~error_deserializer

  let request context (request : describe_vpc_encryption_controls_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_encryption_controls_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcEndpointAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_endpoint_associations_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_endpoint_associations_request) ->
        describe_vpc_endpoint_associations_request_to_query [] request)
      ~action:"DescribeVpcEndpointAssociations" ~service
      ~output_deserializer:describe_vpc_endpoint_associations_result_of_xml ~error_deserializer

  let request context (request : describe_vpc_endpoint_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_endpoint_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcEndpointConnectionNotifications = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_endpoint_connection_notifications_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_endpoint_connection_notifications_request) ->
        describe_vpc_endpoint_connection_notifications_request_to_query [] request)
      ~action:"DescribeVpcEndpointConnectionNotifications" ~service
      ~output_deserializer:describe_vpc_endpoint_connection_notifications_result_of_xml
      ~error_deserializer

  let request context (request : describe_vpc_endpoint_connection_notifications_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : describe_vpc_endpoint_connection_notifications_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcEndpointConnections = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_endpoint_connections_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_endpoint_connections_request) ->
        describe_vpc_endpoint_connections_request_to_query [] request)
      ~action:"DescribeVpcEndpointConnections" ~service
      ~output_deserializer:describe_vpc_endpoint_connections_result_of_xml ~error_deserializer

  let request context (request : describe_vpc_endpoint_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_endpoint_connections_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcEndpointServiceConfigurations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_endpoint_service_configurations_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_endpoint_service_configurations_request) ->
        describe_vpc_endpoint_service_configurations_request_to_query [] request)
      ~action:"DescribeVpcEndpointServiceConfigurations" ~service
      ~output_deserializer:describe_vpc_endpoint_service_configurations_result_of_xml
      ~error_deserializer

  let request context (request : describe_vpc_endpoint_service_configurations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_endpoint_service_configurations_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcEndpointServicePermissions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_endpoint_service_permissions_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_endpoint_service_permissions_request) ->
        describe_vpc_endpoint_service_permissions_request_to_query [] request)
      ~action:"DescribeVpcEndpointServicePermissions" ~service
      ~output_deserializer:describe_vpc_endpoint_service_permissions_result_of_xml
      ~error_deserializer

  let request context (request : describe_vpc_endpoint_service_permissions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_endpoint_service_permissions_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcEndpointServices = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_endpoint_services_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_endpoint_services_request) ->
        describe_vpc_endpoint_services_request_to_query [] request)
      ~action:"DescribeVpcEndpointServices" ~service
      ~output_deserializer:describe_vpc_endpoint_services_result_of_xml ~error_deserializer

  let request context (request : describe_vpc_endpoint_services_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_endpoint_services_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcEndpoints = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_endpoints_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_endpoints_request) ->
        describe_vpc_endpoints_request_to_query [] request)
      ~action:"DescribeVpcEndpoints" ~service
      ~output_deserializer:describe_vpc_endpoints_result_of_xml ~error_deserializer

  let request context (request : describe_vpc_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_endpoints_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcPeeringConnections = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpc_peering_connections_request) -> [])
      ~input_serializer:(fun (request : describe_vpc_peering_connections_request) ->
        describe_vpc_peering_connections_request_to_query [] request)
      ~action:"DescribeVpcPeeringConnections" ~service
      ~output_deserializer:describe_vpc_peering_connections_result_of_xml ~error_deserializer

  let request context (request : describe_vpc_peering_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpc_peering_connections_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpcs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpcs_request) -> [])
      ~input_serializer:(fun (request : describe_vpcs_request) ->
        describe_vpcs_request_to_query [] request)
      ~action:"DescribeVpcs" ~service ~output_deserializer:describe_vpcs_result_of_xml
      ~error_deserializer

  let request context (request : describe_vpcs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpcs_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpnConcentrators = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpn_concentrators_request) -> [])
      ~input_serializer:(fun (request : describe_vpn_concentrators_request) ->
        describe_vpn_concentrators_request_to_query [] request)
      ~action:"DescribeVpnConcentrators" ~service
      ~output_deserializer:describe_vpn_concentrators_result_of_xml ~error_deserializer

  let request context (request : describe_vpn_concentrators_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpn_concentrators_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpnConnections = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpn_connections_request) -> [])
      ~input_serializer:(fun (request : describe_vpn_connections_request) ->
        describe_vpn_connections_request_to_query [] request)
      ~action:"DescribeVpnConnections" ~service
      ~output_deserializer:describe_vpn_connections_result_of_xml ~error_deserializer

  let request context (request : describe_vpn_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpn_connections_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeVpnGateways = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : describe_vpn_gateways_request) -> [])
      ~input_serializer:(fun (request : describe_vpn_gateways_request) ->
        describe_vpn_gateways_request_to_query [] request)
      ~action:"DescribeVpnGateways" ~service
      ~output_deserializer:describe_vpn_gateways_result_of_xml ~error_deserializer

  let request context (request : describe_vpn_gateways_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_vpn_gateways_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachClassicLinkVpc = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : detach_classic_link_vpc_request) -> [])
      ~input_serializer:(fun (request : detach_classic_link_vpc_request) ->
        detach_classic_link_vpc_request_to_query [] request)
      ~action:"DetachClassicLinkVpc" ~service
      ~output_deserializer:detach_classic_link_vpc_result_of_xml ~error_deserializer

  let request context (request : detach_classic_link_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_classic_link_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachImageWatermark = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : detach_image_watermark_request) -> [])
      ~input_serializer:(fun (request : detach_image_watermark_request) ->
        detach_image_watermark_request_to_query [] request)
      ~action:"DetachImageWatermark" ~service
      ~output_deserializer:detach_image_watermark_result_of_xml ~error_deserializer

  let request context (request : detach_image_watermark_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_image_watermark_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachInternetGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : detach_internet_gateway_request) -> [])
      ~input_serializer:(fun (request : detach_internet_gateway_request) ->
        detach_internet_gateway_request_to_query [] request)
      ~action:"DetachInternetGateway" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : detach_internet_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_internet_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachNetworkInterface = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : detach_network_interface_request) -> [])
      ~input_serializer:(fun (request : detach_network_interface_request) ->
        detach_network_interface_request_to_query [] request)
      ~action:"DetachNetworkInterface" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : detach_network_interface_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_network_interface_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachVerifiedAccessTrustProvider = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : detach_verified_access_trust_provider_request) -> [])
      ~input_serializer:(fun (request : detach_verified_access_trust_provider_request) ->
        detach_verified_access_trust_provider_request_to_query [] request)
      ~action:"DetachVerifiedAccessTrustProvider" ~service
      ~output_deserializer:detach_verified_access_trust_provider_result_of_xml ~error_deserializer

  let request context (request : detach_verified_access_trust_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_verified_access_trust_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachVolume = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : detach_volume_request) -> [])
      ~input_serializer:(fun (request : detach_volume_request) ->
        detach_volume_request_to_query [] request)
      ~action:"DetachVolume" ~service ~output_deserializer:volume_attachment_of_xml
      ~error_deserializer

  let request context (request : detach_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module DetachVpnGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : detach_vpn_gateway_request) -> [])
      ~input_serializer:(fun (request : detach_vpn_gateway_request) ->
        detach_vpn_gateway_request_to_query [] request)
      ~action:"DetachVpnGateway" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : detach_vpn_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : detach_vpn_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableAddressTransfer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_address_transfer_request) -> [])
      ~input_serializer:(fun (request : disable_address_transfer_request) ->
        disable_address_transfer_request_to_query [] request)
      ~action:"DisableAddressTransfer" ~service
      ~output_deserializer:disable_address_transfer_result_of_xml ~error_deserializer

  let request context (request : disable_address_transfer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_address_transfer_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableAllowedImagesSettings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_allowed_images_settings_request) -> [])
      ~input_serializer:(fun (request : disable_allowed_images_settings_request) ->
        disable_allowed_images_settings_request_to_query [] request)
      ~action:"DisableAllowedImagesSettings" ~service
      ~output_deserializer:disable_allowed_images_settings_result_of_xml ~error_deserializer

  let request context (request : disable_allowed_images_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_allowed_images_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableAwsNetworkPerformanceMetricSubscription = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_aws_network_performance_metric_subscription_request) -> [])
      ~input_serializer:(fun
          (request : disable_aws_network_performance_metric_subscription_request) ->
        disable_aws_network_performance_metric_subscription_request_to_query [] request)
      ~action:"DisableAwsNetworkPerformanceMetricSubscription" ~service
      ~output_deserializer:disable_aws_network_performance_metric_subscription_result_of_xml
      ~error_deserializer

  let request context (request : disable_aws_network_performance_metric_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : disable_aws_network_performance_metric_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableCapacityManager = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_capacity_manager_request) -> [])
      ~input_serializer:(fun (request : disable_capacity_manager_request) ->
        disable_capacity_manager_request_to_query [] request)
      ~action:"DisableCapacityManager" ~service
      ~output_deserializer:disable_capacity_manager_result_of_xml ~error_deserializer

  let request context (request : disable_capacity_manager_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_capacity_manager_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableEbsEncryptionByDefault = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_ebs_encryption_by_default_request) -> [])
      ~input_serializer:(fun (request : disable_ebs_encryption_by_default_request) ->
        disable_ebs_encryption_by_default_request_to_query [] request)
      ~action:"DisableEbsEncryptionByDefault" ~service
      ~output_deserializer:disable_ebs_encryption_by_default_result_of_xml ~error_deserializer

  let request context (request : disable_ebs_encryption_by_default_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_ebs_encryption_by_default_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableFastLaunch = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_fast_launch_request) -> [])
      ~input_serializer:(fun (request : disable_fast_launch_request) ->
        disable_fast_launch_request_to_query [] request)
      ~action:"DisableFastLaunch" ~service ~output_deserializer:disable_fast_launch_result_of_xml
      ~error_deserializer

  let request context (request : disable_fast_launch_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_fast_launch_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableFastSnapshotRestores = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_fast_snapshot_restores_request) -> [])
      ~input_serializer:(fun (request : disable_fast_snapshot_restores_request) ->
        disable_fast_snapshot_restores_request_to_query [] request)
      ~action:"DisableFastSnapshotRestores" ~service
      ~output_deserializer:disable_fast_snapshot_restores_result_of_xml ~error_deserializer

  let request context (request : disable_fast_snapshot_restores_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_fast_snapshot_restores_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_image_request) -> [])
      ~input_serializer:(fun (request : disable_image_request) ->
        disable_image_request_to_query [] request)
      ~action:"DisableImage" ~service ~output_deserializer:disable_image_result_of_xml
      ~error_deserializer

  let request context (request : disable_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableImageBlockPublicAccess = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_image_block_public_access_request) -> [])
      ~input_serializer:(fun (request : disable_image_block_public_access_request) ->
        disable_image_block_public_access_request_to_query [] request)
      ~action:"DisableImageBlockPublicAccess" ~service
      ~output_deserializer:disable_image_block_public_access_result_of_xml ~error_deserializer

  let request context (request : disable_image_block_public_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_image_block_public_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableImageDeprecation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_image_deprecation_request) -> [])
      ~input_serializer:(fun (request : disable_image_deprecation_request) ->
        disable_image_deprecation_request_to_query [] request)
      ~action:"DisableImageDeprecation" ~service
      ~output_deserializer:disable_image_deprecation_result_of_xml ~error_deserializer

  let request context (request : disable_image_deprecation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_image_deprecation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableImageDeregistrationProtection = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_image_deregistration_protection_request) -> [])
      ~input_serializer:(fun (request : disable_image_deregistration_protection_request) ->
        disable_image_deregistration_protection_request_to_query [] request)
      ~action:"DisableImageDeregistrationProtection" ~service
      ~output_deserializer:disable_image_deregistration_protection_result_of_xml ~error_deserializer

  let request context (request : disable_image_deregistration_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_image_deregistration_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableInstanceSqlHaStandbyDetections = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_instance_sql_ha_standby_detections_request) -> [])
      ~input_serializer:(fun (request : disable_instance_sql_ha_standby_detections_request) ->
        disable_instance_sql_ha_standby_detections_request_to_query [] request)
      ~action:"DisableInstanceSqlHaStandbyDetections" ~service
      ~output_deserializer:disable_instance_sql_ha_standby_detections_result_of_xml
      ~error_deserializer

  let request context (request : disable_instance_sql_ha_standby_detections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_instance_sql_ha_standby_detections_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableIpamOrganizationAdminAccount = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_ipam_organization_admin_account_request) -> [])
      ~input_serializer:(fun (request : disable_ipam_organization_admin_account_request) ->
        disable_ipam_organization_admin_account_request_to_query [] request)
      ~action:"DisableIpamOrganizationAdminAccount" ~service
      ~output_deserializer:disable_ipam_organization_admin_account_result_of_xml ~error_deserializer

  let request context (request : disable_ipam_organization_admin_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_ipam_organization_admin_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableIpamPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_ipam_policy_request) -> [])
      ~input_serializer:(fun (request : disable_ipam_policy_request) ->
        disable_ipam_policy_request_to_query [] request)
      ~action:"DisableIpamPolicy" ~service ~output_deserializer:disable_ipam_policy_result_of_xml
      ~error_deserializer

  let request context (request : disable_ipam_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_ipam_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableRouteServerPropagation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_route_server_propagation_request) -> [])
      ~input_serializer:(fun (request : disable_route_server_propagation_request) ->
        disable_route_server_propagation_request_to_query [] request)
      ~action:"DisableRouteServerPropagation" ~service
      ~output_deserializer:disable_route_server_propagation_result_of_xml ~error_deserializer

  let request context (request : disable_route_server_propagation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_route_server_propagation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableSerialConsoleAccess = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_serial_console_access_request) -> [])
      ~input_serializer:(fun (request : disable_serial_console_access_request) ->
        disable_serial_console_access_request_to_query [] request)
      ~action:"DisableSerialConsoleAccess" ~service
      ~output_deserializer:disable_serial_console_access_result_of_xml ~error_deserializer

  let request context (request : disable_serial_console_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_serial_console_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableSnapshotBlockPublicAccess = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_snapshot_block_public_access_request) -> [])
      ~input_serializer:(fun (request : disable_snapshot_block_public_access_request) ->
        disable_snapshot_block_public_access_request_to_query [] request)
      ~action:"DisableSnapshotBlockPublicAccess" ~service
      ~output_deserializer:disable_snapshot_block_public_access_result_of_xml ~error_deserializer

  let request context (request : disable_snapshot_block_public_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_snapshot_block_public_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableTransitGatewayRouteTablePropagation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_transit_gateway_route_table_propagation_request) -> [])
      ~input_serializer:(fun (request : disable_transit_gateway_route_table_propagation_request) ->
        disable_transit_gateway_route_table_propagation_request_to_query [] request)
      ~action:"DisableTransitGatewayRouteTablePropagation" ~service
      ~output_deserializer:disable_transit_gateway_route_table_propagation_result_of_xml
      ~error_deserializer

  let request context (request : disable_transit_gateway_route_table_propagation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : disable_transit_gateway_route_table_propagation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableVgwRoutePropagation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_vgw_route_propagation_request) -> [])
      ~input_serializer:(fun (request : disable_vgw_route_propagation_request) ->
        disable_vgw_route_propagation_request_to_query [] request)
      ~action:"DisableVgwRoutePropagation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : disable_vgw_route_propagation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_vgw_route_propagation_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableVpcClassicLink = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_vpc_classic_link_request) -> [])
      ~input_serializer:(fun (request : disable_vpc_classic_link_request) ->
        disable_vpc_classic_link_request_to_query [] request)
      ~action:"DisableVpcClassicLink" ~service
      ~output_deserializer:disable_vpc_classic_link_result_of_xml ~error_deserializer

  let request context (request : disable_vpc_classic_link_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_vpc_classic_link_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisableVpcClassicLinkDnsSupport = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disable_vpc_classic_link_dns_support_request) -> [])
      ~input_serializer:(fun (request : disable_vpc_classic_link_dns_support_request) ->
        disable_vpc_classic_link_dns_support_request_to_query [] request)
      ~action:"DisableVpcClassicLinkDnsSupport" ~service
      ~output_deserializer:disable_vpc_classic_link_dns_support_result_of_xml ~error_deserializer

  let request context (request : disable_vpc_classic_link_dns_support_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_vpc_classic_link_dns_support_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateAddress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_address_request) -> [])
      ~input_serializer:(fun (request : disassociate_address_request) ->
        disassociate_address_request_to_query [] request)
      ~action:"DisassociateAddress" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : disassociate_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateCapacityReservationBillingOwner = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_capacity_reservation_billing_owner_request) -> [])
      ~input_serializer:(fun (request : disassociate_capacity_reservation_billing_owner_request) ->
        disassociate_capacity_reservation_billing_owner_request_to_query [] request)
      ~action:"DisassociateCapacityReservationBillingOwner" ~service
      ~output_deserializer:disassociate_capacity_reservation_billing_owner_result_of_xml
      ~error_deserializer

  let request context (request : disassociate_capacity_reservation_billing_owner_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : disassociate_capacity_reservation_billing_owner_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateClientVpnTargetNetwork = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_client_vpn_target_network_request) -> [])
      ~input_serializer:(fun (request : disassociate_client_vpn_target_network_request) ->
        disassociate_client_vpn_target_network_request_to_query [] request)
      ~action:"DisassociateClientVpnTargetNetwork" ~service
      ~output_deserializer:disassociate_client_vpn_target_network_result_of_xml ~error_deserializer

  let request context (request : disassociate_client_vpn_target_network_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_client_vpn_target_network_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateEnclaveCertificateIamRole = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_enclave_certificate_iam_role_request) -> [])
      ~input_serializer:(fun (request : disassociate_enclave_certificate_iam_role_request) ->
        disassociate_enclave_certificate_iam_role_request_to_query [] request)
      ~action:"DisassociateEnclaveCertificateIamRole" ~service
      ~output_deserializer:disassociate_enclave_certificate_iam_role_result_of_xml
      ~error_deserializer

  let request context (request : disassociate_enclave_certificate_iam_role_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_enclave_certificate_iam_role_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateIamInstanceProfile = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_iam_instance_profile_request) -> [])
      ~input_serializer:(fun (request : disassociate_iam_instance_profile_request) ->
        disassociate_iam_instance_profile_request_to_query [] request)
      ~action:"DisassociateIamInstanceProfile" ~service
      ~output_deserializer:disassociate_iam_instance_profile_result_of_xml ~error_deserializer

  let request context (request : disassociate_iam_instance_profile_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_iam_instance_profile_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateInstanceEventWindow = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_instance_event_window_request) -> [])
      ~input_serializer:(fun (request : disassociate_instance_event_window_request) ->
        disassociate_instance_event_window_request_to_query [] request)
      ~action:"DisassociateInstanceEventWindow" ~service
      ~output_deserializer:disassociate_instance_event_window_result_of_xml ~error_deserializer

  let request context (request : disassociate_instance_event_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_instance_event_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateIpamByoasn = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_ipam_byoasn_request) -> [])
      ~input_serializer:(fun (request : disassociate_ipam_byoasn_request) ->
        disassociate_ipam_byoasn_request_to_query [] request)
      ~action:"DisassociateIpamByoasn" ~service
      ~output_deserializer:disassociate_ipam_byoasn_result_of_xml ~error_deserializer

  let request context (request : disassociate_ipam_byoasn_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_ipam_byoasn_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateIpamResourceDiscovery = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_ipam_resource_discovery_request) -> [])
      ~input_serializer:(fun (request : disassociate_ipam_resource_discovery_request) ->
        disassociate_ipam_resource_discovery_request_to_query [] request)
      ~action:"DisassociateIpamResourceDiscovery" ~service
      ~output_deserializer:disassociate_ipam_resource_discovery_result_of_xml ~error_deserializer

  let request context (request : disassociate_ipam_resource_discovery_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_ipam_resource_discovery_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateNatGatewayAddress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_nat_gateway_address_request) -> [])
      ~input_serializer:(fun (request : disassociate_nat_gateway_address_request) ->
        disassociate_nat_gateway_address_request_to_query [] request)
      ~action:"DisassociateNatGatewayAddress" ~service
      ~output_deserializer:disassociate_nat_gateway_address_result_of_xml ~error_deserializer

  let request context (request : disassociate_nat_gateway_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_nat_gateway_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateRouteServer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_route_server_request) -> [])
      ~input_serializer:(fun (request : disassociate_route_server_request) ->
        disassociate_route_server_request_to_query [] request)
      ~action:"DisassociateRouteServer" ~service
      ~output_deserializer:disassociate_route_server_result_of_xml ~error_deserializer

  let request context (request : disassociate_route_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_route_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateRouteTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_route_table_request) -> [])
      ~input_serializer:(fun (request : disassociate_route_table_request) ->
        disassociate_route_table_request_to_query [] request)
      ~action:"DisassociateRouteTable" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : disassociate_route_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_route_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateSecurityGroupVpc = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_security_group_vpc_request) -> [])
      ~input_serializer:(fun (request : disassociate_security_group_vpc_request) ->
        disassociate_security_group_vpc_request_to_query [] request)
      ~action:"DisassociateSecurityGroupVpc" ~service
      ~output_deserializer:disassociate_security_group_vpc_result_of_xml ~error_deserializer

  let request context (request : disassociate_security_group_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_security_group_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateSubnetCidrBlock = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_subnet_cidr_block_request) -> [])
      ~input_serializer:(fun (request : disassociate_subnet_cidr_block_request) ->
        disassociate_subnet_cidr_block_request_to_query [] request)
      ~action:"DisassociateSubnetCidrBlock" ~service
      ~output_deserializer:disassociate_subnet_cidr_block_result_of_xml ~error_deserializer

  let request context (request : disassociate_subnet_cidr_block_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_subnet_cidr_block_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateTransitGatewayMulticastDomain = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_transit_gateway_multicast_domain_request) -> [])
      ~input_serializer:(fun (request : disassociate_transit_gateway_multicast_domain_request) ->
        disassociate_transit_gateway_multicast_domain_request_to_query [] request)
      ~action:"DisassociateTransitGatewayMulticastDomain" ~service
      ~output_deserializer:disassociate_transit_gateway_multicast_domain_result_of_xml
      ~error_deserializer

  let request context (request : disassociate_transit_gateway_multicast_domain_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : disassociate_transit_gateway_multicast_domain_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateTransitGatewayPolicyTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_transit_gateway_policy_table_request) -> [])
      ~input_serializer:(fun (request : disassociate_transit_gateway_policy_table_request) ->
        disassociate_transit_gateway_policy_table_request_to_query [] request)
      ~action:"DisassociateTransitGatewayPolicyTable" ~service
      ~output_deserializer:disassociate_transit_gateway_policy_table_result_of_xml
      ~error_deserializer

  let request context (request : disassociate_transit_gateway_policy_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_transit_gateway_policy_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateTransitGatewayRouteTable = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_transit_gateway_route_table_request) -> [])
      ~input_serializer:(fun (request : disassociate_transit_gateway_route_table_request) ->
        disassociate_transit_gateway_route_table_request_to_query [] request)
      ~action:"DisassociateTransitGatewayRouteTable" ~service
      ~output_deserializer:disassociate_transit_gateway_route_table_result_of_xml
      ~error_deserializer

  let request context (request : disassociate_transit_gateway_route_table_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_transit_gateway_route_table_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateTrunkInterface = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_trunk_interface_request) -> [])
      ~input_serializer:(fun (request : disassociate_trunk_interface_request) ->
        disassociate_trunk_interface_request_to_query [] request)
      ~action:"DisassociateTrunkInterface" ~service
      ~output_deserializer:disassociate_trunk_interface_result_of_xml ~error_deserializer

  let request context (request : disassociate_trunk_interface_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_trunk_interface_request) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateVpcCidrBlock = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : disassociate_vpc_cidr_block_request) -> [])
      ~input_serializer:(fun (request : disassociate_vpc_cidr_block_request) ->
        disassociate_vpc_cidr_block_request_to_query [] request)
      ~action:"DisassociateVpcCidrBlock" ~service
      ~output_deserializer:disassociate_vpc_cidr_block_result_of_xml ~error_deserializer

  let request context (request : disassociate_vpc_cidr_block_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_vpc_cidr_block_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableAddressTransfer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_address_transfer_request) -> [])
      ~input_serializer:(fun (request : enable_address_transfer_request) ->
        enable_address_transfer_request_to_query [] request)
      ~action:"EnableAddressTransfer" ~service
      ~output_deserializer:enable_address_transfer_result_of_xml ~error_deserializer

  let request context (request : enable_address_transfer_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_address_transfer_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableAllowedImagesSettings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_allowed_images_settings_request) -> [])
      ~input_serializer:(fun (request : enable_allowed_images_settings_request) ->
        enable_allowed_images_settings_request_to_query [] request)
      ~action:"EnableAllowedImagesSettings" ~service
      ~output_deserializer:enable_allowed_images_settings_result_of_xml ~error_deserializer

  let request context (request : enable_allowed_images_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_allowed_images_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableAwsNetworkPerformanceMetricSubscription = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_aws_network_performance_metric_subscription_request) -> [])
      ~input_serializer:(fun
          (request : enable_aws_network_performance_metric_subscription_request) ->
        enable_aws_network_performance_metric_subscription_request_to_query [] request)
      ~action:"EnableAwsNetworkPerformanceMetricSubscription" ~service
      ~output_deserializer:enable_aws_network_performance_metric_subscription_result_of_xml
      ~error_deserializer

  let request context (request : enable_aws_network_performance_metric_subscription_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : enable_aws_network_performance_metric_subscription_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableCapacityManager = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_capacity_manager_request) -> [])
      ~input_serializer:(fun (request : enable_capacity_manager_request) ->
        enable_capacity_manager_request_to_query [] request)
      ~action:"EnableCapacityManager" ~service
      ~output_deserializer:enable_capacity_manager_result_of_xml ~error_deserializer

  let request context (request : enable_capacity_manager_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_capacity_manager_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableEbsEncryptionByDefault = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_ebs_encryption_by_default_request) -> [])
      ~input_serializer:(fun (request : enable_ebs_encryption_by_default_request) ->
        enable_ebs_encryption_by_default_request_to_query [] request)
      ~action:"EnableEbsEncryptionByDefault" ~service
      ~output_deserializer:enable_ebs_encryption_by_default_result_of_xml ~error_deserializer

  let request context (request : enable_ebs_encryption_by_default_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_ebs_encryption_by_default_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableFastLaunch = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_fast_launch_request) -> [])
      ~input_serializer:(fun (request : enable_fast_launch_request) ->
        enable_fast_launch_request_to_query [] request)
      ~action:"EnableFastLaunch" ~service ~output_deserializer:enable_fast_launch_result_of_xml
      ~error_deserializer

  let request context (request : enable_fast_launch_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_fast_launch_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableFastSnapshotRestores = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_fast_snapshot_restores_request) -> [])
      ~input_serializer:(fun (request : enable_fast_snapshot_restores_request) ->
        enable_fast_snapshot_restores_request_to_query [] request)
      ~action:"EnableFastSnapshotRestores" ~service
      ~output_deserializer:enable_fast_snapshot_restores_result_of_xml ~error_deserializer

  let request context (request : enable_fast_snapshot_restores_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_fast_snapshot_restores_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_image_request) -> [])
      ~input_serializer:(fun (request : enable_image_request) ->
        enable_image_request_to_query [] request)
      ~action:"EnableImage" ~service ~output_deserializer:enable_image_result_of_xml
      ~error_deserializer

  let request context (request : enable_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableImageBlockPublicAccess = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_image_block_public_access_request) -> [])
      ~input_serializer:(fun (request : enable_image_block_public_access_request) ->
        enable_image_block_public_access_request_to_query [] request)
      ~action:"EnableImageBlockPublicAccess" ~service
      ~output_deserializer:enable_image_block_public_access_result_of_xml ~error_deserializer

  let request context (request : enable_image_block_public_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_image_block_public_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableImageDeprecation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_image_deprecation_request) -> [])
      ~input_serializer:(fun (request : enable_image_deprecation_request) ->
        enable_image_deprecation_request_to_query [] request)
      ~action:"EnableImageDeprecation" ~service
      ~output_deserializer:enable_image_deprecation_result_of_xml ~error_deserializer

  let request context (request : enable_image_deprecation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_image_deprecation_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableImageDeregistrationProtection = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_image_deregistration_protection_request) -> [])
      ~input_serializer:(fun (request : enable_image_deregistration_protection_request) ->
        enable_image_deregistration_protection_request_to_query [] request)
      ~action:"EnableImageDeregistrationProtection" ~service
      ~output_deserializer:enable_image_deregistration_protection_result_of_xml ~error_deserializer

  let request context (request : enable_image_deregistration_protection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_image_deregistration_protection_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableInstanceSqlHaStandbyDetections = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_instance_sql_ha_standby_detections_request) -> [])
      ~input_serializer:(fun (request : enable_instance_sql_ha_standby_detections_request) ->
        enable_instance_sql_ha_standby_detections_request_to_query [] request)
      ~action:"EnableInstanceSqlHaStandbyDetections" ~service
      ~output_deserializer:enable_instance_sql_ha_standby_detections_result_of_xml
      ~error_deserializer

  let request context (request : enable_instance_sql_ha_standby_detections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_instance_sql_ha_standby_detections_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableIpamOrganizationAdminAccount = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_ipam_organization_admin_account_request) -> [])
      ~input_serializer:(fun (request : enable_ipam_organization_admin_account_request) ->
        enable_ipam_organization_admin_account_request_to_query [] request)
      ~action:"EnableIpamOrganizationAdminAccount" ~service
      ~output_deserializer:enable_ipam_organization_admin_account_result_of_xml ~error_deserializer

  let request context (request : enable_ipam_organization_admin_account_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_ipam_organization_admin_account_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableIpamPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_ipam_policy_request) -> [])
      ~input_serializer:(fun (request : enable_ipam_policy_request) ->
        enable_ipam_policy_request_to_query [] request)
      ~action:"EnableIpamPolicy" ~service ~output_deserializer:enable_ipam_policy_result_of_xml
      ~error_deserializer

  let request context (request : enable_ipam_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_ipam_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableReachabilityAnalyzerOrganizationSharing = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_reachability_analyzer_organization_sharing_request) -> [])
      ~input_serializer:(fun
          (request : enable_reachability_analyzer_organization_sharing_request) ->
        enable_reachability_analyzer_organization_sharing_request_to_query [] request)
      ~action:"EnableReachabilityAnalyzerOrganizationSharing" ~service
      ~output_deserializer:enable_reachability_analyzer_organization_sharing_result_of_xml
      ~error_deserializer

  let request context (request : enable_reachability_analyzer_organization_sharing_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : enable_reachability_analyzer_organization_sharing_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableRouteServerPropagation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_route_server_propagation_request) -> [])
      ~input_serializer:(fun (request : enable_route_server_propagation_request) ->
        enable_route_server_propagation_request_to_query [] request)
      ~action:"EnableRouteServerPropagation" ~service
      ~output_deserializer:enable_route_server_propagation_result_of_xml ~error_deserializer

  let request context (request : enable_route_server_propagation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_route_server_propagation_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableSerialConsoleAccess = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_serial_console_access_request) -> [])
      ~input_serializer:(fun (request : enable_serial_console_access_request) ->
        enable_serial_console_access_request_to_query [] request)
      ~action:"EnableSerialConsoleAccess" ~service
      ~output_deserializer:enable_serial_console_access_result_of_xml ~error_deserializer

  let request context (request : enable_serial_console_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_serial_console_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableSnapshotBlockPublicAccess = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_snapshot_block_public_access_request) -> [])
      ~input_serializer:(fun (request : enable_snapshot_block_public_access_request) ->
        enable_snapshot_block_public_access_request_to_query [] request)
      ~action:"EnableSnapshotBlockPublicAccess" ~service
      ~output_deserializer:enable_snapshot_block_public_access_result_of_xml ~error_deserializer

  let request context (request : enable_snapshot_block_public_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_snapshot_block_public_access_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableTransitGatewayRouteTablePropagation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_transit_gateway_route_table_propagation_request) -> [])
      ~input_serializer:(fun (request : enable_transit_gateway_route_table_propagation_request) ->
        enable_transit_gateway_route_table_propagation_request_to_query [] request)
      ~action:"EnableTransitGatewayRouteTablePropagation" ~service
      ~output_deserializer:enable_transit_gateway_route_table_propagation_result_of_xml
      ~error_deserializer

  let request context (request : enable_transit_gateway_route_table_propagation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : enable_transit_gateway_route_table_propagation_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableVgwRoutePropagation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_vgw_route_propagation_request) -> [])
      ~input_serializer:(fun (request : enable_vgw_route_propagation_request) ->
        enable_vgw_route_propagation_request_to_query [] request)
      ~action:"EnableVgwRoutePropagation" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : enable_vgw_route_propagation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_vgw_route_propagation_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableVolumeIO = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_volume_io_request) -> [])
      ~input_serializer:(fun (request : enable_volume_io_request) ->
        enable_volume_io_request_to_query [] request)
      ~action:"EnableVolumeIO" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : enable_volume_io_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_volume_io_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableVpcClassicLink = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_vpc_classic_link_request) -> [])
      ~input_serializer:(fun (request : enable_vpc_classic_link_request) ->
        enable_vpc_classic_link_request_to_query [] request)
      ~action:"EnableVpcClassicLink" ~service
      ~output_deserializer:enable_vpc_classic_link_result_of_xml ~error_deserializer

  let request context (request : enable_vpc_classic_link_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_vpc_classic_link_request) =
    Smaws_Lib.Direct.call context operation request
end

module EnableVpcClassicLinkDnsSupport = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : enable_vpc_classic_link_dns_support_request) -> [])
      ~input_serializer:(fun (request : enable_vpc_classic_link_dns_support_request) ->
        enable_vpc_classic_link_dns_support_request_to_query [] request)
      ~action:"EnableVpcClassicLinkDnsSupport" ~service
      ~output_deserializer:enable_vpc_classic_link_dns_support_result_of_xml ~error_deserializer

  let request context (request : enable_vpc_classic_link_dns_support_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_vpc_classic_link_dns_support_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportClientVpnClientCertificateRevocationList = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : export_client_vpn_client_certificate_revocation_list_request) ->
        [])
      ~input_serializer:(fun
          (request : export_client_vpn_client_certificate_revocation_list_request) ->
        export_client_vpn_client_certificate_revocation_list_request_to_query [] request)
      ~action:"ExportClientVpnClientCertificateRevocationList" ~service
      ~output_deserializer:export_client_vpn_client_certificate_revocation_list_result_of_xml
      ~error_deserializer

  let request context (request : export_client_vpn_client_certificate_revocation_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : export_client_vpn_client_certificate_revocation_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportClientVpnClientConfiguration = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : export_client_vpn_client_configuration_request) -> [])
      ~input_serializer:(fun (request : export_client_vpn_client_configuration_request) ->
        export_client_vpn_client_configuration_request_to_query [] request)
      ~action:"ExportClientVpnClientConfiguration" ~service
      ~output_deserializer:export_client_vpn_client_configuration_result_of_xml ~error_deserializer

  let request context (request : export_client_vpn_client_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_client_vpn_client_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : export_image_request) -> [])
      ~input_serializer:(fun (request : export_image_request) ->
        export_image_request_to_query [] request)
      ~action:"ExportImage" ~service ~output_deserializer:export_image_result_of_xml
      ~error_deserializer

  let request context (request : export_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportTransitGatewayRoutes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : export_transit_gateway_routes_request) -> [])
      ~input_serializer:(fun (request : export_transit_gateway_routes_request) ->
        export_transit_gateway_routes_request_to_query [] request)
      ~action:"ExportTransitGatewayRoutes" ~service
      ~output_deserializer:export_transit_gateway_routes_result_of_xml ~error_deserializer

  let request context (request : export_transit_gateway_routes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_transit_gateway_routes_request) =
    Smaws_Lib.Direct.call context operation request
end

module ExportVerifiedAccessInstanceClientConfiguration = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : export_verified_access_instance_client_configuration_request) ->
        [])
      ~input_serializer:(fun
          (request : export_verified_access_instance_client_configuration_request) ->
        export_verified_access_instance_client_configuration_request_to_query [] request)
      ~action:"ExportVerifiedAccessInstanceClientConfiguration" ~service
      ~output_deserializer:export_verified_access_instance_client_configuration_result_of_xml
      ~error_deserializer

  let request context (request : export_verified_access_instance_client_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : export_verified_access_instance_client_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetActiveVpnTunnelStatus = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_active_vpn_tunnel_status_request) -> [])
      ~input_serializer:(fun (request : get_active_vpn_tunnel_status_request) ->
        get_active_vpn_tunnel_status_request_to_query [] request)
      ~action:"GetActiveVpnTunnelStatus" ~service
      ~output_deserializer:get_active_vpn_tunnel_status_result_of_xml ~error_deserializer

  let request context (request : get_active_vpn_tunnel_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_active_vpn_tunnel_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAllowedImagesSettings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_allowed_images_settings_request) -> [])
      ~input_serializer:(fun (request : get_allowed_images_settings_request) ->
        get_allowed_images_settings_request_to_query [] request)
      ~action:"GetAllowedImagesSettings" ~service
      ~output_deserializer:get_allowed_images_settings_result_of_xml ~error_deserializer

  let request context (request : get_allowed_images_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_allowed_images_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAssociatedEnclaveCertificateIamRoles = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_associated_enclave_certificate_iam_roles_request) -> [])
      ~input_serializer:(fun (request : get_associated_enclave_certificate_iam_roles_request) ->
        get_associated_enclave_certificate_iam_roles_request_to_query [] request)
      ~action:"GetAssociatedEnclaveCertificateIamRoles" ~service
      ~output_deserializer:get_associated_enclave_certificate_iam_roles_result_of_xml
      ~error_deserializer

  let request context (request : get_associated_enclave_certificate_iam_roles_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_associated_enclave_certificate_iam_roles_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module GetAssociatedIpv6PoolCidrs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_associated_ipv6_pool_cidrs_request) -> [])
      ~input_serializer:(fun (request : get_associated_ipv6_pool_cidrs_request) ->
        get_associated_ipv6_pool_cidrs_request_to_query [] request)
      ~action:"GetAssociatedIpv6PoolCidrs" ~service
      ~output_deserializer:get_associated_ipv6_pool_cidrs_result_of_xml ~error_deserializer

  let request context (request : get_associated_ipv6_pool_cidrs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_associated_ipv6_pool_cidrs_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetAwsNetworkPerformanceData = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_aws_network_performance_data_request) -> [])
      ~input_serializer:(fun (request : get_aws_network_performance_data_request) ->
        get_aws_network_performance_data_request_to_query [] request)
      ~action:"GetAwsNetworkPerformanceData" ~service
      ~output_deserializer:get_aws_network_performance_data_result_of_xml ~error_deserializer

  let request context (request : get_aws_network_performance_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_aws_network_performance_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCapacityManagerAttributes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_capacity_manager_attributes_request) -> [])
      ~input_serializer:(fun (request : get_capacity_manager_attributes_request) ->
        get_capacity_manager_attributes_request_to_query [] request)
      ~action:"GetCapacityManagerAttributes" ~service
      ~output_deserializer:get_capacity_manager_attributes_result_of_xml ~error_deserializer

  let request context (request : get_capacity_manager_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_capacity_manager_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCapacityManagerMetricData = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_capacity_manager_metric_data_request) -> [])
      ~input_serializer:(fun (request : get_capacity_manager_metric_data_request) ->
        get_capacity_manager_metric_data_request_to_query [] request)
      ~action:"GetCapacityManagerMetricData" ~service
      ~output_deserializer:get_capacity_manager_metric_data_result_of_xml ~error_deserializer

  let request context (request : get_capacity_manager_metric_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_capacity_manager_metric_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCapacityManagerMetricDimensions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_capacity_manager_metric_dimensions_request) -> [])
      ~input_serializer:(fun (request : get_capacity_manager_metric_dimensions_request) ->
        get_capacity_manager_metric_dimensions_request_to_query [] request)
      ~action:"GetCapacityManagerMetricDimensions" ~service
      ~output_deserializer:get_capacity_manager_metric_dimensions_result_of_xml ~error_deserializer

  let request context (request : get_capacity_manager_metric_dimensions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_capacity_manager_metric_dimensions_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCapacityManagerMonitoredTagKeys = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_capacity_manager_monitored_tag_keys_request) -> [])
      ~input_serializer:(fun (request : get_capacity_manager_monitored_tag_keys_request) ->
        get_capacity_manager_monitored_tag_keys_request_to_query [] request)
      ~action:"GetCapacityManagerMonitoredTagKeys" ~service
      ~output_deserializer:get_capacity_manager_monitored_tag_keys_result_of_xml ~error_deserializer

  let request context (request : get_capacity_manager_monitored_tag_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_capacity_manager_monitored_tag_keys_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCapacityReservationUsage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_capacity_reservation_usage_request) -> [])
      ~input_serializer:(fun (request : get_capacity_reservation_usage_request) ->
        get_capacity_reservation_usage_request_to_query [] request)
      ~action:"GetCapacityReservationUsage" ~service
      ~output_deserializer:get_capacity_reservation_usage_result_of_xml ~error_deserializer

  let request context (request : get_capacity_reservation_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_capacity_reservation_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetCoipPoolUsage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_coip_pool_usage_request) -> [])
      ~input_serializer:(fun (request : get_coip_pool_usage_request) ->
        get_coip_pool_usage_request_to_query [] request)
      ~action:"GetCoipPoolUsage" ~service ~output_deserializer:get_coip_pool_usage_result_of_xml
      ~error_deserializer

  let request context (request : get_coip_pool_usage_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_coip_pool_usage_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConsoleOutput = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_console_output_request) -> [])
      ~input_serializer:(fun (request : get_console_output_request) ->
        get_console_output_request_to_query [] request)
      ~action:"GetConsoleOutput" ~service ~output_deserializer:get_console_output_result_of_xml
      ~error_deserializer

  let request context (request : get_console_output_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_console_output_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetConsoleScreenshot = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_console_screenshot_request) -> [])
      ~input_serializer:(fun (request : get_console_screenshot_request) ->
        get_console_screenshot_request_to_query [] request)
      ~action:"GetConsoleScreenshot" ~service
      ~output_deserializer:get_console_screenshot_result_of_xml ~error_deserializer

  let request context (request : get_console_screenshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_console_screenshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDeclarativePoliciesReportSummary = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_declarative_policies_report_summary_request) -> [])
      ~input_serializer:(fun (request : get_declarative_policies_report_summary_request) ->
        get_declarative_policies_report_summary_request_to_query [] request)
      ~action:"GetDeclarativePoliciesReportSummary" ~service
      ~output_deserializer:get_declarative_policies_report_summary_result_of_xml ~error_deserializer

  let request context (request : get_declarative_policies_report_summary_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_declarative_policies_report_summary_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetDefaultCreditSpecification = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_default_credit_specification_request) -> [])
      ~input_serializer:(fun (request : get_default_credit_specification_request) ->
        get_default_credit_specification_request_to_query [] request)
      ~action:"GetDefaultCreditSpecification" ~service
      ~output_deserializer:get_default_credit_specification_result_of_xml ~error_deserializer

  let request context (request : get_default_credit_specification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_default_credit_specification_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEbsDefaultKmsKeyId = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ebs_default_kms_key_id_request) -> [])
      ~input_serializer:(fun (request : get_ebs_default_kms_key_id_request) ->
        get_ebs_default_kms_key_id_request_to_query [] request)
      ~action:"GetEbsDefaultKmsKeyId" ~service
      ~output_deserializer:get_ebs_default_kms_key_id_result_of_xml ~error_deserializer

  let request context (request : get_ebs_default_kms_key_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ebs_default_kms_key_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEbsEncryptionByDefault = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ebs_encryption_by_default_request) -> [])
      ~input_serializer:(fun (request : get_ebs_encryption_by_default_request) ->
        get_ebs_encryption_by_default_request_to_query [] request)
      ~action:"GetEbsEncryptionByDefault" ~service
      ~output_deserializer:get_ebs_encryption_by_default_result_of_xml ~error_deserializer

  let request context (request : get_ebs_encryption_by_default_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ebs_encryption_by_default_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetEnabledIpamPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_enabled_ipam_policy_request) -> [])
      ~input_serializer:(fun (request : get_enabled_ipam_policy_request) ->
        get_enabled_ipam_policy_request_to_query [] request)
      ~action:"GetEnabledIpamPolicy" ~service
      ~output_deserializer:get_enabled_ipam_policy_result_of_xml ~error_deserializer

  let request context (request : get_enabled_ipam_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_enabled_ipam_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetFlowLogsIntegrationTemplate = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_flow_logs_integration_template_request) -> [])
      ~input_serializer:(fun (request : get_flow_logs_integration_template_request) ->
        get_flow_logs_integration_template_request_to_query [] request)
      ~action:"GetFlowLogsIntegrationTemplate" ~service
      ~output_deserializer:get_flow_logs_integration_template_result_of_xml ~error_deserializer

  let request context (request : get_flow_logs_integration_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_flow_logs_integration_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetGroupsForCapacityReservation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_groups_for_capacity_reservation_request) -> [])
      ~input_serializer:(fun (request : get_groups_for_capacity_reservation_request) ->
        get_groups_for_capacity_reservation_request_to_query [] request)
      ~action:"GetGroupsForCapacityReservation" ~service
      ~output_deserializer:get_groups_for_capacity_reservation_result_of_xml ~error_deserializer

  let request context (request : get_groups_for_capacity_reservation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_groups_for_capacity_reservation_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetHostReservationPurchasePreview = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_host_reservation_purchase_preview_request) -> [])
      ~input_serializer:(fun (request : get_host_reservation_purchase_preview_request) ->
        get_host_reservation_purchase_preview_request_to_query [] request)
      ~action:"GetHostReservationPurchasePreview" ~service
      ~output_deserializer:get_host_reservation_purchase_preview_result_of_xml ~error_deserializer

  let request context (request : get_host_reservation_purchase_preview_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_host_reservation_purchase_preview_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetImageAncestry = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_image_ancestry_request) -> [])
      ~input_serializer:(fun (request : get_image_ancestry_request) ->
        get_image_ancestry_request_to_query [] request)
      ~action:"GetImageAncestry" ~service ~output_deserializer:get_image_ancestry_result_of_xml
      ~error_deserializer

  let request context (request : get_image_ancestry_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_image_ancestry_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetImageBlockPublicAccessState = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_image_block_public_access_state_request) -> [])
      ~input_serializer:(fun (request : get_image_block_public_access_state_request) ->
        get_image_block_public_access_state_request_to_query [] request)
      ~action:"GetImageBlockPublicAccessState" ~service
      ~output_deserializer:get_image_block_public_access_state_result_of_xml ~error_deserializer

  let request context (request : get_image_block_public_access_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_image_block_public_access_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceMetadataDefaults = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_instance_metadata_defaults_request) -> [])
      ~input_serializer:(fun (request : get_instance_metadata_defaults_request) ->
        get_instance_metadata_defaults_request_to_query [] request)
      ~action:"GetInstanceMetadataDefaults" ~service
      ~output_deserializer:get_instance_metadata_defaults_result_of_xml ~error_deserializer

  let request context (request : get_instance_metadata_defaults_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_metadata_defaults_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceTpmEkPub = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_instance_tpm_ek_pub_request) -> [])
      ~input_serializer:(fun (request : get_instance_tpm_ek_pub_request) ->
        get_instance_tpm_ek_pub_request_to_query [] request)
      ~action:"GetInstanceTpmEkPub" ~service
      ~output_deserializer:get_instance_tpm_ek_pub_result_of_xml ~error_deserializer

  let request context (request : get_instance_tpm_ek_pub_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_tpm_ek_pub_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceTypesFromInstanceRequirements = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_instance_types_from_instance_requirements_request) -> [])
      ~input_serializer:(fun (request : get_instance_types_from_instance_requirements_request) ->
        get_instance_types_from_instance_requirements_request_to_query [] request)
      ~action:"GetInstanceTypesFromInstanceRequirements" ~service
      ~output_deserializer:get_instance_types_from_instance_requirements_result_of_xml
      ~error_deserializer

  let request context (request : get_instance_types_from_instance_requirements_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_instance_types_from_instance_requirements_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetInstanceUefiData = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_instance_uefi_data_request) -> [])
      ~input_serializer:(fun (request : get_instance_uefi_data_request) ->
        get_instance_uefi_data_request_to_query [] request)
      ~action:"GetInstanceUefiData" ~service
      ~output_deserializer:get_instance_uefi_data_result_of_xml ~error_deserializer

  let request context (request : get_instance_uefi_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_instance_uefi_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamAddressHistory = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_address_history_request) -> [])
      ~input_serializer:(fun (request : get_ipam_address_history_request) ->
        get_ipam_address_history_request_to_query [] request)
      ~action:"GetIpamAddressHistory" ~service
      ~output_deserializer:get_ipam_address_history_result_of_xml ~error_deserializer

  let request context (request : get_ipam_address_history_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_address_history_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamDiscoveredAccounts = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_discovered_accounts_request) -> [])
      ~input_serializer:(fun (request : get_ipam_discovered_accounts_request) ->
        get_ipam_discovered_accounts_request_to_query [] request)
      ~action:"GetIpamDiscoveredAccounts" ~service
      ~output_deserializer:get_ipam_discovered_accounts_result_of_xml ~error_deserializer

  let request context (request : get_ipam_discovered_accounts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_discovered_accounts_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamDiscoveredPublicAddresses = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_discovered_public_addresses_request) -> [])
      ~input_serializer:(fun (request : get_ipam_discovered_public_addresses_request) ->
        get_ipam_discovered_public_addresses_request_to_query [] request)
      ~action:"GetIpamDiscoveredPublicAddresses" ~service
      ~output_deserializer:get_ipam_discovered_public_addresses_result_of_xml ~error_deserializer

  let request context (request : get_ipam_discovered_public_addresses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_discovered_public_addresses_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamDiscoveredResourceCidrs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_discovered_resource_cidrs_request) -> [])
      ~input_serializer:(fun (request : get_ipam_discovered_resource_cidrs_request) ->
        get_ipam_discovered_resource_cidrs_request_to_query [] request)
      ~action:"GetIpamDiscoveredResourceCidrs" ~service
      ~output_deserializer:get_ipam_discovered_resource_cidrs_result_of_xml ~error_deserializer

  let request context (request : get_ipam_discovered_resource_cidrs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_discovered_resource_cidrs_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamPolicyAllocationRules = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_policy_allocation_rules_request) -> [])
      ~input_serializer:(fun (request : get_ipam_policy_allocation_rules_request) ->
        get_ipam_policy_allocation_rules_request_to_query [] request)
      ~action:"GetIpamPolicyAllocationRules" ~service
      ~output_deserializer:get_ipam_policy_allocation_rules_result_of_xml ~error_deserializer

  let request context (request : get_ipam_policy_allocation_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_policy_allocation_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamPolicyOrganizationTargets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_policy_organization_targets_request) -> [])
      ~input_serializer:(fun (request : get_ipam_policy_organization_targets_request) ->
        get_ipam_policy_organization_targets_request_to_query [] request)
      ~action:"GetIpamPolicyOrganizationTargets" ~service
      ~output_deserializer:get_ipam_policy_organization_targets_result_of_xml ~error_deserializer

  let request context (request : get_ipam_policy_organization_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_policy_organization_targets_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamPoolAllocations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_pool_allocations_request) -> [])
      ~input_serializer:(fun (request : get_ipam_pool_allocations_request) ->
        get_ipam_pool_allocations_request_to_query [] request)
      ~action:"GetIpamPoolAllocations" ~service
      ~output_deserializer:get_ipam_pool_allocations_result_of_xml ~error_deserializer

  let request context (request : get_ipam_pool_allocations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_pool_allocations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamPoolCidrs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_pool_cidrs_request) -> [])
      ~input_serializer:(fun (request : get_ipam_pool_cidrs_request) ->
        get_ipam_pool_cidrs_request_to_query [] request)
      ~action:"GetIpamPoolCidrs" ~service ~output_deserializer:get_ipam_pool_cidrs_result_of_xml
      ~error_deserializer

  let request context (request : get_ipam_pool_cidrs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_pool_cidrs_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamPrefixListResolverRules = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_prefix_list_resolver_rules_request) -> [])
      ~input_serializer:(fun (request : get_ipam_prefix_list_resolver_rules_request) ->
        get_ipam_prefix_list_resolver_rules_request_to_query [] request)
      ~action:"GetIpamPrefixListResolverRules" ~service
      ~output_deserializer:get_ipam_prefix_list_resolver_rules_result_of_xml ~error_deserializer

  let request context (request : get_ipam_prefix_list_resolver_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_prefix_list_resolver_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamPrefixListResolverVersionEntries = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_prefix_list_resolver_version_entries_request) -> [])
      ~input_serializer:(fun (request : get_ipam_prefix_list_resolver_version_entries_request) ->
        get_ipam_prefix_list_resolver_version_entries_request_to_query [] request)
      ~action:"GetIpamPrefixListResolverVersionEntries" ~service
      ~output_deserializer:get_ipam_prefix_list_resolver_version_entries_result_of_xml
      ~error_deserializer

  let request context (request : get_ipam_prefix_list_resolver_version_entries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_ipam_prefix_list_resolver_version_entries_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamPrefixListResolverVersions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_prefix_list_resolver_versions_request) -> [])
      ~input_serializer:(fun (request : get_ipam_prefix_list_resolver_versions_request) ->
        get_ipam_prefix_list_resolver_versions_request_to_query [] request)
      ~action:"GetIpamPrefixListResolverVersions" ~service
      ~output_deserializer:get_ipam_prefix_list_resolver_versions_result_of_xml ~error_deserializer

  let request context (request : get_ipam_prefix_list_resolver_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_prefix_list_resolver_versions_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetIpamResourceCidrs = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_ipam_resource_cidrs_request) -> [])
      ~input_serializer:(fun (request : get_ipam_resource_cidrs_request) ->
        get_ipam_resource_cidrs_request_to_query [] request)
      ~action:"GetIpamResourceCidrs" ~service
      ~output_deserializer:get_ipam_resource_cidrs_result_of_xml ~error_deserializer

  let request context (request : get_ipam_resource_cidrs_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_ipam_resource_cidrs_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetLaunchTemplateData = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_launch_template_data_request) -> [])
      ~input_serializer:(fun (request : get_launch_template_data_request) ->
        get_launch_template_data_request_to_query [] request)
      ~action:"GetLaunchTemplateData" ~service
      ~output_deserializer:get_launch_template_data_result_of_xml ~error_deserializer

  let request context (request : get_launch_template_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_launch_template_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetManagedPrefixListAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_managed_prefix_list_associations_request) -> [])
      ~input_serializer:(fun (request : get_managed_prefix_list_associations_request) ->
        get_managed_prefix_list_associations_request_to_query [] request)
      ~action:"GetManagedPrefixListAssociations" ~service
      ~output_deserializer:get_managed_prefix_list_associations_result_of_xml ~error_deserializer

  let request context (request : get_managed_prefix_list_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_managed_prefix_list_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetManagedPrefixListEntries = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_managed_prefix_list_entries_request) -> [])
      ~input_serializer:(fun (request : get_managed_prefix_list_entries_request) ->
        get_managed_prefix_list_entries_request_to_query [] request)
      ~action:"GetManagedPrefixListEntries" ~service
      ~output_deserializer:get_managed_prefix_list_entries_result_of_xml ~error_deserializer

  let request context (request : get_managed_prefix_list_entries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_managed_prefix_list_entries_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetManagedResourceVisibility = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_managed_resource_visibility_request) -> [])
      ~input_serializer:(fun (request : get_managed_resource_visibility_request) ->
        get_managed_resource_visibility_request_to_query [] request)
      ~action:"GetManagedResourceVisibility" ~service
      ~output_deserializer:get_managed_resource_visibility_result_of_xml ~error_deserializer

  let request context (request : get_managed_resource_visibility_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_managed_resource_visibility_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetNetworkInsightsAccessScopeAnalysisFindings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_network_insights_access_scope_analysis_findings_request) -> [])
      ~input_serializer:(fun
          (request : get_network_insights_access_scope_analysis_findings_request) ->
        get_network_insights_access_scope_analysis_findings_request_to_query [] request)
      ~action:"GetNetworkInsightsAccessScopeAnalysisFindings" ~service
      ~output_deserializer:get_network_insights_access_scope_analysis_findings_result_of_xml
      ~error_deserializer

  let request context (request : get_network_insights_access_scope_analysis_findings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_network_insights_access_scope_analysis_findings_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetNetworkInsightsAccessScopeContent = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_network_insights_access_scope_content_request) -> [])
      ~input_serializer:(fun (request : get_network_insights_access_scope_content_request) ->
        get_network_insights_access_scope_content_request_to_query [] request)
      ~action:"GetNetworkInsightsAccessScopeContent" ~service
      ~output_deserializer:get_network_insights_access_scope_content_result_of_xml
      ~error_deserializer

  let request context (request : get_network_insights_access_scope_content_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_network_insights_access_scope_content_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetPasswordData = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_password_data_request) -> [])
      ~input_serializer:(fun (request : get_password_data_request) ->
        get_password_data_request_to_query [] request)
      ~action:"GetPasswordData" ~service ~output_deserializer:get_password_data_result_of_xml
      ~error_deserializer

  let request context (request : get_password_data_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_password_data_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetReservedInstancesExchangeQuote = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_reserved_instances_exchange_quote_request) -> [])
      ~input_serializer:(fun (request : get_reserved_instances_exchange_quote_request) ->
        get_reserved_instances_exchange_quote_request_to_query [] request)
      ~action:"GetReservedInstancesExchangeQuote" ~service
      ~output_deserializer:get_reserved_instances_exchange_quote_result_of_xml ~error_deserializer

  let request context (request : get_reserved_instances_exchange_quote_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_reserved_instances_exchange_quote_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRouteServerAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_route_server_associations_request) -> [])
      ~input_serializer:(fun (request : get_route_server_associations_request) ->
        get_route_server_associations_request_to_query [] request)
      ~action:"GetRouteServerAssociations" ~service
      ~output_deserializer:get_route_server_associations_result_of_xml ~error_deserializer

  let request context (request : get_route_server_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_route_server_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRouteServerPropagations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_route_server_propagations_request) -> [])
      ~input_serializer:(fun (request : get_route_server_propagations_request) ->
        get_route_server_propagations_request_to_query [] request)
      ~action:"GetRouteServerPropagations" ~service
      ~output_deserializer:get_route_server_propagations_result_of_xml ~error_deserializer

  let request context (request : get_route_server_propagations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_route_server_propagations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetRouteServerRoutingDatabase = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_route_server_routing_database_request) -> [])
      ~input_serializer:(fun (request : get_route_server_routing_database_request) ->
        get_route_server_routing_database_request_to_query [] request)
      ~action:"GetRouteServerRoutingDatabase" ~service
      ~output_deserializer:get_route_server_routing_database_result_of_xml ~error_deserializer

  let request context (request : get_route_server_routing_database_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_route_server_routing_database_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSecurityGroupsForVpc = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_security_groups_for_vpc_request) -> [])
      ~input_serializer:(fun (request : get_security_groups_for_vpc_request) ->
        get_security_groups_for_vpc_request_to_query [] request)
      ~action:"GetSecurityGroupsForVpc" ~service
      ~output_deserializer:get_security_groups_for_vpc_result_of_xml ~error_deserializer

  let request context (request : get_security_groups_for_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_security_groups_for_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSerialConsoleAccessStatus = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_serial_console_access_status_request) -> [])
      ~input_serializer:(fun (request : get_serial_console_access_status_request) ->
        get_serial_console_access_status_request_to_query [] request)
      ~action:"GetSerialConsoleAccessStatus" ~service
      ~output_deserializer:get_serial_console_access_status_result_of_xml ~error_deserializer

  let request context (request : get_serial_console_access_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_serial_console_access_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSnapshotBlockPublicAccessState = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_snapshot_block_public_access_state_request) -> [])
      ~input_serializer:(fun (request : get_snapshot_block_public_access_state_request) ->
        get_snapshot_block_public_access_state_request_to_query [] request)
      ~action:"GetSnapshotBlockPublicAccessState" ~service
      ~output_deserializer:get_snapshot_block_public_access_state_result_of_xml ~error_deserializer

  let request context (request : get_snapshot_block_public_access_state_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_snapshot_block_public_access_state_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSpotPlacementScores = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_spot_placement_scores_request) -> [])
      ~input_serializer:(fun (request : get_spot_placement_scores_request) ->
        get_spot_placement_scores_request_to_query [] request)
      ~action:"GetSpotPlacementScores" ~service
      ~output_deserializer:get_spot_placement_scores_result_of_xml ~error_deserializer

  let request context (request : get_spot_placement_scores_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_spot_placement_scores_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetSubnetCidrReservations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_subnet_cidr_reservations_request) -> [])
      ~input_serializer:(fun (request : get_subnet_cidr_reservations_request) ->
        get_subnet_cidr_reservations_request_to_query [] request)
      ~action:"GetSubnetCidrReservations" ~service
      ~output_deserializer:get_subnet_cidr_reservations_result_of_xml ~error_deserializer

  let request context (request : get_subnet_cidr_reservations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_subnet_cidr_reservations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTransitGatewayAttachmentPropagations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_transit_gateway_attachment_propagations_request) -> [])
      ~input_serializer:(fun (request : get_transit_gateway_attachment_propagations_request) ->
        get_transit_gateway_attachment_propagations_request_to_query [] request)
      ~action:"GetTransitGatewayAttachmentPropagations" ~service
      ~output_deserializer:get_transit_gateway_attachment_propagations_result_of_xml
      ~error_deserializer

  let request context (request : get_transit_gateway_attachment_propagations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_transit_gateway_attachment_propagations_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module GetTransitGatewayMeteringPolicyEntries = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_transit_gateway_metering_policy_entries_request) -> [])
      ~input_serializer:(fun (request : get_transit_gateway_metering_policy_entries_request) ->
        get_transit_gateway_metering_policy_entries_request_to_query [] request)
      ~action:"GetTransitGatewayMeteringPolicyEntries" ~service
      ~output_deserializer:get_transit_gateway_metering_policy_entries_result_of_xml
      ~error_deserializer

  let request context (request : get_transit_gateway_metering_policy_entries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_transit_gateway_metering_policy_entries_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module GetTransitGatewayMulticastDomainAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_transit_gateway_multicast_domain_associations_request) -> [])
      ~input_serializer:(fun
          (request : get_transit_gateway_multicast_domain_associations_request) ->
        get_transit_gateway_multicast_domain_associations_request_to_query [] request)
      ~action:"GetTransitGatewayMulticastDomainAssociations" ~service
      ~output_deserializer:get_transit_gateway_multicast_domain_associations_result_of_xml
      ~error_deserializer

  let request context (request : get_transit_gateway_multicast_domain_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_transit_gateway_multicast_domain_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTransitGatewayPolicyTableAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_transit_gateway_policy_table_associations_request) -> [])
      ~input_serializer:(fun (request : get_transit_gateway_policy_table_associations_request) ->
        get_transit_gateway_policy_table_associations_request_to_query [] request)
      ~action:"GetTransitGatewayPolicyTableAssociations" ~service
      ~output_deserializer:get_transit_gateway_policy_table_associations_result_of_xml
      ~error_deserializer

  let request context (request : get_transit_gateway_policy_table_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_transit_gateway_policy_table_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTransitGatewayPolicyTableEntries = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_transit_gateway_policy_table_entries_request) -> [])
      ~input_serializer:(fun (request : get_transit_gateway_policy_table_entries_request) ->
        get_transit_gateway_policy_table_entries_request_to_query [] request)
      ~action:"GetTransitGatewayPolicyTableEntries" ~service
      ~output_deserializer:get_transit_gateway_policy_table_entries_result_of_xml
      ~error_deserializer

  let request context (request : get_transit_gateway_policy_table_entries_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_transit_gateway_policy_table_entries_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTransitGatewayPrefixListReferences = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_transit_gateway_prefix_list_references_request) -> [])
      ~input_serializer:(fun (request : get_transit_gateway_prefix_list_references_request) ->
        get_transit_gateway_prefix_list_references_request_to_query [] request)
      ~action:"GetTransitGatewayPrefixListReferences" ~service
      ~output_deserializer:get_transit_gateway_prefix_list_references_result_of_xml
      ~error_deserializer

  let request context (request : get_transit_gateway_prefix_list_references_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_transit_gateway_prefix_list_references_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetTransitGatewayRouteTableAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_transit_gateway_route_table_associations_request) -> [])
      ~input_serializer:(fun (request : get_transit_gateway_route_table_associations_request) ->
        get_transit_gateway_route_table_associations_request_to_query [] request)
      ~action:"GetTransitGatewayRouteTableAssociations" ~service
      ~output_deserializer:get_transit_gateway_route_table_associations_result_of_xml
      ~error_deserializer

  let request context (request : get_transit_gateway_route_table_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_transit_gateway_route_table_associations_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module GetTransitGatewayRouteTablePropagations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_transit_gateway_route_table_propagations_request) -> [])
      ~input_serializer:(fun (request : get_transit_gateway_route_table_propagations_request) ->
        get_transit_gateway_route_table_propagations_request_to_query [] request)
      ~action:"GetTransitGatewayRouteTablePropagations" ~service
      ~output_deserializer:get_transit_gateway_route_table_propagations_result_of_xml
      ~error_deserializer

  let request context (request : get_transit_gateway_route_table_propagations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_transit_gateway_route_table_propagations_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module GetVerifiedAccessEndpointPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_verified_access_endpoint_policy_request) -> [])
      ~input_serializer:(fun (request : get_verified_access_endpoint_policy_request) ->
        get_verified_access_endpoint_policy_request_to_query [] request)
      ~action:"GetVerifiedAccessEndpointPolicy" ~service
      ~output_deserializer:get_verified_access_endpoint_policy_result_of_xml ~error_deserializer

  let request context (request : get_verified_access_endpoint_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_verified_access_endpoint_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVerifiedAccessEndpointTargets = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_verified_access_endpoint_targets_request) -> [])
      ~input_serializer:(fun (request : get_verified_access_endpoint_targets_request) ->
        get_verified_access_endpoint_targets_request_to_query [] request)
      ~action:"GetVerifiedAccessEndpointTargets" ~service
      ~output_deserializer:get_verified_access_endpoint_targets_result_of_xml ~error_deserializer

  let request context (request : get_verified_access_endpoint_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_verified_access_endpoint_targets_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVerifiedAccessGroupPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_verified_access_group_policy_request) -> [])
      ~input_serializer:(fun (request : get_verified_access_group_policy_request) ->
        get_verified_access_group_policy_request_to_query [] request)
      ~action:"GetVerifiedAccessGroupPolicy" ~service
      ~output_deserializer:get_verified_access_group_policy_result_of_xml ~error_deserializer

  let request context (request : get_verified_access_group_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_verified_access_group_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVpcResourcesBlockingEncryptionEnforcement = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_vpc_resources_blocking_encryption_enforcement_request) -> [])
      ~input_serializer:(fun
          (request : get_vpc_resources_blocking_encryption_enforcement_request) ->
        get_vpc_resources_blocking_encryption_enforcement_request_to_query [] request)
      ~action:"GetVpcResourcesBlockingEncryptionEnforcement" ~service
      ~output_deserializer:get_vpc_resources_blocking_encryption_enforcement_result_of_xml
      ~error_deserializer

  let request context (request : get_vpc_resources_blocking_encryption_enforcement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_vpc_resources_blocking_encryption_enforcement_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVpnConnectionDeviceSampleConfiguration = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_vpn_connection_device_sample_configuration_request) -> [])
      ~input_serializer:(fun (request : get_vpn_connection_device_sample_configuration_request) ->
        get_vpn_connection_device_sample_configuration_request_to_query [] request)
      ~action:"GetVpnConnectionDeviceSampleConfiguration" ~service
      ~output_deserializer:get_vpn_connection_device_sample_configuration_result_of_xml
      ~error_deserializer

  let request context (request : get_vpn_connection_device_sample_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_vpn_connection_device_sample_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVpnConnectionDeviceTypes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_vpn_connection_device_types_request) -> [])
      ~input_serializer:(fun (request : get_vpn_connection_device_types_request) ->
        get_vpn_connection_device_types_request_to_query [] request)
      ~action:"GetVpnConnectionDeviceTypes" ~service
      ~output_deserializer:get_vpn_connection_device_types_result_of_xml ~error_deserializer

  let request context (request : get_vpn_connection_device_types_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_vpn_connection_device_types_request) =
    Smaws_Lib.Direct.call context operation request
end

module GetVpnTunnelReplacementStatus = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : get_vpn_tunnel_replacement_status_request) -> [])
      ~input_serializer:(fun (request : get_vpn_tunnel_replacement_status_request) ->
        get_vpn_tunnel_replacement_status_request_to_query [] request)
      ~action:"GetVpnTunnelReplacementStatus" ~service
      ~output_deserializer:get_vpn_tunnel_replacement_status_result_of_xml ~error_deserializer

  let request context (request : get_vpn_tunnel_replacement_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_vpn_tunnel_replacement_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportClientVpnClientCertificateRevocationList = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : import_client_vpn_client_certificate_revocation_list_request) ->
        [])
      ~input_serializer:(fun
          (request : import_client_vpn_client_certificate_revocation_list_request) ->
        import_client_vpn_client_certificate_revocation_list_request_to_query [] request)
      ~action:"ImportClientVpnClientCertificateRevocationList" ~service
      ~output_deserializer:import_client_vpn_client_certificate_revocation_list_result_of_xml
      ~error_deserializer

  let request context (request : import_client_vpn_client_certificate_revocation_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : import_client_vpn_client_certificate_revocation_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : import_image_request) -> [])
      ~input_serializer:(fun (request : import_image_request) ->
        import_image_request_to_query [] request)
      ~action:"ImportImage" ~service ~output_deserializer:import_image_result_of_xml
      ~error_deserializer

  let request context (request : import_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportInstance = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : import_instance_request) -> [])
      ~input_serializer:(fun (request : import_instance_request) ->
        import_instance_request_to_query [] request)
      ~action:"ImportInstance" ~service ~output_deserializer:import_instance_result_of_xml
      ~error_deserializer

  let request context (request : import_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportKeyPair = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : import_key_pair_request) -> [])
      ~input_serializer:(fun (request : import_key_pair_request) ->
        import_key_pair_request_to_query [] request)
      ~action:"ImportKeyPair" ~service ~output_deserializer:import_key_pair_result_of_xml
      ~error_deserializer

  let request context (request : import_key_pair_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_key_pair_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportSnapshot = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : import_snapshot_request) -> [])
      ~input_serializer:(fun (request : import_snapshot_request) ->
        import_snapshot_request_to_query [] request)
      ~action:"ImportSnapshot" ~service ~output_deserializer:import_snapshot_result_of_xml
      ~error_deserializer

  let request context (request : import_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module ImportVolume = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : import_volume_request) -> [])
      ~input_serializer:(fun (request : import_volume_request) ->
        import_volume_request_to_query [] request)
      ~action:"ImportVolume" ~service ~output_deserializer:import_volume_result_of_xml
      ~error_deserializer

  let request context (request : import_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : import_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListImagesInRecycleBin = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : list_images_in_recycle_bin_request) -> [])
      ~input_serializer:(fun (request : list_images_in_recycle_bin_request) ->
        list_images_in_recycle_bin_request_to_query [] request)
      ~action:"ListImagesInRecycleBin" ~service
      ~output_deserializer:list_images_in_recycle_bin_result_of_xml ~error_deserializer

  let request context (request : list_images_in_recycle_bin_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_images_in_recycle_bin_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListSnapshotsInRecycleBin = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : list_snapshots_in_recycle_bin_request) -> [])
      ~input_serializer:(fun (request : list_snapshots_in_recycle_bin_request) ->
        list_snapshots_in_recycle_bin_request_to_query [] request)
      ~action:"ListSnapshotsInRecycleBin" ~service
      ~output_deserializer:list_snapshots_in_recycle_bin_result_of_xml ~error_deserializer

  let request context (request : list_snapshots_in_recycle_bin_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_snapshots_in_recycle_bin_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListVolumesInRecycleBin = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : list_volumes_in_recycle_bin_request) -> [])
      ~input_serializer:(fun (request : list_volumes_in_recycle_bin_request) ->
        list_volumes_in_recycle_bin_request_to_query [] request)
      ~action:"ListVolumesInRecycleBin" ~service
      ~output_deserializer:list_volumes_in_recycle_bin_result_of_xml ~error_deserializer

  let request context (request : list_volumes_in_recycle_bin_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_volumes_in_recycle_bin_request) =
    Smaws_Lib.Direct.call context operation request
end

module LockSnapshot = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : lock_snapshot_request) -> [])
      ~input_serializer:(fun (request : lock_snapshot_request) ->
        lock_snapshot_request_to_query [] request)
      ~action:"LockSnapshot" ~service ~output_deserializer:lock_snapshot_result_of_xml
      ~error_deserializer

  let request context (request : lock_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : lock_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyAccountVpcEncryptionControl = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_account_vpc_encryption_control_request) -> [])
      ~input_serializer:(fun (request : modify_account_vpc_encryption_control_request) ->
        modify_account_vpc_encryption_control_request_to_query [] request)
      ~action:"ModifyAccountVpcEncryptionControl" ~service
      ~output_deserializer:modify_account_vpc_encryption_control_result_of_xml ~error_deserializer

  let request context (request : modify_account_vpc_encryption_control_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_account_vpc_encryption_control_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyAddressAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_address_attribute_request) -> [])
      ~input_serializer:(fun (request : modify_address_attribute_request) ->
        modify_address_attribute_request_to_query [] request)
      ~action:"ModifyAddressAttribute" ~service
      ~output_deserializer:modify_address_attribute_result_of_xml ~error_deserializer

  let request context (request : modify_address_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_address_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyAvailabilityZoneGroup = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_availability_zone_group_request) -> [])
      ~input_serializer:(fun (request : modify_availability_zone_group_request) ->
        modify_availability_zone_group_request_to_query [] request)
      ~action:"ModifyAvailabilityZoneGroup" ~service
      ~output_deserializer:modify_availability_zone_group_result_of_xml ~error_deserializer

  let request context (request : modify_availability_zone_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_availability_zone_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCapacityReservation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_capacity_reservation_request) -> [])
      ~input_serializer:(fun (request : modify_capacity_reservation_request) ->
        modify_capacity_reservation_request_to_query [] request)
      ~action:"ModifyCapacityReservation" ~service
      ~output_deserializer:modify_capacity_reservation_result_of_xml ~error_deserializer

  let request context (request : modify_capacity_reservation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_capacity_reservation_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCapacityReservationFleet = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_capacity_reservation_fleet_request) -> [])
      ~input_serializer:(fun (request : modify_capacity_reservation_fleet_request) ->
        modify_capacity_reservation_fleet_request_to_query [] request)
      ~action:"ModifyCapacityReservationFleet" ~service
      ~output_deserializer:modify_capacity_reservation_fleet_result_of_xml ~error_deserializer

  let request context (request : modify_capacity_reservation_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_capacity_reservation_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyClientVpnEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_client_vpn_endpoint_request) -> [])
      ~input_serializer:(fun (request : modify_client_vpn_endpoint_request) ->
        modify_client_vpn_endpoint_request_to_query [] request)
      ~action:"ModifyClientVpnEndpoint" ~service
      ~output_deserializer:modify_client_vpn_endpoint_result_of_xml ~error_deserializer

  let request context (request : modify_client_vpn_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_client_vpn_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDefaultCreditSpecification = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_default_credit_specification_request) -> [])
      ~input_serializer:(fun (request : modify_default_credit_specification_request) ->
        modify_default_credit_specification_request_to_query [] request)
      ~action:"ModifyDefaultCreditSpecification" ~service
      ~output_deserializer:modify_default_credit_specification_result_of_xml ~error_deserializer

  let request context (request : modify_default_credit_specification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_default_credit_specification_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyEbsDefaultKmsKeyId = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_ebs_default_kms_key_id_request) -> [])
      ~input_serializer:(fun (request : modify_ebs_default_kms_key_id_request) ->
        modify_ebs_default_kms_key_id_request_to_query [] request)
      ~action:"ModifyEbsDefaultKmsKeyId" ~service
      ~output_deserializer:modify_ebs_default_kms_key_id_result_of_xml ~error_deserializer

  let request context (request : modify_ebs_default_kms_key_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ebs_default_kms_key_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyFleet = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_fleet_request) -> [])
      ~input_serializer:(fun (request : modify_fleet_request) ->
        modify_fleet_request_to_query [] request)
      ~action:"ModifyFleet" ~service ~output_deserializer:modify_fleet_result_of_xml
      ~error_deserializer

  let request context (request : modify_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyFpgaImageAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_fpga_image_attribute_request) -> [])
      ~input_serializer:(fun (request : modify_fpga_image_attribute_request) ->
        modify_fpga_image_attribute_request_to_query [] request)
      ~action:"ModifyFpgaImageAttribute" ~service
      ~output_deserializer:modify_fpga_image_attribute_result_of_xml ~error_deserializer

  let request context (request : modify_fpga_image_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_fpga_image_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyHosts = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_hosts_request) -> [])
      ~input_serializer:(fun (request : modify_hosts_request) ->
        modify_hosts_request_to_query [] request)
      ~action:"ModifyHosts" ~service ~output_deserializer:modify_hosts_result_of_xml
      ~error_deserializer

  let request context (request : modify_hosts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_hosts_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIdFormat = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_id_format_request) -> [])
      ~input_serializer:(fun (request : modify_id_format_request) ->
        modify_id_format_request_to_query [] request)
      ~action:"ModifyIdFormat" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : modify_id_format_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_id_format_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIdentityIdFormat = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_identity_id_format_request) -> [])
      ~input_serializer:(fun (request : modify_identity_id_format_request) ->
        modify_identity_id_format_request_to_query [] request)
      ~action:"ModifyIdentityIdFormat" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : modify_identity_id_format_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_identity_id_format_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyImageAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_image_attribute_request) -> [])
      ~input_serializer:(fun (request : modify_image_attribute_request) ->
        modify_image_attribute_request_to_query [] request)
      ~action:"ModifyImageAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : modify_image_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_image_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_attribute_request) -> [])
      ~input_serializer:(fun (request : modify_instance_attribute_request) ->
        modify_instance_attribute_request_to_query [] request)
      ~action:"ModifyInstanceAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : modify_instance_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceCapacityReservationAttributes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_capacity_reservation_attributes_request) -> [])
      ~input_serializer:(fun (request : modify_instance_capacity_reservation_attributes_request) ->
        modify_instance_capacity_reservation_attributes_request_to_query [] request)
      ~action:"ModifyInstanceCapacityReservationAttributes" ~service
      ~output_deserializer:modify_instance_capacity_reservation_attributes_result_of_xml
      ~error_deserializer

  let request context (request : modify_instance_capacity_reservation_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : modify_instance_capacity_reservation_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceConnectEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_connect_endpoint_request) -> [])
      ~input_serializer:(fun (request : modify_instance_connect_endpoint_request) ->
        modify_instance_connect_endpoint_request_to_query [] request)
      ~action:"ModifyInstanceConnectEndpoint" ~service
      ~output_deserializer:modify_instance_connect_endpoint_result_of_xml ~error_deserializer

  let request context (request : modify_instance_connect_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_connect_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceCpuOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_cpu_options_request) -> [])
      ~input_serializer:(fun (request : modify_instance_cpu_options_request) ->
        modify_instance_cpu_options_request_to_query [] request)
      ~action:"ModifyInstanceCpuOptions" ~service
      ~output_deserializer:modify_instance_cpu_options_result_of_xml ~error_deserializer

  let request context (request : modify_instance_cpu_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_cpu_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceCreditSpecification = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_credit_specification_request) -> [])
      ~input_serializer:(fun (request : modify_instance_credit_specification_request) ->
        modify_instance_credit_specification_request_to_query [] request)
      ~action:"ModifyInstanceCreditSpecification" ~service
      ~output_deserializer:modify_instance_credit_specification_result_of_xml ~error_deserializer

  let request context (request : modify_instance_credit_specification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_credit_specification_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceEventStartTime = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_event_start_time_request) -> [])
      ~input_serializer:(fun (request : modify_instance_event_start_time_request) ->
        modify_instance_event_start_time_request_to_query [] request)
      ~action:"ModifyInstanceEventStartTime" ~service
      ~output_deserializer:modify_instance_event_start_time_result_of_xml ~error_deserializer

  let request context (request : modify_instance_event_start_time_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_event_start_time_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceEventWindow = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_event_window_request) -> [])
      ~input_serializer:(fun (request : modify_instance_event_window_request) ->
        modify_instance_event_window_request_to_query [] request)
      ~action:"ModifyInstanceEventWindow" ~service
      ~output_deserializer:modify_instance_event_window_result_of_xml ~error_deserializer

  let request context (request : modify_instance_event_window_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_event_window_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceMaintenanceOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_maintenance_options_request) -> [])
      ~input_serializer:(fun (request : modify_instance_maintenance_options_request) ->
        modify_instance_maintenance_options_request_to_query [] request)
      ~action:"ModifyInstanceMaintenanceOptions" ~service
      ~output_deserializer:modify_instance_maintenance_options_result_of_xml ~error_deserializer

  let request context (request : modify_instance_maintenance_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_maintenance_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceMetadataDefaults = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_metadata_defaults_request) -> [])
      ~input_serializer:(fun (request : modify_instance_metadata_defaults_request) ->
        modify_instance_metadata_defaults_request_to_query [] request)
      ~action:"ModifyInstanceMetadataDefaults" ~service
      ~output_deserializer:modify_instance_metadata_defaults_result_of_xml ~error_deserializer

  let request context (request : modify_instance_metadata_defaults_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_metadata_defaults_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceMetadataOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_metadata_options_request) -> [])
      ~input_serializer:(fun (request : modify_instance_metadata_options_request) ->
        modify_instance_metadata_options_request_to_query [] request)
      ~action:"ModifyInstanceMetadataOptions" ~service
      ~output_deserializer:modify_instance_metadata_options_result_of_xml ~error_deserializer

  let request context (request : modify_instance_metadata_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_metadata_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstanceNetworkPerformanceOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_network_performance_request) -> [])
      ~input_serializer:(fun (request : modify_instance_network_performance_request) ->
        modify_instance_network_performance_request_to_query [] request)
      ~action:"ModifyInstanceNetworkPerformanceOptions" ~service
      ~output_deserializer:modify_instance_network_performance_result_of_xml ~error_deserializer

  let request context (request : modify_instance_network_performance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_network_performance_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyInstancePlacement = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_instance_placement_request) -> [])
      ~input_serializer:(fun (request : modify_instance_placement_request) ->
        modify_instance_placement_request_to_query [] request)
      ~action:"ModifyInstancePlacement" ~service
      ~output_deserializer:modify_instance_placement_result_of_xml ~error_deserializer

  let request context (request : modify_instance_placement_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_instance_placement_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIpam = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_ipam_request) -> [])
      ~input_serializer:(fun (request : modify_ipam_request) ->
        modify_ipam_request_to_query [] request)
      ~action:"ModifyIpam" ~service ~output_deserializer:modify_ipam_result_of_xml
      ~error_deserializer

  let request context (request : modify_ipam_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ipam_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIpamPolicyAllocationRules = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_ipam_policy_allocation_rules_request) -> [])
      ~input_serializer:(fun (request : modify_ipam_policy_allocation_rules_request) ->
        modify_ipam_policy_allocation_rules_request_to_query [] request)
      ~action:"ModifyIpamPolicyAllocationRules" ~service
      ~output_deserializer:modify_ipam_policy_allocation_rules_result_of_xml ~error_deserializer

  let request context (request : modify_ipam_policy_allocation_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ipam_policy_allocation_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIpamPool = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_ipam_pool_request) -> [])
      ~input_serializer:(fun (request : modify_ipam_pool_request) ->
        modify_ipam_pool_request_to_query [] request)
      ~action:"ModifyIpamPool" ~service ~output_deserializer:modify_ipam_pool_result_of_xml
      ~error_deserializer

  let request context (request : modify_ipam_pool_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ipam_pool_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIpamPoolAllocation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_ipam_pool_allocation_request) -> [])
      ~input_serializer:(fun (request : modify_ipam_pool_allocation_request) ->
        modify_ipam_pool_allocation_request_to_query [] request)
      ~action:"ModifyIpamPoolAllocation" ~service
      ~output_deserializer:modify_ipam_pool_allocation_result_of_xml ~error_deserializer

  let request context (request : modify_ipam_pool_allocation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ipam_pool_allocation_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIpamPrefixListResolver = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_ipam_prefix_list_resolver_request) -> [])
      ~input_serializer:(fun (request : modify_ipam_prefix_list_resolver_request) ->
        modify_ipam_prefix_list_resolver_request_to_query [] request)
      ~action:"ModifyIpamPrefixListResolver" ~service
      ~output_deserializer:modify_ipam_prefix_list_resolver_result_of_xml ~error_deserializer

  let request context (request : modify_ipam_prefix_list_resolver_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ipam_prefix_list_resolver_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIpamPrefixListResolverTarget = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_ipam_prefix_list_resolver_target_request) -> [])
      ~input_serializer:(fun (request : modify_ipam_prefix_list_resolver_target_request) ->
        modify_ipam_prefix_list_resolver_target_request_to_query [] request)
      ~action:"ModifyIpamPrefixListResolverTarget" ~service
      ~output_deserializer:modify_ipam_prefix_list_resolver_target_result_of_xml ~error_deserializer

  let request context (request : modify_ipam_prefix_list_resolver_target_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ipam_prefix_list_resolver_target_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIpamResourceCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_ipam_resource_cidr_request) -> [])
      ~input_serializer:(fun (request : modify_ipam_resource_cidr_request) ->
        modify_ipam_resource_cidr_request_to_query [] request)
      ~action:"ModifyIpamResourceCidr" ~service
      ~output_deserializer:modify_ipam_resource_cidr_result_of_xml ~error_deserializer

  let request context (request : modify_ipam_resource_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ipam_resource_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIpamResourceDiscovery = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_ipam_resource_discovery_request) -> [])
      ~input_serializer:(fun (request : modify_ipam_resource_discovery_request) ->
        modify_ipam_resource_discovery_request_to_query [] request)
      ~action:"ModifyIpamResourceDiscovery" ~service
      ~output_deserializer:modify_ipam_resource_discovery_result_of_xml ~error_deserializer

  let request context (request : modify_ipam_resource_discovery_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ipam_resource_discovery_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyIpamScope = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_ipam_scope_request) -> [])
      ~input_serializer:(fun (request : modify_ipam_scope_request) ->
        modify_ipam_scope_request_to_query [] request)
      ~action:"ModifyIpamScope" ~service ~output_deserializer:modify_ipam_scope_result_of_xml
      ~error_deserializer

  let request context (request : modify_ipam_scope_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_ipam_scope_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyLaunchTemplate = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_launch_template_request) -> [])
      ~input_serializer:(fun (request : modify_launch_template_request) ->
        modify_launch_template_request_to_query [] request)
      ~action:"ModifyLaunchTemplate" ~service
      ~output_deserializer:modify_launch_template_result_of_xml ~error_deserializer

  let request context (request : modify_launch_template_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_launch_template_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyLocalGatewayRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_local_gateway_route_request) -> [])
      ~input_serializer:(fun (request : modify_local_gateway_route_request) ->
        modify_local_gateway_route_request_to_query [] request)
      ~action:"ModifyLocalGatewayRoute" ~service
      ~output_deserializer:modify_local_gateway_route_result_of_xml ~error_deserializer

  let request context (request : modify_local_gateway_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_local_gateway_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyManagedPrefixList = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_managed_prefix_list_request) -> [])
      ~input_serializer:(fun (request : modify_managed_prefix_list_request) ->
        modify_managed_prefix_list_request_to_query [] request)
      ~action:"ModifyManagedPrefixList" ~service
      ~output_deserializer:modify_managed_prefix_list_result_of_xml ~error_deserializer

  let request context (request : modify_managed_prefix_list_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_managed_prefix_list_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyManagedResourceVisibility = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_managed_resource_visibility_request) -> [])
      ~input_serializer:(fun (request : modify_managed_resource_visibility_request) ->
        modify_managed_resource_visibility_request_to_query [] request)
      ~action:"ModifyManagedResourceVisibility" ~service
      ~output_deserializer:modify_managed_resource_visibility_result_of_xml ~error_deserializer

  let request context (request : modify_managed_resource_visibility_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_managed_resource_visibility_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyNetworkInterfaceAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_network_interface_attribute_request) -> [])
      ~input_serializer:(fun (request : modify_network_interface_attribute_request) ->
        modify_network_interface_attribute_request_to_query [] request)
      ~action:"ModifyNetworkInterfaceAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : modify_network_interface_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_network_interface_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyPrivateDnsNameOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_private_dns_name_options_request) -> [])
      ~input_serializer:(fun (request : modify_private_dns_name_options_request) ->
        modify_private_dns_name_options_request_to_query [] request)
      ~action:"ModifyPrivateDnsNameOptions" ~service
      ~output_deserializer:modify_private_dns_name_options_result_of_xml ~error_deserializer

  let request context (request : modify_private_dns_name_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_private_dns_name_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyPublicIpDnsNameOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_public_ip_dns_name_options_request) -> [])
      ~input_serializer:(fun (request : modify_public_ip_dns_name_options_request) ->
        modify_public_ip_dns_name_options_request_to_query [] request)
      ~action:"ModifyPublicIpDnsNameOptions" ~service
      ~output_deserializer:modify_public_ip_dns_name_options_result_of_xml ~error_deserializer

  let request context (request : modify_public_ip_dns_name_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_public_ip_dns_name_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyReservedInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_reserved_instances_request) -> [])
      ~input_serializer:(fun (request : modify_reserved_instances_request) ->
        modify_reserved_instances_request_to_query [] request)
      ~action:"ModifyReservedInstances" ~service
      ~output_deserializer:modify_reserved_instances_result_of_xml ~error_deserializer

  let request context (request : modify_reserved_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_reserved_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyRouteServer = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_route_server_request) -> [])
      ~input_serializer:(fun (request : modify_route_server_request) ->
        modify_route_server_request_to_query [] request)
      ~action:"ModifyRouteServer" ~service ~output_deserializer:modify_route_server_result_of_xml
      ~error_deserializer

  let request context (request : modify_route_server_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_route_server_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifySecurityGroupRules = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_security_group_rules_request) -> [])
      ~input_serializer:(fun (request : modify_security_group_rules_request) ->
        modify_security_group_rules_request_to_query [] request)
      ~action:"ModifySecurityGroupRules" ~service
      ~output_deserializer:modify_security_group_rules_result_of_xml ~error_deserializer

  let request context (request : modify_security_group_rules_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_security_group_rules_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifySnapshotAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_snapshot_attribute_request) -> [])
      ~input_serializer:(fun (request : modify_snapshot_attribute_request) ->
        modify_snapshot_attribute_request_to_query [] request)
      ~action:"ModifySnapshotAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : modify_snapshot_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_snapshot_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifySnapshotTier = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_snapshot_tier_request) -> [])
      ~input_serializer:(fun (request : modify_snapshot_tier_request) ->
        modify_snapshot_tier_request_to_query [] request)
      ~action:"ModifySnapshotTier" ~service ~output_deserializer:modify_snapshot_tier_result_of_xml
      ~error_deserializer

  let request context (request : modify_snapshot_tier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_snapshot_tier_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifySpotFleetRequest = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_spot_fleet_request_request) -> [])
      ~input_serializer:(fun (request : modify_spot_fleet_request_request) ->
        modify_spot_fleet_request_request_to_query [] request)
      ~action:"ModifySpotFleetRequest" ~service
      ~output_deserializer:modify_spot_fleet_request_response_of_xml ~error_deserializer

  let request context (request : modify_spot_fleet_request_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_spot_fleet_request_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifySubnetAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_subnet_attribute_request) -> [])
      ~input_serializer:(fun (request : modify_subnet_attribute_request) ->
        modify_subnet_attribute_request_to_query [] request)
      ~action:"ModifySubnetAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : modify_subnet_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_subnet_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTrafficMirrorFilterNetworkServices = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_traffic_mirror_filter_network_services_request) -> [])
      ~input_serializer:(fun (request : modify_traffic_mirror_filter_network_services_request) ->
        modify_traffic_mirror_filter_network_services_request_to_query [] request)
      ~action:"ModifyTrafficMirrorFilterNetworkServices" ~service
      ~output_deserializer:modify_traffic_mirror_filter_network_services_result_of_xml
      ~error_deserializer

  let request context (request : modify_traffic_mirror_filter_network_services_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : modify_traffic_mirror_filter_network_services_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTrafficMirrorFilterRule = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_traffic_mirror_filter_rule_request) -> [])
      ~input_serializer:(fun (request : modify_traffic_mirror_filter_rule_request) ->
        modify_traffic_mirror_filter_rule_request_to_query [] request)
      ~action:"ModifyTrafficMirrorFilterRule" ~service
      ~output_deserializer:modify_traffic_mirror_filter_rule_result_of_xml ~error_deserializer

  let request context (request : modify_traffic_mirror_filter_rule_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_traffic_mirror_filter_rule_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTrafficMirrorSession = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_traffic_mirror_session_request) -> [])
      ~input_serializer:(fun (request : modify_traffic_mirror_session_request) ->
        modify_traffic_mirror_session_request_to_query [] request)
      ~action:"ModifyTrafficMirrorSession" ~service
      ~output_deserializer:modify_traffic_mirror_session_result_of_xml ~error_deserializer

  let request context (request : modify_traffic_mirror_session_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_traffic_mirror_session_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTransitGateway = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_transit_gateway_request) -> [])
      ~input_serializer:(fun (request : modify_transit_gateway_request) ->
        modify_transit_gateway_request_to_query [] request)
      ~action:"ModifyTransitGateway" ~service
      ~output_deserializer:modify_transit_gateway_result_of_xml ~error_deserializer

  let request context (request : modify_transit_gateway_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_transit_gateway_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTransitGatewayMeteringPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_transit_gateway_metering_policy_request) -> [])
      ~input_serializer:(fun (request : modify_transit_gateway_metering_policy_request) ->
        modify_transit_gateway_metering_policy_request_to_query [] request)
      ~action:"ModifyTransitGatewayMeteringPolicy" ~service
      ~output_deserializer:modify_transit_gateway_metering_policy_result_of_xml ~error_deserializer

  let request context (request : modify_transit_gateway_metering_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_transit_gateway_metering_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTransitGatewayPrefixListReference = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_transit_gateway_prefix_list_reference_request) -> [])
      ~input_serializer:(fun (request : modify_transit_gateway_prefix_list_reference_request) ->
        modify_transit_gateway_prefix_list_reference_request_to_query [] request)
      ~action:"ModifyTransitGatewayPrefixListReference" ~service
      ~output_deserializer:modify_transit_gateway_prefix_list_reference_result_of_xml
      ~error_deserializer

  let request context (request : modify_transit_gateway_prefix_list_reference_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_transit_gateway_prefix_list_reference_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTransitGatewayVpcAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_transit_gateway_vpc_attachment_request) -> [])
      ~input_serializer:(fun (request : modify_transit_gateway_vpc_attachment_request) ->
        modify_transit_gateway_vpc_attachment_request_to_query [] request)
      ~action:"ModifyTransitGatewayVpcAttachment" ~service
      ~output_deserializer:modify_transit_gateway_vpc_attachment_result_of_xml ~error_deserializer

  let request context (request : modify_transit_gateway_vpc_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_transit_gateway_vpc_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVerifiedAccessEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_verified_access_endpoint_request) -> [])
      ~input_serializer:(fun (request : modify_verified_access_endpoint_request) ->
        modify_verified_access_endpoint_request_to_query [] request)
      ~action:"ModifyVerifiedAccessEndpoint" ~service
      ~output_deserializer:modify_verified_access_endpoint_result_of_xml ~error_deserializer

  let request context (request : modify_verified_access_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_verified_access_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVerifiedAccessEndpointPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_verified_access_endpoint_policy_request) -> [])
      ~input_serializer:(fun (request : modify_verified_access_endpoint_policy_request) ->
        modify_verified_access_endpoint_policy_request_to_query [] request)
      ~action:"ModifyVerifiedAccessEndpointPolicy" ~service
      ~output_deserializer:modify_verified_access_endpoint_policy_result_of_xml ~error_deserializer

  let request context (request : modify_verified_access_endpoint_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_verified_access_endpoint_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVerifiedAccessGroup = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_verified_access_group_request) -> [])
      ~input_serializer:(fun (request : modify_verified_access_group_request) ->
        modify_verified_access_group_request_to_query [] request)
      ~action:"ModifyVerifiedAccessGroup" ~service
      ~output_deserializer:modify_verified_access_group_result_of_xml ~error_deserializer

  let request context (request : modify_verified_access_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_verified_access_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVerifiedAccessGroupPolicy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_verified_access_group_policy_request) -> [])
      ~input_serializer:(fun (request : modify_verified_access_group_policy_request) ->
        modify_verified_access_group_policy_request_to_query [] request)
      ~action:"ModifyVerifiedAccessGroupPolicy" ~service
      ~output_deserializer:modify_verified_access_group_policy_result_of_xml ~error_deserializer

  let request context (request : modify_verified_access_group_policy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_verified_access_group_policy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVerifiedAccessInstance = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_verified_access_instance_request) -> [])
      ~input_serializer:(fun (request : modify_verified_access_instance_request) ->
        modify_verified_access_instance_request_to_query [] request)
      ~action:"ModifyVerifiedAccessInstance" ~service
      ~output_deserializer:modify_verified_access_instance_result_of_xml ~error_deserializer

  let request context (request : modify_verified_access_instance_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_verified_access_instance_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVerifiedAccessInstanceLoggingConfiguration = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_verified_access_instance_logging_configuration_request) ->
        [])
      ~input_serializer:(fun
          (request : modify_verified_access_instance_logging_configuration_request) ->
        modify_verified_access_instance_logging_configuration_request_to_query [] request)
      ~action:"ModifyVerifiedAccessInstanceLoggingConfiguration" ~service
      ~output_deserializer:modify_verified_access_instance_logging_configuration_result_of_xml
      ~error_deserializer

  let request context (request : modify_verified_access_instance_logging_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : modify_verified_access_instance_logging_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVerifiedAccessTrustProvider = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_verified_access_trust_provider_request) -> [])
      ~input_serializer:(fun (request : modify_verified_access_trust_provider_request) ->
        modify_verified_access_trust_provider_request_to_query [] request)
      ~action:"ModifyVerifiedAccessTrustProvider" ~service
      ~output_deserializer:modify_verified_access_trust_provider_result_of_xml ~error_deserializer

  let request context (request : modify_verified_access_trust_provider_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_verified_access_trust_provider_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVolume = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_volume_request) -> [])
      ~input_serializer:(fun (request : modify_volume_request) ->
        modify_volume_request_to_query [] request)
      ~action:"ModifyVolume" ~service ~output_deserializer:modify_volume_result_of_xml
      ~error_deserializer

  let request context (request : modify_volume_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_volume_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVolumeAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_volume_attribute_request) -> [])
      ~input_serializer:(fun (request : modify_volume_attribute_request) ->
        modify_volume_attribute_request_to_query [] request)
      ~action:"ModifyVolumeAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : modify_volume_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_volume_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_attribute_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_attribute_request) ->
        modify_vpc_attribute_request_to_query [] request)
      ~action:"ModifyVpcAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : modify_vpc_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcBlockPublicAccessExclusion = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_block_public_access_exclusion_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_block_public_access_exclusion_request) ->
        modify_vpc_block_public_access_exclusion_request_to_query [] request)
      ~action:"ModifyVpcBlockPublicAccessExclusion" ~service
      ~output_deserializer:modify_vpc_block_public_access_exclusion_result_of_xml
      ~error_deserializer

  let request context (request : modify_vpc_block_public_access_exclusion_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_block_public_access_exclusion_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcBlockPublicAccessOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_block_public_access_options_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_block_public_access_options_request) ->
        modify_vpc_block_public_access_options_request_to_query [] request)
      ~action:"ModifyVpcBlockPublicAccessOptions" ~service
      ~output_deserializer:modify_vpc_block_public_access_options_result_of_xml ~error_deserializer

  let request context (request : modify_vpc_block_public_access_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_block_public_access_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcEncryptionControl = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_encryption_control_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_encryption_control_request) ->
        modify_vpc_encryption_control_request_to_query [] request)
      ~action:"ModifyVpcEncryptionControl" ~service
      ~output_deserializer:modify_vpc_encryption_control_result_of_xml ~error_deserializer

  let request context (request : modify_vpc_encryption_control_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_encryption_control_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcEndpoint = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_endpoint_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_endpoint_request) ->
        modify_vpc_endpoint_request_to_query [] request)
      ~action:"ModifyVpcEndpoint" ~service ~output_deserializer:modify_vpc_endpoint_result_of_xml
      ~error_deserializer

  let request context (request : modify_vpc_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcEndpointConnectionNotification = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_endpoint_connection_notification_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_endpoint_connection_notification_request) ->
        modify_vpc_endpoint_connection_notification_request_to_query [] request)
      ~action:"ModifyVpcEndpointConnectionNotification" ~service
      ~output_deserializer:modify_vpc_endpoint_connection_notification_result_of_xml
      ~error_deserializer

  let request context (request : modify_vpc_endpoint_connection_notification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_endpoint_connection_notification_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcEndpointPayerResponsibility = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_endpoint_payer_responsibility_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_endpoint_payer_responsibility_request) ->
        modify_vpc_endpoint_payer_responsibility_request_to_query [] request)
      ~action:"ModifyVpcEndpointPayerResponsibility" ~service
      ~output_deserializer:modify_vpc_endpoint_payer_responsibility_result_of_xml
      ~error_deserializer

  let request context (request : modify_vpc_endpoint_payer_responsibility_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_endpoint_payer_responsibility_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcEndpointServiceConfiguration = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_endpoint_service_configuration_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_endpoint_service_configuration_request) ->
        modify_vpc_endpoint_service_configuration_request_to_query [] request)
      ~action:"ModifyVpcEndpointServiceConfiguration" ~service
      ~output_deserializer:modify_vpc_endpoint_service_configuration_result_of_xml
      ~error_deserializer

  let request context (request : modify_vpc_endpoint_service_configuration_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_endpoint_service_configuration_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcEndpointServicePayerResponsibility = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_endpoint_service_payer_responsibility_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_endpoint_service_payer_responsibility_request) ->
        modify_vpc_endpoint_service_payer_responsibility_request_to_query [] request)
      ~action:"ModifyVpcEndpointServicePayerResponsibility" ~service
      ~output_deserializer:modify_vpc_endpoint_service_payer_responsibility_result_of_xml
      ~error_deserializer

  let request context (request : modify_vpc_endpoint_service_payer_responsibility_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : modify_vpc_endpoint_service_payer_responsibility_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcEndpointServicePermissions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_endpoint_service_permissions_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_endpoint_service_permissions_request) ->
        modify_vpc_endpoint_service_permissions_request_to_query [] request)
      ~action:"ModifyVpcEndpointServicePermissions" ~service
      ~output_deserializer:modify_vpc_endpoint_service_permissions_result_of_xml ~error_deserializer

  let request context (request : modify_vpc_endpoint_service_permissions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_endpoint_service_permissions_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcPeeringConnectionOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_peering_connection_options_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_peering_connection_options_request) ->
        modify_vpc_peering_connection_options_request_to_query [] request)
      ~action:"ModifyVpcPeeringConnectionOptions" ~service
      ~output_deserializer:modify_vpc_peering_connection_options_result_of_xml ~error_deserializer

  let request context (request : modify_vpc_peering_connection_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_peering_connection_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpcTenancy = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpc_tenancy_request) -> [])
      ~input_serializer:(fun (request : modify_vpc_tenancy_request) ->
        modify_vpc_tenancy_request_to_query [] request)
      ~action:"ModifyVpcTenancy" ~service ~output_deserializer:modify_vpc_tenancy_result_of_xml
      ~error_deserializer

  let request context (request : modify_vpc_tenancy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpc_tenancy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpnConnection = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpn_connection_request) -> [])
      ~input_serializer:(fun (request : modify_vpn_connection_request) ->
        modify_vpn_connection_request_to_query [] request)
      ~action:"ModifyVpnConnection" ~service
      ~output_deserializer:modify_vpn_connection_result_of_xml ~error_deserializer

  let request context (request : modify_vpn_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpn_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpnConnectionOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpn_connection_options_request) -> [])
      ~input_serializer:(fun (request : modify_vpn_connection_options_request) ->
        modify_vpn_connection_options_request_to_query [] request)
      ~action:"ModifyVpnConnectionOptions" ~service
      ~output_deserializer:modify_vpn_connection_options_result_of_xml ~error_deserializer

  let request context (request : modify_vpn_connection_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpn_connection_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpnTunnelCertificate = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpn_tunnel_certificate_request) -> [])
      ~input_serializer:(fun (request : modify_vpn_tunnel_certificate_request) ->
        modify_vpn_tunnel_certificate_request_to_query [] request)
      ~action:"ModifyVpnTunnelCertificate" ~service
      ~output_deserializer:modify_vpn_tunnel_certificate_result_of_xml ~error_deserializer

  let request context (request : modify_vpn_tunnel_certificate_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpn_tunnel_certificate_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyVpnTunnelOptions = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : modify_vpn_tunnel_options_request) -> [])
      ~input_serializer:(fun (request : modify_vpn_tunnel_options_request) ->
        modify_vpn_tunnel_options_request_to_query [] request)
      ~action:"ModifyVpnTunnelOptions" ~service
      ~output_deserializer:modify_vpn_tunnel_options_result_of_xml ~error_deserializer

  let request context (request : modify_vpn_tunnel_options_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_vpn_tunnel_options_request) =
    Smaws_Lib.Direct.call context operation request
end

module MonitorInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : monitor_instances_request) -> [])
      ~input_serializer:(fun (request : monitor_instances_request) ->
        monitor_instances_request_to_query [] request)
      ~action:"MonitorInstances" ~service ~output_deserializer:monitor_instances_result_of_xml
      ~error_deserializer

  let request context (request : monitor_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : monitor_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module MoveAddressToVpc = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : move_address_to_vpc_request) -> [])
      ~input_serializer:(fun (request : move_address_to_vpc_request) ->
        move_address_to_vpc_request_to_query [] request)
      ~action:"MoveAddressToVpc" ~service ~output_deserializer:move_address_to_vpc_result_of_xml
      ~error_deserializer

  let request context (request : move_address_to_vpc_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : move_address_to_vpc_request) =
    Smaws_Lib.Direct.call context operation request
end

module MoveByoipCidrToIpam = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : move_byoip_cidr_to_ipam_request) -> [])
      ~input_serializer:(fun (request : move_byoip_cidr_to_ipam_request) ->
        move_byoip_cidr_to_ipam_request_to_query [] request)
      ~action:"MoveByoipCidrToIpam" ~service
      ~output_deserializer:move_byoip_cidr_to_ipam_result_of_xml ~error_deserializer

  let request context (request : move_byoip_cidr_to_ipam_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : move_byoip_cidr_to_ipam_request) =
    Smaws_Lib.Direct.call context operation request
end

module MoveCapacityReservationInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : move_capacity_reservation_instances_request) -> [])
      ~input_serializer:(fun (request : move_capacity_reservation_instances_request) ->
        move_capacity_reservation_instances_request_to_query [] request)
      ~action:"MoveCapacityReservationInstances" ~service
      ~output_deserializer:move_capacity_reservation_instances_result_of_xml ~error_deserializer

  let request context (request : move_capacity_reservation_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : move_capacity_reservation_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module ProvisionByoipCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : provision_byoip_cidr_request) -> [])
      ~input_serializer:(fun (request : provision_byoip_cidr_request) ->
        provision_byoip_cidr_request_to_query [] request)
      ~action:"ProvisionByoipCidr" ~service ~output_deserializer:provision_byoip_cidr_result_of_xml
      ~error_deserializer

  let request context (request : provision_byoip_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : provision_byoip_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module ProvisionIpamByoasn = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : provision_ipam_byoasn_request) -> [])
      ~input_serializer:(fun (request : provision_ipam_byoasn_request) ->
        provision_ipam_byoasn_request_to_query [] request)
      ~action:"ProvisionIpamByoasn" ~service
      ~output_deserializer:provision_ipam_byoasn_result_of_xml ~error_deserializer

  let request context (request : provision_ipam_byoasn_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : provision_ipam_byoasn_request) =
    Smaws_Lib.Direct.call context operation request
end

module ProvisionIpamPoolCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : provision_ipam_pool_cidr_request) -> [])
      ~input_serializer:(fun (request : provision_ipam_pool_cidr_request) ->
        provision_ipam_pool_cidr_request_to_query [] request)
      ~action:"ProvisionIpamPoolCidr" ~service
      ~output_deserializer:provision_ipam_pool_cidr_result_of_xml ~error_deserializer

  let request context (request : provision_ipam_pool_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : provision_ipam_pool_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module ProvisionPublicIpv4PoolCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : provision_public_ipv4_pool_cidr_request) -> [])
      ~input_serializer:(fun (request : provision_public_ipv4_pool_cidr_request) ->
        provision_public_ipv4_pool_cidr_request_to_query [] request)
      ~action:"ProvisionPublicIpv4PoolCidr" ~service
      ~output_deserializer:provision_public_ipv4_pool_cidr_result_of_xml ~error_deserializer

  let request context (request : provision_public_ipv4_pool_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : provision_public_ipv4_pool_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end

module PurchaseCapacityBlock = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : purchase_capacity_block_request) -> [])
      ~input_serializer:(fun (request : purchase_capacity_block_request) ->
        purchase_capacity_block_request_to_query [] request)
      ~action:"PurchaseCapacityBlock" ~service
      ~output_deserializer:purchase_capacity_block_result_of_xml ~error_deserializer

  let request context (request : purchase_capacity_block_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : purchase_capacity_block_request) =
    Smaws_Lib.Direct.call context operation request
end

module PurchaseCapacityBlockExtension = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : purchase_capacity_block_extension_request) -> [])
      ~input_serializer:(fun (request : purchase_capacity_block_extension_request) ->
        purchase_capacity_block_extension_request_to_query [] request)
      ~action:"PurchaseCapacityBlockExtension" ~service
      ~output_deserializer:purchase_capacity_block_extension_result_of_xml ~error_deserializer

  let request context (request : purchase_capacity_block_extension_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : purchase_capacity_block_extension_request) =
    Smaws_Lib.Direct.call context operation request
end

module PurchaseHostReservation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : purchase_host_reservation_request) -> [])
      ~input_serializer:(fun (request : purchase_host_reservation_request) ->
        purchase_host_reservation_request_to_query [] request)
      ~action:"PurchaseHostReservation" ~service
      ~output_deserializer:purchase_host_reservation_result_of_xml ~error_deserializer

  let request context (request : purchase_host_reservation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : purchase_host_reservation_request) =
    Smaws_Lib.Direct.call context operation request
end

module PurchaseReservedInstancesOffering = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : purchase_reserved_instances_offering_request) -> [])
      ~input_serializer:(fun (request : purchase_reserved_instances_offering_request) ->
        purchase_reserved_instances_offering_request_to_query [] request)
      ~action:"PurchaseReservedInstancesOffering" ~service
      ~output_deserializer:purchase_reserved_instances_offering_result_of_xml ~error_deserializer

  let request context (request : purchase_reserved_instances_offering_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : purchase_reserved_instances_offering_request) =
    Smaws_Lib.Direct.call context operation request
end

module PurchaseScheduledInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : purchase_scheduled_instances_request) -> [])
      ~input_serializer:(fun (request : purchase_scheduled_instances_request) ->
        purchase_scheduled_instances_request_to_query [] request)
      ~action:"PurchaseScheduledInstances" ~service
      ~output_deserializer:purchase_scheduled_instances_result_of_xml ~error_deserializer

  let request context (request : purchase_scheduled_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : purchase_scheduled_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module RebootInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reboot_instances_request) -> [])
      ~input_serializer:(fun (request : reboot_instances_request) ->
        reboot_instances_request_to_query [] request)
      ~action:"RebootInstances" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : reboot_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterImage = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : register_image_request) -> [])
      ~input_serializer:(fun (request : register_image_request) ->
        register_image_request_to_query [] request)
      ~action:"RegisterImage" ~service ~output_deserializer:register_image_result_of_xml
      ~error_deserializer

  let request context (request : register_image_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_image_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterInstanceEventNotificationAttributes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : register_instance_event_notification_attributes_request) -> [])
      ~input_serializer:(fun (request : register_instance_event_notification_attributes_request) ->
        register_instance_event_notification_attributes_request_to_query [] request)
      ~action:"RegisterInstanceEventNotificationAttributes" ~service
      ~output_deserializer:register_instance_event_notification_attributes_result_of_xml
      ~error_deserializer

  let request context (request : register_instance_event_notification_attributes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : register_instance_event_notification_attributes_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterTransitGatewayMulticastGroupMembers = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : register_transit_gateway_multicast_group_members_request) -> [])
      ~input_serializer:(fun (request : register_transit_gateway_multicast_group_members_request) ->
        register_transit_gateway_multicast_group_members_request_to_query [] request)
      ~action:"RegisterTransitGatewayMulticastGroupMembers" ~service
      ~output_deserializer:register_transit_gateway_multicast_group_members_result_of_xml
      ~error_deserializer

  let request context (request : register_transit_gateway_multicast_group_members_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : register_transit_gateway_multicast_group_members_request) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterTransitGatewayMulticastGroupSources = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : register_transit_gateway_multicast_group_sources_request) -> [])
      ~input_serializer:(fun (request : register_transit_gateway_multicast_group_sources_request) ->
        register_transit_gateway_multicast_group_sources_request_to_query [] request)
      ~action:"RegisterTransitGatewayMulticastGroupSources" ~service
      ~output_deserializer:register_transit_gateway_multicast_group_sources_result_of_xml
      ~error_deserializer

  let request context (request : register_transit_gateway_multicast_group_sources_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : register_transit_gateway_multicast_group_sources_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectCapacityReservationBillingOwnership = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reject_capacity_reservation_billing_ownership_request) -> [])
      ~input_serializer:(fun (request : reject_capacity_reservation_billing_ownership_request) ->
        reject_capacity_reservation_billing_ownership_request_to_query [] request)
      ~action:"RejectCapacityReservationBillingOwnership" ~service
      ~output_deserializer:reject_capacity_reservation_billing_ownership_result_of_xml
      ~error_deserializer

  let request context (request : reject_capacity_reservation_billing_ownership_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : reject_capacity_reservation_billing_ownership_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectTransitGatewayClientVpnAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reject_transit_gateway_client_vpn_attachment_request) -> [])
      ~input_serializer:(fun (request : reject_transit_gateway_client_vpn_attachment_request) ->
        reject_transit_gateway_client_vpn_attachment_request_to_query [] request)
      ~action:"RejectTransitGatewayClientVpnAttachment" ~service
      ~output_deserializer:reject_transit_gateway_client_vpn_attachment_result_of_xml
      ~error_deserializer

  let request context (request : reject_transit_gateway_client_vpn_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_transit_gateway_client_vpn_attachment_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module RejectTransitGatewayMulticastDomainAssociations = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reject_transit_gateway_multicast_domain_associations_request) ->
        [])
      ~input_serializer:(fun
          (request : reject_transit_gateway_multicast_domain_associations_request) ->
        reject_transit_gateway_multicast_domain_associations_request_to_query [] request)
      ~action:"RejectTransitGatewayMulticastDomainAssociations" ~service
      ~output_deserializer:reject_transit_gateway_multicast_domain_associations_result_of_xml
      ~error_deserializer

  let request context (request : reject_transit_gateway_multicast_domain_associations_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : reject_transit_gateway_multicast_domain_associations_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectTransitGatewayPeeringAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reject_transit_gateway_peering_attachment_request) -> [])
      ~input_serializer:(fun (request : reject_transit_gateway_peering_attachment_request) ->
        reject_transit_gateway_peering_attachment_request_to_query [] request)
      ~action:"RejectTransitGatewayPeeringAttachment" ~service
      ~output_deserializer:reject_transit_gateway_peering_attachment_result_of_xml
      ~error_deserializer

  let request context (request : reject_transit_gateway_peering_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_transit_gateway_peering_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectTransitGatewayVpcAttachment = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reject_transit_gateway_vpc_attachment_request) -> [])
      ~input_serializer:(fun (request : reject_transit_gateway_vpc_attachment_request) ->
        reject_transit_gateway_vpc_attachment_request_to_query [] request)
      ~action:"RejectTransitGatewayVpcAttachment" ~service
      ~output_deserializer:reject_transit_gateway_vpc_attachment_result_of_xml ~error_deserializer

  let request context (request : reject_transit_gateway_vpc_attachment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_transit_gateway_vpc_attachment_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectVpcEndpointConnections = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reject_vpc_endpoint_connections_request) -> [])
      ~input_serializer:(fun (request : reject_vpc_endpoint_connections_request) ->
        reject_vpc_endpoint_connections_request_to_query [] request)
      ~action:"RejectVpcEndpointConnections" ~service
      ~output_deserializer:reject_vpc_endpoint_connections_result_of_xml ~error_deserializer

  let request context (request : reject_vpc_endpoint_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_vpc_endpoint_connections_request) =
    Smaws_Lib.Direct.call context operation request
end

module RejectVpcPeeringConnection = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reject_vpc_peering_connection_request) -> [])
      ~input_serializer:(fun (request : reject_vpc_peering_connection_request) ->
        reject_vpc_peering_connection_request_to_query [] request)
      ~action:"RejectVpcPeeringConnection" ~service
      ~output_deserializer:reject_vpc_peering_connection_result_of_xml ~error_deserializer

  let request context (request : reject_vpc_peering_connection_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reject_vpc_peering_connection_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReleaseAddress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : release_address_request) -> [])
      ~input_serializer:(fun (request : release_address_request) ->
        release_address_request_to_query [] request)
      ~action:"ReleaseAddress" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : release_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : release_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReleaseHosts = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : release_hosts_request) -> [])
      ~input_serializer:(fun (request : release_hosts_request) ->
        release_hosts_request_to_query [] request)
      ~action:"ReleaseHosts" ~service ~output_deserializer:release_hosts_result_of_xml
      ~error_deserializer

  let request context (request : release_hosts_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : release_hosts_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReleaseIpamPoolAllocation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : release_ipam_pool_allocation_request) -> [])
      ~input_serializer:(fun (request : release_ipam_pool_allocation_request) ->
        release_ipam_pool_allocation_request_to_query [] request)
      ~action:"ReleaseIpamPoolAllocation" ~service
      ~output_deserializer:release_ipam_pool_allocation_result_of_xml ~error_deserializer

  let request context (request : release_ipam_pool_allocation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : release_ipam_pool_allocation_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReplaceIamInstanceProfileAssociation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : replace_iam_instance_profile_association_request) -> [])
      ~input_serializer:(fun (request : replace_iam_instance_profile_association_request) ->
        replace_iam_instance_profile_association_request_to_query [] request)
      ~action:"ReplaceIamInstanceProfileAssociation" ~service
      ~output_deserializer:replace_iam_instance_profile_association_result_of_xml
      ~error_deserializer

  let request context (request : replace_iam_instance_profile_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : replace_iam_instance_profile_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReplaceImageCriteriaInAllowedImagesSettings = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : replace_image_criteria_in_allowed_images_settings_request) -> [])
      ~input_serializer:(fun
          (request : replace_image_criteria_in_allowed_images_settings_request) ->
        replace_image_criteria_in_allowed_images_settings_request_to_query [] request)
      ~action:"ReplaceImageCriteriaInAllowedImagesSettings" ~service
      ~output_deserializer:replace_image_criteria_in_allowed_images_settings_result_of_xml
      ~error_deserializer

  let request context (request : replace_image_criteria_in_allowed_images_settings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : replace_image_criteria_in_allowed_images_settings_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReplaceNetworkAclAssociation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : replace_network_acl_association_request) -> [])
      ~input_serializer:(fun (request : replace_network_acl_association_request) ->
        replace_network_acl_association_request_to_query [] request)
      ~action:"ReplaceNetworkAclAssociation" ~service
      ~output_deserializer:replace_network_acl_association_result_of_xml ~error_deserializer

  let request context (request : replace_network_acl_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : replace_network_acl_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReplaceNetworkAclEntry = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : replace_network_acl_entry_request) -> [])
      ~input_serializer:(fun (request : replace_network_acl_entry_request) ->
        replace_network_acl_entry_request_to_query [] request)
      ~action:"ReplaceNetworkAclEntry" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : replace_network_acl_entry_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : replace_network_acl_entry_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReplaceRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : replace_route_request) -> [])
      ~input_serializer:(fun (request : replace_route_request) ->
        replace_route_request_to_query [] request)
      ~action:"ReplaceRoute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : replace_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : replace_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReplaceRouteTableAssociation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : replace_route_table_association_request) -> [])
      ~input_serializer:(fun (request : replace_route_table_association_request) ->
        replace_route_table_association_request_to_query [] request)
      ~action:"ReplaceRouteTableAssociation" ~service
      ~output_deserializer:replace_route_table_association_result_of_xml ~error_deserializer

  let request context (request : replace_route_table_association_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : replace_route_table_association_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReplaceTransitGatewayRoute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : replace_transit_gateway_route_request) -> [])
      ~input_serializer:(fun (request : replace_transit_gateway_route_request) ->
        replace_transit_gateway_route_request_to_query [] request)
      ~action:"ReplaceTransitGatewayRoute" ~service
      ~output_deserializer:replace_transit_gateway_route_result_of_xml ~error_deserializer

  let request context (request : replace_transit_gateway_route_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : replace_transit_gateway_route_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReplaceVpnTunnel = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : replace_vpn_tunnel_request) -> [])
      ~input_serializer:(fun (request : replace_vpn_tunnel_request) ->
        replace_vpn_tunnel_request_to_query [] request)
      ~action:"ReplaceVpnTunnel" ~service ~output_deserializer:replace_vpn_tunnel_result_of_xml
      ~error_deserializer

  let request context (request : replace_vpn_tunnel_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : replace_vpn_tunnel_request) =
    Smaws_Lib.Direct.call context operation request
end

module ReportInstanceStatus = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : report_instance_status_request) -> [])
      ~input_serializer:(fun (request : report_instance_status_request) ->
        report_instance_status_request_to_query [] request)
      ~action:"ReportInstanceStatus" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : report_instance_status_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : report_instance_status_request) =
    Smaws_Lib.Direct.call context operation request
end

module RequestSpotFleet = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : request_spot_fleet_request) -> [])
      ~input_serializer:(fun (request : request_spot_fleet_request) ->
        request_spot_fleet_request_to_query [] request)
      ~action:"RequestSpotFleet" ~service ~output_deserializer:request_spot_fleet_response_of_xml
      ~error_deserializer

  let request context (request : request_spot_fleet_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : request_spot_fleet_request) =
    Smaws_Lib.Direct.call context operation request
end

module RequestSpotInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : request_spot_instances_request) -> [])
      ~input_serializer:(fun (request : request_spot_instances_request) ->
        request_spot_instances_request_to_query [] request)
      ~action:"RequestSpotInstances" ~service
      ~output_deserializer:request_spot_instances_result_of_xml ~error_deserializer

  let request context (request : request_spot_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : request_spot_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetAddressAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reset_address_attribute_request) -> [])
      ~input_serializer:(fun (request : reset_address_attribute_request) ->
        reset_address_attribute_request_to_query [] request)
      ~action:"ResetAddressAttribute" ~service
      ~output_deserializer:reset_address_attribute_result_of_xml ~error_deserializer

  let request context (request : reset_address_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_address_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetEbsDefaultKmsKeyId = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reset_ebs_default_kms_key_id_request) -> [])
      ~input_serializer:(fun (request : reset_ebs_default_kms_key_id_request) ->
        reset_ebs_default_kms_key_id_request_to_query [] request)
      ~action:"ResetEbsDefaultKmsKeyId" ~service
      ~output_deserializer:reset_ebs_default_kms_key_id_result_of_xml ~error_deserializer

  let request context (request : reset_ebs_default_kms_key_id_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_ebs_default_kms_key_id_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetFpgaImageAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reset_fpga_image_attribute_request) -> [])
      ~input_serializer:(fun (request : reset_fpga_image_attribute_request) ->
        reset_fpga_image_attribute_request_to_query [] request)
      ~action:"ResetFpgaImageAttribute" ~service
      ~output_deserializer:reset_fpga_image_attribute_result_of_xml ~error_deserializer

  let request context (request : reset_fpga_image_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_fpga_image_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetImageAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reset_image_attribute_request) -> [])
      ~input_serializer:(fun (request : reset_image_attribute_request) ->
        reset_image_attribute_request_to_query [] request)
      ~action:"ResetImageAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : reset_image_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_image_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetInstanceAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reset_instance_attribute_request) -> [])
      ~input_serializer:(fun (request : reset_instance_attribute_request) ->
        reset_instance_attribute_request_to_query [] request)
      ~action:"ResetInstanceAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : reset_instance_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_instance_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetNetworkInterfaceAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reset_network_interface_attribute_request) -> [])
      ~input_serializer:(fun (request : reset_network_interface_attribute_request) ->
        reset_network_interface_attribute_request_to_query [] request)
      ~action:"ResetNetworkInterfaceAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : reset_network_interface_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_network_interface_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetSnapshotAttribute = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : reset_snapshot_attribute_request) -> [])
      ~input_serializer:(fun (request : reset_snapshot_attribute_request) ->
        reset_snapshot_attribute_request_to_query [] request)
      ~action:"ResetSnapshotAttribute" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : reset_snapshot_attribute_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_snapshot_attribute_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreAddressToClassic = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : restore_address_to_classic_request) -> [])
      ~input_serializer:(fun (request : restore_address_to_classic_request) ->
        restore_address_to_classic_request_to_query [] request)
      ~action:"RestoreAddressToClassic" ~service
      ~output_deserializer:restore_address_to_classic_result_of_xml ~error_deserializer

  let request context (request : restore_address_to_classic_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_address_to_classic_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreImageFromRecycleBin = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : restore_image_from_recycle_bin_request) -> [])
      ~input_serializer:(fun (request : restore_image_from_recycle_bin_request) ->
        restore_image_from_recycle_bin_request_to_query [] request)
      ~action:"RestoreImageFromRecycleBin" ~service
      ~output_deserializer:restore_image_from_recycle_bin_result_of_xml ~error_deserializer

  let request context (request : restore_image_from_recycle_bin_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_image_from_recycle_bin_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreManagedPrefixListVersion = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : restore_managed_prefix_list_version_request) -> [])
      ~input_serializer:(fun (request : restore_managed_prefix_list_version_request) ->
        restore_managed_prefix_list_version_request_to_query [] request)
      ~action:"RestoreManagedPrefixListVersion" ~service
      ~output_deserializer:restore_managed_prefix_list_version_result_of_xml ~error_deserializer

  let request context (request : restore_managed_prefix_list_version_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_managed_prefix_list_version_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreSnapshotFromRecycleBin = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : restore_snapshot_from_recycle_bin_request) -> [])
      ~input_serializer:(fun (request : restore_snapshot_from_recycle_bin_request) ->
        restore_snapshot_from_recycle_bin_request_to_query [] request)
      ~action:"RestoreSnapshotFromRecycleBin" ~service
      ~output_deserializer:restore_snapshot_from_recycle_bin_result_of_xml ~error_deserializer

  let request context (request : restore_snapshot_from_recycle_bin_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_snapshot_from_recycle_bin_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreSnapshotTier = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : restore_snapshot_tier_request) -> [])
      ~input_serializer:(fun (request : restore_snapshot_tier_request) ->
        restore_snapshot_tier_request_to_query [] request)
      ~action:"RestoreSnapshotTier" ~service
      ~output_deserializer:restore_snapshot_tier_result_of_xml ~error_deserializer

  let request context (request : restore_snapshot_tier_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_snapshot_tier_request) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreVolumeFromRecycleBin = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : restore_volume_from_recycle_bin_request) -> [])
      ~input_serializer:(fun (request : restore_volume_from_recycle_bin_request) ->
        restore_volume_from_recycle_bin_request_to_query [] request)
      ~action:"RestoreVolumeFromRecycleBin" ~service
      ~output_deserializer:restore_volume_from_recycle_bin_result_of_xml ~error_deserializer

  let request context (request : restore_volume_from_recycle_bin_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_volume_from_recycle_bin_request) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeClientVpnIngress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : revoke_client_vpn_ingress_request) -> [])
      ~input_serializer:(fun (request : revoke_client_vpn_ingress_request) ->
        revoke_client_vpn_ingress_request_to_query [] request)
      ~action:"RevokeClientVpnIngress" ~service
      ~output_deserializer:revoke_client_vpn_ingress_result_of_xml ~error_deserializer

  let request context (request : revoke_client_vpn_ingress_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_client_vpn_ingress_request) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeSecurityGroupEgress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : revoke_security_group_egress_request) -> [])
      ~input_serializer:(fun (request : revoke_security_group_egress_request) ->
        revoke_security_group_egress_request_to_query [] request)
      ~action:"RevokeSecurityGroupEgress" ~service
      ~output_deserializer:revoke_security_group_egress_result_of_xml ~error_deserializer

  let request context (request : revoke_security_group_egress_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_security_group_egress_request) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeSecurityGroupIngress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : revoke_security_group_ingress_request) -> [])
      ~input_serializer:(fun (request : revoke_security_group_ingress_request) ->
        revoke_security_group_ingress_request_to_query [] request)
      ~action:"RevokeSecurityGroupIngress" ~service
      ~output_deserializer:revoke_security_group_ingress_result_of_xml ~error_deserializer

  let request context (request : revoke_security_group_ingress_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_security_group_ingress_request) =
    Smaws_Lib.Direct.call context operation request
end

module RunInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : run_instances_request) -> [])
      ~input_serializer:(fun (request : run_instances_request) ->
        run_instances_request_to_query [] request)
      ~action:"RunInstances" ~service ~output_deserializer:reservation_of_xml ~error_deserializer

  let request context (request : run_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : run_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module RunScheduledInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : run_scheduled_instances_request) -> [])
      ~input_serializer:(fun (request : run_scheduled_instances_request) ->
        run_scheduled_instances_request_to_query [] request)
      ~action:"RunScheduledInstances" ~service
      ~output_deserializer:run_scheduled_instances_result_of_xml ~error_deserializer

  let request context (request : run_scheduled_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : run_scheduled_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchLocalGatewayRoutes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : search_local_gateway_routes_request) -> [])
      ~input_serializer:(fun (request : search_local_gateway_routes_request) ->
        search_local_gateway_routes_request_to_query [] request)
      ~action:"SearchLocalGatewayRoutes" ~service
      ~output_deserializer:search_local_gateway_routes_result_of_xml ~error_deserializer

  let request context (request : search_local_gateway_routes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_local_gateway_routes_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchTransitGatewayMulticastGroups = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : search_transit_gateway_multicast_groups_request) -> [])
      ~input_serializer:(fun (request : search_transit_gateway_multicast_groups_request) ->
        search_transit_gateway_multicast_groups_request_to_query [] request)
      ~action:"SearchTransitGatewayMulticastGroups" ~service
      ~output_deserializer:search_transit_gateway_multicast_groups_result_of_xml ~error_deserializer

  let request context (request : search_transit_gateway_multicast_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_transit_gateway_multicast_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module SearchTransitGatewayRoutes = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : search_transit_gateway_routes_request) -> [])
      ~input_serializer:(fun (request : search_transit_gateway_routes_request) ->
        search_transit_gateway_routes_request_to_query [] request)
      ~action:"SearchTransitGatewayRoutes" ~service
      ~output_deserializer:search_transit_gateway_routes_result_of_xml ~error_deserializer

  let request context (request : search_transit_gateway_routes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : search_transit_gateway_routes_request) =
    Smaws_Lib.Direct.call context operation request
end

module SendDiagnosticInterrupt = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : send_diagnostic_interrupt_request) -> [])
      ~input_serializer:(fun (request : send_diagnostic_interrupt_request) ->
        send_diagnostic_interrupt_request_to_query [] request)
      ~action:"SendDiagnosticInterrupt" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : send_diagnostic_interrupt_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : send_diagnostic_interrupt_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDeclarativePoliciesReport = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : start_declarative_policies_report_request) -> [])
      ~input_serializer:(fun (request : start_declarative_policies_report_request) ->
        start_declarative_policies_report_request_to_query [] request)
      ~action:"StartDeclarativePoliciesReport" ~service
      ~output_deserializer:start_declarative_policies_report_result_of_xml ~error_deserializer

  let request context (request : start_declarative_policies_report_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_declarative_policies_report_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : start_instances_request) -> [])
      ~input_serializer:(fun (request : start_instances_request) ->
        start_instances_request_to_query [] request)
      ~action:"StartInstances" ~service ~output_deserializer:start_instances_result_of_xml
      ~error_deserializer

  let request context (request : start_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartNetworkInsightsAccessScopeAnalysis = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : start_network_insights_access_scope_analysis_request) -> [])
      ~input_serializer:(fun (request : start_network_insights_access_scope_analysis_request) ->
        start_network_insights_access_scope_analysis_request_to_query [] request)
      ~action:"StartNetworkInsightsAccessScopeAnalysis" ~service
      ~output_deserializer:start_network_insights_access_scope_analysis_result_of_xml
      ~error_deserializer

  let request context (request : start_network_insights_access_scope_analysis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_network_insights_access_scope_analysis_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module StartNetworkInsightsAnalysis = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : start_network_insights_analysis_request) -> [])
      ~input_serializer:(fun (request : start_network_insights_analysis_request) ->
        start_network_insights_analysis_request_to_query [] request)
      ~action:"StartNetworkInsightsAnalysis" ~service
      ~output_deserializer:start_network_insights_analysis_result_of_xml ~error_deserializer

  let request context (request : start_network_insights_analysis_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_network_insights_analysis_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartVpcEndpointServicePrivateDnsVerification = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : start_vpc_endpoint_service_private_dns_verification_request) -> [])
      ~input_serializer:(fun
          (request : start_vpc_endpoint_service_private_dns_verification_request) ->
        start_vpc_endpoint_service_private_dns_verification_request_to_query [] request)
      ~action:"StartVpcEndpointServicePrivateDnsVerification" ~service
      ~output_deserializer:start_vpc_endpoint_service_private_dns_verification_result_of_xml
      ~error_deserializer

  let request context (request : start_vpc_endpoint_service_private_dns_verification_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : start_vpc_endpoint_service_private_dns_verification_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : stop_instances_request) -> [])
      ~input_serializer:(fun (request : stop_instances_request) ->
        stop_instances_request_to_query [] request)
      ~action:"StopInstances" ~service ~output_deserializer:stop_instances_result_of_xml
      ~error_deserializer

  let request context (request : stop_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateClientVpnConnections = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : terminate_client_vpn_connections_request) -> [])
      ~input_serializer:(fun (request : terminate_client_vpn_connections_request) ->
        terminate_client_vpn_connections_request_to_query [] request)
      ~action:"TerminateClientVpnConnections" ~service
      ~output_deserializer:terminate_client_vpn_connections_result_of_xml ~error_deserializer

  let request context (request : terminate_client_vpn_connections_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_client_vpn_connections_request) =
    Smaws_Lib.Direct.call context operation request
end

module TerminateInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : terminate_instances_request) -> [])
      ~input_serializer:(fun (request : terminate_instances_request) ->
        terminate_instances_request_to_query [] request)
      ~action:"TerminateInstances" ~service ~output_deserializer:terminate_instances_result_of_xml
      ~error_deserializer

  let request context (request : terminate_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : terminate_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module UnassignIpv6Addresses = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : unassign_ipv6_addresses_request) -> [])
      ~input_serializer:(fun (request : unassign_ipv6_addresses_request) ->
        unassign_ipv6_addresses_request_to_query [] request)
      ~action:"UnassignIpv6Addresses" ~service
      ~output_deserializer:unassign_ipv6_addresses_result_of_xml ~error_deserializer

  let request context (request : unassign_ipv6_addresses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unassign_ipv6_addresses_request) =
    Smaws_Lib.Direct.call context operation request
end

module UnassignPrivateIpAddresses = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : unassign_private_ip_addresses_request) -> [])
      ~input_serializer:(fun (request : unassign_private_ip_addresses_request) ->
        unassign_private_ip_addresses_request_to_query [] request)
      ~action:"UnassignPrivateIpAddresses" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : unassign_private_ip_addresses_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unassign_private_ip_addresses_request) =
    Smaws_Lib.Direct.call context operation request
end

module UnassignPrivateNatGatewayAddress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : unassign_private_nat_gateway_address_request) -> [])
      ~input_serializer:(fun (request : unassign_private_nat_gateway_address_request) ->
        unassign_private_nat_gateway_address_request_to_query [] request)
      ~action:"UnassignPrivateNatGatewayAddress" ~service
      ~output_deserializer:unassign_private_nat_gateway_address_result_of_xml ~error_deserializer

  let request context (request : unassign_private_nat_gateway_address_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unassign_private_nat_gateway_address_request) =
    Smaws_Lib.Direct.call context operation request
end

module UnlockSnapshot = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : unlock_snapshot_request) -> [])
      ~input_serializer:(fun (request : unlock_snapshot_request) ->
        unlock_snapshot_request_to_query [] request)
      ~action:"UnlockSnapshot" ~service ~output_deserializer:unlock_snapshot_result_of_xml
      ~error_deserializer

  let request context (request : unlock_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unlock_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module UnmonitorInstances = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : unmonitor_instances_request) -> [])
      ~input_serializer:(fun (request : unmonitor_instances_request) ->
        unmonitor_instances_request_to_query [] request)
      ~action:"UnmonitorInstances" ~service ~output_deserializer:unmonitor_instances_result_of_xml
      ~error_deserializer

  let request context (request : unmonitor_instances_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : unmonitor_instances_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCapacityManagerMonitoredTagKeys = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : update_capacity_manager_monitored_tag_keys_request) -> [])
      ~input_serializer:(fun (request : update_capacity_manager_monitored_tag_keys_request) ->
        update_capacity_manager_monitored_tag_keys_request_to_query [] request)
      ~action:"UpdateCapacityManagerMonitoredTagKeys" ~service
      ~output_deserializer:update_capacity_manager_monitored_tag_keys_result_of_xml
      ~error_deserializer

  let request context (request : update_capacity_manager_monitored_tag_keys_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_capacity_manager_monitored_tag_keys_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCapacityManagerOrganizationsAccess = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : update_capacity_manager_organizations_access_request) -> [])
      ~input_serializer:(fun (request : update_capacity_manager_organizations_access_request) ->
        update_capacity_manager_organizations_access_request_to_query [] request)
      ~action:"UpdateCapacityManagerOrganizationsAccess" ~service
      ~output_deserializer:update_capacity_manager_organizations_access_result_of_xml
      ~error_deserializer

  let request context (request : update_capacity_manager_organizations_access_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_capacity_manager_organizations_access_request)
      =
    Smaws_Lib.Direct.call context operation request
end

module UpdateInterruptibleCapacityReservationAllocation = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : update_interruptible_capacity_reservation_allocation_request) ->
        [])
      ~input_serializer:(fun
          (request : update_interruptible_capacity_reservation_allocation_request) ->
        update_interruptible_capacity_reservation_allocation_request_to_query [] request)
      ~action:"UpdateInterruptibleCapacityReservationAllocation" ~service
      ~output_deserializer:update_interruptible_capacity_reservation_allocation_result_of_xml
      ~error_deserializer

  let request context (request : update_interruptible_capacity_reservation_allocation_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : update_interruptible_capacity_reservation_allocation_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSecurityGroupRuleDescriptionsEgress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : update_security_group_rule_descriptions_egress_request) -> [])
      ~input_serializer:(fun (request : update_security_group_rule_descriptions_egress_request) ->
        update_security_group_rule_descriptions_egress_request_to_query [] request)
      ~action:"UpdateSecurityGroupRuleDescriptionsEgress" ~service
      ~output_deserializer:update_security_group_rule_descriptions_egress_result_of_xml
      ~error_deserializer

  let request context (request : update_security_group_rule_descriptions_egress_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : update_security_group_rule_descriptions_egress_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSecurityGroupRuleDescriptionsIngress = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : update_security_group_rule_descriptions_ingress_request) -> [])
      ~input_serializer:(fun (request : update_security_group_rule_descriptions_ingress_request) ->
        update_security_group_rule_descriptions_ingress_request_to_query [] request)
      ~action:"UpdateSecurityGroupRuleDescriptionsIngress" ~service
      ~output_deserializer:update_security_group_rule_descriptions_ingress_result_of_xml
      ~error_deserializer

  let request context (request : update_security_group_rule_descriptions_ingress_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : update_security_group_rule_descriptions_ingress_request) =
    Smaws_Lib.Direct.call context operation request
end

module WithdrawByoipCidr = struct
  let error_to_string = Smaws_Lib.Protocols.Ec2Query.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.Ec2Query.Error.t) ~body:_ =
    Smaws_Lib.Protocols.Ec2Query.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.Ec2Query.operation
      ~endpoint_params:(fun (_ : withdraw_byoip_cidr_request) -> [])
      ~input_serializer:(fun (request : withdraw_byoip_cidr_request) ->
        withdraw_byoip_cidr_request_to_query [] request)
      ~action:"WithdrawByoipCidr" ~service ~output_deserializer:withdraw_byoip_cidr_result_of_xml
      ~error_deserializer

  let request context (request : withdraw_byoip_cidr_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : withdraw_byoip_cidr_request) =
    Smaws_Lib.Direct.call context operation request
end
