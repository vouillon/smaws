open Types

let snapshot_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let volume_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let string__to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let tag_to_query path (x : tag) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
      (match x.key with None -> [] | Some v -> string__to_query (List.append path [ "Key" ]) v);
    ]

let tag_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query tag_to_query path xs

let millisecond_date_time_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_iso_field path v

let integer_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let scope_to_query path (x : scope) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | REGIONAL -> "Region"
    | AVAILABILITY_ZONE -> "Availability Zone"
    | Unknown_value v -> v)

let pre_shared_key_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let zone_name_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let zone_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let boolean__to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.bool_field path v

let withdraw_byoip_cidr_request_to_query path (x : withdraw_byoip_cidr_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
    ]

let week_day_to_query path (x : week_day) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Saturday -> "saturday"
    | Friday -> "friday"
    | Thursday -> "thursday"
    | Wednesday -> "wednesday"
    | Tuesday -> "tuesday"
    | Monday -> "monday"
    | Sunday -> "sunday"
    | Unknown_value v -> v)

let phase1_encryption_algorithms_request_list_value_to_query path
    (x : phase1_encryption_algorithms_request_list_value) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
    ]

let phase1_encryption_algorithms_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    phase1_encryption_algorithms_request_list_value_to_query path xs

let phase2_encryption_algorithms_request_list_value_to_query path
    (x : phase2_encryption_algorithms_request_list_value) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
    ]

let phase2_encryption_algorithms_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    phase2_encryption_algorithms_request_list_value_to_query path xs

let phase1_integrity_algorithms_request_list_value_to_query path
    (x : phase1_integrity_algorithms_request_list_value) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
    ]

let phase1_integrity_algorithms_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    phase1_integrity_algorithms_request_list_value_to_query path xs

let phase2_integrity_algorithms_request_list_value_to_query path
    (x : phase2_integrity_algorithms_request_list_value) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
    ]

let phase2_integrity_algorithms_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    phase2_integrity_algorithms_request_list_value_to_query path xs

let phase1_dh_group_numbers_request_list_value_to_query path
    (x : phase1_dh_group_numbers_request_list_value) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Value" ]) v);
    ]

let phase1_dh_group_numbers_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    phase1_dh_group_numbers_request_list_value_to_query path xs

let phase2_dh_group_numbers_request_list_value_to_query path
    (x : phase2_dh_group_numbers_request_list_value) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Value" ]) v);
    ]

let phase2_dh_group_numbers_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    phase2_dh_group_numbers_request_list_value_to_query path xs

let ike_versions_request_list_value_to_query path (x : ike_versions_request_list_value) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
    ]

let ike_versions_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    ike_versions_request_list_value_to_query path xs

let cloud_watch_log_group_arn_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let cloud_watch_log_options_specification_to_query path (x : cloud_watch_log_options_specification)
    =
  List.concat
    [
      (match x.bgp_log_output_format with
      | None -> []
      | Some v -> string__to_query (List.append path [ "BgpLogOutputFormat" ]) v);
      (match x.bgp_log_group_arn with
      | None -> []
      | Some v -> cloud_watch_log_group_arn_to_query (List.append path [ "BgpLogGroupArn" ]) v);
      (match x.bgp_log_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "BgpLogEnabled" ]) v);
      (match x.log_output_format with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LogOutputFormat" ]) v);
      (match x.log_group_arn with
      | None -> []
      | Some v -> cloud_watch_log_group_arn_to_query (List.append path [ "LogGroupArn" ]) v);
      (match x.log_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "LogEnabled" ]) v);
    ]

let vpn_tunnel_log_options_specification_to_query path (x : vpn_tunnel_log_options_specification) =
  List.concat
    [
      (match x.cloud_watch_log_options with
      | None -> []
      | Some v ->
          cloud_watch_log_options_specification_to_query
            (List.append path [ "CloudWatchLogOptions" ])
            v);
    ]

let vpn_tunnel_options_specification_to_query path (x : vpn_tunnel_options_specification) =
  List.concat
    [
      (match x.enable_tunnel_lifecycle_control with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnableTunnelLifecycleControl" ]) v);
      (match x.log_options with
      | None -> []
      | Some v ->
          vpn_tunnel_log_options_specification_to_query (List.append path [ "LogOptions" ]) v);
      (match x.startup_action with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StartupAction" ]) v);
      (match x.ike_versions with
      | None -> []
      | Some v -> ike_versions_request_list_to_query (List.append path [ "IKEVersion" ]) v);
      (match x.phase2_dh_group_numbers with
      | None -> []
      | Some v ->
          phase2_dh_group_numbers_request_list_to_query
            (List.append path [ "Phase2DHGroupNumber" ])
            v);
      (match x.phase1_dh_group_numbers with
      | None -> []
      | Some v ->
          phase1_dh_group_numbers_request_list_to_query
            (List.append path [ "Phase1DHGroupNumber" ])
            v);
      (match x.phase2_integrity_algorithms with
      | None -> []
      | Some v ->
          phase2_integrity_algorithms_request_list_to_query
            (List.append path [ "Phase2IntegrityAlgorithm" ])
            v);
      (match x.phase1_integrity_algorithms with
      | None -> []
      | Some v ->
          phase1_integrity_algorithms_request_list_to_query
            (List.append path [ "Phase1IntegrityAlgorithm" ])
            v);
      (match x.phase2_encryption_algorithms with
      | None -> []
      | Some v ->
          phase2_encryption_algorithms_request_list_to_query
            (List.append path [ "Phase2EncryptionAlgorithm" ])
            v);
      (match x.phase1_encryption_algorithms with
      | None -> []
      | Some v ->
          phase1_encryption_algorithms_request_list_to_query
            (List.append path [ "Phase1EncryptionAlgorithm" ])
            v);
      (match x.dpd_timeout_action with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DPDTimeoutAction" ]) v);
      (match x.dpd_timeout_seconds with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "DPDTimeoutSeconds" ]) v);
      (match x.replay_window_size with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ReplayWindowSize" ]) v);
      (match x.rekey_fuzz_percentage with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "RekeyFuzzPercentage" ]) v);
      (match x.rekey_margin_time_seconds with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "RekeyMarginTimeSeconds" ]) v);
      (match x.phase2_lifetime_seconds with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Phase2LifetimeSeconds" ]) v);
      (match x.phase1_lifetime_seconds with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Phase1LifetimeSeconds" ]) v);
      (match x.pre_shared_key with
      | None -> []
      | Some v -> pre_shared_key_to_query (List.append path [ "PreSharedKey" ]) v);
      (match x.tunnel_inside_ipv6_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TunnelInsideIpv6Cidr" ]) v);
      (match x.tunnel_inside_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TunnelInsideCidr" ]) v);
    ]

let vpn_tunnel_options_specifications_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    vpn_tunnel_options_specification_to_query path xs

let vpn_tunnel_bandwidth_to_query path (x : vpn_tunnel_bandwidth) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Large -> "large" | Standard -> "standard" | Unknown_value v -> v)

let long_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.long_field path v

let gateway_type_to_query path (x : gateway_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Ipsec_1 -> "ipsec.1" | Unknown_value v -> v)

let vpn_gateway_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpn_gateway_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query vpn_gateway_id_to_query path xs

let vpn_ecmp_support_value_to_query path (x : vpn_ecmp_support_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let tunnel_inside_ip_version_to_query path (x : tunnel_inside_ip_version) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Ipv6 -> "ipv6" | Ipv4 -> "ipv4" | Unknown_value v -> v)

let transit_gateway_attachment_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpn_connection_options_specification_to_query path (x : vpn_connection_options_specification) =
  List.concat
    [
      (match x.static_routes_only with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "StaticRoutesOnly" ]) v);
      (match x.tunnel_bandwidth with
      | None -> []
      | Some v -> vpn_tunnel_bandwidth_to_query (List.append path [ "TunnelBandwidth" ]) v);
      (match x.transport_transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "TransportTransitGatewayAttachmentId" ])
            v);
      (match x.outside_ip_address_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OutsideIpAddressType" ]) v);
      (match x.remote_ipv6_network_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RemoteIpv6NetworkCidr" ]) v);
      (match x.local_ipv6_network_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LocalIpv6NetworkCidr" ]) v);
      (match x.remote_ipv4_network_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RemoteIpv4NetworkCidr" ]) v);
      (match x.local_ipv4_network_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LocalIpv4NetworkCidr" ]) v);
      (match x.tunnel_options with
      | None -> []
      | Some v ->
          vpn_tunnel_options_specifications_list_to_query (List.append path [ "TunnelOptions" ]) v);
      (match x.tunnel_inside_ip_version with
      | None -> []
      | Some v -> tunnel_inside_ip_version_to_query (List.append path [ "TunnelInsideIpVersion" ]) v);
      (match x.enable_acceleration with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnableAcceleration" ]) v);
    ]

let date_time_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.timestamp_iso_field path v
let vpn_connection_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpn_connection_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query vpn_connection_id_to_query path xs

let vpn_connection_device_type_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpn_concentrator_type_to_query path (x : vpn_concentrator_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Ipsec_1 -> "ipsec.1" | Unknown_value v -> v)

let vpn_concentrator_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpn_concentrator_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query vpn_concentrator_id_to_query path
    xs

let vpc_tenancy_to_query path (x : vpc_tenancy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Default -> "default" | Unknown_value v -> v)

let vpc_peering_connection_id_with_resolver_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_peering_connection_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_peering_connection_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query vpc_peering_connection_id_to_query
    path xs

let tenancy_to_query path (x : tenancy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Host -> "host"
    | Dedicated -> "dedicated"
    | Default -> "default"
    | Unknown_value v -> v)

let vpc_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_encryption_control_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_encryption_control_mode_to_query path (x : vpc_encryption_control_mode) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Enforce -> "enforce" | Monitor -> "monitor" | Unknown_value v -> v)

let vpc_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query vpc_id_to_query path xs

let vpc_flow_log_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_endpoint_type_to_query path (x : vpc_endpoint_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | ServiceNetwork -> "ServiceNetwork"
    | Resource -> "Resource"
    | GatewayLoadBalancer -> "GatewayLoadBalancer"
    | Gateway -> "Gateway"
    | Interface -> "Interface"
    | Unknown_value v -> v)

let subnet_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_endpoint_subnet_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query subnet_id_to_query path xs

let value_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let ip_address_type_to_query path (x : ip_address_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Ipv6 -> "ipv6"
    | Dualstack -> "dualstack"
    | Ipv4 -> "ipv4"
    | Unknown_value v -> v)

let dns_record_ip_type_to_query path (x : dns_record_ip_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Service_defined -> "service-defined"
    | Ipv6 -> "ipv6"
    | Dualstack -> "dualstack"
    | Ipv4 -> "ipv4"
    | Unknown_value v -> v)

let private_dns_specified_domain_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let service_network_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let resource_configuration_arn_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let payer_responsibility_scope_to_query path (x : payer_responsibility_scope) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with VpcEndpointCharges -> "vpc-endpoint-charges" | Unknown_value v -> v)

let payer_responsibility_type_to_query path (x : payer_responsibility_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | VpcEndpointServiceAccount -> "vpc-endpoint-service-account"
    | VpcEndpointAccount -> "vpc-endpoint-account"
    | Unknown_value v -> v)

let vpc_endpoint_service_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_endpoint_service_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query vpc_endpoint_service_id_to_query
    path xs

let security_group_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_endpoint_security_group_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_id_to_query path xs

let route_table_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_endpoint_route_table_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query route_table_id_to_query path xs

let vpc_endpoint_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_endpoint_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query vpc_endpoint_id_to_query path xs

let vpc_encryption_control_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query vpc_encryption_control_id_to_query
    path xs

let vpc_encryption_control_exclusion_state_input_to_query path
    (x : vpc_encryption_control_exclusion_state_input) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let vpc_encryption_control_configuration_to_query path (x : vpc_encryption_control_configuration) =
  List.concat
    [
      (match x.elastic_file_system_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "ElasticFileSystemExclusion" ])
            v);
      (match x.vpc_lattice_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "VpcLatticeExclusion" ])
            v);
      (match x.lambda_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "LambdaExclusion" ])
            v);
      (match x.vpc_peering_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "VpcPeeringExclusion" ])
            v);
      (match x.virtual_private_gateway_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "VirtualPrivateGatewayExclusion" ])
            v);
      (match x.nat_gateway_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "NatGatewayExclusion" ])
            v);
      (match x.egress_only_internet_gateway_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "EgressOnlyInternetGatewayExclusion" ])
            v);
      (match x.internet_gateway_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "InternetGatewayExclusion" ])
            v);
      vpc_encryption_control_mode_to_query (List.append path [ "Mode" ]) x.mode;
    ]

let vpc_classic_link_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query vpc_id_to_query path xs

let vpc_cidr_association_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let internet_gateway_block_mode_to_query path (x : internet_gateway_block_mode) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Block_ingress -> "block-ingress"
    | Block_bidirectional -> "block-bidirectional"
    | Off -> "off"
    | Unknown_value v -> v)

let vpc_block_public_access_exclusion_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let internet_gateway_exclusion_mode_to_query path (x : internet_gateway_exclusion_mode) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Allow_egress -> "allow-egress"
    | Allow_bidirectional -> "allow-bidirectional"
    | Unknown_value v -> v)

let resource_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let vpc_block_public_access_exclusion_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    vpc_block_public_access_exclusion_id_to_query path xs

let vpc_attribute_name_to_query path (x : vpc_attribute_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | EnableNetworkAddressUsageMetrics -> "enableNetworkAddressUsageMetrics"
    | EnableDnsHostnames -> "enableDnsHostnames"
    | EnableDnsSupport -> "enableDnsSupport"
    | Unknown_value v -> v)

let volume_type_to_query path (x : volume_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Gp3 -> "gp3"
    | St1 -> "st1"
    | Sc1 -> "sc1"
    | Gp2 -> "gp2"
    | Io2 -> "io2"
    | Io1 -> "io1"
    | Standard -> "standard"
    | Unknown_value v -> v)

let volume_id_with_resolver_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let volume_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query volume_id_to_query path xs

let volume_detail_to_query path (x : volume_detail) =
  List.concat [ long_to_query (List.append path [ "Size" ]) x.size ]

let volume_attribute_name_to_query path (x : volume_attribute_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | ProductCodes -> "productCodes"
    | AutoEnableIO -> "autoEnableIO"
    | Unknown_value v -> v)

let virtualization_type_to_query path (x : virtualization_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Paravirtual -> "paravirtual" | Hvm -> "hvm" | Unknown_value v -> v)

let virtualization_type_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query virtualization_type_to_query path
    xs

let version_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let version_description_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let trust_provider_type_to_query path (x : trust_provider_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Device -> "device" | User -> "user" | Unknown_value v -> v)

let user_trust_provider_type_to_query path (x : user_trust_provider_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Oidc -> "oidc"
    | Iam_identity_center -> "iam-identity-center"
    | Unknown_value v -> v)

let device_trust_provider_type_to_query path (x : device_trust_provider_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Jumpcloud -> "jumpcloud"
    | Crowdstrike -> "crowdstrike"
    | Jamf -> "jamf"
    | Unknown_value v -> v)

let client_secret_type_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let kms_key_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let verified_access_trust_provider_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let verified_access_trust_provider_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    verified_access_trust_provider_id_to_query path xs

let verified_access_sse_specification_request_to_query path
    (x : verified_access_sse_specification_request) =
  List.concat
    [
      (match x.kms_key_arn with
      | None -> []
      | Some v -> kms_key_arn_to_query (List.append path [ "KmsKeyArn" ]) v);
      (match x.customer_managed_key_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "CustomerManagedKeyEnabled" ]) v);
    ]

let verified_access_log_s3_destination_options_to_query path
    (x : verified_access_log_s3_destination_options) =
  List.concat
    [
      (match x.bucket_owner with
      | None -> []
      | Some v -> string__to_query (List.append path [ "BucketOwner" ]) v);
      (match x.prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Prefix" ]) v);
      (match x.bucket_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "BucketName" ]) v);
      boolean__to_query (List.append path [ "Enabled" ]) x.enabled;
    ]

let verified_access_log_cloud_watch_logs_destination_options_to_query path
    (x : verified_access_log_cloud_watch_logs_destination_options) =
  List.concat
    [
      (match x.log_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LogGroup" ]) v);
      boolean__to_query (List.append path [ "Enabled" ]) x.enabled;
    ]

let verified_access_log_kinesis_data_firehose_destination_options_to_query path
    (x : verified_access_log_kinesis_data_firehose_destination_options) =
  List.concat
    [
      (match x.delivery_stream with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeliveryStream" ]) v);
      boolean__to_query (List.append path [ "Enabled" ]) x.enabled;
    ]

let verified_access_log_options_to_query path (x : verified_access_log_options) =
  List.concat
    [
      (match x.include_trust_context with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeTrustContext" ]) v);
      (match x.log_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LogVersion" ]) v);
      (match x.kinesis_data_firehose with
      | None -> []
      | Some v ->
          verified_access_log_kinesis_data_firehose_destination_options_to_query
            (List.append path [ "KinesisDataFirehose" ])
            v);
      (match x.cloud_watch_logs with
      | None -> []
      | Some v ->
          verified_access_log_cloud_watch_logs_destination_options_to_query
            (List.append path [ "CloudWatchLogs" ])
            v);
      (match x.s3 with
      | None -> []
      | Some v -> verified_access_log_s3_destination_options_to_query (List.append path [ "S3" ]) v);
    ]

let verified_access_instance_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let verified_access_instance_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    verified_access_instance_id_to_query path xs

let verified_access_group_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let verified_access_group_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query verified_access_group_id_to_query
    path xs

let verified_access_endpoint_type_to_query path (x : verified_access_endpoint_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Cidr -> "cidr"
    | Rds -> "rds"
    | Network_interface -> "network-interface"
    | Load_balancer -> "load-balancer"
    | Unknown_value v -> v)

let verified_access_endpoint_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let verified_access_endpoint_protocol_to_query path (x : verified_access_endpoint_protocol) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Tcp -> "tcp" | Https -> "https" | Http -> "http" | Unknown_value v -> v)

let verified_access_endpoint_port_number_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let verified_access_endpoint_attachment_type_to_query path
    (x : verified_access_endpoint_attachment_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Vpc -> "vpc" | Unknown_value v -> v)

let security_group_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_id_to_query path xs

let network_interface_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let verified_access_endpoint_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    verified_access_endpoint_id_to_query path xs

let verification_method_to_query path (x : verification_method) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Dns_token -> "dns-token"
    | Remarks_x509 -> "remarks-x509"
    | Unknown_value v -> v)

let v_cpu_count_range_request_to_query path (x : v_cpu_count_range_request) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      integer_to_query (List.append path [ "Min" ]) x.min;
    ]

let v_cpu_count_range_to_query path (x : v_cpu_count_range) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> integer_to_query (List.append path [ "Min" ]) v);
    ]

let user_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let user_id_group_pair_to_query path (x : user_id_group_pair) =
  List.concat
    [
      (match x.peering_status with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PeeringStatus" ]) v);
      (match x.vpc_peering_connection_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VpcPeeringConnectionId" ]) v);
      (match x.vpc_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VpcId" ]) v);
      (match x.group_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "GroupId" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "GroupName" ]) v);
      (match x.user_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UserId" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let user_id_group_pair_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query user_id_group_pair_to_query path xs

let user_group_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let user_data_to_query path (x : user_data) =
  List.concat
    [
      (match x.data with None -> [] | Some v -> string__to_query (List.append path [ "Data" ]) v);
    ]

let user_bucket_to_query path (x : user_bucket) =
  List.concat
    [
      (match x.s3_key with
      | None -> []
      | Some v -> string__to_query (List.append path [ "S3Key" ]) v);
      (match x.s3_bucket with
      | None -> []
      | Some v -> string__to_query (List.append path [ "S3Bucket" ]) v);
    ]

let security_group_name_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ip_range_to_query path (x : ip_range) =
  List.concat
    [
      (match x.cidr_ip with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrIp" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let ip_range_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query ip_range_to_query path xs

let ipv6_range_to_query path (x : ipv6_range) =
  List.concat
    [
      (match x.cidr_ipv6 with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrIpv6" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let ipv6_range_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query ipv6_range_to_query path xs

let prefix_list_id_to_query path (x : prefix_list_id) =
  List.concat
    [
      (match x.prefix_list_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrefixListId" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let prefix_list_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query prefix_list_id_to_query path xs

let ip_permission_to_query path (x : ip_permission) =
  List.concat
    [
      (match x.prefix_list_ids with
      | None -> []
      | Some v -> prefix_list_id_list_to_query (List.append path [ "PrefixListIds" ]) v);
      (match x.ipv6_ranges with
      | None -> []
      | Some v -> ipv6_range_list_to_query (List.append path [ "Ipv6Ranges" ]) v);
      (match x.ip_ranges with
      | None -> []
      | Some v -> ip_range_list_to_query (List.append path [ "IpRanges" ]) v);
      (match x.user_id_group_pairs with
      | None -> []
      | Some v -> user_id_group_pair_list_to_query (List.append path [ "Groups" ]) v);
      (match x.to_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ToPort" ]) v);
      (match x.from_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "FromPort" ]) v);
      (match x.ip_protocol with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpProtocol" ]) v);
    ]

let ip_permission_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query ip_permission_to_query path xs

let security_group_rule_description_to_query path (x : security_group_rule_description) =
  List.concat
    [
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.security_group_rule_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SecurityGroupRuleId" ]) v);
    ]

let security_group_rule_description_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    security_group_rule_description_to_query path xs

let update_security_group_rule_descriptions_ingress_request_to_query path
    (x : update_security_group_rule_descriptions_ingress_request) =
  List.concat
    [
      (match x.security_group_rule_descriptions with
      | None -> []
      | Some v ->
          security_group_rule_description_list_to_query
            (List.append path [ "SecurityGroupRuleDescription" ])
            v);
      (match x.ip_permissions with
      | None -> []
      | Some v -> ip_permission_list_to_query (List.append path [ "IpPermissions" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> security_group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.group_id with
      | None -> []
      | Some v -> security_group_id_to_query (List.append path [ "GroupId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let update_security_group_rule_descriptions_egress_request_to_query path
    (x : update_security_group_rule_descriptions_egress_request) =
  List.concat
    [
      (match x.security_group_rule_descriptions with
      | None -> []
      | Some v ->
          security_group_rule_description_list_to_query
            (List.append path [ "SecurityGroupRuleDescription" ])
            v);
      (match x.ip_permissions with
      | None -> []
      | Some v -> ip_permission_list_to_query (List.append path [ "IpPermissions" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> security_group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.group_id with
      | None -> []
      | Some v -> security_group_id_to_query (List.append path [ "GroupId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let capacity_reservation_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let update_interruptible_capacity_reservation_allocation_request_to_query path
    (x : update_interruptible_capacity_reservation_allocation_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      integer_to_query (List.append path [ "TargetInstanceCount" ]) x.target_instance_count;
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
    ]

let boxed_boolean_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.bool_field path v

let update_capacity_manager_organizations_access_request_to_query path
    (x : update_capacity_manager_organizations_access_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      boxed_boolean_to_query (List.append path [ "OrganizationsAccess" ]) x.organizations_access;
    ]

let update_capacity_manager_monitored_tag_keys_request_to_query path
    (x : update_capacity_manager_monitored_tag_keys_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.deactivate_tag_keys with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "DeactivateTagKey" ]) v);
      (match x.activate_tag_keys with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "ActivateTagKey" ]) v);
    ]

let instance_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let instance_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query instance_id_to_query path xs

let unmonitor_instances_request_to_query path (x : unmonitor_instances_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      instance_id_string_list_to_query (List.append path [ "InstanceId" ]) x.instance_ids;
    ]

let unlock_snapshot_request_to_query path (x : unlock_snapshot_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      snapshot_id_to_query (List.append path [ "SnapshotId" ]) x.snapshot_id;
    ]

let unlimited_supported_instance_family_to_query path (x : unlimited_supported_instance_family) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with T4g -> "t4g" | T3a -> "t3a" | T3 -> "t3" | T2 -> "t2" | Unknown_value v -> v)

let nat_gateway_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let availability_zone_name_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let availability_zone_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ip_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let drain_seconds_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let unassign_private_nat_gateway_address_request_to_query path
    (x : unassign_private_nat_gateway_address_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_drain_duration_seconds with
      | None -> []
      | Some v -> drain_seconds_to_query (List.append path [ "MaxDrainDurationSeconds" ]) v);
      ip_list_to_query (List.append path [ "PrivateIpAddress" ]) x.private_ip_addresses;
      nat_gateway_id_to_query (List.append path [ "NatGatewayId" ]) x.nat_gateway_id;
    ]

let ip_prefix_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let private_ip_address_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let unassign_private_ip_addresses_request_to_query path (x : unassign_private_ip_addresses_request)
    =
  List.concat
    [
      (match x.private_ip_addresses with
      | None -> []
      | Some v ->
          private_ip_address_string_list_to_query (List.append path [ "PrivateIpAddress" ]) v);
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
      (match x.ipv4_prefixes with
      | None -> []
      | Some v -> ip_prefix_list_to_query (List.append path [ "Ipv4Prefix" ]) v);
    ]

let ipv6_address_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let unassign_ipv6_addresses_request_to_query path (x : unassign_ipv6_addresses_request) =
  List.concat
    [
      (match x.ipv6_addresses with
      | None -> []
      | Some v -> ipv6_address_list_to_query (List.append path [ "Ipv6Addresses" ]) v);
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
      (match x.ipv6_prefixes with
      | None -> []
      | Some v -> ip_prefix_list_to_query (List.append path [ "Ipv6Prefix" ]) v);
    ]

let trunk_interface_association_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let trunk_interface_association_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    trunk_interface_association_id_to_query path xs

let transport_protocol_to_query path (x : transport_protocol) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Udp -> "udp" | Tcp -> "tcp" | Unknown_value v -> v)

let dns_support_value_to_query path (x : dns_support_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let security_group_referencing_support_value_to_query path
    (x : security_group_referencing_support_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let ipv6_support_value_to_query path (x : ipv6_support_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let appliance_mode_support_value_to_query path (x : appliance_mode_support_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let transit_gateway_subnet_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query subnet_id_to_query path xs

let transit_gateway_attachment_resource_type_to_query path
    (x : transit_gateway_attachment_resource_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Client_vpn -> "client-vpn"
    | Network_function -> "network-function"
    | Tgw_peering -> "tgw-peering"
    | Peering -> "peering"
    | Connect -> "connect"
    | Direct_connect_gateway -> "direct-connect-gateway"
    | Vpn_concentrator -> "vpn-concentrator"
    | Vpn -> "vpn"
    | Vpc -> "vpc"
    | Unknown_value v -> v)

let transit_gateway_route_table_announcement_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let transit_gateway_route_table_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let transit_gateway_route_table_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    transit_gateway_route_table_id_to_query path xs

let transit_gateway_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let transit_gateway_route_table_announcement_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    transit_gateway_route_table_announcement_id_to_query path xs

let prefix_list_resource_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let auto_accept_shared_attachments_value_to_query path (x : auto_accept_shared_attachments_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let default_route_table_association_value_to_query path (x : default_route_table_association_value)
    =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let default_route_table_propagation_value_to_query path (x : default_route_table_propagation_value)
    =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let multicast_support_value_to_query path (x : multicast_support_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let transit_gateway_cidr_block_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let transit_gateway_request_options_to_query path (x : transit_gateway_request_options) =
  List.concat
    [
      (match x.transit_gateway_cidr_blocks with
      | None -> []
      | Some v ->
          transit_gateway_cidr_block_string_list_to_query
            (List.append path [ "TransitGatewayCidrBlocks" ])
            v);
      (match x.multicast_support with
      | None -> []
      | Some v -> multicast_support_value_to_query (List.append path [ "MulticastSupport" ]) v);
      (match x.security_group_referencing_support with
      | None -> []
      | Some v ->
          security_group_referencing_support_value_to_query
            (List.append path [ "SecurityGroupReferencingSupport" ])
            v);
      (match x.dns_support with
      | None -> []
      | Some v -> dns_support_value_to_query (List.append path [ "DnsSupport" ]) v);
      (match x.vpn_ecmp_support with
      | None -> []
      | Some v -> vpn_ecmp_support_value_to_query (List.append path [ "VpnEcmpSupport" ]) v);
      (match x.default_route_table_propagation with
      | None -> []
      | Some v ->
          default_route_table_propagation_value_to_query
            (List.append path [ "DefaultRouteTablePropagation" ])
            v);
      (match x.default_route_table_association with
      | None -> []
      | Some v ->
          default_route_table_association_value_to_query
            (List.append path [ "DefaultRouteTableAssociation" ])
            v);
      (match x.auto_accept_shared_attachments with
      | None -> []
      | Some v ->
          auto_accept_shared_attachments_value_to_query
            (List.append path [ "AutoAcceptSharedAttachments" ])
            v);
      (match x.amazon_side_asn with
      | None -> []
      | Some v -> long_to_query (List.append path [ "AmazonSideAsn" ]) v);
    ]

let transit_gateway_policy_table_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let transit_gateway_policy_table_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    transit_gateway_policy_table_id_to_query path xs

let dynamic_routing_value_to_query path (x : dynamic_routing_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let transit_gateway_network_interface_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query network_interface_id_to_query path
    xs

let igmpv2_support_value_to_query path (x : igmpv2_support_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let static_sources_support_value_to_query path (x : static_sources_support_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let auto_accept_shared_associations_value_to_query path (x : auto_accept_shared_associations_value)
    =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let transit_gateway_multicast_domain_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let transit_gateway_multicast_domain_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    transit_gateway_multicast_domain_id_to_query path xs

let transit_gateway_metering_policy_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let transit_gateway_metering_policy_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    transit_gateway_metering_policy_id_to_query path xs

let transit_gateway_metering_payer_type_to_query path (x : transit_gateway_metering_payer_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Transit_gateway_owner -> "transit-gateway-owner"
    | Destination_attachment_owner -> "destination-attachment-owner"
    | Source_attachment_owner -> "source-attachment-owner"
    | Unknown_value v -> v)

let transit_gateway_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let transit_gateway_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query transit_gateway_id_to_query path xs

let transit_gateway_connect_request_bgp_options_to_query path
    (x : transit_gateway_connect_request_bgp_options) =
  List.concat
    [
      (match x.peer_asn with
      | None -> []
      | Some v -> long_to_query (List.append path [ "PeerAsn" ]) v);
    ]

let transit_gateway_connect_peer_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let inside_cidr_blocks_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let protocol_value_to_query path (x : protocol_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Gre -> "gre" | Unknown_value v -> v)

let transit_gateway_connect_peer_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    transit_gateway_connect_peer_id_to_query path xs

let client_vpn_availability_zone_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query availability_zone_name_to_query
    path xs

let client_vpn_availability_zone_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query availability_zone_id_to_query path
    xs

let transit_gateway_configuration_input_structure_to_query path
    (x : transit_gateway_configuration_input_structure) =
  List.concat
    [
      (match x.availability_zone_ids with
      | None -> []
      | Some v ->
          client_vpn_availability_zone_id_set_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zones with
      | None -> []
      | Some v ->
          client_vpn_availability_zone_set_to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.transit_gateway_id with
      | None -> []
      | Some v -> transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) v);
    ]

let client_vpn_endpoint_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let transit_gateway_attachment_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    transit_gateway_attachment_id_to_query path xs

let transit_association_gateway_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let traffic_type_to_query path (x : traffic_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with ALL -> "ALL" | REJECT -> "REJECT" | ACCEPT -> "ACCEPT" | Unknown_value v -> v)

let traffic_mirroring_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let traffic_mirror_target_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let traffic_mirror_target_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query traffic_mirror_target_id_to_query
    path xs

let traffic_mirror_session_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let traffic_mirror_session_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query traffic_mirror_session_id_to_query
    path xs

let traffic_mirror_session_field_to_query path (x : traffic_mirror_session_field) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Virtual_network_id -> "virtual-network-id"
    | Description -> "description"
    | Packet_length -> "packet-length"
    | Unknown_value v -> v)

let traffic_mirror_session_field_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    traffic_mirror_session_field_to_query path xs

let traffic_mirror_rule_action_to_query path (x : traffic_mirror_rule_action) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Reject -> "reject" | Accept -> "accept" | Unknown_value v -> v)

let traffic_mirror_port_range_request_to_query path (x : traffic_mirror_port_range_request) =
  List.concat
    [
      (match x.to_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ToPort" ]) v);
      (match x.from_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "FromPort" ]) v);
    ]

let traffic_mirror_network_service_to_query path (x : traffic_mirror_network_service) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Amazon_dns -> "amazon-dns" | Unknown_value v -> v)

let traffic_mirror_network_service_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    traffic_mirror_network_service_to_query path xs

let traffic_direction_to_query path (x : traffic_direction) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Egress -> "egress" | Ingress -> "ingress" | Unknown_value v -> v)

let traffic_mirror_filter_rule_id_with_resolver_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let traffic_mirror_filter_rule_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    traffic_mirror_filter_rule_id_with_resolver_to_query path xs

let traffic_mirror_filter_rule_field_to_query path (x : traffic_mirror_filter_rule_field) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Description -> "description"
    | Protocol -> "protocol"
    | Source_port_range -> "source-port-range"
    | Destination_port_range -> "destination-port-range"
    | Unknown_value v -> v)

let traffic_mirror_filter_rule_field_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    traffic_mirror_filter_rule_field_to_query path xs

let traffic_mirror_filter_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let traffic_mirror_filter_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query traffic_mirror_filter_id_to_query
    path xs

let traffic_ip_address_type_to_query path (x : traffic_ip_address_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Dual_stack -> "dual-stack"
    | Ipv6 -> "ipv6"
    | Ipv4 -> "ipv4"
    | Unknown_value v -> v)

let tpm_support_values_to_query path (x : tpm_support_values) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with V2_0 -> "v2.0" | Unknown_value v -> v)

let double_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.float_field path v

let total_local_storage_gb_request_to_query path (x : total_local_storage_gb_request) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> double_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> double_to_query (List.append path [ "Min" ]) v);
    ]

let total_local_storage_g_b_to_query path (x : total_local_storage_g_b) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> double_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> double_to_query (List.append path [ "Min" ]) v);
    ]

let resource_statement_request_to_query path (x : resource_statement_request) =
  List.concat
    [
      (match x.resource_types with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "ResourceType" ]) v);
      (match x.resources with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "Resource" ]) v);
    ]

let through_resources_statement_request_to_query path (x : through_resources_statement_request) =
  List.concat
    [
      (match x.resource_statement with
      | None -> []
      | Some v -> resource_statement_request_to_query (List.append path [ "ResourceStatement" ]) v);
    ]

let through_resources_statement_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    through_resources_statement_request_to_query path xs

let terminate_instances_request_to_query path (x : terminate_instances_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.skip_os_shutdown with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SkipOsShutdown" ]) v);
      (match x.force with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Force" ]) v);
      instance_id_string_list_to_query (List.append path [ "InstanceId" ]) x.instance_ids;
    ]

let terminate_client_vpn_connections_request_to_query path
    (x : terminate_client_vpn_connections_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.username with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Username" ]) v);
      (match x.connection_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ConnectionId" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let target_storage_tier_to_query path (x : target_storage_tier) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Archive -> "archive" | Unknown_value v -> v)

let target_group_to_query path (x : target_group) =
  List.concat
    [ (match x.arn with None -> [] | Some v -> string__to_query (List.append path [ "Arn" ]) v) ]

let target_groups_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query target_group_to_query path xs

let target_groups_config_to_query path (x : target_groups_config) =
  List.concat
    [
      (match x.target_groups with
      | None -> []
      | Some v -> target_groups_to_query (List.append path [ "TargetGroups" ]) v);
    ]

let reserved_instances_offering_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let target_configuration_request_to_query path (x : target_configuration_request) =
  List.concat
    [
      reserved_instances_offering_id_to_query (List.append path [ "OfferingId" ]) x.offering_id;
      (match x.instance_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "InstanceCount" ]) v);
    ]

let target_configuration_request_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    target_configuration_request_to_query path xs

let target_capacity_unit_type_to_query path (x : target_capacity_unit_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | UNITS -> "units"
    | MEMORY_MIB -> "memory-mib"
    | VCPU -> "vcpu"
    | Unknown_value v -> v)

let default_target_capacity_type_to_query path (x : default_target_capacity_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | RESERVED_CAPACITY -> "reserved-capacity"
    | CAPACITY_BLOCK -> "capacity-block"
    | ON_DEMAND -> "on-demand"
    | SPOT -> "spot"
    | Unknown_value v -> v)

let target_capacity_specification_request_to_query path (x : target_capacity_specification_request)
    =
  List.concat
    [
      (match x.target_capacity_unit_type with
      | None -> []
      | Some v ->
          target_capacity_unit_type_to_query (List.append path [ "TargetCapacityUnitType" ]) v);
      (match x.default_target_capacity_type with
      | None -> []
      | Some v ->
          default_target_capacity_type_to_query (List.append path [ "DefaultTargetCapacityType" ]) v);
      (match x.spot_target_capacity with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SpotTargetCapacity" ]) v);
      (match x.on_demand_target_capacity with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "OnDemandTargetCapacity" ]) v);
      integer_to_query (List.append path [ "TotalTargetCapacity" ]) x.total_target_capacity;
    ]

let taggable_resource_type_to_query path (x : taggable_resource_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Auto_scaling_group -> "auto-scaling-group"
    | Instance -> "instance"
    | Network_interface -> "network-interface"
    | Unknown_value v -> v)

let taggable_resource_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let resource_type_to_query path (x : resource_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Capacity_reservation_cancellation_quote -> "capacity-reservation-cancellation-quote"
    | Ipam_pool_allocation -> "ipam-pool-allocation"
    | Vpn_concentrator -> "vpn-concentrator"
    | Capacity_manager_data_export -> "capacity-manager-data-export"
    | Secondary_subnet -> "secondary-subnet"
    | Secondary_network -> "secondary-network"
    | Secondary_interface -> "secondary-interface"
    | Ipam_prefix_list_resolver_target -> "ipam-prefix-list-resolver-target"
    | Ipam_policy -> "ipam-policy"
    | Ipam_prefix_list_resolver -> "ipam-prefix-list-resolver"
    | Mac_modification_task -> "mac-modification-task"
    | Capacity_block -> "capacity-block"
    | Ipam_external_resource_verification_token -> "ipam-external-resource-verification-token"
    | Verified_access_endpoint_target -> "verified-access-endpoint-target"
    | Instance_connect_endpoint -> "instance-connect-endpoint"
    | Ipam_resource_discovery_association -> "ipam-resource-discovery-association"
    | Ipam_resource_discovery -> "ipam-resource-discovery"
    | Route_server_peer -> "route-server-peer"
    | Route_server_endpoint -> "route-server-endpoint"
    | Route_server -> "route-server"
    | Vpc_encryption_control -> "vpc-encryption-control"
    | Vpc_block_public_access_exclusion -> "vpc-block-public-access-exclusion"
    | Vpn_connection_device_type -> "vpn-connection-device-type"
    | Verified_access_trust_provider -> "verified-access-trust-provider"
    | Verified_access_policy -> "verified-access-policy"
    | Verified_access_endpoint -> "verified-access-endpoint"
    | Verified_access_group -> "verified-access-group"
    | Verified_access_instance -> "verified-access-instance"
    | Vpc_endpoint_connection_device_type -> "vpc-endpoint-connection-device-type"
    | Traffic_mirror_filter_rule -> "traffic-mirror-filter-rule"
    | Capacity_reservation_fleet -> "capacity-reservation-fleet"
    | Vpc_flow_log -> "vpc-flow-log"
    | Vpn_gateway -> "vpn-gateway"
    | Vpn_connection -> "vpn-connection"
    | Vpc_peering_connection -> "vpc-peering-connection"
    | Vpc_endpoint_service_permission -> "vpc-endpoint-service-permission"
    | Vpc_endpoint_service -> "vpc-endpoint-service"
    | Vpc_endpoint_connection -> "vpc-endpoint-connection"
    | Vpc_endpoint -> "vpc-endpoint"
    | Vpc -> "vpc"
    | Volume -> "volume"
    | Transit_gateway_route_table_announcement -> "transit-gateway-route-table-announcement"
    | Transit_gateway_route_table -> "transit-gateway-route-table"
    | Transit_gateway_metering_policy -> "transit-gateway-metering-policy"
    | Transit_gateway_policy_table -> "transit-gateway-policy-table"
    | Transit_gateway_multicast_domain -> "transit-gateway-multicast-domain"
    | Transit_gateway_connect_peer -> "transit-gateway-connect-peer"
    | Transit_gateway_attachment -> "transit-gateway-attachment"
    | Transit_gateway -> "transit-gateway"
    | Traffic_mirror_target -> "traffic-mirror-target"
    | Traffic_mirror_session -> "traffic-mirror-session"
    | Traffic_mirror_filter -> "traffic-mirror-filter"
    | Subnet_cidr_reservation -> "subnet-cidr-reservation"
    | Subnet -> "subnet"
    | Spot_instances_request -> "spot-instances-request"
    | Spot_fleet_request -> "spot-fleet-request"
    | Snapshot -> "snapshot"
    | Service_link_virtual_interface -> "service-link-virtual-interface"
    | Security_group_rule -> "security-group-rule"
    | Security_group -> "security-group"
    | Route_table -> "route-table"
    | Reserved_instances -> "reserved-instances"
    | Replace_root_volume_task -> "replace-root-volume-task"
    | Prefix_list -> "prefix-list"
    | Placement_group -> "placement-group"
    | Outpost_lag -> "outpost-lag"
    | Network_insights_access_scope_analysis -> "network-insights-access-scope-analysis"
    | Network_insights_access_scope -> "network-insights-access-scope"
    | Network_insights_path -> "network-insights-path"
    | Network_insights_analysis -> "network-insights-analysis"
    | Network_interface -> "network-interface"
    | Network_acl -> "network-acl"
    | Natgateway -> "natgateway"
    | Local_gateway_route_table_virtual_interface_group_association ->
        "local-gateway-route-table-virtual-interface-group-association"
    | Local_gateway_route_table_vpc_association -> "local-gateway-route-table-vpc-association"
    | Local_gateway_virtual_interface_group -> "local-gateway-virtual-interface-group"
    | Local_gateway_virtual_interface -> "local-gateway-virtual-interface"
    | Local_gateway_route_table -> "local-gateway-route-table"
    | Local_gateway -> "local-gateway"
    | Launch_template -> "launch-template"
    | Key_pair -> "key-pair"
    | Ipv6pool_ec2 -> "ipv6pool-ec2"
    | Ipv4pool_ec2 -> "ipv4pool-ec2"
    | Ipam_scope -> "ipam-scope"
    | Ipam_pool -> "ipam-pool"
    | Ipam -> "ipam"
    | Internet_gateway -> "internet-gateway"
    | Instance_event_window -> "instance-event-window"
    | Instance -> "instance"
    | Import_snapshot_task -> "import-snapshot-task"
    | Import_image_task -> "import-image-task"
    | Image_usage_report -> "image-usage-report"
    | Image -> "image"
    | Host_reservation -> "host-reservation"
    | Fpga_image -> "fpga-image"
    | Fleet -> "fleet"
    | Export_instance_task -> "export-instance-task"
    | Export_image_task -> "export-image-task"
    | Elastic_gpu -> "elastic-gpu"
    | Elastic_ip -> "elastic-ip"
    | Egress_only_internet_gateway -> "egress-only-internet-gateway"
    | Dhcp_options -> "dhcp-options"
    | Dedicated_host -> "dedicated-host"
    | Declarative_policies_report -> "declarative-policies-report"
    | Coip_pool -> "coip-pool"
    | Carrier_gateway -> "carrier-gateway"
    | Customer_gateway -> "customer-gateway"
    | Client_vpn_endpoint -> "client-vpn-endpoint"
    | Capacity_reservation -> "capacity-reservation"
    | Unknown_value v -> v)

let tag_specification_to_query path (x : tag_specification) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tag" ]) v);
      (match x.resource_type with
      | None -> []
      | Some v -> resource_type_to_query (List.append path [ "ResourceType" ]) v);
    ]

let tag_specification_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query tag_specification_to_query path xs

let tag_key_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let tag_key_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query tag_key_to_query path xs

let tag_field_specification_request_to_query path (x : tag_field_specification_request) =
  List.concat
    [
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKey" ]) v);
      (match x.resource_type with
      | None -> []
      | Some v -> taggable_resource_type_to_query (List.append path [ "ResourceType" ]) v);
    ]

let tag_field_specification_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    tag_field_specification_request_to_query path xs

let metric_type_to_query path (x : metric_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Aggregate_latency -> "aggregate-latency" | Unknown_value v -> v)

let statistic_type_to_query path (x : statistic_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with P50 -> "p50" | Unknown_value v -> v)

let period_type_to_query path (x : period_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | One_week -> "one-week"
    | One_day -> "one-day"
    | Three_hours -> "three-hours"
    | One_hour -> "one-hour"
    | Fifteen_minutes -> "fifteen-minutes"
    | Five_minutes -> "five-minutes"
    | Unknown_value v -> v)

let coip_pool_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let subnet_cidr_association_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let hostname_type_to_query path (x : hostname_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Resource_name -> "resource-name" | Ip_name -> "ip-name" | Unknown_value v -> v)

let subnet_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query subnet_id_to_query path xs

let subnet_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query subnet_id_to_query path xs

let subnet_configuration_to_query path (x : subnet_configuration) =
  List.concat
    [
      (match x.ipv6 with None -> [] | Some v -> string__to_query (List.append path [ "Ipv6" ]) v);
      (match x.ipv4 with None -> [] | Some v -> string__to_query (List.append path [ "Ipv4" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
    ]

let subnet_configurations_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query subnet_configuration_to_query path
    xs

let subnet_cidr_reservation_type_to_query path (x : subnet_cidr_reservation_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Explicit -> "explicit" | Prefix -> "prefix" | Unknown_value v -> v)

let subnet_cidr_reservation_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let storage_location_to_query path (x : storage_location) =
  List.concat
    [
      (match x.key with None -> [] | Some v -> string__to_query (List.append path [ "Key" ]) v);
      (match x.bucket with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Bucket" ]) v);
    ]

let blob_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.blob_field path v

let s3_storage_upload_policy_signature_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let s3_storage_to_query path (x : s3_storage) =
  List.concat
    [
      (match x.upload_policy_signature with
      | None -> []
      | Some v ->
          s3_storage_upload_policy_signature_to_query
            (List.append path [ "UploadPolicySignature" ])
            v);
      (match x.upload_policy with
      | None -> []
      | Some v -> blob_to_query (List.append path [ "UploadPolicy" ]) v);
      (match x.prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Prefix" ]) v);
      (match x.bucket with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Bucket" ]) v);
      (match x.aws_access_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AWSAccessKeyId" ]) v);
    ]

let storage_to_query path (x : storage) =
  List.concat
    [ (match x.s3 with None -> [] | Some v -> s3_storage_to_query (List.append path [ "S3" ]) v) ]

let stop_instances_request_to_query path (x : stop_instances_request) =
  List.concat
    [
      (match x.force with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Force" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.skip_os_shutdown with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SkipOsShutdown" ]) v);
      (match x.hibernate with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Hibernate" ]) v);
      instance_id_string_list_to_query (List.append path [ "InstanceId" ]) x.instance_ids;
    ]

let start_vpc_endpoint_service_private_dns_verification_request_to_query path
    (x : start_vpc_endpoint_service_private_dns_verification_request) =
  List.concat
    [
      vpc_endpoint_service_id_to_query (List.append path [ "ServiceId" ]) x.service_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let network_insights_analysis_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let network_insights_path_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let arn_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query resource_arn_to_query path xs

let port_range_to_query path (x : port_range) =
  List.concat
    [
      (match x.to_ with None -> [] | Some v -> integer_to_query (List.append path [ "To" ]) v);
      (match x.from_ with None -> [] | Some v -> integer_to_query (List.append path [ "From" ]) v);
    ]

let ip_address_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let port_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let start_network_insights_analysis_request_to_query path
    (x : start_network_insights_analysis_request) =
  List.concat
    [
      string__to_query (List.append path [ "ClientToken" ]) x.client_token;
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filter_out_arns with
      | None -> []
      | Some v -> arn_list_to_query (List.append path [ "FilterOutArn" ]) v);
      (match x.filter_in_arns with
      | None -> []
      | Some v -> arn_list_to_query (List.append path [ "FilterInArn" ]) v);
      (match x.additional_accounts with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "AdditionalAccount" ]) v);
      network_insights_path_id_to_query
        (List.append path [ "NetworkInsightsPathId" ])
        x.network_insights_path_id;
    ]

let network_insights_access_scope_analysis_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let network_insights_access_scope_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let start_network_insights_access_scope_analysis_request_to_query path
    (x : start_network_insights_access_scope_analysis_request) =
  List.concat
    [
      string__to_query (List.append path [ "ClientToken" ]) x.client_token;
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      network_insights_access_scope_id_to_query
        (List.append path [ "NetworkInsightsAccessScopeId" ])
        x.network_insights_access_scope_id;
    ]

let start_instances_request_to_query path (x : start_instances_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.additional_info with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AdditionalInfo" ]) v);
      instance_id_string_list_to_query (List.append path [ "InstanceId" ]) x.instance_ids;
    ]

let start_declarative_policies_report_request_to_query path
    (x : start_declarative_policies_report_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      string__to_query (List.append path [ "TargetId" ]) x.target_id;
      (match x.s3_prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "S3Prefix" ]) v);
      string__to_query (List.append path [ "S3Bucket" ]) x.s3_bucket;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let spread_level_to_query path (x : spread_level) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Rack -> "rack" | Host -> "host" | Unknown_value v -> v)

let instance_type_to_query path (x : instance_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Hpc8a_96xlarge -> "hpc8a.96xlarge"
    | M8id_metal_96xl -> "m8id.metal-96xl"
    | M8id_metal_48xl -> "m8id.metal-48xl"
    | M8id_96xlarge -> "m8id.96xlarge"
    | M8id_48xlarge -> "m8id.48xlarge"
    | M8id_32xlarge -> "m8id.32xlarge"
    | M8id_24xlarge -> "m8id.24xlarge"
    | M8id_16xlarge -> "m8id.16xlarge"
    | M8id_12xlarge -> "m8id.12xlarge"
    | M8id_8xlarge -> "m8id.8xlarge"
    | M8id_4xlarge -> "m8id.4xlarge"
    | M8id_2xlarge -> "m8id.2xlarge"
    | M8id_xlarge -> "m8id.xlarge"
    | M8id_large -> "m8id.large"
    | C8id_metal_96xl -> "c8id.metal-96xl"
    | C8id_metal_48xl -> "c8id.metal-48xl"
    | C8id_96xlarge -> "c8id.96xlarge"
    | C8id_48xlarge -> "c8id.48xlarge"
    | C8id_32xlarge -> "c8id.32xlarge"
    | C8id_24xlarge -> "c8id.24xlarge"
    | C8id_16xlarge -> "c8id.16xlarge"
    | C8id_12xlarge -> "c8id.12xlarge"
    | C8id_8xlarge -> "c8id.8xlarge"
    | C8id_4xlarge -> "c8id.4xlarge"
    | C8id_2xlarge -> "c8id.2xlarge"
    | C8id_xlarge -> "c8id.xlarge"
    | C8id_large -> "c8id.large"
    | R8id_metal_96xl -> "r8id.metal-96xl"
    | R8id_metal_48xl -> "r8id.metal-48xl"
    | R8id_96xlarge -> "r8id.96xlarge"
    | R8id_48xlarge -> "r8id.48xlarge"
    | R8id_32xlarge -> "r8id.32xlarge"
    | R8id_24xlarge -> "r8id.24xlarge"
    | R8id_16xlarge -> "r8id.16xlarge"
    | R8id_12xlarge -> "r8id.12xlarge"
    | R8id_8xlarge -> "r8id.8xlarge"
    | R8id_4xlarge -> "r8id.4xlarge"
    | R8id_2xlarge -> "r8id.2xlarge"
    | R8id_xlarge -> "r8id.xlarge"
    | R8id_large -> "r8id.large"
    | G7e_48xlarge -> "g7e.48xlarge"
    | G7e_24xlarge -> "g7e.24xlarge"
    | G7e_12xlarge -> "g7e.12xlarge"
    | G7e_8xlarge -> "g7e.8xlarge"
    | G7e_4xlarge -> "g7e.4xlarge"
    | G7e_2xlarge -> "g7e.2xlarge"
    | Mac_m4max_metal -> "mac-m4max.metal"
    | X8i_metal_96xl -> "x8i.metal-96xl"
    | X8i_metal_48xl -> "x8i.metal-48xl"
    | X8i_96xlarge -> "x8i.96xlarge"
    | X8i_64xlarge -> "x8i.64xlarge"
    | X8i_48xlarge -> "x8i.48xlarge"
    | X8i_32xlarge -> "x8i.32xlarge"
    | X8i_24xlarge -> "x8i.24xlarge"
    | X8i_16xlarge -> "x8i.16xlarge"
    | X8i_12xlarge -> "x8i.12xlarge"
    | X8i_8xlarge -> "x8i.8xlarge"
    | X8i_4xlarge -> "x8i.4xlarge"
    | X8i_2xlarge -> "x8i.2xlarge"
    | X8i_xlarge -> "x8i.xlarge"
    | X8i_large -> "x8i.large"
    | M8azn_metal_24xl -> "m8azn.metal-24xl"
    | M8azn_metal_12xl -> "m8azn.metal-12xl"
    | M8azn_24xlarge -> "m8azn.24xlarge"
    | M8azn_12xlarge -> "m8azn.12xlarge"
    | M8azn_6xlarge -> "m8azn.6xlarge"
    | M8azn_3xlarge -> "m8azn.3xlarge"
    | M8azn_xlarge -> "m8azn.xlarge"
    | M8azn_large -> "m8azn.large"
    | M8azn_medium -> "m8azn.medium"
    | X8aedz_xlarge -> "x8aedz.xlarge"
    | X8aedz_metal_24xl -> "x8aedz.metal-24xl"
    | X8aedz_metal_12xl -> "x8aedz.metal-12xl"
    | X8aedz_large -> "x8aedz.large"
    | X8aedz_6xlarge -> "x8aedz.6xlarge"
    | X8aedz_3xlarge -> "x8aedz.3xlarge"
    | X8aedz_24xlarge -> "x8aedz.24xlarge"
    | X8aedz_12xlarge -> "x8aedz.12xlarge"
    | M8gn_metal_48xl -> "m8gn.metal-48xl"
    | M8gn_metal_24xl -> "m8gn.metal-24xl"
    | M8gn_xlarge -> "m8gn.xlarge"
    | M8gn_medium -> "m8gn.medium"
    | M8gn_large -> "m8gn.large"
    | M8gn_8xlarge -> "m8gn.8xlarge"
    | M8gn_4xlarge -> "m8gn.4xlarge"
    | M8gn_48xlarge -> "m8gn.48xlarge"
    | M8gn_2xlarge -> "m8gn.2xlarge"
    | M8gn_24xlarge -> "m8gn.24xlarge"
    | M8gn_16xlarge -> "m8gn.16xlarge"
    | M8gn_12xlarge -> "m8gn.12xlarge"
    | M8gb_metal_48xl -> "m8gb.metal-48xl"
    | M8gb_metal_24xl -> "m8gb.metal-24xl"
    | M8gb_48xlarge -> "m8gb.48xlarge"
    | M8gb_xlarge -> "m8gb.xlarge"
    | M8gb_medium -> "m8gb.medium"
    | M8gb_large -> "m8gb.large"
    | M8gb_8xlarge -> "m8gb.8xlarge"
    | M8gb_4xlarge -> "m8gb.4xlarge"
    | M8gb_2xlarge -> "m8gb.2xlarge"
    | M8gb_24xlarge -> "m8gb.24xlarge"
    | M8gb_16xlarge -> "m8gb.16xlarge"
    | M8gb_12xlarge -> "m8gb.12xlarge"
    | C8gb_metal_48xl -> "c8gb.metal-48xl"
    | C8gb_48xlarge -> "c8gb.48xlarge"
    | C8gb_xlarge -> "c8gb.xlarge"
    | C8gb_metal_24xl -> "c8gb.metal-24xl"
    | C8gb_medium -> "c8gb.medium"
    | C8gb_large -> "c8gb.large"
    | C8gb_8xlarge -> "c8gb.8xlarge"
    | C8gb_4xlarge -> "c8gb.4xlarge"
    | C8gb_2xlarge -> "c8gb.2xlarge"
    | C8gb_24xlarge -> "c8gb.24xlarge"
    | C8gb_16xlarge -> "c8gb.16xlarge"
    | C8gb_12xlarge -> "c8gb.12xlarge"
    | C8a_metal_48xl -> "c8a.metal-48xl"
    | C8a_metal_24xl -> "c8a.metal-24xl"
    | C8a_48xlarge -> "c8a.48xlarge"
    | C8a_24xlarge -> "c8a.24xlarge"
    | C8a_16xlarge -> "c8a.16xlarge"
    | C8a_12xlarge -> "c8a.12xlarge"
    | C8a_8xlarge -> "c8a.8xlarge"
    | C8a_4xlarge -> "c8a.4xlarge"
    | C8a_2xlarge -> "c8a.2xlarge"
    | C8a_xlarge -> "c8a.xlarge"
    | C8a_large -> "c8a.large"
    | C8a_medium -> "c8a.medium"
    | P6_b300_48xlarge -> "p6-b300.48xlarge"
    | R8a_metal_48xl -> "r8a.metal-48xl"
    | R8a_metal_24xl -> "r8a.metal-24xl"
    | R8a_48xlarge -> "r8a.48xlarge"
    | R8a_24xlarge -> "r8a.24xlarge"
    | R8a_16xlarge -> "r8a.16xlarge"
    | R8a_12xlarge -> "r8a.12xlarge"
    | R8a_8xlarge -> "r8a.8xlarge"
    | R8a_4xlarge -> "r8a.4xlarge"
    | R8a_2xlarge -> "r8a.2xlarge"
    | R8a_xlarge -> "r8a.xlarge"
    | R8a_large -> "r8a.large"
    | R8a_medium -> "r8a.medium"
    | Trn2_3xlarge -> "trn2.3xlarge"
    | M8a_metal_48xl -> "m8a.metal-48xl"
    | M8a_metal_24xl -> "m8a.metal-24xl"
    | M8a_48xlarge -> "m8a.48xlarge"
    | M8a_24xlarge -> "m8a.24xlarge"
    | M8a_16xlarge -> "m8a.16xlarge"
    | M8a_12xlarge -> "m8a.12xlarge"
    | M8a_8xlarge -> "m8a.8xlarge"
    | M8a_4xlarge -> "m8a.4xlarge"
    | M8a_2xlarge -> "m8a.2xlarge"
    | M8a_xlarge -> "m8a.xlarge"
    | M8a_large -> "m8a.large"
    | M8a_medium -> "m8a.medium"
    | R8gb_metal_24xl -> "r8gb.metal-24xl"
    | R8gb_24xlarge -> "r8gb.24xlarge"
    | R8gb_16xlarge -> "r8gb.16xlarge"
    | R8gb_12xlarge -> "r8gb.12xlarge"
    | R8gb_8xlarge -> "r8gb.8xlarge"
    | R8gb_4xlarge -> "r8gb.4xlarge"
    | R8gb_2xlarge -> "r8gb.2xlarge"
    | R8gb_xlarge -> "r8gb.xlarge"
    | R8gb_large -> "r8gb.large"
    | R8gb_medium -> "r8gb.medium"
    | C8i_flex_16xlarge -> "c8i-flex.16xlarge"
    | C8i_flex_12xlarge -> "c8i-flex.12xlarge"
    | C8i_flex_8xlarge -> "c8i-flex.8xlarge"
    | C8i_flex_4xlarge -> "c8i-flex.4xlarge"
    | C8i_flex_2xlarge -> "c8i-flex.2xlarge"
    | C8i_flex_xlarge -> "c8i-flex.xlarge"
    | C8i_flex_large -> "c8i-flex.large"
    | C8i_metal_96xl -> "c8i.metal-96xl"
    | C8i_metal_48xl -> "c8i.metal-48xl"
    | C8i_96xlarge -> "c8i.96xlarge"
    | C8i_48xlarge -> "c8i.48xlarge"
    | C8i_32xlarge -> "c8i.32xlarge"
    | C8i_24xlarge -> "c8i.24xlarge"
    | C8i_16xlarge -> "c8i.16xlarge"
    | C8i_12xlarge -> "c8i.12xlarge"
    | C8i_8xlarge -> "c8i.8xlarge"
    | C8i_4xlarge -> "c8i.4xlarge"
    | C8i_2xlarge -> "c8i.2xlarge"
    | C8i_xlarge -> "c8i.xlarge"
    | C8i_large -> "c8i.large"
    | R8gn_metal_48xl -> "r8gn.metal-48xl"
    | R8gn_metal_24xl -> "r8gn.metal-24xl"
    | R8gn_48xlarge -> "r8gn.48xlarge"
    | R8gn_24xlarge -> "r8gn.24xlarge"
    | R8gn_16xlarge -> "r8gn.16xlarge"
    | R8gn_12xlarge -> "r8gn.12xlarge"
    | R8gn_8xlarge -> "r8gn.8xlarge"
    | R8gn_4xlarge -> "r8gn.4xlarge"
    | R8gn_2xlarge -> "r8gn.2xlarge"
    | R8gn_xlarge -> "r8gn.xlarge"
    | R8gn_large -> "r8gn.large"
    | R8gn_medium -> "r8gn.medium"
    | Mac_m4pro_metal -> "mac-m4pro.metal"
    | Mac_m4_metal -> "mac-m4.metal"
    | I8ge_metal_48xl -> "i8ge.metal-48xl"
    | I8ge_metal_24xl -> "i8ge.metal-24xl"
    | I8ge_48xlarge -> "i8ge.48xlarge"
    | I8ge_24xlarge -> "i8ge.24xlarge"
    | I8ge_18xlarge -> "i8ge.18xlarge"
    | I8ge_12xlarge -> "i8ge.12xlarge"
    | I8ge_6xlarge -> "i8ge.6xlarge"
    | I8ge_3xlarge -> "i8ge.3xlarge"
    | I8ge_2xlarge -> "i8ge.2xlarge"
    | I8ge_xlarge -> "i8ge.xlarge"
    | I8ge_large -> "i8ge.large"
    | M8i_flex_16xlarge -> "m8i-flex.16xlarge"
    | M8i_flex_12xlarge -> "m8i-flex.12xlarge"
    | M8i_flex_8xlarge -> "m8i-flex.8xlarge"
    | M8i_flex_4xlarge -> "m8i-flex.4xlarge"
    | M8i_flex_2xlarge -> "m8i-flex.2xlarge"
    | M8i_flex_xlarge -> "m8i-flex.xlarge"
    | M8i_flex_large -> "m8i-flex.large"
    | M8i_metal_96xl -> "m8i.metal-96xl"
    | M8i_metal_48xl -> "m8i.metal-48xl"
    | M8i_96xlarge -> "m8i.96xlarge"
    | M8i_48xlarge -> "m8i.48xlarge"
    | M8i_32xlarge -> "m8i.32xlarge"
    | M8i_24xlarge -> "m8i.24xlarge"
    | M8i_16xlarge -> "m8i.16xlarge"
    | M8i_12xlarge -> "m8i.12xlarge"
    | M8i_8xlarge -> "m8i.8xlarge"
    | M8i_4xlarge -> "m8i.4xlarge"
    | M8i_2xlarge -> "m8i.2xlarge"
    | M8i_xlarge -> "m8i.xlarge"
    | M8i_large -> "m8i.large"
    | R8i_flex_16xlarge -> "r8i-flex.16xlarge"
    | R8i_flex_12xlarge -> "r8i-flex.12xlarge"
    | R8i_flex_8xlarge -> "r8i-flex.8xlarge"
    | R8i_flex_4xlarge -> "r8i-flex.4xlarge"
    | R8i_flex_2xlarge -> "r8i-flex.2xlarge"
    | R8i_flex_xlarge -> "r8i-flex.xlarge"
    | R8i_flex_large -> "r8i-flex.large"
    | R8i_metal_96xl -> "r8i.metal-96xl"
    | R8i_metal_48xl -> "r8i.metal-48xl"
    | R8i_96xlarge -> "r8i.96xlarge"
    | R8i_48xlarge -> "r8i.48xlarge"
    | R8i_32xlarge -> "r8i.32xlarge"
    | R8i_24xlarge -> "r8i.24xlarge"
    | R8i_16xlarge -> "r8i.16xlarge"
    | R8i_12xlarge -> "r8i.12xlarge"
    | R8i_8xlarge -> "r8i.8xlarge"
    | R8i_4xlarge -> "r8i.4xlarge"
    | R8i_2xlarge -> "r8i.2xlarge"
    | R8i_xlarge -> "r8i.xlarge"
    | R8i_large -> "r8i.large"
    | P5_4xlarge -> "p5.4xlarge"
    | Gr6f_4xlarge -> "gr6f.4xlarge"
    | G6f_4xlarge -> "g6f.4xlarge"
    | G6f_2xlarge -> "g6f.2xlarge"
    | G6f_xlarge -> "g6f.xlarge"
    | G6f_large -> "g6f.large"
    | P6e_gb200_36xlarge -> "p6e-gb200.36xlarge"
    | F2_6xlarge -> "f2.6xlarge"
    | C8gn_metal_48xl -> "c8gn.metal-48xl"
    | C8gn_metal_24xl -> "c8gn.metal-24xl"
    | C8gn_48xlarge -> "c8gn.48xlarge"
    | C8gn_24xlarge -> "c8gn.24xlarge"
    | C8gn_16xlarge -> "c8gn.16xlarge"
    | C8gn_12xlarge -> "c8gn.12xlarge"
    | C8gn_8xlarge -> "c8gn.8xlarge"
    | C8gn_4xlarge -> "c8gn.4xlarge"
    | C8gn_2xlarge -> "c8gn.2xlarge"
    | C8gn_xlarge -> "c8gn.xlarge"
    | C8gn_large -> "c8gn.large"
    | C8gn_medium -> "c8gn.medium"
    | R8gd_metal_48xl -> "r8gd.metal-48xl"
    | R8gd_metal_24xl -> "r8gd.metal-24xl"
    | R8gd_48xlarge -> "r8gd.48xlarge"
    | R8gd_24xlarge -> "r8gd.24xlarge"
    | R8gd_16xlarge -> "r8gd.16xlarge"
    | R8gd_12xlarge -> "r8gd.12xlarge"
    | R8gd_8xlarge -> "r8gd.8xlarge"
    | R8gd_4xlarge -> "r8gd.4xlarge"
    | R8gd_2xlarge -> "r8gd.2xlarge"
    | R8gd_xlarge -> "r8gd.xlarge"
    | R8gd_large -> "r8gd.large"
    | R8gd_medium -> "r8gd.medium"
    | M8gd_metal_48xl -> "m8gd.metal-48xl"
    | M8gd_metal_24xl -> "m8gd.metal-24xl"
    | M8gd_48xlarge -> "m8gd.48xlarge"
    | M8gd_24xlarge -> "m8gd.24xlarge"
    | M8gd_16xlarge -> "m8gd.16xlarge"
    | M8gd_12xlarge -> "m8gd.12xlarge"
    | M8gd_8xlarge -> "m8gd.8xlarge"
    | M8gd_4xlarge -> "m8gd.4xlarge"
    | M8gd_2xlarge -> "m8gd.2xlarge"
    | M8gd_xlarge -> "m8gd.xlarge"
    | M8gd_large -> "m8gd.large"
    | M8gd_medium -> "m8gd.medium"
    | P6_b200_48xlarge -> "p6-b200.48xlarge"
    | I7i_metal_48xl -> "i7i.metal-48xl"
    | I7i_metal_24xl -> "i7i.metal-24xl"
    | I7i_48xlarge -> "i7i.48xlarge"
    | I7i_24xlarge -> "i7i.24xlarge"
    | I7i_16xlarge -> "i7i.16xlarge"
    | I7i_12xlarge -> "i7i.12xlarge"
    | I7i_8xlarge -> "i7i.8xlarge"
    | I7i_4xlarge -> "i7i.4xlarge"
    | I7i_2xlarge -> "i7i.2xlarge"
    | I7i_xlarge -> "i7i.xlarge"
    | I7i_large -> "i7i.large"
    | C8gd_metal_48xl -> "c8gd.metal-48xl"
    | C8gd_metal_24xl -> "c8gd.metal-24xl"
    | C8gd_48xlarge -> "c8gd.48xlarge"
    | C8gd_24xlarge -> "c8gd.24xlarge"
    | C8gd_16xlarge -> "c8gd.16xlarge"
    | C8gd_12xlarge -> "c8gd.12xlarge"
    | C8gd_8xlarge -> "c8gd.8xlarge"
    | C8gd_4xlarge -> "c8gd.4xlarge"
    | C8gd_2xlarge -> "c8gd.2xlarge"
    | C8gd_xlarge -> "c8gd.xlarge"
    | C8gd_large -> "c8gd.large"
    | C8gd_medium -> "c8gd.medium"
    | I8g_48xlarge -> "i8g.48xlarge"
    | I7ie_metal_48xl -> "i7ie.metal-48xl"
    | I7ie_metal_24xl -> "i7ie.metal-24xl"
    | M7i_flex_16xlarge -> "m7i-flex.16xlarge"
    | M7i_flex_12xlarge -> "m7i-flex.12xlarge"
    | C7i_flex_16xlarge -> "c7i-flex.16xlarge"
    | C7i_flex_12xlarge -> "c7i-flex.12xlarge"
    | Trn2_48xlarge -> "trn2.48xlarge"
    | F2_48xlarge -> "f2.48xlarge"
    | F2_12xlarge -> "f2.12xlarge"
    | P5en_48xlarge -> "p5en.48xlarge"
    | P5e_48xlarge -> "p5e.48xlarge"
    | U7inh_32tb_480xlarge -> "u7inh-32tb.480xlarge"
    | U7i_8tb_112xlarge -> "u7i-8tb.112xlarge"
    | U7i_6tb_112xlarge -> "u7i-6tb.112xlarge"
    | I8g_metal_24xl -> "i8g.metal-24xl"
    | I8g_24xlarge -> "i8g.24xlarge"
    | I8g_16xlarge -> "i8g.16xlarge"
    | I8g_12xlarge -> "i8g.12xlarge"
    | I8g_8xlarge -> "i8g.8xlarge"
    | I8g_4xlarge -> "i8g.4xlarge"
    | I8g_2xlarge -> "i8g.2xlarge"
    | I8g_xlarge -> "i8g.xlarge"
    | I8g_large -> "i8g.large"
    | I7ie_48xlarge -> "i7ie.48xlarge"
    | I7ie_24xlarge -> "i7ie.24xlarge"
    | I7ie_18xlarge -> "i7ie.18xlarge"
    | I7ie_12xlarge -> "i7ie.12xlarge"
    | I7ie_6xlarge -> "i7ie.6xlarge"
    | I7ie_3xlarge -> "i7ie.3xlarge"
    | I7ie_2xlarge -> "i7ie.2xlarge"
    | I7ie_xlarge -> "i7ie.xlarge"
    | I7ie_large -> "i7ie.large"
    | X8g_metal_48xl -> "x8g.metal-48xl"
    | X8g_metal_24xl -> "x8g.metal-24xl"
    | X8g_48xlarge -> "x8g.48xlarge"
    | X8g_24xlarge -> "x8g.24xlarge"
    | X8g_16xlarge -> "x8g.16xlarge"
    | X8g_12xlarge -> "x8g.12xlarge"
    | X8g_8xlarge -> "x8g.8xlarge"
    | X8g_4xlarge -> "x8g.4xlarge"
    | X8g_2xlarge -> "x8g.2xlarge"
    | X8g_xlarge -> "x8g.xlarge"
    | X8g_large -> "x8g.large"
    | X8g_medium -> "x8g.medium"
    | M8g_metal_48xl -> "m8g.metal-48xl"
    | M8g_metal_24xl -> "m8g.metal-24xl"
    | M8g_48xlarge -> "m8g.48xlarge"
    | M8g_24xlarge -> "m8g.24xlarge"
    | M8g_16xlarge -> "m8g.16xlarge"
    | M8g_12xlarge -> "m8g.12xlarge"
    | M8g_8xlarge -> "m8g.8xlarge"
    | M8g_4xlarge -> "m8g.4xlarge"
    | M8g_2xlarge -> "m8g.2xlarge"
    | M8g_xlarge -> "m8g.xlarge"
    | M8g_large -> "m8g.large"
    | M8g_medium -> "m8g.medium"
    | C8g_metal_48xl -> "c8g.metal-48xl"
    | C8g_metal_24xl -> "c8g.metal-24xl"
    | C8g_48xlarge -> "c8g.48xlarge"
    | C8g_24xlarge -> "c8g.24xlarge"
    | C8g_16xlarge -> "c8g.16xlarge"
    | C8g_12xlarge -> "c8g.12xlarge"
    | C8g_8xlarge -> "c8g.8xlarge"
    | C8g_4xlarge -> "c8g.4xlarge"
    | C8g_2xlarge -> "c8g.2xlarge"
    | C8g_xlarge -> "c8g.xlarge"
    | C8g_large -> "c8g.large"
    | C8g_medium -> "c8g.medium"
    | G6e_48xlarge -> "g6e.48xlarge"
    | G6e_24xlarge -> "g6e.24xlarge"
    | G6e_16xlarge -> "g6e.16xlarge"
    | G6e_12xlarge -> "g6e.12xlarge"
    | G6e_8xlarge -> "g6e.8xlarge"
    | G6e_4xlarge -> "g6e.4xlarge"
    | G6e_2xlarge -> "g6e.2xlarge"
    | G6e_xlarge -> "g6e.xlarge"
    | Mac2_m1ultra_metal -> "mac2-m1ultra.metal"
    | R8g_metal_48xl -> "r8g.metal-48xl"
    | R8g_metal_24xl -> "r8g.metal-24xl"
    | R8g_48xlarge -> "r8g.48xlarge"
    | R8g_24xlarge -> "r8g.24xlarge"
    | R8g_16xlarge -> "r8g.16xlarge"
    | R8g_12xlarge -> "r8g.12xlarge"
    | R8g_8xlarge -> "r8g.8xlarge"
    | R8g_4xlarge -> "r8g.4xlarge"
    | R8g_2xlarge -> "r8g.2xlarge"
    | R8g_xlarge -> "r8g.xlarge"
    | R8g_large -> "r8g.large"
    | R8g_medium -> "r8g.medium"
    | C7gn_metal -> "c7gn.metal"
    | U7ib_12tb_224xlarge -> "u7ib-12tb.224xlarge"
    | U7in_32tb_224xlarge -> "u7in-32tb.224xlarge"
    | U7in_24tb_224xlarge -> "u7in-24tb.224xlarge"
    | U7in_16tb_224xlarge -> "u7in-16tb.224xlarge"
    | U7i_12tb_224xlarge -> "u7i-12tb.224xlarge"
    | C7i_flex_8xlarge -> "c7i-flex.8xlarge"
    | C7i_flex_4xlarge -> "c7i-flex.4xlarge"
    | C7i_flex_2xlarge -> "c7i-flex.2xlarge"
    | C7i_flex_xlarge -> "c7i-flex.xlarge"
    | C7i_flex_large -> "c7i-flex.large"
    | Gr6_8xlarge -> "gr6.8xlarge"
    | Gr6_4xlarge -> "gr6.4xlarge"
    | G6_48xlarge -> "g6.48xlarge"
    | G6_24xlarge -> "g6.24xlarge"
    | G6_16xlarge -> "g6.16xlarge"
    | G6_12xlarge -> "g6.12xlarge"
    | G6_8xlarge -> "g6.8xlarge"
    | G6_4xlarge -> "g6.4xlarge"
    | G6_2xlarge -> "g6.2xlarge"
    | G6_xlarge -> "g6.xlarge"
    | R7gd_metal -> "r7gd.metal"
    | M7gd_metal -> "m7gd.metal"
    | C7gd_metal -> "c7gd.metal"
    | R7iz_metal_32xl -> "r7iz.metal-32xl"
    | R7iz_metal_16xl -> "r7iz.metal-16xl"
    | R7i_metal_48xl -> "r7i.metal-48xl"
    | R7i_metal_24xl -> "r7i.metal-24xl"
    | M7i_metal_48xl -> "m7i.metal-48xl"
    | M7i_metal_24xl -> "m7i.metal-24xl"
    | C7i_metal_48xl -> "c7i.metal-48xl"
    | C7i_metal_24xl -> "c7i.metal-24xl"
    | I4i_24xlarge -> "i4i.24xlarge"
    | I4i_12xlarge -> "i4i.12xlarge"
    | Mac2_m2_metal -> "mac2-m2.metal"
    | Dl2q_24xlarge -> "dl2q.24xlarge"
    | R7i_48xlarge -> "r7i.48xlarge"
    | R7i_24xlarge -> "r7i.24xlarge"
    | R7i_16xlarge -> "r7i.16xlarge"
    | R7i_12xlarge -> "r7i.12xlarge"
    | R7i_8xlarge -> "r7i.8xlarge"
    | R7i_4xlarge -> "r7i.4xlarge"
    | R7i_2xlarge -> "r7i.2xlarge"
    | R7i_xlarge -> "r7i.xlarge"
    | R7i_large -> "r7i.large"
    | R7a_metal_48xl -> "r7a.metal-48xl"
    | C7a_metal_48xl -> "c7a.metal-48xl"
    | C7a_48xlarge -> "c7a.48xlarge"
    | C7a_32xlarge -> "c7a.32xlarge"
    | C7a_24xlarge -> "c7a.24xlarge"
    | C7a_16xlarge -> "c7a.16xlarge"
    | C7a_12xlarge -> "c7a.12xlarge"
    | C7a_8xlarge -> "c7a.8xlarge"
    | C7a_4xlarge -> "c7a.4xlarge"
    | C7a_2xlarge -> "c7a.2xlarge"
    | C7a_xlarge -> "c7a.xlarge"
    | C7a_large -> "c7a.large"
    | C7a_medium -> "c7a.medium"
    | R7iz_32xlarge -> "r7iz.32xlarge"
    | R7iz_16xlarge -> "r7iz.16xlarge"
    | R7iz_12xlarge -> "r7iz.12xlarge"
    | R7iz_8xlarge -> "r7iz.8xlarge"
    | R7iz_4xlarge -> "r7iz.4xlarge"
    | R7iz_2xlarge -> "r7iz.2xlarge"
    | R7iz_xlarge -> "r7iz.xlarge"
    | R7iz_large -> "r7iz.large"
    | Mac2_m2pro_metal -> "mac2-m2pro.metal"
    | C7i_48xlarge -> "c7i.48xlarge"
    | C7i_24xlarge -> "c7i.24xlarge"
    | C7i_16xlarge -> "c7i.16xlarge"
    | C7i_12xlarge -> "c7i.12xlarge"
    | C7i_8xlarge -> "c7i.8xlarge"
    | C7i_4xlarge -> "c7i.4xlarge"
    | C7i_2xlarge -> "c7i.2xlarge"
    | C7i_xlarge -> "c7i.xlarge"
    | C7i_large -> "c7i.large"
    | R7a_48xlarge -> "r7a.48xlarge"
    | R7a_32xlarge -> "r7a.32xlarge"
    | R7a_24xlarge -> "r7a.24xlarge"
    | R7a_16xlarge -> "r7a.16xlarge"
    | R7a_12xlarge -> "r7a.12xlarge"
    | R7a_8xlarge -> "r7a.8xlarge"
    | R7a_4xlarge -> "r7a.4xlarge"
    | R7a_2xlarge -> "r7a.2xlarge"
    | R7a_xlarge -> "r7a.xlarge"
    | R7a_large -> "r7a.large"
    | R7a_medium -> "r7a.medium"
    | R7gd_16xlarge -> "r7gd.16xlarge"
    | R7gd_12xlarge -> "r7gd.12xlarge"
    | R7gd_8xlarge -> "r7gd.8xlarge"
    | R7gd_4xlarge -> "r7gd.4xlarge"
    | R7gd_2xlarge -> "r7gd.2xlarge"
    | R7gd_xlarge -> "r7gd.xlarge"
    | R7gd_large -> "r7gd.large"
    | R7gd_medium -> "r7gd.medium"
    | M7gd_16xlarge -> "m7gd.16xlarge"
    | M7gd_12xlarge -> "m7gd.12xlarge"
    | M7gd_8xlarge -> "m7gd.8xlarge"
    | M7gd_4xlarge -> "m7gd.4xlarge"
    | M7gd_2xlarge -> "m7gd.2xlarge"
    | M7gd_xlarge -> "m7gd.xlarge"
    | M7gd_large -> "m7gd.large"
    | M7gd_medium -> "m7gd.medium"
    | C7gd_16xlarge -> "c7gd.16xlarge"
    | C7gd_12xlarge -> "c7gd.12xlarge"
    | C7gd_8xlarge -> "c7gd.8xlarge"
    | C7gd_4xlarge -> "c7gd.4xlarge"
    | C7gd_2xlarge -> "c7gd.2xlarge"
    | C7gd_xlarge -> "c7gd.xlarge"
    | C7gd_large -> "c7gd.large"
    | C7gd_medium -> "c7gd.medium"
    | Hpc7a_96xlarge -> "hpc7a.96xlarge"
    | Hpc7a_48xlarge -> "hpc7a.48xlarge"
    | Hpc7a_24xlarge -> "hpc7a.24xlarge"
    | Hpc7a_12xlarge -> "hpc7a.12xlarge"
    | M7a_metal_48xl -> "m7a.metal-48xl"
    | M7a_48xlarge -> "m7a.48xlarge"
    | M7a_32xlarge -> "m7a.32xlarge"
    | M7a_24xlarge -> "m7a.24xlarge"
    | M7a_16xlarge -> "m7a.16xlarge"
    | M7a_12xlarge -> "m7a.12xlarge"
    | M7a_8xlarge -> "m7a.8xlarge"
    | M7a_4xlarge -> "m7a.4xlarge"
    | M7a_2xlarge -> "m7a.2xlarge"
    | M7a_xlarge -> "m7a.xlarge"
    | M7a_large -> "m7a.large"
    | M7a_medium -> "m7a.medium"
    | M7i_flex_8xlarge -> "m7i-flex.8xlarge"
    | M7i_flex_4xlarge -> "m7i-flex.4xlarge"
    | M7i_flex_2xlarge -> "m7i-flex.2xlarge"
    | M7i_flex_xlarge -> "m7i-flex.xlarge"
    | M7i_flex_large -> "m7i-flex.large"
    | M7i_48xlarge -> "m7i.48xlarge"
    | M7i_24xlarge -> "m7i.24xlarge"
    | M7i_16xlarge -> "m7i.16xlarge"
    | M7i_12xlarge -> "m7i.12xlarge"
    | M7i_8xlarge -> "m7i.8xlarge"
    | M7i_4xlarge -> "m7i.4xlarge"
    | M7i_2xlarge -> "m7i.2xlarge"
    | M7i_xlarge -> "m7i.xlarge"
    | M7i_large -> "m7i.large"
    | P5_48xlarge -> "p5.48xlarge"
    | C7gn_16xlarge -> "c7gn.16xlarge"
    | C7gn_12xlarge -> "c7gn.12xlarge"
    | C7gn_8xlarge -> "c7gn.8xlarge"
    | C7gn_4xlarge -> "c7gn.4xlarge"
    | C7gn_2xlarge -> "c7gn.2xlarge"
    | C7gn_xlarge -> "c7gn.xlarge"
    | C7gn_large -> "c7gn.large"
    | C7gn_medium -> "c7gn.medium"
    | Hpc7g_16xlarge -> "hpc7g.16xlarge"
    | Hpc7g_8xlarge -> "hpc7g.8xlarge"
    | Hpc7g_4xlarge -> "hpc7g.4xlarge"
    | I4g_16xlarge -> "i4g.16xlarge"
    | I4g_8xlarge -> "i4g.8xlarge"
    | I4g_4xlarge -> "i4g.4xlarge"
    | I4g_2xlarge -> "i4g.2xlarge"
    | I4g_xlarge -> "i4g.xlarge"
    | I4g_large -> "i4g.large"
    | Trn1n_32xlarge -> "trn1n.32xlarge"
    | Inf2_48xlarge -> "inf2.48xlarge"
    | Inf2_24xlarge -> "inf2.24xlarge"
    | Inf2_8xlarge -> "inf2.8xlarge"
    | Inf2_xlarge -> "inf2.xlarge"
    | R6idn_metal -> "r6idn.metal"
    | R6in_metal -> "r6in.metal"
    | M6idn_metal -> "m6idn.metal"
    | M6in_metal -> "m6in.metal"
    | C6in_metal -> "c6in.metal"
    | R7g_metal -> "r7g.metal"
    | R7g_16xlarge -> "r7g.16xlarge"
    | R7g_12xlarge -> "r7g.12xlarge"
    | R7g_8xlarge -> "r7g.8xlarge"
    | R7g_4xlarge -> "r7g.4xlarge"
    | R7g_2xlarge -> "r7g.2xlarge"
    | R7g_xlarge -> "r7g.xlarge"
    | R7g_large -> "r7g.large"
    | R7g_medium -> "r7g.medium"
    | M7g_metal -> "m7g.metal"
    | M7g_16xlarge -> "m7g.16xlarge"
    | M7g_12xlarge -> "m7g.12xlarge"
    | M7g_8xlarge -> "m7g.8xlarge"
    | M7g_4xlarge -> "m7g.4xlarge"
    | M7g_2xlarge -> "m7g.2xlarge"
    | M7g_xlarge -> "m7g.xlarge"
    | M7g_large -> "m7g.large"
    | M7g_medium -> "m7g.medium"
    | C7g_metal -> "c7g.metal"
    | R6idn_32xlarge -> "r6idn.32xlarge"
    | R6idn_24xlarge -> "r6idn.24xlarge"
    | R6idn_16xlarge -> "r6idn.16xlarge"
    | R6idn_12xlarge -> "r6idn.12xlarge"
    | R6idn_8xlarge -> "r6idn.8xlarge"
    | R6idn_4xlarge -> "r6idn.4xlarge"
    | R6idn_2xlarge -> "r6idn.2xlarge"
    | R6idn_xlarge -> "r6idn.xlarge"
    | R6idn_large -> "r6idn.large"
    | R6in_32xlarge -> "r6in.32xlarge"
    | R6in_24xlarge -> "r6in.24xlarge"
    | R6in_16xlarge -> "r6in.16xlarge"
    | R6in_12xlarge -> "r6in.12xlarge"
    | R6in_8xlarge -> "r6in.8xlarge"
    | R6in_4xlarge -> "r6in.4xlarge"
    | R6in_2xlarge -> "r6in.2xlarge"
    | R6in_xlarge -> "r6in.xlarge"
    | R6in_large -> "r6in.large"
    | M6idn_32xlarge -> "m6idn.32xlarge"
    | M6idn_24xlarge -> "m6idn.24xlarge"
    | M6idn_16xlarge -> "m6idn.16xlarge"
    | M6idn_12xlarge -> "m6idn.12xlarge"
    | M6idn_8xlarge -> "m6idn.8xlarge"
    | M6idn_4xlarge -> "m6idn.4xlarge"
    | M6idn_2xlarge -> "m6idn.2xlarge"
    | M6idn_xlarge -> "m6idn.xlarge"
    | M6idn_large -> "m6idn.large"
    | M6in_32xlarge -> "m6in.32xlarge"
    | M6in_24xlarge -> "m6in.24xlarge"
    | M6in_16xlarge -> "m6in.16xlarge"
    | M6in_12xlarge -> "m6in.12xlarge"
    | M6in_8xlarge -> "m6in.8xlarge"
    | M6in_4xlarge -> "m6in.4xlarge"
    | M6in_2xlarge -> "m6in.2xlarge"
    | M6in_xlarge -> "m6in.xlarge"
    | M6in_large -> "m6in.large"
    | C6in_32xlarge -> "c6in.32xlarge"
    | C6in_24xlarge -> "c6in.24xlarge"
    | C6in_16xlarge -> "c6in.16xlarge"
    | C6in_12xlarge -> "c6in.12xlarge"
    | C6in_8xlarge -> "c6in.8xlarge"
    | C6in_4xlarge -> "c6in.4xlarge"
    | C6in_2xlarge -> "c6in.2xlarge"
    | C6in_xlarge -> "c6in.xlarge"
    | C6in_large -> "c6in.large"
    | Hpc6id_32xlarge -> "hpc6id.32xlarge"
    | Trn1_32xlarge -> "trn1.32xlarge"
    | Trn1_2xlarge -> "trn1.2xlarge"
    | U_24tb1_112xlarge -> "u-24tb1.112xlarge"
    | U_18tb1_112xlarge -> "u-18tb1.112xlarge"
    | U_3tb1_56xlarge -> "u-3tb1.56xlarge"
    | P4de_24xlarge -> "p4de.24xlarge"
    | R6a_metal -> "r6a.metal"
    | R6a_48xlarge -> "r6a.48xlarge"
    | R6a_32xlarge -> "r6a.32xlarge"
    | R6a_24xlarge -> "r6a.24xlarge"
    | R6a_16xlarge -> "r6a.16xlarge"
    | R6a_12xlarge -> "r6a.12xlarge"
    | R6a_8xlarge -> "r6a.8xlarge"
    | R6a_4xlarge -> "r6a.4xlarge"
    | R6a_2xlarge -> "r6a.2xlarge"
    | R6a_xlarge -> "r6a.xlarge"
    | R6a_large -> "r6a.large"
    | R6id_metal -> "r6id.metal"
    | R6id_32xlarge -> "r6id.32xlarge"
    | R6id_24xlarge -> "r6id.24xlarge"
    | R6id_16xlarge -> "r6id.16xlarge"
    | R6id_12xlarge -> "r6id.12xlarge"
    | R6id_8xlarge -> "r6id.8xlarge"
    | R6id_4xlarge -> "r6id.4xlarge"
    | R6id_2xlarge -> "r6id.2xlarge"
    | R6id_xlarge -> "r6id.xlarge"
    | R6id_large -> "r6id.large"
    | M6id_metal -> "m6id.metal"
    | M6id_32xlarge -> "m6id.32xlarge"
    | M6id_24xlarge -> "m6id.24xlarge"
    | M6id_16xlarge -> "m6id.16xlarge"
    | M6id_12xlarge -> "m6id.12xlarge"
    | M6id_8xlarge -> "m6id.8xlarge"
    | M6id_4xlarge -> "m6id.4xlarge"
    | M6id_2xlarge -> "m6id.2xlarge"
    | M6id_xlarge -> "m6id.xlarge"
    | M6id_large -> "m6id.large"
    | C6id_metal -> "c6id.metal"
    | C6id_32xlarge -> "c6id.32xlarge"
    | C6id_24xlarge -> "c6id.24xlarge"
    | C6id_16xlarge -> "c6id.16xlarge"
    | C6id_12xlarge -> "c6id.12xlarge"
    | C6id_8xlarge -> "c6id.8xlarge"
    | C6id_4xlarge -> "c6id.4xlarge"
    | C6id_2xlarge -> "c6id.2xlarge"
    | C6id_xlarge -> "c6id.xlarge"
    | C6id_large -> "c6id.large"
    | Mac2_metal -> "mac2.metal"
    | C7g_16xlarge -> "c7g.16xlarge"
    | C7g_12xlarge -> "c7g.12xlarge"
    | C7g_8xlarge -> "c7g.8xlarge"
    | C7g_4xlarge -> "c7g.4xlarge"
    | C7g_2xlarge -> "c7g.2xlarge"
    | C7g_xlarge -> "c7g.xlarge"
    | C7g_large -> "c7g.large"
    | C7g_medium -> "c7g.medium"
    | X2iedn_metal -> "x2iedn.metal"
    | X2idn_metal -> "x2idn.metal"
    | I4i_metal -> "i4i.metal"
    | I4i_32xlarge -> "i4i.32xlarge"
    | I4i_16xlarge -> "i4i.16xlarge"
    | I4i_8xlarge -> "i4i.8xlarge"
    | I4i_4xlarge -> "i4i.4xlarge"
    | I4i_2xlarge -> "i4i.2xlarge"
    | I4i_xlarge -> "i4i.xlarge"
    | I4i_large -> "i4i.large"
    | M6a_metal -> "m6a.metal"
    | C6a_metal -> "c6a.metal"
    | C6a_48xlarge -> "c6a.48xlarge"
    | C6a_32xlarge -> "c6a.32xlarge"
    | C6a_24xlarge -> "c6a.24xlarge"
    | C6a_16xlarge -> "c6a.16xlarge"
    | C6a_12xlarge -> "c6a.12xlarge"
    | C6a_8xlarge -> "c6a.8xlarge"
    | C6a_4xlarge -> "c6a.4xlarge"
    | C6a_2xlarge -> "c6a.2xlarge"
    | C6a_xlarge -> "c6a.xlarge"
    | C6a_large -> "c6a.large"
    | X2iedn_32xlarge -> "x2iedn.32xlarge"
    | X2iedn_24xlarge -> "x2iedn.24xlarge"
    | X2iedn_16xlarge -> "x2iedn.16xlarge"
    | X2iedn_8xlarge -> "x2iedn.8xlarge"
    | X2iedn_4xlarge -> "x2iedn.4xlarge"
    | X2iedn_2xlarge -> "x2iedn.2xlarge"
    | X2iedn_xlarge -> "x2iedn.xlarge"
    | X2idn_32xlarge -> "x2idn.32xlarge"
    | X2idn_24xlarge -> "x2idn.24xlarge"
    | X2idn_16xlarge -> "x2idn.16xlarge"
    | Z1d_metal -> "z1d.metal"
    | Z1d_12xlarge -> "z1d.12xlarge"
    | Z1d_6xlarge -> "z1d.6xlarge"
    | Z1d_3xlarge -> "z1d.3xlarge"
    | Z1d_2xlarge -> "z1d.2xlarge"
    | Z1d_xlarge -> "z1d.xlarge"
    | Z1d_large -> "z1d.large"
    | X2gd_metal -> "x2gd.metal"
    | X2gd_16xlarge -> "x2gd.16xlarge"
    | X2gd_12xlarge -> "x2gd.12xlarge"
    | X2gd_8xlarge -> "x2gd.8xlarge"
    | X2gd_4xlarge -> "x2gd.4xlarge"
    | X2gd_2xlarge -> "x2gd.2xlarge"
    | X2gd_xlarge -> "x2gd.xlarge"
    | X2gd_large -> "x2gd.large"
    | X2gd_medium -> "x2gd.medium"
    | X2iezn_metal -> "x2iezn.metal"
    | X2iezn_12xlarge -> "x2iezn.12xlarge"
    | X2iezn_8xlarge -> "x2iezn.8xlarge"
    | X2iezn_6xlarge -> "x2iezn.6xlarge"
    | X2iezn_4xlarge -> "x2iezn.4xlarge"
    | X2iezn_2xlarge -> "x2iezn.2xlarge"
    | X1e_32xlarge -> "x1e.32xlarge"
    | X1e_16xlarge -> "x1e.16xlarge"
    | X1e_8xlarge -> "x1e.8xlarge"
    | X1e_4xlarge -> "x1e.4xlarge"
    | X1e_2xlarge -> "x1e.2xlarge"
    | X1e_xlarge -> "x1e.xlarge"
    | X1_32xlarge -> "x1.32xlarge"
    | X1_16xlarge -> "x1.16xlarge"
    | Vt1_24xlarge -> "vt1.24xlarge"
    | Vt1_6xlarge -> "vt1.6xlarge"
    | Vt1_3xlarge -> "vt1.3xlarge"
    | U_24tb1_metal -> "u-24tb1.metal"
    | U_18tb1_metal -> "u-18tb1.metal"
    | U_12tb1_metal -> "u-12tb1.metal"
    | U_9tb1_metal -> "u-9tb1.metal"
    | U_6tb1_metal -> "u-6tb1.metal"
    | U_12tb1_112xlarge -> "u-12tb1.112xlarge"
    | U_9tb1_112xlarge -> "u-9tb1.112xlarge"
    | U_6tb1_112xlarge -> "u-6tb1.112xlarge"
    | U_6tb1_56xlarge -> "u-6tb1.56xlarge"
    | T4g_2xlarge -> "t4g.2xlarge"
    | T4g_xlarge -> "t4g.xlarge"
    | T4g_large -> "t4g.large"
    | T4g_medium -> "t4g.medium"
    | T4g_small -> "t4g.small"
    | T4g_micro -> "t4g.micro"
    | T4g_nano -> "t4g.nano"
    | T3a_2xlarge -> "t3a.2xlarge"
    | T3a_xlarge -> "t3a.xlarge"
    | T3a_large -> "t3a.large"
    | T3a_medium -> "t3a.medium"
    | T3a_small -> "t3a.small"
    | T3a_micro -> "t3a.micro"
    | T3a_nano -> "t3a.nano"
    | T3_2xlarge -> "t3.2xlarge"
    | T3_xlarge -> "t3.xlarge"
    | T3_large -> "t3.large"
    | T3_medium -> "t3.medium"
    | T3_small -> "t3.small"
    | T3_micro -> "t3.micro"
    | T3_nano -> "t3.nano"
    | T2_2xlarge -> "t2.2xlarge"
    | T2_xlarge -> "t2.xlarge"
    | T2_large -> "t2.large"
    | T2_medium -> "t2.medium"
    | T2_small -> "t2.small"
    | T2_micro -> "t2.micro"
    | T2_nano -> "t2.nano"
    | T1_micro -> "t1.micro"
    | R6i_metal -> "r6i.metal"
    | R6i_32xlarge -> "r6i.32xlarge"
    | R6i_24xlarge -> "r6i.24xlarge"
    | R6i_16xlarge -> "r6i.16xlarge"
    | R6i_12xlarge -> "r6i.12xlarge"
    | R6i_8xlarge -> "r6i.8xlarge"
    | R6i_4xlarge -> "r6i.4xlarge"
    | R6i_2xlarge -> "r6i.2xlarge"
    | R6i_xlarge -> "r6i.xlarge"
    | R6i_large -> "r6i.large"
    | R6gd_metal -> "r6gd.metal"
    | R6gd_16xlarge -> "r6gd.16xlarge"
    | R6gd_12xlarge -> "r6gd.12xlarge"
    | R6gd_8xlarge -> "r6gd.8xlarge"
    | R6gd_4xlarge -> "r6gd.4xlarge"
    | R6gd_2xlarge -> "r6gd.2xlarge"
    | R6gd_xlarge -> "r6gd.xlarge"
    | R6gd_large -> "r6gd.large"
    | R6gd_medium -> "r6gd.medium"
    | R6g_metal -> "r6g.metal"
    | R6g_16xlarge -> "r6g.16xlarge"
    | R6g_12xlarge -> "r6g.12xlarge"
    | R6g_8xlarge -> "r6g.8xlarge"
    | R6g_4xlarge -> "r6g.4xlarge"
    | R6g_2xlarge -> "r6g.2xlarge"
    | R6g_xlarge -> "r6g.xlarge"
    | R6g_large -> "r6g.large"
    | R6g_medium -> "r6g.medium"
    | R5n_metal -> "r5n.metal"
    | R5n_24xlarge -> "r5n.24xlarge"
    | R5n_16xlarge -> "r5n.16xlarge"
    | R5n_12xlarge -> "r5n.12xlarge"
    | R5n_8xlarge -> "r5n.8xlarge"
    | R5n_4xlarge -> "r5n.4xlarge"
    | R5n_2xlarge -> "r5n.2xlarge"
    | R5n_xlarge -> "r5n.xlarge"
    | R5n_large -> "r5n.large"
    | R5dn_metal -> "r5dn.metal"
    | R5dn_24xlarge -> "r5dn.24xlarge"
    | R5dn_16xlarge -> "r5dn.16xlarge"
    | R5dn_12xlarge -> "r5dn.12xlarge"
    | R5dn_8xlarge -> "r5dn.8xlarge"
    | R5dn_4xlarge -> "r5dn.4xlarge"
    | R5dn_2xlarge -> "r5dn.2xlarge"
    | R5dn_xlarge -> "r5dn.xlarge"
    | R5dn_large -> "r5dn.large"
    | R5d_metal -> "r5d.metal"
    | R5d_24xlarge -> "r5d.24xlarge"
    | R5d_16xlarge -> "r5d.16xlarge"
    | R5d_12xlarge -> "r5d.12xlarge"
    | R5d_8xlarge -> "r5d.8xlarge"
    | R5d_4xlarge -> "r5d.4xlarge"
    | R5d_2xlarge -> "r5d.2xlarge"
    | R5d_xlarge -> "r5d.xlarge"
    | R5d_large -> "r5d.large"
    | R5b_metal -> "r5b.metal"
    | R5b_24xlarge -> "r5b.24xlarge"
    | R5b_16xlarge -> "r5b.16xlarge"
    | R5b_12xlarge -> "r5b.12xlarge"
    | R5b_8xlarge -> "r5b.8xlarge"
    | R5b_4xlarge -> "r5b.4xlarge"
    | R5b_2xlarge -> "r5b.2xlarge"
    | R5b_xlarge -> "r5b.xlarge"
    | R5b_large -> "r5b.large"
    | R5ad_24xlarge -> "r5ad.24xlarge"
    | R5ad_16xlarge -> "r5ad.16xlarge"
    | R5ad_12xlarge -> "r5ad.12xlarge"
    | R5ad_8xlarge -> "r5ad.8xlarge"
    | R5ad_4xlarge -> "r5ad.4xlarge"
    | R5ad_2xlarge -> "r5ad.2xlarge"
    | R5ad_xlarge -> "r5ad.xlarge"
    | R5ad_large -> "r5ad.large"
    | R5a_24xlarge -> "r5a.24xlarge"
    | R5a_16xlarge -> "r5a.16xlarge"
    | R5a_12xlarge -> "r5a.12xlarge"
    | R5a_8xlarge -> "r5a.8xlarge"
    | R5a_4xlarge -> "r5a.4xlarge"
    | R5a_2xlarge -> "r5a.2xlarge"
    | R5a_xlarge -> "r5a.xlarge"
    | R5a_large -> "r5a.large"
    | R5_metal -> "r5.metal"
    | R5_24xlarge -> "r5.24xlarge"
    | R5_16xlarge -> "r5.16xlarge"
    | R5_12xlarge -> "r5.12xlarge"
    | R5_8xlarge -> "r5.8xlarge"
    | R5_4xlarge -> "r5.4xlarge"
    | R5_2xlarge -> "r5.2xlarge"
    | R5_xlarge -> "r5.xlarge"
    | R5_large -> "r5.large"
    | R4_16xlarge -> "r4.16xlarge"
    | R4_8xlarge -> "r4.8xlarge"
    | R4_4xlarge -> "r4.4xlarge"
    | R4_2xlarge -> "r4.2xlarge"
    | R4_xlarge -> "r4.xlarge"
    | R4_large -> "r4.large"
    | R3_8xlarge -> "r3.8xlarge"
    | R3_4xlarge -> "r3.4xlarge"
    | R3_2xlarge -> "r3.2xlarge"
    | R3_xlarge -> "r3.xlarge"
    | R3_large -> "r3.large"
    | P4d_24xlarge -> "p4d.24xlarge"
    | P3dn_24xlarge -> "p3dn.24xlarge"
    | P3_16xlarge -> "p3.16xlarge"
    | P3_8xlarge -> "p3.8xlarge"
    | P3_2xlarge -> "p3.2xlarge"
    | P2_16xlarge -> "p2.16xlarge"
    | P2_8xlarge -> "p2.8xlarge"
    | P2_xlarge -> "p2.xlarge"
    | Mac1_metal -> "mac1.metal"
    | M6i_metal -> "m6i.metal"
    | M6i_32xlarge -> "m6i.32xlarge"
    | M6i_24xlarge -> "m6i.24xlarge"
    | M6i_16xlarge -> "m6i.16xlarge"
    | M6i_12xlarge -> "m6i.12xlarge"
    | M6i_8xlarge -> "m6i.8xlarge"
    | M6i_4xlarge -> "m6i.4xlarge"
    | M6i_2xlarge -> "m6i.2xlarge"
    | M6i_xlarge -> "m6i.xlarge"
    | M6i_large -> "m6i.large"
    | M6gd_16xlarge -> "m6gd.16xlarge"
    | M6gd_12xlarge -> "m6gd.12xlarge"
    | M6gd_8xlarge -> "m6gd.8xlarge"
    | M6gd_4xlarge -> "m6gd.4xlarge"
    | M6gd_2xlarge -> "m6gd.2xlarge"
    | M6gd_xlarge -> "m6gd.xlarge"
    | M6gd_large -> "m6gd.large"
    | M6gd_medium -> "m6gd.medium"
    | M6gd_metal -> "m6gd.metal"
    | M6g_16xlarge -> "m6g.16xlarge"
    | M6g_12xlarge -> "m6g.12xlarge"
    | M6g_8xlarge -> "m6g.8xlarge"
    | M6g_4xlarge -> "m6g.4xlarge"
    | M6g_2xlarge -> "m6g.2xlarge"
    | M6g_xlarge -> "m6g.xlarge"
    | M6g_large -> "m6g.large"
    | M6g_medium -> "m6g.medium"
    | M6g_metal -> "m6g.metal"
    | M6a_48xlarge -> "m6a.48xlarge"
    | M6a_32xlarge -> "m6a.32xlarge"
    | M6a_24xlarge -> "m6a.24xlarge"
    | M6a_16xlarge -> "m6a.16xlarge"
    | M6a_12xlarge -> "m6a.12xlarge"
    | M6a_8xlarge -> "m6a.8xlarge"
    | M6a_4xlarge -> "m6a.4xlarge"
    | M6a_2xlarge -> "m6a.2xlarge"
    | M6a_xlarge -> "m6a.xlarge"
    | M6a_large -> "m6a.large"
    | M5zn_metal -> "m5zn.metal"
    | M5zn_12xlarge -> "m5zn.12xlarge"
    | M5zn_6xlarge -> "m5zn.6xlarge"
    | M5zn_3xlarge -> "m5zn.3xlarge"
    | M5zn_2xlarge -> "m5zn.2xlarge"
    | M5zn_xlarge -> "m5zn.xlarge"
    | M5zn_large -> "m5zn.large"
    | M5n_metal -> "m5n.metal"
    | M5n_24xlarge -> "m5n.24xlarge"
    | M5n_16xlarge -> "m5n.16xlarge"
    | M5n_12xlarge -> "m5n.12xlarge"
    | M5n_8xlarge -> "m5n.8xlarge"
    | M5n_4xlarge -> "m5n.4xlarge"
    | M5n_2xlarge -> "m5n.2xlarge"
    | M5n_xlarge -> "m5n.xlarge"
    | M5n_large -> "m5n.large"
    | M5dn_metal -> "m5dn.metal"
    | M5dn_24xlarge -> "m5dn.24xlarge"
    | M5dn_16xlarge -> "m5dn.16xlarge"
    | M5dn_12xlarge -> "m5dn.12xlarge"
    | M5dn_8xlarge -> "m5dn.8xlarge"
    | M5dn_4xlarge -> "m5dn.4xlarge"
    | M5dn_2xlarge -> "m5dn.2xlarge"
    | M5dn_xlarge -> "m5dn.xlarge"
    | M5dn_large -> "m5dn.large"
    | M5d_metal -> "m5d.metal"
    | M5d_24xlarge -> "m5d.24xlarge"
    | M5d_16xlarge -> "m5d.16xlarge"
    | M5d_12xlarge -> "m5d.12xlarge"
    | M5d_8xlarge -> "m5d.8xlarge"
    | M5d_4xlarge -> "m5d.4xlarge"
    | M5d_2xlarge -> "m5d.2xlarge"
    | M5d_xlarge -> "m5d.xlarge"
    | M5d_large -> "m5d.large"
    | M5ad_24xlarge -> "m5ad.24xlarge"
    | M5ad_16xlarge -> "m5ad.16xlarge"
    | M5ad_12xlarge -> "m5ad.12xlarge"
    | M5ad_8xlarge -> "m5ad.8xlarge"
    | M5ad_4xlarge -> "m5ad.4xlarge"
    | M5ad_2xlarge -> "m5ad.2xlarge"
    | M5ad_xlarge -> "m5ad.xlarge"
    | M5ad_large -> "m5ad.large"
    | M5a_24xlarge -> "m5a.24xlarge"
    | M5a_16xlarge -> "m5a.16xlarge"
    | M5a_12xlarge -> "m5a.12xlarge"
    | M5a_8xlarge -> "m5a.8xlarge"
    | M5a_4xlarge -> "m5a.4xlarge"
    | M5a_2xlarge -> "m5a.2xlarge"
    | M5a_xlarge -> "m5a.xlarge"
    | M5a_large -> "m5a.large"
    | M5_metal -> "m5.metal"
    | M5_24xlarge -> "m5.24xlarge"
    | M5_16xlarge -> "m5.16xlarge"
    | M5_12xlarge -> "m5.12xlarge"
    | M5_8xlarge -> "m5.8xlarge"
    | M5_4xlarge -> "m5.4xlarge"
    | M5_2xlarge -> "m5.2xlarge"
    | M5_xlarge -> "m5.xlarge"
    | M5_large -> "m5.large"
    | M4_16xlarge -> "m4.16xlarge"
    | M4_10xlarge -> "m4.10xlarge"
    | M4_4xlarge -> "m4.4xlarge"
    | M4_2xlarge -> "m4.2xlarge"
    | M4_xlarge -> "m4.xlarge"
    | M4_large -> "m4.large"
    | M3_2xlarge -> "m3.2xlarge"
    | M3_xlarge -> "m3.xlarge"
    | M3_large -> "m3.large"
    | M3_medium -> "m3.medium"
    | M2_4xlarge -> "m2.4xlarge"
    | M2_2xlarge -> "m2.2xlarge"
    | M2_xlarge -> "m2.xlarge"
    | M1_xlarge -> "m1.xlarge"
    | M1_large -> "m1.large"
    | M1_medium -> "m1.medium"
    | M1_small -> "m1.small"
    | Is4gen_8xlarge -> "is4gen.8xlarge"
    | Is4gen_4xlarge -> "is4gen.4xlarge"
    | Is4gen_2xlarge -> "is4gen.2xlarge"
    | Is4gen_xlarge -> "is4gen.xlarge"
    | Is4gen_large -> "is4gen.large"
    | Is4gen_medium -> "is4gen.medium"
    | Inf1_24xlarge -> "inf1.24xlarge"
    | Inf1_6xlarge -> "inf1.6xlarge"
    | Inf1_2xlarge -> "inf1.2xlarge"
    | Inf1_xlarge -> "inf1.xlarge"
    | Im4gn_16xlarge -> "im4gn.16xlarge"
    | Im4gn_8xlarge -> "im4gn.8xlarge"
    | Im4gn_4xlarge -> "im4gn.4xlarge"
    | Im4gn_2xlarge -> "im4gn.2xlarge"
    | Im4gn_xlarge -> "im4gn.xlarge"
    | Im4gn_large -> "im4gn.large"
    | I3en_metal -> "i3en.metal"
    | I3en_24xlarge -> "i3en.24xlarge"
    | I3en_12xlarge -> "i3en.12xlarge"
    | I3en_6xlarge -> "i3en.6xlarge"
    | I3en_3xlarge -> "i3en.3xlarge"
    | I3en_2xlarge -> "i3en.2xlarge"
    | I3en_xlarge -> "i3en.xlarge"
    | I3en_large -> "i3en.large"
    | I3_metal -> "i3.metal"
    | I3_16xlarge -> "i3.16xlarge"
    | I3_8xlarge -> "i3.8xlarge"
    | I3_4xlarge -> "i3.4xlarge"
    | I3_2xlarge -> "i3.2xlarge"
    | I3_xlarge -> "i3.xlarge"
    | I3_large -> "i3.large"
    | I2_8xlarge -> "i2.8xlarge"
    | I2_4xlarge -> "i2.4xlarge"
    | I2_2xlarge -> "i2.2xlarge"
    | I2_xlarge -> "i2.xlarge"
    | H1_16xlarge -> "h1.16xlarge"
    | H1_8xlarge -> "h1.8xlarge"
    | H1_4xlarge -> "h1.4xlarge"
    | H1_2xlarge -> "h1.2xlarge"
    | Hs1_8xlarge -> "hs1.8xlarge"
    | Hpc6a_48xlarge -> "hpc6a.48xlarge"
    | Hi1_4xlarge -> "hi1.4xlarge"
    | G5g_metal -> "g5g.metal"
    | G5g_16xlarge -> "g5g.16xlarge"
    | G5g_8xlarge -> "g5g.8xlarge"
    | G5g_4xlarge -> "g5g.4xlarge"
    | G5g_2xlarge -> "g5g.2xlarge"
    | G5g_xlarge -> "g5g.xlarge"
    | G5_48xlarge -> "g5.48xlarge"
    | G5_24xlarge -> "g5.24xlarge"
    | G5_16xlarge -> "g5.16xlarge"
    | G5_12xlarge -> "g5.12xlarge"
    | G5_8xlarge -> "g5.8xlarge"
    | G5_4xlarge -> "g5.4xlarge"
    | G5_2xlarge -> "g5.2xlarge"
    | G5_xlarge -> "g5.xlarge"
    | G4dn_metal -> "g4dn.metal"
    | G4dn_16xlarge -> "g4dn.16xlarge"
    | G4dn_12xlarge -> "g4dn.12xlarge"
    | G4dn_8xlarge -> "g4dn.8xlarge"
    | G4dn_4xlarge -> "g4dn.4xlarge"
    | G4dn_2xlarge -> "g4dn.2xlarge"
    | G4dn_xlarge -> "g4dn.xlarge"
    | G4ad_16xlarge -> "g4ad.16xlarge"
    | G4ad_8xlarge -> "g4ad.8xlarge"
    | G4ad_4xlarge -> "g4ad.4xlarge"
    | G4ad_2xlarge -> "g4ad.2xlarge"
    | G4ad_xlarge -> "g4ad.xlarge"
    | G3s_xlarge -> "g3s.xlarge"
    | G3_16xlarge -> "g3.16xlarge"
    | G3_8xlarge -> "g3.8xlarge"
    | G3_4xlarge -> "g3.4xlarge"
    | G2_8xlarge -> "g2.8xlarge"
    | G2_2xlarge -> "g2.2xlarge"
    | F1_16xlarge -> "f1.16xlarge"
    | F1_4xlarge -> "f1.4xlarge"
    | F1_2xlarge -> "f1.2xlarge"
    | Dl1_24xlarge -> "dl1.24xlarge"
    | D3en_12xlarge -> "d3en.12xlarge"
    | D3en_8xlarge -> "d3en.8xlarge"
    | D3en_6xlarge -> "d3en.6xlarge"
    | D3en_4xlarge -> "d3en.4xlarge"
    | D3en_2xlarge -> "d3en.2xlarge"
    | D3en_xlarge -> "d3en.xlarge"
    | D3_8xlarge -> "d3.8xlarge"
    | D3_4xlarge -> "d3.4xlarge"
    | D3_2xlarge -> "d3.2xlarge"
    | D3_xlarge -> "d3.xlarge"
    | D2_8xlarge -> "d2.8xlarge"
    | D2_4xlarge -> "d2.4xlarge"
    | D2_2xlarge -> "d2.2xlarge"
    | D2_xlarge -> "d2.xlarge"
    | Cr1_8xlarge -> "cr1.8xlarge"
    | Cg1_4xlarge -> "cg1.4xlarge"
    | Cc2_8xlarge -> "cc2.8xlarge"
    | Cc1_4xlarge -> "cc1.4xlarge"
    | C6i_metal -> "c6i.metal"
    | C6i_32xlarge -> "c6i.32xlarge"
    | C6i_24xlarge -> "c6i.24xlarge"
    | C6i_16xlarge -> "c6i.16xlarge"
    | C6i_12xlarge -> "c6i.12xlarge"
    | C6i_8xlarge -> "c6i.8xlarge"
    | C6i_4xlarge -> "c6i.4xlarge"
    | C6i_2xlarge -> "c6i.2xlarge"
    | C6i_xlarge -> "c6i.xlarge"
    | C6i_large -> "c6i.large"
    | C6gn_16xlarge -> "c6gn.16xlarge"
    | C6gn_12xlarge -> "c6gn.12xlarge"
    | C6gn_8xlarge -> "c6gn.8xlarge"
    | C6gn_4xlarge -> "c6gn.4xlarge"
    | C6gn_2xlarge -> "c6gn.2xlarge"
    | C6gn_xlarge -> "c6gn.xlarge"
    | C6gn_large -> "c6gn.large"
    | C6gn_medium -> "c6gn.medium"
    | C6gd_metal -> "c6gd.metal"
    | C6gd_16xlarge -> "c6gd.16xlarge"
    | C6gd_12xlarge -> "c6gd.12xlarge"
    | C6gd_8xlarge -> "c6gd.8xlarge"
    | C6gd_4xlarge -> "c6gd.4xlarge"
    | C6gd_2xlarge -> "c6gd.2xlarge"
    | C6gd_xlarge -> "c6gd.xlarge"
    | C6gd_large -> "c6gd.large"
    | C6gd_medium -> "c6gd.medium"
    | C6g_metal -> "c6g.metal"
    | C6g_16xlarge -> "c6g.16xlarge"
    | C6g_12xlarge -> "c6g.12xlarge"
    | C6g_8xlarge -> "c6g.8xlarge"
    | C6g_4xlarge -> "c6g.4xlarge"
    | C6g_2xlarge -> "c6g.2xlarge"
    | C6g_xlarge -> "c6g.xlarge"
    | C6g_large -> "c6g.large"
    | C6g_medium -> "c6g.medium"
    | C5n_metal -> "c5n.metal"
    | C5n_18xlarge -> "c5n.18xlarge"
    | C5n_9xlarge -> "c5n.9xlarge"
    | C5n_4xlarge -> "c5n.4xlarge"
    | C5n_2xlarge -> "c5n.2xlarge"
    | C5n_xlarge -> "c5n.xlarge"
    | C5n_large -> "c5n.large"
    | C5d_metal -> "c5d.metal"
    | C5d_24xlarge -> "c5d.24xlarge"
    | C5d_18xlarge -> "c5d.18xlarge"
    | C5d_12xlarge -> "c5d.12xlarge"
    | C5d_9xlarge -> "c5d.9xlarge"
    | C5d_4xlarge -> "c5d.4xlarge"
    | C5d_2xlarge -> "c5d.2xlarge"
    | C5d_xlarge -> "c5d.xlarge"
    | C5d_large -> "c5d.large"
    | C5ad_24xlarge -> "c5ad.24xlarge"
    | C5ad_16xlarge -> "c5ad.16xlarge"
    | C5ad_12xlarge -> "c5ad.12xlarge"
    | C5ad_8xlarge -> "c5ad.8xlarge"
    | C5ad_4xlarge -> "c5ad.4xlarge"
    | C5ad_2xlarge -> "c5ad.2xlarge"
    | C5ad_xlarge -> "c5ad.xlarge"
    | C5ad_large -> "c5ad.large"
    | C5a_24xlarge -> "c5a.24xlarge"
    | C5a_16xlarge -> "c5a.16xlarge"
    | C5a_12xlarge -> "c5a.12xlarge"
    | C5a_8xlarge -> "c5a.8xlarge"
    | C5a_4xlarge -> "c5a.4xlarge"
    | C5a_2xlarge -> "c5a.2xlarge"
    | C5a_xlarge -> "c5a.xlarge"
    | C5a_large -> "c5a.large"
    | C5_metal -> "c5.metal"
    | C5_24xlarge -> "c5.24xlarge"
    | C5_18xlarge -> "c5.18xlarge"
    | C5_12xlarge -> "c5.12xlarge"
    | C5_9xlarge -> "c5.9xlarge"
    | C5_4xlarge -> "c5.4xlarge"
    | C5_2xlarge -> "c5.2xlarge"
    | C5_xlarge -> "c5.xlarge"
    | C5_large -> "c5.large"
    | C4_8xlarge -> "c4.8xlarge"
    | C4_4xlarge -> "c4.4xlarge"
    | C4_2xlarge -> "c4.2xlarge"
    | C4_xlarge -> "c4.xlarge"
    | C4_large -> "c4.large"
    | C3_8xlarge -> "c3.8xlarge"
    | C3_4xlarge -> "c3.4xlarge"
    | C3_2xlarge -> "c3.2xlarge"
    | C3_xlarge -> "c3.xlarge"
    | C3_large -> "c3.large"
    | C1_xlarge -> "c1.xlarge"
    | C1_medium -> "c1.medium"
    | A1_metal -> "a1.metal"
    | A1_4xlarge -> "a1.4xlarge"
    | A1_2xlarge -> "a1.2xlarge"
    | A1_xlarge -> "a1.xlarge"
    | A1_large -> "a1.large"
    | A1_medium -> "a1.medium"
    | Unknown_value v -> v)

let ri_product_description_to_query path (x : ri_product_description) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Windows_Amazon_VPC_ -> "Windows (Amazon VPC)"
    | Windows -> "Windows"
    | Linux_UNIX_Amazon_VPC_ -> "Linux/UNIX (Amazon VPC)"
    | Linux_UNIX -> "Linux/UNIX"
    | Unknown_value v -> v)

let spot_placement_scores_target_capacity_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let spot_placement_scores_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let placement_group_name_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let spot_placement_to_query path (x : spot_placement) =
  List.concat
    [
      (match x.availability_zone_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.tenancy with
      | None -> []
      | Some v -> tenancy_to_query (List.append path [ "Tenancy" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> placement_group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let spot_allocation_strategy_to_query path (x : spot_allocation_strategy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | PRICE_CAPACITY_OPTIMIZED -> "price-capacity-optimized"
    | CAPACITY_OPTIMIZED_PRIORITIZED -> "capacity-optimized-prioritized"
    | CAPACITY_OPTIMIZED -> "capacity-optimized"
    | DIVERSIFIED -> "diversified"
    | LOWEST_PRICE -> "lowest-price"
    | Unknown_value v -> v)

let fleet_replacement_strategy_to_query path (x : fleet_replacement_strategy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | LAUNCH_BEFORE_TERMINATE -> "launch-before-terminate"
    | LAUNCH -> "launch"
    | Unknown_value v -> v)

let fleet_spot_capacity_rebalance_request_to_query path (x : fleet_spot_capacity_rebalance_request)
    =
  List.concat
    [
      (match x.termination_delay with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "TerminationDelay" ]) v);
      (match x.replacement_strategy with
      | None -> []
      | Some v -> fleet_replacement_strategy_to_query (List.append path [ "ReplacementStrategy" ]) v);
    ]

let fleet_spot_maintenance_strategies_request_to_query path
    (x : fleet_spot_maintenance_strategies_request) =
  List.concat
    [
      (match x.capacity_rebalance with
      | None -> []
      | Some v ->
          fleet_spot_capacity_rebalance_request_to_query
            (List.append path [ "CapacityRebalance" ])
            v);
    ]

let spot_instance_interruption_behavior_to_query path (x : spot_instance_interruption_behavior) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Terminate -> "terminate"
    | Stop -> "stop"
    | Hibernate -> "hibernate"
    | Unknown_value v -> v)

let spot_options_request_to_query path (x : spot_options_request) =
  List.concat
    [
      (match x.max_total_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MaxTotalPrice" ]) v);
      (match x.min_target_capacity with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MinTargetCapacity" ]) v);
      (match x.single_availability_zone with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SingleAvailabilityZone" ]) v);
      (match x.single_instance_type with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SingleInstanceType" ]) v);
      (match x.instance_pools_to_use_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "InstancePoolsToUseCount" ]) v);
      (match x.instance_interruption_behavior with
      | None -> []
      | Some v ->
          spot_instance_interruption_behavior_to_query
            (List.append path [ "InstanceInterruptionBehavior" ])
            v);
      (match x.maintenance_strategies with
      | None -> []
      | Some v ->
          fleet_spot_maintenance_strategies_request_to_query
            (List.append path [ "MaintenanceStrategies" ])
            v);
      (match x.allocation_strategy with
      | None -> []
      | Some v -> spot_allocation_strategy_to_query (List.append path [ "AllocationStrategy" ]) v);
    ]

let spot_instance_type_to_query path (x : spot_instance_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Persistent -> "persistent" | One_time -> "one-time" | Unknown_value v -> v)

let instance_interruption_behavior_to_query path (x : instance_interruption_behavior) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Terminate -> "terminate"
    | Stop -> "stop"
    | Hibernate -> "hibernate"
    | Unknown_value v -> v)

let spot_market_options_to_query path (x : spot_market_options) =
  List.concat
    [
      (match x.instance_interruption_behavior with
      | None -> []
      | Some v ->
          instance_interruption_behavior_to_query
            (List.append path [ "InstanceInterruptionBehavior" ])
            v);
      (match x.valid_until with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "ValidUntil" ]) v);
      (match x.block_duration_minutes with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "BlockDurationMinutes" ]) v);
      (match x.spot_instance_type with
      | None -> []
      | Some v -> spot_instance_type_to_query (List.append path [ "SpotInstanceType" ]) v);
      (match x.max_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MaxPrice" ]) v);
    ]

let replacement_strategy_to_query path (x : replacement_strategy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | LAUNCH_BEFORE_TERMINATE -> "launch-before-terminate"
    | LAUNCH -> "launch"
    | Unknown_value v -> v)

let spot_capacity_rebalance_to_query path (x : spot_capacity_rebalance) =
  List.concat
    [
      (match x.termination_delay with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "TerminationDelay" ]) v);
      (match x.replacement_strategy with
      | None -> []
      | Some v -> replacement_strategy_to_query (List.append path [ "ReplacementStrategy" ]) v);
    ]

let spot_maintenance_strategies_to_query path (x : spot_maintenance_strategies) =
  List.concat
    [
      (match x.capacity_rebalance with
      | None -> []
      | Some v -> spot_capacity_rebalance_to_query (List.append path [ "CapacityRebalance" ]) v);
    ]

let sensitive_user_data_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ebs_block_device_to_query path (x : ebs_block_device) =
  List.concat
    [
      (match x.ebs_card_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "EbsCardIndex" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.volume_initialization_rate with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VolumeInitializationRate" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Encrypted" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.outpost_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OutpostArn" ]) v);
      (match x.throughput with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Throughput" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.volume_type with
      | None -> []
      | Some v -> volume_type_to_query (List.append path [ "VolumeType" ]) v);
      (match x.volume_size with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VolumeSize" ]) v);
      (match x.snapshot_id with
      | None -> []
      | Some v -> snapshot_id_to_query (List.append path [ "SnapshotId" ]) v);
      (match x.iops with None -> [] | Some v -> integer_to_query (List.append path [ "Iops" ]) v);
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
    ]

let block_device_mapping_to_query path (x : block_device_mapping) =
  List.concat
    [
      (match x.virtual_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VirtualName" ]) v);
      (match x.device_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeviceName" ]) v);
      (match x.no_device with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NoDevice" ]) v);
      (match x.ebs with
      | None -> []
      | Some v -> ebs_block_device_to_query (List.append path [ "Ebs" ]) v);
    ]

let block_device_mapping_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query block_device_mapping_to_query path
    xs

let iam_instance_profile_specification_to_query path (x : iam_instance_profile_specification) =
  List.concat
    [
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
      (match x.arn with None -> [] | Some v -> string__to_query (List.append path [ "Arn" ]) v);
    ]

let security_group_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_id_to_query path xs

let instance_ipv6_address_to_query path (x : instance_ipv6_address) =
  List.concat
    [
      (match x.is_primary_ipv6 with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IsPrimaryIpv6" ]) v);
      (match x.ipv6_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6Address" ]) v);
    ]

let instance_ipv6_address_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query instance_ipv6_address_to_query path
    xs

let private_ip_address_specification_to_query path (x : private_ip_address_specification) =
  List.concat
    [
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
      (match x.primary with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Primary" ]) v);
    ]

let private_ip_address_specification_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    private_ip_address_specification_to_query path xs

let ipv4_prefix_specification_request_to_query path (x : ipv4_prefix_specification_request) =
  List.concat
    [
      (match x.ipv4_prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv4Prefix" ]) v);
    ]

let ipv4_prefix_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    ipv4_prefix_specification_request_to_query path xs

let ipv6_prefix_specification_request_to_query path (x : ipv6_prefix_specification_request) =
  List.concat
    [
      (match x.ipv6_prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6Prefix" ]) v);
    ]

let ipv6_prefix_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    ipv6_prefix_specification_request_to_query path xs

let ena_srd_udp_specification_request_to_query path (x : ena_srd_udp_specification_request) =
  List.concat
    [
      (match x.ena_srd_udp_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnaSrdUdpEnabled" ]) v);
    ]

let ena_srd_specification_request_to_query path (x : ena_srd_specification_request) =
  List.concat
    [
      (match x.ena_srd_udp_specification with
      | None -> []
      | Some v ->
          ena_srd_udp_specification_request_to_query
            (List.append path [ "EnaSrdUdpSpecification" ])
            v);
      (match x.ena_srd_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnaSrdEnabled" ]) v);
    ]

let connection_tracking_specification_request_to_query path
    (x : connection_tracking_specification_request) =
  List.concat
    [
      (match x.udp_timeout with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "UdpTimeout" ]) v);
      (match x.udp_stream_timeout with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "UdpStreamTimeout" ]) v);
      (match x.tcp_established_timeout with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "TcpEstablishedTimeout" ]) v);
    ]

let instance_network_interface_specification_to_query path
    (x : instance_network_interface_specification) =
  List.concat
    [
      (match x.ena_queue_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "EnaQueueCount" ]) v);
      (match x.connection_tracking_specification with
      | None -> []
      | Some v ->
          connection_tracking_specification_request_to_query
            (List.append path [ "ConnectionTrackingSpecification" ])
            v);
      (match x.ena_srd_specification with
      | None -> []
      | Some v ->
          ena_srd_specification_request_to_query (List.append path [ "EnaSrdSpecification" ]) v);
      (match x.primary_ipv6 with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PrimaryIpv6" ]) v);
      (match x.ipv6_prefix_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv6PrefixCount" ]) v);
      (match x.ipv6_prefixes with
      | None -> []
      | Some v -> ipv6_prefix_list_to_query (List.append path [ "Ipv6Prefix" ]) v);
      (match x.ipv4_prefix_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv4PrefixCount" ]) v);
      (match x.ipv4_prefixes with
      | None -> []
      | Some v -> ipv4_prefix_list_to_query (List.append path [ "Ipv4Prefix" ]) v);
      (match x.network_card_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "NetworkCardIndex" ]) v);
      (match x.interface_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InterfaceType" ]) v);
      (match x.associate_carrier_ip_address with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AssociateCarrierIpAddress" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SubnetId" ]) v);
      (match x.secondary_private_ip_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SecondaryPrivateIpAddressCount" ]) v);
      (match x.private_ip_addresses with
      | None -> []
      | Some v ->
          private_ip_address_specification_list_to_query
            (List.append path [ "PrivateIpAddresses" ])
            v);
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
      (match x.network_interface_id with
      | None -> []
      | Some v -> network_interface_id_to_query (List.append path [ "NetworkInterfaceId" ]) v);
      (match x.ipv6_addresses with
      | None -> []
      | Some v -> instance_ipv6_address_list_to_query (List.append path [ "Ipv6Addresses" ]) v);
      (match x.ipv6_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv6AddressCount" ]) v);
      (match x.groups with
      | None -> []
      | Some v -> security_group_id_string_list_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.device_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "DeviceIndex" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
      (match x.associate_public_ip_address with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AssociatePublicIpAddress" ]) v);
    ]

let instance_network_interface_specification_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    instance_network_interface_specification_to_query path xs

let group_identifier_to_query path (x : group_identifier) =
  List.concat
    [
      (match x.group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "GroupName" ]) v);
      (match x.group_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "GroupId" ]) v);
    ]

let group_identifier_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query group_identifier_to_query path xs

let run_instances_monitoring_enabled_to_query path (x : run_instances_monitoring_enabled) =
  List.concat [ boolean__to_query (List.append path [ "Enabled" ]) x.enabled ]

let spot_instance_request_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let spot_instance_request_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query spot_instance_request_id_to_query
    path xs

let spot_fleet_tag_specification_to_query path (x : spot_fleet_tag_specification) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tag" ]) v);
      (match x.resource_type with
      | None -> []
      | Some v -> resource_type_to_query (List.append path [ "ResourceType" ]) v);
    ]

let spot_fleet_tag_specification_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    spot_fleet_tag_specification_to_query path xs

let spot_fleet_request_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let spot_fleet_request_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query spot_fleet_request_id_to_query path
    xs

let allocation_strategy_to_query path (x : allocation_strategy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | PRICE_CAPACITY_OPTIMIZED -> "priceCapacityOptimized"
    | CAPACITY_OPTIMIZED_PRIORITIZED -> "capacityOptimizedPrioritized"
    | CAPACITY_OPTIMIZED -> "capacityOptimized"
    | DIVERSIFIED -> "diversified"
    | LOWEST_PRICE -> "lowestPrice"
    | Unknown_value v -> v)

let on_demand_allocation_strategy_to_query path (x : on_demand_allocation_strategy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | PRIORITIZED -> "prioritized"
    | LOWEST_PRICE -> "lowestPrice"
    | Unknown_value v -> v)

let excess_capacity_termination_policy_to_query path (x : excess_capacity_termination_policy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with DEFAULT -> "default" | NO_TERMINATION -> "noTermination" | Unknown_value v -> v)

let image_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let key_pair_name_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let spot_fleet_monitoring_to_query path (x : spot_fleet_monitoring) =
  List.concat
    [
      (match x.enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Enabled" ]) v);
    ]

let memory_mi_b_to_query path (x : memory_mi_b) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> integer_to_query (List.append path [ "Min" ]) v);
    ]

let cpu_manufacturer_to_query path (x : cpu_manufacturer) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | APPLE -> "apple"
    | AMAZON_WEB_SERVICES -> "amazon-web-services"
    | AMD -> "amd"
    | INTEL -> "intel"
    | Unknown_value v -> v)

let cpu_manufacturer_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query cpu_manufacturer_to_query path xs

let memory_gi_b_per_v_cpu_to_query path (x : memory_gi_b_per_v_cpu) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> double_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> double_to_query (List.append path [ "Min" ]) v);
    ]

let excluded_instance_type_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let excluded_instance_type_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query excluded_instance_type_to_query
    path xs

let instance_generation_to_query path (x : instance_generation) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with PREVIOUS -> "previous" | CURRENT -> "current" | Unknown_value v -> v)

let instance_generation_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query instance_generation_to_query path
    xs

let bare_metal_to_query path (x : bare_metal) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | EXCLUDED -> "excluded"
    | REQUIRED -> "required"
    | INCLUDED -> "included"
    | Unknown_value v -> v)

let burstable_performance_to_query path (x : burstable_performance) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | EXCLUDED -> "excluded"
    | REQUIRED -> "required"
    | INCLUDED -> "included"
    | Unknown_value v -> v)

let network_interface_count_to_query path (x : network_interface_count) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> integer_to_query (List.append path [ "Min" ]) v);
    ]

let local_storage_to_query path (x : local_storage) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | EXCLUDED -> "excluded"
    | REQUIRED -> "required"
    | INCLUDED -> "included"
    | Unknown_value v -> v)

let local_storage_type_to_query path (x : local_storage_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with SSD -> "ssd" | HDD -> "hdd" | Unknown_value v -> v)

let local_storage_type_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query local_storage_type_to_query path xs

let baseline_ebs_bandwidth_mbps_to_query path (x : baseline_ebs_bandwidth_mbps) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> integer_to_query (List.append path [ "Min" ]) v);
    ]

let accelerator_type_to_query path (x : accelerator_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | MEDIA -> "media"
    | INFERENCE -> "inference"
    | FPGA -> "fpga"
    | GPU -> "gpu"
    | Unknown_value v -> v)

let accelerator_type_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query accelerator_type_to_query path xs

let accelerator_count_to_query path (x : accelerator_count) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> integer_to_query (List.append path [ "Min" ]) v);
    ]

let accelerator_manufacturer_to_query path (x : accelerator_manufacturer) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | HABANA -> "habana"
    | XILINX -> "xilinx"
    | NVIDIA -> "nvidia"
    | AMD -> "amd"
    | AMAZON_WEB_SERVICES -> "amazon-web-services"
    | Unknown_value v -> v)

let accelerator_manufacturer_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query accelerator_manufacturer_to_query
    path xs

let accelerator_name_to_query path (x : accelerator_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | U30 -> "u30"
    | TRAINIUM2 -> "trainium2"
    | TRAINIUM -> "trainium"
    | INFERENTIA2 -> "inferentia2"
    | GAUDI_HL_205 -> "gaudi-hl-205"
    | L4 -> "l4"
    | L40S -> "l40s"
    | T4G -> "t4g"
    | H100 -> "h100"
    | A10G -> "a10g"
    | V100 -> "v100"
    | VU9P -> "vu9p"
    | T4 -> "t4"
    | RADEON_PRO_V520 -> "radeon-pro-v520"
    | M60 -> "m60"
    | K80 -> "k80"
    | K520 -> "k520"
    | INFERENTIA -> "inferentia"
    | A100 -> "a100"
    | Unknown_value v -> v)

let accelerator_name_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query accelerator_name_to_query path xs

let accelerator_total_memory_mi_b_to_query path (x : accelerator_total_memory_mi_b) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> integer_to_query (List.append path [ "Min" ]) v);
    ]

let network_bandwidth_gbps_to_query path (x : network_bandwidth_gbps) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> double_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> double_to_query (List.append path [ "Min" ]) v);
    ]

let allowed_instance_type_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let allowed_instance_type_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query allowed_instance_type_to_query path
    xs

let performance_factor_reference_to_query path (x : performance_factor_reference) =
  List.concat
    [
      (match x.instance_family with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InstanceFamily" ]) v);
    ]

let performance_factor_reference_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    performance_factor_reference_to_query path xs

let cpu_performance_factor_to_query path (x : cpu_performance_factor) =
  List.concat
    [
      (match x.references with
      | None -> []
      | Some v -> performance_factor_reference_set_to_query (List.append path [ "ReferenceSet" ]) v);
    ]

let baseline_performance_factors_to_query path (x : baseline_performance_factors) =
  List.concat
    [
      (match x.cpu with
      | None -> []
      | Some v -> cpu_performance_factor_to_query (List.append path [ "Cpu" ]) v);
    ]

let instance_requirements_to_query path (x : instance_requirements) =
  List.concat
    [
      (match x.require_encryption_in_transit with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "RequireEncryptionInTransit" ]) v);
      (match x.baseline_performance_factors with
      | None -> []
      | Some v ->
          baseline_performance_factors_to_query
            (List.append path [ "BaselinePerformanceFactors" ])
            v);
      (match x.max_spot_price_as_percentage_of_optimal_on_demand_price with
      | None -> []
      | Some v ->
          integer_to_query (List.append path [ "MaxSpotPriceAsPercentageOfOptimalOnDemandPrice" ]) v);
      (match x.allowed_instance_types with
      | None -> []
      | Some v ->
          allowed_instance_type_set_to_query (List.append path [ "AllowedInstanceTypeSet" ]) v);
      (match x.network_bandwidth_gbps with
      | None -> []
      | Some v -> network_bandwidth_gbps_to_query (List.append path [ "NetworkBandwidthGbps" ]) v);
      (match x.accelerator_total_memory_mi_b with
      | None -> []
      | Some v ->
          accelerator_total_memory_mi_b_to_query
            (List.append path [ "AcceleratorTotalMemoryMiB" ])
            v);
      (match x.accelerator_names with
      | None -> []
      | Some v -> accelerator_name_set_to_query (List.append path [ "AcceleratorNameSet" ]) v);
      (match x.accelerator_manufacturers with
      | None -> []
      | Some v ->
          accelerator_manufacturer_set_to_query
            (List.append path [ "AcceleratorManufacturerSet" ])
            v);
      (match x.accelerator_count with
      | None -> []
      | Some v -> accelerator_count_to_query (List.append path [ "AcceleratorCount" ]) v);
      (match x.accelerator_types with
      | None -> []
      | Some v -> accelerator_type_set_to_query (List.append path [ "AcceleratorTypeSet" ]) v);
      (match x.baseline_ebs_bandwidth_mbps with
      | None -> []
      | Some v ->
          baseline_ebs_bandwidth_mbps_to_query (List.append path [ "BaselineEbsBandwidthMbps" ]) v);
      (match x.total_local_storage_g_b with
      | None -> []
      | Some v -> total_local_storage_g_b_to_query (List.append path [ "TotalLocalStorageGB" ]) v);
      (match x.local_storage_types with
      | None -> []
      | Some v -> local_storage_type_set_to_query (List.append path [ "LocalStorageTypeSet" ]) v);
      (match x.local_storage with
      | None -> []
      | Some v -> local_storage_to_query (List.append path [ "LocalStorage" ]) v);
      (match x.network_interface_count with
      | None -> []
      | Some v -> network_interface_count_to_query (List.append path [ "NetworkInterfaceCount" ]) v);
      (match x.require_hibernate_support with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "RequireHibernateSupport" ]) v);
      (match x.burstable_performance with
      | None -> []
      | Some v -> burstable_performance_to_query (List.append path [ "BurstablePerformance" ]) v);
      (match x.bare_metal with
      | None -> []
      | Some v -> bare_metal_to_query (List.append path [ "BareMetal" ]) v);
      (match x.on_demand_max_price_percentage_over_lowest_price with
      | None -> []
      | Some v ->
          integer_to_query (List.append path [ "OnDemandMaxPricePercentageOverLowestPrice" ]) v);
      (match x.spot_max_price_percentage_over_lowest_price with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SpotMaxPricePercentageOverLowestPrice" ]) v);
      (match x.instance_generations with
      | None -> []
      | Some v -> instance_generation_set_to_query (List.append path [ "InstanceGenerationSet" ]) v);
      (match x.excluded_instance_types with
      | None -> []
      | Some v ->
          excluded_instance_type_set_to_query (List.append path [ "ExcludedInstanceTypeSet" ]) v);
      (match x.memory_gi_b_per_v_cpu with
      | None -> []
      | Some v -> memory_gi_b_per_v_cpu_to_query (List.append path [ "MemoryGiBPerVCpu" ]) v);
      (match x.cpu_manufacturers with
      | None -> []
      | Some v -> cpu_manufacturer_set_to_query (List.append path [ "CpuManufacturerSet" ]) v);
      (match x.memory_mi_b with
      | None -> []
      | Some v -> memory_mi_b_to_query (List.append path [ "MemoryMiB" ]) v);
      (match x.v_cpu_count with
      | None -> []
      | Some v -> v_cpu_count_range_to_query (List.append path [ "VCpuCount" ]) v);
    ]

let spot_fleet_launch_specification_to_query path (x : spot_fleet_launch_specification) =
  List.concat
    [
      (match x.security_groups with
      | None -> []
      | Some v -> group_identifier_list_to_query (List.append path [ "GroupSet" ]) v);
      (match x.instance_requirements with
      | None -> []
      | Some v -> instance_requirements_to_query (List.append path [ "InstanceRequirements" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v ->
          spot_fleet_tag_specification_list_to_query (List.append path [ "TagSpecificationSet" ]) v);
      (match x.weighted_capacity with
      | None -> []
      | Some v -> double_to_query (List.append path [ "WeightedCapacity" ]) v);
      (match x.user_data with
      | None -> []
      | Some v -> sensitive_user_data_to_query (List.append path [ "UserData" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.spot_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SpotPrice" ]) v);
      (match x.ramdisk_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RamdiskId" ]) v);
      (match x.placement with
      | None -> []
      | Some v -> spot_placement_to_query (List.append path [ "Placement" ]) v);
      (match x.network_interfaces with
      | None -> []
      | Some v ->
          instance_network_interface_specification_list_to_query
            (List.append path [ "NetworkInterfaceSet" ])
            v);
      (match x.monitoring with
      | None -> []
      | Some v -> spot_fleet_monitoring_to_query (List.append path [ "Monitoring" ]) v);
      (match x.key_name with
      | None -> []
      | Some v -> key_pair_name_to_query (List.append path [ "KeyName" ]) v);
      (match x.kernel_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KernelId" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> instance_type_to_query (List.append path [ "InstanceType" ]) v);
      (match x.image_id with
      | None -> []
      | Some v -> image_id_to_query (List.append path [ "ImageId" ]) v);
      (match x.iam_instance_profile with
      | None -> []
      | Some v ->
          iam_instance_profile_specification_to_query (List.append path [ "IamInstanceProfile" ]) v);
      (match x.ebs_optimized with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EbsOptimized" ]) v);
      (match x.block_device_mappings with
      | None -> []
      | Some v -> block_device_mapping_list_to_query (List.append path [ "BlockDeviceMapping" ]) v);
      (match x.addressing_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AddressingType" ]) v);
    ]

let launch_specs_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    spot_fleet_launch_specification_to_query path xs

let launch_template_name_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let fleet_launch_template_specification_to_query path (x : fleet_launch_template_specification) =
  List.concat
    [
      (match x.version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Version" ]) v);
      (match x.launch_template_name with
      | None -> []
      | Some v -> launch_template_name_to_query (List.append path [ "LaunchTemplateName" ]) v);
      (match x.launch_template_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LaunchTemplateId" ]) v);
    ]

let launch_template_overrides_to_query path (x : launch_template_overrides) =
  List.concat
    [
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.instance_requirements with
      | None -> []
      | Some v -> instance_requirements_to_query (List.append path [ "InstanceRequirements" ]) v);
      (match x.priority with
      | None -> []
      | Some v -> double_to_query (List.append path [ "Priority" ]) v);
      (match x.weighted_capacity with
      | None -> []
      | Some v -> double_to_query (List.append path [ "WeightedCapacity" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.spot_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SpotPrice" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> instance_type_to_query (List.append path [ "InstanceType" ]) v);
    ]

let launch_template_overrides_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query launch_template_overrides_to_query
    path xs

let launch_template_config_to_query path (x : launch_template_config) =
  List.concat
    [
      (match x.overrides with
      | None -> []
      | Some v -> launch_template_overrides_list_to_query (List.append path [ "Overrides" ]) v);
      (match x.launch_template_specification with
      | None -> []
      | Some v ->
          fleet_launch_template_specification_to_query
            (List.append path [ "LaunchTemplateSpecification" ])
            v);
    ]

let launch_template_config_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query launch_template_config_to_query
    path xs

let fleet_type_to_query path (x : fleet_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | INSTANT -> "instant"
    | MAINTAIN -> "maintain"
    | REQUEST -> "request"
    | Unknown_value v -> v)

let classic_load_balancer_to_query path (x : classic_load_balancer) =
  List.concat
    [
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
    ]

let classic_load_balancers_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query classic_load_balancer_to_query path
    xs

let classic_load_balancers_config_to_query path (x : classic_load_balancers_config) =
  List.concat
    [
      (match x.classic_load_balancers with
      | None -> []
      | Some v -> classic_load_balancers_to_query (List.append path [ "ClassicLoadBalancers" ]) v);
    ]

let load_balancers_config_to_query path (x : load_balancers_config) =
  List.concat
    [
      (match x.target_groups_config with
      | None -> []
      | Some v -> target_groups_config_to_query (List.append path [ "TargetGroupsConfig" ]) v);
      (match x.classic_load_balancers_config with
      | None -> []
      | Some v ->
          classic_load_balancers_config_to_query
            (List.append path [ "ClassicLoadBalancersConfig" ])
            v);
    ]

let spot_fleet_request_config_data_to_query path (x : spot_fleet_request_config_data) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.target_capacity_unit_type with
      | None -> []
      | Some v ->
          target_capacity_unit_type_to_query (List.append path [ "TargetCapacityUnitType" ]) v);
      (match x.context with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Context" ]) v);
      (match x.instance_pools_to_use_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "InstancePoolsToUseCount" ]) v);
      (match x.load_balancers_config with
      | None -> []
      | Some v -> load_balancers_config_to_query (List.append path [ "LoadBalancersConfig" ]) v);
      (match x.instance_interruption_behavior with
      | None -> []
      | Some v ->
          instance_interruption_behavior_to_query
            (List.append path [ "InstanceInterruptionBehavior" ])
            v);
      (match x.replace_unhealthy_instances with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ReplaceUnhealthyInstances" ]) v);
      (match x.valid_until with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "ValidUntil" ]) v);
      (match x.valid_from with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "ValidFrom" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> fleet_type_to_query (List.append path [ "Type" ]) v);
      (match x.terminate_instances_with_expiration with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "TerminateInstancesWithExpiration" ]) v);
      (match x.spot_max_total_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SpotMaxTotalPrice" ]) v);
      (match x.on_demand_max_total_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OnDemandMaxTotalPrice" ]) v);
      (match x.on_demand_target_capacity with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "OnDemandTargetCapacity" ]) v);
      integer_to_query (List.append path [ "TargetCapacity" ]) x.target_capacity;
      (match x.spot_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SpotPrice" ]) v);
      (match x.launch_template_configs with
      | None -> []
      | Some v ->
          launch_template_config_list_to_query (List.append path [ "LaunchTemplateConfigs" ]) v);
      (match x.launch_specifications with
      | None -> []
      | Some v -> launch_specs_list_to_query (List.append path [ "LaunchSpecifications" ]) v);
      string__to_query (List.append path [ "IamFleetRole" ]) x.iam_fleet_role;
      (match x.on_demand_fulfilled_capacity with
      | None -> []
      | Some v -> double_to_query (List.append path [ "OnDemandFulfilledCapacity" ]) v);
      (match x.fulfilled_capacity with
      | None -> []
      | Some v -> double_to_query (List.append path [ "FulfilledCapacity" ]) v);
      (match x.excess_capacity_termination_policy with
      | None -> []
      | Some v ->
          excess_capacity_termination_policy_to_query
            (List.append path [ "ExcessCapacityTerminationPolicy" ])
            v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.spot_maintenance_strategies with
      | None -> []
      | Some v ->
          spot_maintenance_strategies_to_query (List.append path [ "SpotMaintenanceStrategies" ]) v);
      (match x.on_demand_allocation_strategy with
      | None -> []
      | Some v ->
          on_demand_allocation_strategy_to_query
            (List.append path [ "OnDemandAllocationStrategy" ])
            v);
      (match x.allocation_strategy with
      | None -> []
      | Some v -> allocation_strategy_to_query (List.append path [ "AllocationStrategy" ]) v);
    ]

let sensitive_url_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let snapshot_location_enum_to_query path (x : snapshot_location_enum) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with LOCAL -> "local" | REGIONAL -> "regional" | Unknown_value v -> v)

let snapshot_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query snapshot_id_to_query path xs

let snapshot_disk_container_to_query path (x : snapshot_disk_container) =
  List.concat
    [
      (match x.user_bucket with
      | None -> []
      | Some v -> user_bucket_to_query (List.append path [ "UserBucket" ]) v);
      (match x.url with
      | None -> []
      | Some v -> sensitive_url_to_query (List.append path [ "Url" ]) v);
      (match x.format with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Format" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let snapshot_completion_duration_minutes_request_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let snapshot_block_public_access_state_to_query path (x : snapshot_block_public_access_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Unblocked -> "unblocked"
    | Block_new_sharing -> "block-new-sharing"
    | Block_all_sharing -> "block-all-sharing"
    | Unknown_value v -> v)

let snapshot_attribute_name_to_query path (x : snapshot_attribute_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | CreateVolumePermission -> "createVolumePermission"
    | ProductCodes -> "productCodes"
    | Unknown_value v -> v)

let slot_start_time_range_request_to_query path (x : slot_start_time_range_request) =
  List.concat
    [
      (match x.latest_time with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "LatestTime" ]) v);
      (match x.earliest_time with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "EarliestTime" ]) v);
    ]

let slot_date_time_range_request_to_query path (x : slot_date_time_range_request) =
  List.concat
    [
      date_time_to_query (List.append path [ "LatestTime" ]) x.latest_time;
      date_time_to_query (List.append path [ "EarliestTime" ]) x.earliest_time;
    ]

let shutdown_behavior_to_query path (x : shutdown_behavior) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Terminate -> "terminate" | Stop -> "stop" | Unknown_value v -> v)

let service_link_virtual_interface_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let outpost_lag_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let service_link_virtual_interface_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    service_link_virtual_interface_id_to_query path xs

let service_link_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let payer_responsibility_to_query path (x : payer_responsibility) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with ServiceOwner -> "ServiceOwner" | Unknown_value v -> v)

let sensitive_mac_credentials_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let send_diagnostic_interrupt_request_to_query path (x : send_diagnostic_interrupt_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let self_service_portal_to_query path (x : self_service_portal) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disabled -> "disabled" | Enabled -> "enabled" | Unknown_value v -> v)

let security_group_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_name_to_query path
    xs

let security_group_rule_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let security_group_rule_request_to_query path (x : security_group_rule_request) =
  List.concat
    [
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.referenced_group_id with
      | None -> []
      | Some v -> security_group_id_to_query (List.append path [ "ReferencedGroupId" ]) v);
      (match x.prefix_list_id with
      | None -> []
      | Some v -> prefix_list_resource_id_to_query (List.append path [ "PrefixListId" ]) v);
      (match x.cidr_ipv6 with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrIpv6" ]) v);
      (match x.cidr_ipv4 with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrIpv4" ]) v);
      (match x.to_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ToPort" ]) v);
      (match x.from_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "FromPort" ]) v);
      (match x.ip_protocol with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpProtocol" ]) v);
    ]

let security_group_rule_update_to_query path (x : security_group_rule_update) =
  List.concat
    [
      (match x.security_group_rule with
      | None -> []
      | Some v -> security_group_rule_request_to_query (List.append path [ "SecurityGroupRule" ]) v);
      security_group_rule_id_to_query
        (List.append path [ "SecurityGroupRuleId" ])
        x.security_group_rule_id;
    ]

let security_group_rule_update_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_rule_update_to_query
    path xs

let security_group_rule_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let security_group_id_string_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_id_to_query path xs

let secret_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let secondary_subnet_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let secondary_network_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let secondary_network_type_to_query path (x : secondary_network_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Rdma -> "rdma" | Unknown_value v -> v)

let secondary_subnet_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query secondary_subnet_id_to_query path
    xs

let secondary_network_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query secondary_network_id_to_query path
    xs

let secondary_interface_type_to_query path (x : secondary_interface_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with SECONDARY -> "secondary" | Unknown_value v -> v)

let secondary_interface_private_ip_address_specification_request_to_query path
    (x : secondary_interface_private_ip_address_specification_request) =
  List.concat
    [
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
    ]

let secondary_interface_private_ip_address_specification_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    secondary_interface_private_ip_address_specification_request_to_query path xs

let secondary_interface_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let secondary_interface_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query secondary_interface_id_to_query
    path xs

let filter_to_query path (x : filter) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "Value" ]) v);
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
    ]

let filter_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query filter_to_query path xs

let search_transit_gateway_routes_request_to_query path (x : search_transit_gateway_routes_request)
    =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      filter_list_to_query (List.append path [ "Filter" ]) x.filters;
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let search_transit_gateway_multicast_groups_request_to_query path
    (x : search_transit_gateway_multicast_groups_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      transit_gateway_multicast_domain_id_to_query
        (List.append path [ "TransitGatewayMulticastDomainId" ])
        x.transit_gateway_multicast_domain_id;
    ]

let local_gateway_virtual_interface_group_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let local_gateway_routetable_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let max_results_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let search_local_gateway_routes_request_to_query path (x : search_local_gateway_routes_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      local_gateway_routetable_id_to_query
        (List.append path [ "LocalGatewayRouteTableId" ])
        x.local_gateway_route_table_id;
    ]

let scheduled_instances_security_group_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_id_to_query path xs

let scheduled_instances_private_ip_address_config_to_query path
    (x : scheduled_instances_private_ip_address_config) =
  List.concat
    [
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
      (match x.primary with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Primary" ]) v);
    ]

let scheduled_instances_placement_to_query path (x : scheduled_instances_placement) =
  List.concat
    [
      (match x.group_name with
      | None -> []
      | Some v -> placement_group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let ipv6_address_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let scheduled_instances_ipv6_address_to_query path (x : scheduled_instances_ipv6_address) =
  List.concat
    [
      (match x.ipv6_address with
      | None -> []
      | Some v -> ipv6_address_to_query (List.append path [ "Ipv6Address" ]) v);
    ]

let scheduled_instances_ipv6_address_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    scheduled_instances_ipv6_address_to_query path xs

let private_ip_address_config_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    scheduled_instances_private_ip_address_config_to_query path xs

let scheduled_instances_network_interface_to_query path (x : scheduled_instances_network_interface)
    =
  List.concat
    [
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.secondary_private_ip_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SecondaryPrivateIpAddressCount" ]) v);
      (match x.private_ip_address_configs with
      | None -> []
      | Some v ->
          private_ip_address_config_set_to_query (List.append path [ "PrivateIpAddressConfig" ]) v);
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
      (match x.network_interface_id with
      | None -> []
      | Some v -> network_interface_id_to_query (List.append path [ "NetworkInterfaceId" ]) v);
      (match x.ipv6_addresses with
      | None -> []
      | Some v ->
          scheduled_instances_ipv6_address_list_to_query (List.append path [ "Ipv6Address" ]) v);
      (match x.ipv6_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv6AddressCount" ]) v);
      (match x.groups with
      | None -> []
      | Some v ->
          scheduled_instances_security_group_id_set_to_query (List.append path [ "Group" ]) v);
      (match x.device_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "DeviceIndex" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
      (match x.associate_public_ip_address with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AssociatePublicIpAddress" ]) v);
    ]

let scheduled_instances_network_interface_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    scheduled_instances_network_interface_to_query path xs

let scheduled_instances_monitoring_to_query path (x : scheduled_instances_monitoring) =
  List.concat
    [
      (match x.enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Enabled" ]) v);
    ]

let scheduled_instances_ebs_to_query path (x : scheduled_instances_ebs) =
  List.concat
    [
      (match x.volume_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VolumeType" ]) v);
      (match x.volume_size with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VolumeSize" ]) v);
      (match x.snapshot_id with
      | None -> []
      | Some v -> snapshot_id_to_query (List.append path [ "SnapshotId" ]) v);
      (match x.iops with None -> [] | Some v -> integer_to_query (List.append path [ "Iops" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Encrypted" ]) v);
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
    ]

let scheduled_instances_block_device_mapping_to_query path
    (x : scheduled_instances_block_device_mapping) =
  List.concat
    [
      (match x.virtual_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VirtualName" ]) v);
      (match x.no_device with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NoDevice" ]) v);
      (match x.ebs with
      | None -> []
      | Some v -> scheduled_instances_ebs_to_query (List.append path [ "Ebs" ]) v);
      (match x.device_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeviceName" ]) v);
    ]

let scheduled_instances_block_device_mapping_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    scheduled_instances_block_device_mapping_to_query path xs

let scheduled_instances_iam_instance_profile_to_query path
    (x : scheduled_instances_iam_instance_profile) =
  List.concat
    [
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
      (match x.arn with None -> [] | Some v -> string__to_query (List.append path [ "Arn" ]) v);
    ]

let kernel_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let ramdisk_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let scheduled_instances_launch_specification_to_query path
    (x : scheduled_instances_launch_specification) =
  List.concat
    [
      (match x.user_data with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UserData" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.security_group_ids with
      | None -> []
      | Some v ->
          scheduled_instances_security_group_id_set_to_query
            (List.append path [ "SecurityGroupId" ])
            v);
      (match x.ramdisk_id with
      | None -> []
      | Some v -> ramdisk_id_to_query (List.append path [ "RamdiskId" ]) v);
      (match x.placement with
      | None -> []
      | Some v -> scheduled_instances_placement_to_query (List.append path [ "Placement" ]) v);
      (match x.network_interfaces with
      | None -> []
      | Some v ->
          scheduled_instances_network_interface_set_to_query
            (List.append path [ "NetworkInterface" ])
            v);
      (match x.monitoring with
      | None -> []
      | Some v -> scheduled_instances_monitoring_to_query (List.append path [ "Monitoring" ]) v);
      (match x.key_name with
      | None -> []
      | Some v -> key_pair_name_to_query (List.append path [ "KeyName" ]) v);
      (match x.kernel_id with
      | None -> []
      | Some v -> kernel_id_to_query (List.append path [ "KernelId" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InstanceType" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
      (match x.iam_instance_profile with
      | None -> []
      | Some v ->
          scheduled_instances_iam_instance_profile_to_query
            (List.append path [ "IamInstanceProfile" ])
            v);
      (match x.ebs_optimized with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EbsOptimized" ]) v);
      (match x.block_device_mappings with
      | None -> []
      | Some v ->
          scheduled_instances_block_device_mapping_set_to_query
            (List.append path [ "BlockDeviceMapping" ])
            v);
    ]

let occurrence_day_request_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query integer_to_query path xs

let scheduled_instance_recurrence_request_to_query path (x : scheduled_instance_recurrence_request)
    =
  List.concat
    [
      (match x.occurrence_unit with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OccurrenceUnit" ]) v);
      (match x.occurrence_relative_to_end with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "OccurrenceRelativeToEnd" ]) v);
      (match x.occurrence_days with
      | None -> []
      | Some v -> occurrence_day_request_set_to_query (List.append path [ "OccurrenceDay" ]) v);
      (match x.interval with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Interval" ]) v);
      (match x.frequency with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Frequency" ]) v);
    ]

let scheduled_instance_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let scheduled_instance_id_request_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query scheduled_instance_id_to_query path
    xs

let schedule_to_query path (x : schedule) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with HOURLY -> "hourly" | Unknown_value v -> v)

let s3_object_tag_to_query path (x : s3_object_tag) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
      (match x.key with None -> [] | Some v -> string__to_query (List.append path [ "Key" ]) v);
    ]

let s3_object_tag_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query s3_object_tag_to_query path xs

let run_scheduled_instances_request_to_query path (x : run_scheduled_instances_request) =
  List.concat
    [
      scheduled_instance_id_to_query
        (List.append path [ "ScheduledInstanceId" ])
        x.scheduled_instance_id;
      scheduled_instances_launch_specification_to_query
        (List.append path [ "LaunchSpecification" ])
        x.launch_specification;
      (match x.instance_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "InstanceCount" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let run_instances_user_data_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let block_device_mapping_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query block_device_mapping_to_query path
    xs

let placement_group_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let placement_to_query path (x : placement) =
  List.concat
    [
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.group_id with
      | None -> []
      | Some v -> placement_group_id_to_query (List.append path [ "GroupId" ]) v);
      (match x.host_resource_group_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HostResourceGroupArn" ]) v);
      (match x.spread_domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SpreadDomain" ]) v);
      (match x.tenancy with
      | None -> []
      | Some v -> tenancy_to_query (List.append path [ "Tenancy" ]) v);
      (match x.host_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HostId" ]) v);
      (match x.partition_number with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "PartitionNumber" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> placement_group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.affinity with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Affinity" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
    ]

let elastic_gpu_specification_to_query path (x : elastic_gpu_specification) =
  List.concat [ string__to_query (List.append path [ "Type" ]) x.type_ ]

let elastic_gpu_specifications_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query elastic_gpu_specification_to_query
    path xs

let elastic_inference_accelerator_count_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let elastic_inference_accelerator_to_query path (x : elastic_inference_accelerator) =
  List.concat
    [
      (match x.count with
      | None -> []
      | Some v -> elastic_inference_accelerator_count_to_query (List.append path [ "Count" ]) v);
      string__to_query (List.append path [ "Type" ]) x.type_;
    ]

let elastic_inference_accelerators_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    elastic_inference_accelerator_to_query path xs

let launch_template_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let launch_template_specification_to_query path (x : launch_template_specification) =
  List.concat
    [
      (match x.version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Version" ]) v);
      (match x.launch_template_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LaunchTemplateName" ]) v);
      (match x.launch_template_id with
      | None -> []
      | Some v -> launch_template_id_to_query (List.append path [ "LaunchTemplateId" ]) v);
    ]

let market_type_to_query path (x : market_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Interruptible_capacity_reservation -> "interruptible-capacity-reservation"
    | Capacity_block -> "capacity-block"
    | Spot -> "spot"
    | Unknown_value v -> v)

let instance_market_options_request_to_query path (x : instance_market_options_request) =
  List.concat
    [
      (match x.spot_options with
      | None -> []
      | Some v -> spot_market_options_to_query (List.append path [ "SpotOptions" ]) v);
      (match x.market_type with
      | None -> []
      | Some v -> market_type_to_query (List.append path [ "MarketType" ]) v);
    ]

let credit_specification_request_to_query path (x : credit_specification_request) =
  List.concat [ string__to_query (List.append path [ "CpuCredits" ]) x.cpu_credits ]

let amd_sev_snp_specification_to_query path (x : amd_sev_snp_specification) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disabled -> "disabled" | Enabled -> "enabled" | Unknown_value v -> v)

let nested_virtualization_specification_to_query path (x : nested_virtualization_specification) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disabled -> "disabled" | Enabled -> "enabled" | Unknown_value v -> v)

let cpu_options_request_to_query path (x : cpu_options_request) =
  List.concat
    [
      (match x.nested_virtualization with
      | None -> []
      | Some v ->
          nested_virtualization_specification_to_query
            (List.append path [ "NestedVirtualization" ])
            v);
      (match x.amd_sev_snp with
      | None -> []
      | Some v -> amd_sev_snp_specification_to_query (List.append path [ "AmdSevSnp" ]) v);
      (match x.threads_per_core with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ThreadsPerCore" ]) v);
      (match x.core_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "CoreCount" ]) v);
    ]

let capacity_reservation_preference_to_query path (x : capacity_reservation_preference) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | None_ -> "none"
    | Open -> "open"
    | Capacity_reservations_only -> "capacity-reservations-only"
    | Unknown_value v -> v)

let capacity_reservation_target_to_query path (x : capacity_reservation_target) =
  List.concat
    [
      (match x.capacity_reservation_resource_group_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CapacityReservationResourceGroupArn" ]) v);
      (match x.capacity_reservation_id with
      | None -> []
      | Some v -> capacity_reservation_id_to_query (List.append path [ "CapacityReservationId" ]) v);
    ]

let capacity_reservation_specification_to_query path (x : capacity_reservation_specification) =
  List.concat
    [
      (match x.capacity_reservation_target with
      | None -> []
      | Some v ->
          capacity_reservation_target_to_query (List.append path [ "CapacityReservationTarget" ]) v);
      (match x.capacity_reservation_preference with
      | None -> []
      | Some v ->
          capacity_reservation_preference_to_query
            (List.append path [ "CapacityReservationPreference" ])
            v);
    ]

let hibernation_options_request_to_query path (x : hibernation_options_request) =
  List.concat
    [
      (match x.configured with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Configured" ]) v);
    ]

let license_configuration_request_to_query path (x : license_configuration_request) =
  List.concat
    [
      (match x.license_configuration_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LicenseConfigurationArn" ]) v);
    ]

let license_specification_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    license_configuration_request_to_query path xs

let http_tokens_state_to_query path (x : http_tokens_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Required -> "required" | Optional -> "optional" | Unknown_value v -> v)

let instance_metadata_endpoint_state_to_query path (x : instance_metadata_endpoint_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Enabled -> "enabled" | Disabled -> "disabled" | Unknown_value v -> v)

let instance_metadata_protocol_state_to_query path (x : instance_metadata_protocol_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Enabled -> "enabled" | Disabled -> "disabled" | Unknown_value v -> v)

let instance_metadata_tags_state_to_query path (x : instance_metadata_tags_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Enabled -> "enabled" | Disabled -> "disabled" | Unknown_value v -> v)

let instance_metadata_options_request_to_query path (x : instance_metadata_options_request) =
  List.concat
    [
      (match x.instance_metadata_tags with
      | None -> []
      | Some v ->
          instance_metadata_tags_state_to_query (List.append path [ "InstanceMetadataTags" ]) v);
      (match x.http_protocol_ipv6 with
      | None -> []
      | Some v ->
          instance_metadata_protocol_state_to_query (List.append path [ "HttpProtocolIpv6" ]) v);
      (match x.http_endpoint with
      | None -> []
      | Some v -> instance_metadata_endpoint_state_to_query (List.append path [ "HttpEndpoint" ]) v);
      (match x.http_put_response_hop_limit with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "HttpPutResponseHopLimit" ]) v);
      (match x.http_tokens with
      | None -> []
      | Some v -> http_tokens_state_to_query (List.append path [ "HttpTokens" ]) v);
    ]

let enclave_options_request_to_query path (x : enclave_options_request) =
  List.concat
    [
      (match x.enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Enabled" ]) v);
    ]

let private_dns_name_options_request_to_query path (x : private_dns_name_options_request) =
  List.concat
    [
      (match x.enable_resource_name_dns_aaaa_record with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnableResourceNameDnsAAAARecord" ]) v);
      (match x.enable_resource_name_dns_a_record with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnableResourceNameDnsARecord" ]) v);
      (match x.hostname_type with
      | None -> []
      | Some v -> hostname_type_to_query (List.append path [ "HostnameType" ]) v);
    ]

let instance_auto_recovery_state_to_query path (x : instance_auto_recovery_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Default -> "default" | Disabled -> "disabled" | Unknown_value v -> v)

let instance_maintenance_options_request_to_query path (x : instance_maintenance_options_request) =
  List.concat
    [
      (match x.auto_recovery with
      | None -> []
      | Some v -> instance_auto_recovery_state_to_query (List.append path [ "AutoRecovery" ]) v);
    ]

let instance_bandwidth_weighting_to_query path (x : instance_bandwidth_weighting) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | EBS_1 -> "ebs-1"
    | VPC_1 -> "vpc-1"
    | DEFAULT -> "default"
    | Unknown_value v -> v)

let instance_network_performance_options_request_to_query path
    (x : instance_network_performance_options_request) =
  List.concat
    [
      (match x.bandwidth_weighting with
      | None -> []
      | Some v ->
          instance_bandwidth_weighting_to_query (List.append path [ "BandwidthWeighting" ]) v);
    ]

let operator_request_to_query path (x : operator_request) =
  List.concat
    [
      (match x.principal with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Principal" ]) v);
    ]

let instance_secondary_interface_private_ip_address_request_to_query path
    (x : instance_secondary_interface_private_ip_address_request) =
  List.concat [ string__to_query (List.append path [ "PrivateIpAddress" ]) x.private_ip_address ]

let instance_secondary_interface_private_ip_address_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    instance_secondary_interface_private_ip_address_request_to_query path xs

let instance_secondary_interface_specification_request_to_query path
    (x : instance_secondary_interface_specification_request) =
  List.concat
    [
      (match x.network_card_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "NetworkCardIndex" ]) v);
      (match x.interface_type with
      | None -> []
      | Some v -> secondary_interface_type_to_query (List.append path [ "InterfaceType" ]) v);
      (match x.secondary_subnet_id with
      | None -> []
      | Some v -> secondary_subnet_id_to_query (List.append path [ "SecondarySubnetId" ]) v);
      (match x.private_ip_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "PrivateIpAddressCount" ]) v);
      (match x.private_ip_addresses with
      | None -> []
      | Some v ->
          instance_secondary_interface_private_ip_address_list_request_to_query
            (List.append path [ "PrivateIpAddress" ])
            v);
      (match x.device_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "DeviceIndex" ]) v);
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
    ]

let instance_secondary_interface_specification_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    instance_secondary_interface_specification_request_to_query path xs

let run_instances_request_to_query path (x : run_instances_request) =
  List.concat
    [
      (match x.ebs_optimized with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EbsOptimized" ]) v);
      (match x.iam_instance_profile with
      | None -> []
      | Some v ->
          iam_instance_profile_specification_to_query (List.append path [ "IamInstanceProfile" ]) v);
      (match x.network_interfaces with
      | None -> []
      | Some v ->
          instance_network_interface_specification_list_to_query
            (List.append path [ "NetworkInterface" ])
            v);
      (match x.additional_info with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AdditionalInfo" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
      (match x.instance_initiated_shutdown_behavior with
      | None -> []
      | Some v ->
          shutdown_behavior_to_query (List.append path [ "InstanceInitiatedShutdownBehavior" ]) v);
      (match x.disable_api_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DisableApiTermination" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.secondary_interfaces with
      | None -> []
      | Some v ->
          instance_secondary_interface_specification_list_request_to_query
            (List.append path [ "SecondaryInterface" ])
            v);
      (match x.operator with
      | None -> []
      | Some v -> operator_request_to_query (List.append path [ "Operator" ]) v);
      (match x.network_performance_options with
      | None -> []
      | Some v ->
          instance_network_performance_options_request_to_query
            (List.append path [ "NetworkPerformanceOptions" ])
            v);
      (match x.enable_primary_ipv6 with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnablePrimaryIpv6" ]) v);
      (match x.disable_api_stop with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DisableApiStop" ]) v);
      (match x.maintenance_options with
      | None -> []
      | Some v ->
          instance_maintenance_options_request_to_query
            (List.append path [ "MaintenanceOptions" ])
            v);
      (match x.private_dns_name_options with
      | None -> []
      | Some v ->
          private_dns_name_options_request_to_query (List.append path [ "PrivateDnsNameOptions" ]) v);
      (match x.enclave_options with
      | None -> []
      | Some v -> enclave_options_request_to_query (List.append path [ "EnclaveOptions" ]) v);
      (match x.metadata_options with
      | None -> []
      | Some v ->
          instance_metadata_options_request_to_query (List.append path [ "MetadataOptions" ]) v);
      (match x.license_specifications with
      | None -> []
      | Some v ->
          license_specification_list_request_to_query
            (List.append path [ "LicenseSpecification" ])
            v);
      (match x.hibernation_options with
      | None -> []
      | Some v -> hibernation_options_request_to_query (List.append path [ "HibernationOptions" ]) v);
      (match x.capacity_reservation_specification with
      | None -> []
      | Some v ->
          capacity_reservation_specification_to_query
            (List.append path [ "CapacityReservationSpecification" ])
            v);
      (match x.cpu_options with
      | None -> []
      | Some v -> cpu_options_request_to_query (List.append path [ "CpuOptions" ]) v);
      (match x.credit_specification with
      | None -> []
      | Some v ->
          credit_specification_request_to_query (List.append path [ "CreditSpecification" ]) v);
      (match x.instance_market_options with
      | None -> []
      | Some v ->
          instance_market_options_request_to_query (List.append path [ "InstanceMarketOptions" ]) v);
      (match x.launch_template with
      | None -> []
      | Some v -> launch_template_specification_to_query (List.append path [ "LaunchTemplate" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.elastic_inference_accelerators with
      | None -> []
      | Some v ->
          elastic_inference_accelerators_to_query
            (List.append path [ "ElasticInferenceAccelerator" ])
            v);
      (match x.elastic_gpu_specification with
      | None -> []
      | Some v ->
          elastic_gpu_specifications_to_query (List.append path [ "ElasticGpuSpecification" ]) v);
      (match x.user_data with
      | None -> []
      | Some v -> run_instances_user_data_to_query (List.append path [ "UserData" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.security_groups with
      | None -> []
      | Some v -> security_group_string_list_to_query (List.append path [ "SecurityGroup" ]) v);
      (match x.security_group_ids with
      | None -> []
      | Some v -> security_group_id_string_list_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.ramdisk_id with
      | None -> []
      | Some v -> ramdisk_id_to_query (List.append path [ "RamdiskId" ]) v);
      (match x.placement with
      | None -> []
      | Some v -> placement_to_query (List.append path [ "Placement" ]) v);
      (match x.monitoring with
      | None -> []
      | Some v -> run_instances_monitoring_enabled_to_query (List.append path [ "Monitoring" ]) v);
      integer_to_query (List.append path [ "MinCount" ]) x.min_count;
      integer_to_query (List.append path [ "MaxCount" ]) x.max_count;
      (match x.key_name with
      | None -> []
      | Some v -> key_pair_name_to_query (List.append path [ "KeyName" ]) v);
      (match x.kernel_id with
      | None -> []
      | Some v -> kernel_id_to_query (List.append path [ "KernelId" ]) v);
      (match x.ipv6_addresses with
      | None -> []
      | Some v -> instance_ipv6_address_list_to_query (List.append path [ "Ipv6Address" ]) v);
      (match x.ipv6_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv6AddressCount" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> instance_type_to_query (List.append path [ "InstanceType" ]) v);
      (match x.image_id with
      | None -> []
      | Some v -> image_id_to_query (List.append path [ "ImageId" ]) v);
      (match x.block_device_mappings with
      | None -> []
      | Some v ->
          block_device_mapping_request_list_to_query (List.append path [ "BlockDeviceMapping" ]) v);
    ]

let architecture_values_to_query path (x : architecture_values) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Arm64_mac -> "arm64_mac"
    | X86_64_mac -> "x86_64_mac"
    | Arm64 -> "arm64"
    | X86_64 -> "x86_64"
    | I386 -> "i386"
    | Unknown_value v -> v)

let elastic_gpu_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let boot_mode_values_to_query path (x : boot_mode_values) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Uefi_preferred -> "uefi-preferred"
    | Uefi -> "uefi"
    | Legacy_bios -> "legacy-bios"
    | Unknown_value v -> v)

let instance_reboot_migration_state_to_query path (x : instance_reboot_migration_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Default -> "default" | Disabled -> "disabled" | Unknown_value v -> v)

let platform_values_to_query path (x : platform_values) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Windows -> "Windows" | Unknown_value v -> v)

let rule_action_to_query path (x : rule_action) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Deny -> "deny" | Allow -> "allow" | Unknown_value v -> v)

let carrier_gateway_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let core_network_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let odb_network_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let route_table_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query route_table_id_to_query path xs

let route_table_association_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let route_server_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let boxed_long_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.long_field path v

let route_server_endpoint_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let route_server_peer_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let route_server_persist_routes_action_to_query path (x : route_server_persist_routes_action) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | RESET -> "reset"
    | DISABLE -> "disable"
    | ENABLE -> "enable"
    | Unknown_value v -> v)

let route_server_peer_liveness_mode_to_query path (x : route_server_peer_liveness_mode) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with BGP_KEEPALIVE -> "bgp-keepalive" | BFD -> "bfd" | Unknown_value v -> v)

let route_server_peer_ids_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query route_server_peer_id_to_query path
    xs

let route_server_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let route_server_ids_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query route_server_id_to_query path xs

let route_server_endpoint_ids_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query route_server_endpoint_id_to_query
    path xs

let route_server_bgp_options_request_to_query path (x : route_server_bgp_options_request) =
  List.concat
    [
      (match x.peer_liveness_detection with
      | None -> []
      | Some v ->
          route_server_peer_liveness_mode_to_query (List.append path [ "PeerLivenessDetection" ]) v);
      long_to_query (List.append path [ "PeerAsn" ]) x.peer_asn;
    ]

let route_gateway_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let role_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let revoke_security_group_ingress_request_to_query path (x : revoke_security_group_ingress_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.security_group_rule_ids with
      | None -> []
      | Some v ->
          security_group_rule_id_list_to_query (List.append path [ "SecurityGroupRuleId" ]) v);
      (match x.to_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ToPort" ]) v);
      (match x.source_security_group_owner_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceSecurityGroupOwnerId" ]) v);
      (match x.source_security_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceSecurityGroupName" ]) v);
      (match x.ip_protocol with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpProtocol" ]) v);
      (match x.ip_permissions with
      | None -> []
      | Some v -> ip_permission_list_to_query (List.append path [ "IpPermissions" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> security_group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.group_id with
      | None -> []
      | Some v -> security_group_id_to_query (List.append path [ "GroupId" ]) v);
      (match x.from_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "FromPort" ]) v);
      (match x.cidr_ip with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrIp" ]) v);
    ]

let revoke_security_group_egress_request_to_query path (x : revoke_security_group_egress_request) =
  List.concat
    [
      (match x.ip_permissions with
      | None -> []
      | Some v -> ip_permission_list_to_query (List.append path [ "IpPermissions" ]) v);
      (match x.cidr_ip with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrIp" ]) v);
      (match x.to_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ToPort" ]) v);
      (match x.from_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "FromPort" ]) v);
      (match x.ip_protocol with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpProtocol" ]) v);
      (match x.source_security_group_owner_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceSecurityGroupOwnerId" ]) v);
      (match x.source_security_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceSecurityGroupName" ]) v);
      security_group_id_to_query (List.append path [ "GroupId" ]) x.group_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.security_group_rule_ids with
      | None -> []
      | Some v ->
          security_group_rule_id_list_to_query (List.append path [ "SecurityGroupRuleId" ]) v);
    ]

let revoke_client_vpn_ingress_request_to_query path (x : revoke_client_vpn_ingress_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.revoke_all_groups with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "RevokeAllGroups" ]) v);
      (match x.access_group_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AccessGroupId" ]) v);
      string__to_query (List.append path [ "TargetNetworkCidr" ]) x.target_network_cidr;
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let retention_period_request_days_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let result_range_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let restore_volume_from_recycle_bin_request_to_query path
    (x : restore_volume_from_recycle_bin_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      volume_id_to_query (List.append path [ "VolumeId" ]) x.volume_id;
    ]

let restore_snapshot_tier_request_temporary_restore_days_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let restore_snapshot_tier_request_to_query path (x : restore_snapshot_tier_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.permanent_restore with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PermanentRestore" ]) v);
      (match x.temporary_restore_days with
      | None -> []
      | Some v ->
          restore_snapshot_tier_request_temporary_restore_days_to_query
            (List.append path [ "TemporaryRestoreDays" ])
            v);
      snapshot_id_to_query (List.append path [ "SnapshotId" ]) x.snapshot_id;
    ]

let restore_snapshot_from_recycle_bin_request_to_query path
    (x : restore_snapshot_from_recycle_bin_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      snapshot_id_to_query (List.append path [ "SnapshotId" ]) x.snapshot_id;
    ]

let restore_managed_prefix_list_version_request_to_query path
    (x : restore_managed_prefix_list_version_request) =
  List.concat
    [
      long_to_query (List.append path [ "CurrentVersion" ]) x.current_version;
      long_to_query (List.append path [ "PreviousVersion" ]) x.previous_version;
      prefix_list_resource_id_to_query (List.append path [ "PrefixListId" ]) x.prefix_list_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let restore_image_from_recycle_bin_request_to_query path
    (x : restore_image_from_recycle_bin_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let restore_address_to_classic_request_to_query path (x : restore_address_to_classic_request) =
  List.concat
    [
      string__to_query (List.append path [ "PublicIp" ]) x.public_ip;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let restorable_by_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let kms_key_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let group_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_id_to_query path xs

let launch_template_http_tokens_state_to_query path (x : launch_template_http_tokens_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Required -> "required" | Optional -> "optional" | Unknown_value v -> v)

let launch_template_instance_metadata_endpoint_state_to_query path
    (x : launch_template_instance_metadata_endpoint_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Enabled -> "enabled" | Disabled -> "disabled" | Unknown_value v -> v)

let launch_template_instance_metadata_protocol_ipv6_to_query path
    (x : launch_template_instance_metadata_protocol_ipv6) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Enabled -> "enabled" | Disabled -> "disabled" | Unknown_value v -> v)

let launch_template_instance_metadata_tags_state_to_query path
    (x : launch_template_instance_metadata_tags_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Enabled -> "enabled" | Disabled -> "disabled" | Unknown_value v -> v)

let launch_template_auto_recovery_state_to_query path (x : launch_template_auto_recovery_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disabled -> "disabled" | Default -> "default" | Unknown_value v -> v)

let image_reference_resource_type_to_query path (x : image_reference_resource_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | IMAGE_BUILDER_CONTAINER_RECIPE -> "imagebuilder:ContainerRecipe"
    | IMAGE_BUILDER_IMAGE_RECIPE -> "imagebuilder:ImageRecipe"
    | SSM_PARAMETER -> "ssm:Parameter"
    | EC2_LAUNCH_TEMPLATE -> "ec2:LaunchTemplate"
    | EC2_INSTANCE -> "ec2:Instance"
    | Unknown_value v -> v)

let image_reference_option_name_to_query path (x : image_reference_option_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | VERSION_DEPTH -> "version-depth"
    | STATE_NAME -> "state-name"
    | Unknown_value v -> v)

let resource_type_option_value_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let resource_type_option_values_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query resource_type_option_value_to_query
    path xs

let resource_type_option_to_query path (x : resource_type_option) =
  List.concat
    [
      (match x.option_values with
      | None -> []
      | Some v -> resource_type_option_values_list_to_query (List.append path [ "OptionValue" ]) v);
      (match x.option_name with
      | None -> []
      | Some v -> image_reference_option_name_to_query (List.append path [ "OptionName" ]) v);
    ]

let resource_type_option_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query resource_type_option_to_query path
    xs

let resource_type_request_to_query path (x : resource_type_request) =
  List.concat
    [
      (match x.resource_type_options with
      | None -> []
      | Some v -> resource_type_option_list_to_query (List.append path [ "ResourceTypeOption" ]) v);
      (match x.resource_type with
      | None -> []
      | Some v -> image_reference_resource_type_to_query (List.append path [ "ResourceType" ]) v);
    ]

let resource_type_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query resource_type_request_to_query path
    xs

let resource_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let resource_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query taggable_resource_id_to_query path
    xs

let reset_snapshot_attribute_request_to_query path (x : reset_snapshot_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      snapshot_id_to_query (List.append path [ "SnapshotId" ]) x.snapshot_id;
      snapshot_attribute_name_to_query (List.append path [ "Attribute" ]) x.attribute;
    ]

let reset_network_interface_attribute_request_to_query path
    (x : reset_network_interface_attribute_request) =
  List.concat
    [
      (match x.source_dest_check with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceDestCheck" ]) v);
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let instance_attribute_name_to_query path (x : instance_attribute_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | DisableApiStop -> "disableApiStop"
    | EnclaveOptions -> "enclaveOptions"
    | EnaSupport -> "enaSupport"
    | SriovNetSupport -> "sriovNetSupport"
    | EbsOptimized -> "ebsOptimized"
    | GroupSet -> "groupSet"
    | SourceDestCheck -> "sourceDestCheck"
    | ProductCodes -> "productCodes"
    | BlockDeviceMapping -> "blockDeviceMapping"
    | RootDeviceName -> "rootDeviceName"
    | InstanceInitiatedShutdownBehavior -> "instanceInitiatedShutdownBehavior"
    | DisableApiTermination -> "disableApiTermination"
    | UserData -> "userData"
    | Ramdisk -> "ramdisk"
    | Kernel -> "kernel"
    | InstanceType -> "instanceType"
    | Unknown_value v -> v)

let reset_instance_attribute_request_to_query path (x : reset_instance_attribute_request) =
  List.concat
    [
      instance_attribute_name_to_query (List.append path [ "Attribute" ]) x.attribute;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let reset_image_attribute_name_to_query path (x : reset_image_attribute_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with LaunchPermission -> "launchPermission" | Unknown_value v -> v)

let reset_image_attribute_request_to_query path (x : reset_image_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
      reset_image_attribute_name_to_query (List.append path [ "Attribute" ]) x.attribute;
    ]

let fpga_image_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let reset_fpga_image_attribute_name_to_query path (x : reset_fpga_image_attribute_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with LoadPermission -> "loadPermission" | Unknown_value v -> v)

let reset_fpga_image_attribute_request_to_query path (x : reset_fpga_image_attribute_request) =
  List.concat
    [
      (match x.attribute with
      | None -> []
      | Some v -> reset_fpga_image_attribute_name_to_query (List.append path [ "Attribute" ]) v);
      fpga_image_id_to_query (List.append path [ "FpgaImageId" ]) x.fpga_image_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let reset_ebs_default_kms_key_id_request_to_query path (x : reset_ebs_default_kms_key_id_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let public_ip_address_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let allocation_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let address_attribute_name_to_query path (x : address_attribute_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Domain_name -> "domain-name" | Unknown_value v -> v)

let reset_address_attribute_request_to_query path (x : reset_address_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      address_attribute_name_to_query (List.append path [ "Attribute" ]) x.attribute;
      allocation_id_to_query (List.append path [ "AllocationId" ]) x.allocation_id;
    ]

let currency_code_values_to_query path (x : currency_code_values) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with USD -> "USD" | Unknown_value v -> v)

let offering_class_type_to_query path (x : offering_class_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with CONVERTIBLE -> "convertible" | STANDARD -> "standard" | Unknown_value v -> v)

let offering_type_values_to_query path (x : offering_type_values) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | All_Upfront -> "All Upfront"
    | Partial_Upfront -> "Partial Upfront"
    | No_Upfront -> "No Upfront"
    | Light_Utilization -> "Light Utilization"
    | Medium_Utilization -> "Medium Utilization"
    | Heavy_Utilization -> "Heavy Utilization"
    | Unknown_value v -> v)

let reserved_instances_offering_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    reserved_instances_offering_id_to_query path xs

let reserved_instances_configuration_to_query path (x : reserved_instances_configuration) =
  List.concat
    [
      (match x.availability_zone_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.scope with None -> [] | Some v -> scope_to_query (List.append path [ "Scope" ]) v);
      (match x.platform with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Platform" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> instance_type_to_query (List.append path [ "InstanceType" ]) v);
      (match x.instance_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "InstanceCount" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let reserved_instances_modification_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let reserved_instances_modification_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    reserved_instances_modification_id_to_query path xs

let reserved_instances_listing_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let reservation_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let reserved_instances_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query reservation_id_to_query path xs

let reserved_instances_configuration_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    reserved_instances_configuration_to_query path xs

let reserved_instance_limit_price_to_query path (x : reserved_instance_limit_price) =
  List.concat
    [
      (match x.currency_code with
      | None -> []
      | Some v -> currency_code_values_to_query (List.append path [ "CurrencyCode" ]) v);
      (match x.amount with
      | None -> []
      | Some v -> double_to_query (List.append path [ "Amount" ]) v);
    ]

let reserved_instance_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query reservation_id_to_query path xs

let fleet_reservation_type_to_query path (x : fleet_reservation_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | INTERRUPTIBLE_CAPACITY_RESERVATION -> "interruptible-capacity-reservation"
    | Unknown_value v -> v)

let reservation_type_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query fleet_reservation_type_to_query
    path xs

let reserved_capacity_options_request_to_query path (x : reserved_capacity_options_request) =
  List.concat
    [
      (match x.reservation_types with
      | None -> []
      | Some v -> reservation_type_list_request_to_query (List.append path [ "ReservationType" ]) v);
    ]

let capacity_reservation_instance_platform_to_query path
    (x : capacity_reservation_instance_platform) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | UBUNTU_PRO_LINUX -> "Ubuntu Pro"
    | RHEL_WITH_HA_AND_SQL_SERVER_ENTERPRISE -> "RHEL with HA and SQL Server Enterprise"
    | RHEL_WITH_HA_AND_SQL_SERVER_STANDARD -> "RHEL with HA and SQL Server Standard"
    | RHEL_WITH_HA -> "RHEL with HA"
    | RHEL_WITH_SQL_SERVER_WEB -> "RHEL with SQL Server Web"
    | RHEL_WITH_SQL_SERVER_ENTERPRISE -> "RHEL with SQL Server Enterprise"
    | RHEL_WITH_SQL_SERVER_STANDARD -> "RHEL with SQL Server Standard"
    | LINUX_WITH_SQL_SERVER_ENTERPRISE -> "Linux with SQL Server Enterprise"
    | LINUX_WITH_SQL_SERVER_WEB -> "Linux with SQL Server Web"
    | LINUX_WITH_SQL_SERVER_STANDARD -> "Linux with SQL Server Standard"
    | WINDOWS_WITH_SQL_SERVER_WEB -> "Windows with SQL Server Web"
    | WINDOWS_WITH_SQL_SERVER_STANDARD -> "Windows with SQL Server Standard"
    | WINDOWS_WITH_SQL_SERVER_ENTERPRISE -> "Windows with SQL Server Enterprise"
    | WINDOWS_WITH_SQL_SERVER -> "Windows with SQL Server"
    | WINDOWS -> "Windows"
    | SUSE_LINUX -> "SUSE Linux"
    | RED_HAT_ENTERPRISE_LINUX -> "Red Hat Enterprise Linux"
    | LINUX_UNIX -> "Linux/UNIX"
    | Unknown_value v -> v)

let double_with_constraints_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.float_field path v

let integer_with_constraints_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let reservation_fleet_instance_specification_to_query path
    (x : reservation_fleet_instance_specification) =
  List.concat
    [
      (match x.priority with
      | None -> []
      | Some v -> integer_with_constraints_to_query (List.append path [ "Priority" ]) v);
      (match x.ebs_optimized with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EbsOptimized" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.weight with
      | None -> []
      | Some v -> double_with_constraints_to_query (List.append path [ "Weight" ]) v);
      (match x.instance_platform with
      | None -> []
      | Some v ->
          capacity_reservation_instance_platform_to_query
            (List.append path [ "InstancePlatform" ])
            v);
      (match x.instance_type with
      | None -> []
      | Some v -> instance_type_to_query (List.append path [ "InstanceType" ]) v);
    ]

let reservation_fleet_instance_specification_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    reservation_fleet_instance_specification_to_query path xs

let request_spot_launch_specification_security_group_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let request_spot_launch_specification_security_group_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_id_to_query path xs

let key_pair_name_with_resolver_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let request_spot_launch_specification_to_query path (x : request_spot_launch_specification) =
  List.concat
    [
      (match x.user_data with
      | None -> []
      | Some v -> sensitive_user_data_to_query (List.append path [ "UserData" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.ramdisk_id with
      | None -> []
      | Some v -> ramdisk_id_to_query (List.append path [ "RamdiskId" ]) v);
      (match x.placement with
      | None -> []
      | Some v -> spot_placement_to_query (List.append path [ "Placement" ]) v);
      (match x.network_interfaces with
      | None -> []
      | Some v ->
          instance_network_interface_specification_list_to_query
            (List.append path [ "NetworkInterface" ])
            v);
      (match x.monitoring with
      | None -> []
      | Some v -> run_instances_monitoring_enabled_to_query (List.append path [ "Monitoring" ]) v);
      (match x.key_name with
      | None -> []
      | Some v -> key_pair_name_with_resolver_to_query (List.append path [ "KeyName" ]) v);
      (match x.kernel_id with
      | None -> []
      | Some v -> kernel_id_to_query (List.append path [ "KernelId" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> instance_type_to_query (List.append path [ "InstanceType" ]) v);
      (match x.image_id with
      | None -> []
      | Some v -> image_id_to_query (List.append path [ "ImageId" ]) v);
      (match x.iam_instance_profile with
      | None -> []
      | Some v ->
          iam_instance_profile_specification_to_query (List.append path [ "IamInstanceProfile" ]) v);
      (match x.ebs_optimized with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EbsOptimized" ]) v);
      (match x.block_device_mappings with
      | None -> []
      | Some v -> block_device_mapping_list_to_query (List.append path [ "BlockDeviceMapping" ]) v);
      (match x.addressing_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AddressingType" ]) v);
      (match x.security_groups with
      | None -> []
      | Some v ->
          request_spot_launch_specification_security_group_list_to_query
            (List.append path [ "SecurityGroup" ])
            v);
      (match x.security_group_ids with
      | None -> []
      | Some v ->
          request_spot_launch_specification_security_group_id_list_to_query
            (List.append path [ "SecurityGroupId" ])
            v);
    ]

let request_spot_instances_request_to_query path (x : request_spot_instances_request) =
  List.concat
    [
      (match x.block_duration_minutes with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "BlockDurationMinutes" ]) v);
      (match x.availability_zone_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZoneGroup" ]) v);
      (match x.launch_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LaunchGroup" ]) v);
      (match x.valid_until with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "ValidUntil" ]) v);
      (match x.valid_from with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "ValidFrom" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> spot_instance_type_to_query (List.append path [ "Type" ]) v);
      (match x.instance_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "InstanceCount" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.spot_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SpotPrice" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.instance_interruption_behavior with
      | None -> []
      | Some v ->
          instance_interruption_behavior_to_query
            (List.append path [ "InstanceInterruptionBehavior" ])
            v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.launch_specification with
      | None -> []
      | Some v ->
          request_spot_launch_specification_to_query (List.append path [ "LaunchSpecification" ]) v);
    ]

let request_spot_fleet_request_to_query path (x : request_spot_fleet_request) =
  List.concat
    [
      spot_fleet_request_config_data_to_query
        (List.append path [ "SpotFleetRequestConfig" ])
        x.spot_fleet_request_config;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let launch_template_iam_instance_profile_specification_request_to_query path
    (x : launch_template_iam_instance_profile_specification_request) =
  List.concat
    [
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
      (match x.arn with None -> [] | Some v -> string__to_query (List.append path [ "Arn" ]) v);
    ]

let launch_template_ebs_block_device_request_to_query path
    (x : launch_template_ebs_block_device_request) =
  List.concat
    [
      (match x.ebs_card_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "EbsCardIndex" ]) v);
      (match x.volume_initialization_rate with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VolumeInitializationRate" ]) v);
      (match x.throughput with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Throughput" ]) v);
      (match x.volume_type with
      | None -> []
      | Some v -> volume_type_to_query (List.append path [ "VolumeType" ]) v);
      (match x.volume_size with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VolumeSize" ]) v);
      (match x.snapshot_id with
      | None -> []
      | Some v -> snapshot_id_to_query (List.append path [ "SnapshotId" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> kms_key_id_to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.iops with None -> [] | Some v -> integer_to_query (List.append path [ "Iops" ]) v);
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Encrypted" ]) v);
    ]

let launch_template_block_device_mapping_request_to_query path
    (x : launch_template_block_device_mapping_request) =
  List.concat
    [
      (match x.no_device with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NoDevice" ]) v);
      (match x.ebs with
      | None -> []
      | Some v -> launch_template_ebs_block_device_request_to_query (List.append path [ "Ebs" ]) v);
      (match x.virtual_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VirtualName" ]) v);
      (match x.device_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeviceName" ]) v);
    ]

let launch_template_block_device_mapping_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    launch_template_block_device_mapping_request_to_query path xs

let instance_ipv6_address_request_to_query path (x : instance_ipv6_address_request) =
  List.concat
    [
      (match x.ipv6_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6Address" ]) v);
    ]

let instance_ipv6_address_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    instance_ipv6_address_request_to_query path xs

let launch_template_instance_network_interface_specification_request_to_query path
    (x : launch_template_instance_network_interface_specification_request) =
  List.concat
    [
      (match x.ena_queue_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "EnaQueueCount" ]) v);
      (match x.connection_tracking_specification with
      | None -> []
      | Some v ->
          connection_tracking_specification_request_to_query
            (List.append path [ "ConnectionTrackingSpecification" ])
            v);
      (match x.ena_srd_specification with
      | None -> []
      | Some v ->
          ena_srd_specification_request_to_query (List.append path [ "EnaSrdSpecification" ]) v);
      (match x.primary_ipv6 with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PrimaryIpv6" ]) v);
      (match x.ipv6_prefix_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv6PrefixCount" ]) v);
      (match x.ipv6_prefixes with
      | None -> []
      | Some v -> ipv6_prefix_list_to_query (List.append path [ "Ipv6Prefix" ]) v);
      (match x.ipv4_prefix_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv4PrefixCount" ]) v);
      (match x.ipv4_prefixes with
      | None -> []
      | Some v -> ipv4_prefix_list_to_query (List.append path [ "Ipv4Prefix" ]) v);
      (match x.network_card_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "NetworkCardIndex" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.secondary_private_ip_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SecondaryPrivateIpAddressCount" ]) v);
      (match x.private_ip_addresses with
      | None -> []
      | Some v ->
          private_ip_address_specification_list_to_query
            (List.append path [ "PrivateIpAddresses" ])
            v);
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
      (match x.network_interface_id with
      | None -> []
      | Some v -> network_interface_id_to_query (List.append path [ "NetworkInterfaceId" ]) v);
      (match x.ipv6_addresses with
      | None -> []
      | Some v ->
          instance_ipv6_address_list_request_to_query (List.append path [ "Ipv6Addresses" ]) v);
      (match x.ipv6_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv6AddressCount" ]) v);
      (match x.interface_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InterfaceType" ]) v);
      (match x.groups with
      | None -> []
      | Some v -> security_group_id_string_list_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.device_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "DeviceIndex" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
      (match x.associate_public_ip_address with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AssociatePublicIpAddress" ]) v);
      (match x.associate_carrier_ip_address with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AssociateCarrierIpAddress" ]) v);
    ]

let launch_template_instance_network_interface_specification_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    launch_template_instance_network_interface_specification_request_to_query path xs

let launch_templates_monitoring_request_to_query path (x : launch_templates_monitoring_request) =
  List.concat
    [
      (match x.enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Enabled" ]) v);
    ]

let dedicated_host_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let launch_template_placement_request_to_query path (x : launch_template_placement_request) =
  List.concat
    [
      (match x.group_id with
      | None -> []
      | Some v -> placement_group_id_to_query (List.append path [ "GroupId" ]) v);
      (match x.partition_number with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "PartitionNumber" ]) v);
      (match x.host_resource_group_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HostResourceGroupArn" ]) v);
      (match x.spread_domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SpreadDomain" ]) v);
      (match x.tenancy with
      | None -> []
      | Some v -> tenancy_to_query (List.append path [ "Tenancy" ]) v);
      (match x.host_id with
      | None -> []
      | Some v -> dedicated_host_id_to_query (List.append path [ "HostId" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> placement_group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.affinity with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Affinity" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let launch_template_tag_specification_request_to_query path
    (x : launch_template_tag_specification_request) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tag" ]) v);
      (match x.resource_type with
      | None -> []
      | Some v -> resource_type_to_query (List.append path [ "ResourceType" ]) v);
    ]

let launch_template_tag_specification_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    launch_template_tag_specification_request_to_query path xs

let elastic_gpu_specification_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query elastic_gpu_specification_to_query
    path xs

let launch_template_elastic_inference_accelerator_count_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let launch_template_elastic_inference_accelerator_to_query path
    (x : launch_template_elastic_inference_accelerator) =
  List.concat
    [
      (match x.count with
      | None -> []
      | Some v ->
          launch_template_elastic_inference_accelerator_count_to_query
            (List.append path [ "Count" ]) v);
      string__to_query (List.append path [ "Type" ]) x.type_;
    ]

let launch_template_elastic_inference_accelerator_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    launch_template_elastic_inference_accelerator_to_query path xs

let launch_template_spot_market_options_request_to_query path
    (x : launch_template_spot_market_options_request) =
  List.concat
    [
      (match x.instance_interruption_behavior with
      | None -> []
      | Some v ->
          instance_interruption_behavior_to_query
            (List.append path [ "InstanceInterruptionBehavior" ])
            v);
      (match x.valid_until with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "ValidUntil" ]) v);
      (match x.block_duration_minutes with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "BlockDurationMinutes" ]) v);
      (match x.spot_instance_type with
      | None -> []
      | Some v -> spot_instance_type_to_query (List.append path [ "SpotInstanceType" ]) v);
      (match x.max_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MaxPrice" ]) v);
    ]

let launch_template_instance_market_options_request_to_query path
    (x : launch_template_instance_market_options_request) =
  List.concat
    [
      (match x.spot_options with
      | None -> []
      | Some v ->
          launch_template_spot_market_options_request_to_query
            (List.append path [ "SpotOptions" ])
            v);
      (match x.market_type with
      | None -> []
      | Some v -> market_type_to_query (List.append path [ "MarketType" ]) v);
    ]

let launch_template_cpu_options_request_to_query path (x : launch_template_cpu_options_request) =
  List.concat
    [
      (match x.nested_virtualization with
      | None -> []
      | Some v ->
          nested_virtualization_specification_to_query
            (List.append path [ "NestedVirtualization" ])
            v);
      (match x.amd_sev_snp with
      | None -> []
      | Some v -> amd_sev_snp_specification_to_query (List.append path [ "AmdSevSnp" ]) v);
      (match x.threads_per_core with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ThreadsPerCore" ]) v);
      (match x.core_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "CoreCount" ]) v);
    ]

let launch_template_capacity_reservation_specification_request_to_query path
    (x : launch_template_capacity_reservation_specification_request) =
  List.concat
    [
      (match x.capacity_reservation_target with
      | None -> []
      | Some v ->
          capacity_reservation_target_to_query (List.append path [ "CapacityReservationTarget" ]) v);
      (match x.capacity_reservation_preference with
      | None -> []
      | Some v ->
          capacity_reservation_preference_to_query
            (List.append path [ "CapacityReservationPreference" ])
            v);
    ]

let launch_template_license_configuration_request_to_query path
    (x : launch_template_license_configuration_request) =
  List.concat
    [
      (match x.license_configuration_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LicenseConfigurationArn" ]) v);
    ]

let launch_template_license_specification_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    launch_template_license_configuration_request_to_query path xs

let launch_template_hibernation_options_request_to_query path
    (x : launch_template_hibernation_options_request) =
  List.concat
    [
      (match x.configured with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Configured" ]) v);
    ]

let launch_template_instance_metadata_options_request_to_query path
    (x : launch_template_instance_metadata_options_request) =
  List.concat
    [
      (match x.instance_metadata_tags with
      | None -> []
      | Some v ->
          launch_template_instance_metadata_tags_state_to_query
            (List.append path [ "InstanceMetadataTags" ])
            v);
      (match x.http_protocol_ipv6 with
      | None -> []
      | Some v ->
          launch_template_instance_metadata_protocol_ipv6_to_query
            (List.append path [ "HttpProtocolIpv6" ])
            v);
      (match x.http_endpoint with
      | None -> []
      | Some v ->
          launch_template_instance_metadata_endpoint_state_to_query
            (List.append path [ "HttpEndpoint" ])
            v);
      (match x.http_put_response_hop_limit with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "HttpPutResponseHopLimit" ]) v);
      (match x.http_tokens with
      | None -> []
      | Some v -> launch_template_http_tokens_state_to_query (List.append path [ "HttpTokens" ]) v);
    ]

let launch_template_enclave_options_request_to_query path
    (x : launch_template_enclave_options_request) =
  List.concat
    [
      (match x.enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Enabled" ]) v);
    ]

let memory_mi_b_request_to_query path (x : memory_mi_b_request) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      integer_to_query (List.append path [ "Min" ]) x.min;
    ]

let memory_gi_b_per_v_cpu_request_to_query path (x : memory_gi_b_per_v_cpu_request) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> double_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> double_to_query (List.append path [ "Min" ]) v);
    ]

let network_interface_count_request_to_query path (x : network_interface_count_request) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> integer_to_query (List.append path [ "Min" ]) v);
    ]

let baseline_ebs_bandwidth_mbps_request_to_query path (x : baseline_ebs_bandwidth_mbps_request) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> integer_to_query (List.append path [ "Min" ]) v);
    ]

let accelerator_count_request_to_query path (x : accelerator_count_request) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> integer_to_query (List.append path [ "Min" ]) v);
    ]

let accelerator_total_memory_mi_b_request_to_query path (x : accelerator_total_memory_mi_b_request)
    =
  List.concat
    [
      (match x.max with None -> [] | Some v -> integer_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> integer_to_query (List.append path [ "Min" ]) v);
    ]

let network_bandwidth_gbps_request_to_query path (x : network_bandwidth_gbps_request) =
  List.concat
    [
      (match x.max with None -> [] | Some v -> double_to_query (List.append path [ "Max" ]) v);
      (match x.min with None -> [] | Some v -> double_to_query (List.append path [ "Min" ]) v);
    ]

let performance_factor_reference_request_to_query path (x : performance_factor_reference_request) =
  List.concat
    [
      (match x.instance_family with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InstanceFamily" ]) v);
    ]

let performance_factor_reference_set_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    performance_factor_reference_request_to_query path xs

let cpu_performance_factor_request_to_query path (x : cpu_performance_factor_request) =
  List.concat
    [
      (match x.references with
      | None -> []
      | Some v ->
          performance_factor_reference_set_request_to_query (List.append path [ "Reference" ]) v);
    ]

let baseline_performance_factors_request_to_query path (x : baseline_performance_factors_request) =
  List.concat
    [
      (match x.cpu with
      | None -> []
      | Some v -> cpu_performance_factor_request_to_query (List.append path [ "Cpu" ]) v);
    ]

let instance_requirements_request_to_query path (x : instance_requirements_request) =
  List.concat
    [
      (match x.require_encryption_in_transit with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "RequireEncryptionInTransit" ]) v);
      (match x.baseline_performance_factors with
      | None -> []
      | Some v ->
          baseline_performance_factors_request_to_query
            (List.append path [ "BaselinePerformanceFactors" ])
            v);
      (match x.max_spot_price_as_percentage_of_optimal_on_demand_price with
      | None -> []
      | Some v ->
          integer_to_query (List.append path [ "MaxSpotPriceAsPercentageOfOptimalOnDemandPrice" ]) v);
      (match x.allowed_instance_types with
      | None -> []
      | Some v -> allowed_instance_type_set_to_query (List.append path [ "AllowedInstanceType" ]) v);
      (match x.network_bandwidth_gbps with
      | None -> []
      | Some v ->
          network_bandwidth_gbps_request_to_query (List.append path [ "NetworkBandwidthGbps" ]) v);
      (match x.accelerator_total_memory_mi_b with
      | None -> []
      | Some v ->
          accelerator_total_memory_mi_b_request_to_query
            (List.append path [ "AcceleratorTotalMemoryMiB" ])
            v);
      (match x.accelerator_names with
      | None -> []
      | Some v -> accelerator_name_set_to_query (List.append path [ "AcceleratorName" ]) v);
      (match x.accelerator_manufacturers with
      | None -> []
      | Some v ->
          accelerator_manufacturer_set_to_query (List.append path [ "AcceleratorManufacturer" ]) v);
      (match x.accelerator_count with
      | None -> []
      | Some v -> accelerator_count_request_to_query (List.append path [ "AcceleratorCount" ]) v);
      (match x.accelerator_types with
      | None -> []
      | Some v -> accelerator_type_set_to_query (List.append path [ "AcceleratorType" ]) v);
      (match x.baseline_ebs_bandwidth_mbps with
      | None -> []
      | Some v ->
          baseline_ebs_bandwidth_mbps_request_to_query
            (List.append path [ "BaselineEbsBandwidthMbps" ])
            v);
      (match x.total_local_storage_g_b with
      | None -> []
      | Some v ->
          total_local_storage_gb_request_to_query (List.append path [ "TotalLocalStorageGB" ]) v);
      (match x.local_storage_types with
      | None -> []
      | Some v -> local_storage_type_set_to_query (List.append path [ "LocalStorageType" ]) v);
      (match x.local_storage with
      | None -> []
      | Some v -> local_storage_to_query (List.append path [ "LocalStorage" ]) v);
      (match x.network_interface_count with
      | None -> []
      | Some v ->
          network_interface_count_request_to_query (List.append path [ "NetworkInterfaceCount" ]) v);
      (match x.require_hibernate_support with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "RequireHibernateSupport" ]) v);
      (match x.burstable_performance with
      | None -> []
      | Some v -> burstable_performance_to_query (List.append path [ "BurstablePerformance" ]) v);
      (match x.bare_metal with
      | None -> []
      | Some v -> bare_metal_to_query (List.append path [ "BareMetal" ]) v);
      (match x.on_demand_max_price_percentage_over_lowest_price with
      | None -> []
      | Some v ->
          integer_to_query (List.append path [ "OnDemandMaxPricePercentageOverLowestPrice" ]) v);
      (match x.spot_max_price_percentage_over_lowest_price with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SpotMaxPricePercentageOverLowestPrice" ]) v);
      (match x.instance_generations with
      | None -> []
      | Some v -> instance_generation_set_to_query (List.append path [ "InstanceGeneration" ]) v);
      (match x.excluded_instance_types with
      | None -> []
      | Some v ->
          excluded_instance_type_set_to_query (List.append path [ "ExcludedInstanceType" ]) v);
      (match x.memory_gi_b_per_v_cpu with
      | None -> []
      | Some v -> memory_gi_b_per_v_cpu_request_to_query (List.append path [ "MemoryGiBPerVCpu" ]) v);
      (match x.cpu_manufacturers with
      | None -> []
      | Some v -> cpu_manufacturer_set_to_query (List.append path [ "CpuManufacturer" ]) v);
      memory_mi_b_request_to_query (List.append path [ "MemoryMiB" ]) x.memory_mi_b;
      v_cpu_count_range_request_to_query (List.append path [ "VCpuCount" ]) x.v_cpu_count;
    ]

let launch_template_private_dns_name_options_request_to_query path
    (x : launch_template_private_dns_name_options_request) =
  List.concat
    [
      (match x.enable_resource_name_dns_aaaa_record with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnableResourceNameDnsAAAARecord" ]) v);
      (match x.enable_resource_name_dns_a_record with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnableResourceNameDnsARecord" ]) v);
      (match x.hostname_type with
      | None -> []
      | Some v -> hostname_type_to_query (List.append path [ "HostnameType" ]) v);
    ]

let launch_template_instance_maintenance_options_request_to_query path
    (x : launch_template_instance_maintenance_options_request) =
  List.concat
    [
      (match x.auto_recovery with
      | None -> []
      | Some v ->
          launch_template_auto_recovery_state_to_query (List.append path [ "AutoRecovery" ]) v);
    ]

let launch_template_network_performance_options_request_to_query path
    (x : launch_template_network_performance_options_request) =
  List.concat
    [
      (match x.bandwidth_weighting with
      | None -> []
      | Some v ->
          instance_bandwidth_weighting_to_query (List.append path [ "BandwidthWeighting" ]) v);
    ]

let launch_template_instance_secondary_interface_specification_request_to_query path
    (x : launch_template_instance_secondary_interface_specification_request) =
  List.concat
    [
      (match x.network_card_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "NetworkCardIndex" ]) v);
      (match x.interface_type with
      | None -> []
      | Some v -> secondary_interface_type_to_query (List.append path [ "InterfaceType" ]) v);
      (match x.secondary_subnet_id with
      | None -> []
      | Some v -> secondary_subnet_id_to_query (List.append path [ "SecondarySubnetId" ]) v);
      (match x.private_ip_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "PrivateIpAddressCount" ]) v);
      (match x.private_ip_addresses with
      | None -> []
      | Some v ->
          secondary_interface_private_ip_address_specification_list_request_to_query
            (List.append path [ "PrivateIpAddress" ])
            v);
      (match x.device_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "DeviceIndex" ]) v);
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
    ]

let launch_template_instance_secondary_interface_specification_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    launch_template_instance_secondary_interface_specification_request_to_query path xs

let request_launch_template_data_to_query path (x : request_launch_template_data) =
  List.concat
    [
      (match x.secondary_interfaces with
      | None -> []
      | Some v ->
          launch_template_instance_secondary_interface_specification_request_list_to_query
            (List.append path [ "SecondaryInterface" ])
            v);
      (match x.network_performance_options with
      | None -> []
      | Some v ->
          launch_template_network_performance_options_request_to_query
            (List.append path [ "NetworkPerformanceOptions" ])
            v);
      (match x.operator with
      | None -> []
      | Some v -> operator_request_to_query (List.append path [ "Operator" ]) v);
      (match x.disable_api_stop with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DisableApiStop" ]) v);
      (match x.maintenance_options with
      | None -> []
      | Some v ->
          launch_template_instance_maintenance_options_request_to_query
            (List.append path [ "MaintenanceOptions" ])
            v);
      (match x.private_dns_name_options with
      | None -> []
      | Some v ->
          launch_template_private_dns_name_options_request_to_query
            (List.append path [ "PrivateDnsNameOptions" ])
            v);
      (match x.instance_requirements with
      | None -> []
      | Some v ->
          instance_requirements_request_to_query (List.append path [ "InstanceRequirements" ]) v);
      (match x.enclave_options with
      | None -> []
      | Some v ->
          launch_template_enclave_options_request_to_query (List.append path [ "EnclaveOptions" ]) v);
      (match x.metadata_options with
      | None -> []
      | Some v ->
          launch_template_instance_metadata_options_request_to_query
            (List.append path [ "MetadataOptions" ])
            v);
      (match x.hibernation_options with
      | None -> []
      | Some v ->
          launch_template_hibernation_options_request_to_query
            (List.append path [ "HibernationOptions" ])
            v);
      (match x.license_specifications with
      | None -> []
      | Some v ->
          launch_template_license_specification_list_request_to_query
            (List.append path [ "LicenseSpecification" ])
            v);
      (match x.capacity_reservation_specification with
      | None -> []
      | Some v ->
          launch_template_capacity_reservation_specification_request_to_query
            (List.append path [ "CapacityReservationSpecification" ])
            v);
      (match x.cpu_options with
      | None -> []
      | Some v -> launch_template_cpu_options_request_to_query (List.append path [ "CpuOptions" ]) v);
      (match x.credit_specification with
      | None -> []
      | Some v ->
          credit_specification_request_to_query (List.append path [ "CreditSpecification" ]) v);
      (match x.instance_market_options with
      | None -> []
      | Some v ->
          launch_template_instance_market_options_request_to_query
            (List.append path [ "InstanceMarketOptions" ])
            v);
      (match x.security_groups with
      | None -> []
      | Some v -> security_group_string_list_to_query (List.append path [ "SecurityGroup" ]) v);
      (match x.security_group_ids with
      | None -> []
      | Some v -> security_group_id_string_list_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.elastic_inference_accelerators with
      | None -> []
      | Some v ->
          launch_template_elastic_inference_accelerator_list_to_query
            (List.append path [ "ElasticInferenceAccelerator" ])
            v);
      (match x.elastic_gpu_specifications with
      | None -> []
      | Some v ->
          elastic_gpu_specification_list_to_query (List.append path [ "ElasticGpuSpecification" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v ->
          launch_template_tag_specification_request_list_to_query
            (List.append path [ "TagSpecification" ])
            v);
      (match x.user_data with
      | None -> []
      | Some v -> sensitive_user_data_to_query (List.append path [ "UserData" ]) v);
      (match x.instance_initiated_shutdown_behavior with
      | None -> []
      | Some v ->
          shutdown_behavior_to_query (List.append path [ "InstanceInitiatedShutdownBehavior" ]) v);
      (match x.disable_api_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DisableApiTermination" ]) v);
      (match x.ram_disk_id with
      | None -> []
      | Some v -> ramdisk_id_to_query (List.append path [ "RamDiskId" ]) v);
      (match x.placement with
      | None -> []
      | Some v -> launch_template_placement_request_to_query (List.append path [ "Placement" ]) v);
      (match x.monitoring with
      | None -> []
      | Some v -> launch_templates_monitoring_request_to_query (List.append path [ "Monitoring" ]) v);
      (match x.key_name with
      | None -> []
      | Some v -> key_pair_name_to_query (List.append path [ "KeyName" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> instance_type_to_query (List.append path [ "InstanceType" ]) v);
      (match x.image_id with
      | None -> []
      | Some v -> image_id_to_query (List.append path [ "ImageId" ]) v);
      (match x.network_interfaces with
      | None -> []
      | Some v ->
          launch_template_instance_network_interface_specification_request_list_to_query
            (List.append path [ "NetworkInterface" ])
            v);
      (match x.block_device_mappings with
      | None -> []
      | Some v ->
          launch_template_block_device_mapping_request_list_to_query
            (List.append path [ "BlockDeviceMapping" ])
            v);
      (match x.iam_instance_profile with
      | None -> []
      | Some v ->
          launch_template_iam_instance_profile_specification_request_to_query
            (List.append path [ "IamInstanceProfile" ])
            v);
      (match x.ebs_optimized with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EbsOptimized" ]) v);
      (match x.kernel_id with
      | None -> []
      | Some v -> kernel_id_to_query (List.append path [ "KernelId" ]) v);
    ]

let request_ipam_resource_tag_to_query path (x : request_ipam_resource_tag) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
      (match x.key with None -> [] | Some v -> string__to_query (List.append path [ "Key" ]) v);
    ]

let request_ipam_resource_tag_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query request_ipam_resource_tag_to_query
    path xs

let request_instance_type_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query instance_type_to_query path xs

let request_host_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query dedicated_host_id_to_query path xs

let request_host_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query dedicated_host_id_to_query path xs

let request_filter_port_range_to_query path (x : request_filter_port_range) =
  List.concat
    [
      (match x.to_port with
      | None -> []
      | Some v -> port_to_query (List.append path [ "ToPort" ]) v);
      (match x.from_port with
      | None -> []
      | Some v -> port_to_query (List.append path [ "FromPort" ]) v);
    ]

let report_status_type_to_query path (x : report_status_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Impaired -> "impaired" | Ok_ -> "ok" | Unknown_value v -> v)

let report_instance_status_request_description_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let report_instance_reason_codes_to_query path (x : report_instance_reason_codes) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Other -> "other"
    | Performance_other -> "performance-other"
    | Performance_ebs_volume -> "performance-ebs-volume"
    | Performance_instance_store -> "performance-instance-store"
    | Performance_network -> "performance-network"
    | Password_not_available -> "password-not-available"
    | Not_accepting_credentials -> "not-accepting-credentials"
    | Unresponsive -> "unresponsive"
    | Instance_stuck_in_state -> "instance-stuck-in-state"
    | Unknown_value v -> v)

let reason_codes_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    report_instance_reason_codes_to_query path xs

let report_instance_status_request_to_query path (x : report_instance_status_request) =
  List.concat
    [
      (match x.description with
      | None -> []
      | Some v ->
          report_instance_status_request_description_to_query (List.append path [ "Description" ]) v);
      reason_codes_list_to_query (List.append path [ "ReasonCode" ]) x.reason_codes;
      (match x.end_time with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "StartTime" ]) v);
      report_status_type_to_query (List.append path [ "Status" ]) x.status;
      instance_id_string_list_to_query (List.append path [ "InstanceId" ]) x.instances;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let replace_vpn_tunnel_request_to_query path (x : replace_vpn_tunnel_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.apply_pending_maintenance with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ApplyPendingMaintenance" ]) v);
      string__to_query
        (List.append path [ "VpnTunnelOutsideIpAddress" ])
        x.vpn_tunnel_outside_ip_address;
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
    ]

let replace_transit_gateway_route_request_to_query path (x : replace_transit_gateway_route_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.blackhole with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Blackhole" ]) v);
      (match x.transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "TransitGatewayAttachmentId" ])
            v);
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
      string__to_query (List.append path [ "DestinationCidrBlock" ]) x.destination_cidr_block;
    ]

let replace_route_table_association_request_to_query path
    (x : replace_route_table_association_request) =
  List.concat
    [
      route_table_id_to_query (List.append path [ "RouteTableId" ]) x.route_table_id;
      route_table_association_id_to_query (List.append path [ "AssociationId" ]) x.association_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let local_gateway_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let egress_only_internet_gateway_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let replace_route_request_to_query path (x : replace_route_request) =
  List.concat
    [
      (match x.nat_gateway_id with
      | None -> []
      | Some v -> nat_gateway_id_to_query (List.append path [ "NatGatewayId" ]) v);
      (match x.vpc_peering_connection_id with
      | None -> []
      | Some v ->
          vpc_peering_connection_id_to_query (List.append path [ "VpcPeeringConnectionId" ]) v);
      (match x.network_interface_id with
      | None -> []
      | Some v -> network_interface_id_to_query (List.append path [ "NetworkInterfaceId" ]) v);
      (match x.instance_id with
      | None -> []
      | Some v -> instance_id_to_query (List.append path [ "InstanceId" ]) v);
      (match x.egress_only_internet_gateway_id with
      | None -> []
      | Some v ->
          egress_only_internet_gateway_id_to_query
            (List.append path [ "EgressOnlyInternetGatewayId" ])
            v);
      (match x.destination_ipv6_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationIpv6CidrBlock" ]) v);
      (match x.gateway_id with
      | None -> []
      | Some v -> route_gateway_id_to_query (List.append path [ "GatewayId" ]) v);
      (match x.destination_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationCidrBlock" ]) v);
      route_table_id_to_query (List.append path [ "RouteTableId" ]) x.route_table_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.odb_network_arn with
      | None -> []
      | Some v -> odb_network_arn_to_query (List.append path [ "OdbNetworkArn" ]) v);
      (match x.core_network_arn with
      | None -> []
      | Some v -> core_network_arn_to_query (List.append path [ "CoreNetworkArn" ]) v);
      (match x.carrier_gateway_id with
      | None -> []
      | Some v -> carrier_gateway_id_to_query (List.append path [ "CarrierGatewayId" ]) v);
      (match x.local_gateway_id with
      | None -> []
      | Some v -> local_gateway_id_to_query (List.append path [ "LocalGatewayId" ]) v);
      (match x.transit_gateway_id with
      | None -> []
      | Some v -> transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) v);
      (match x.local_target with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "LocalTarget" ]) v);
      (match x.vpc_endpoint_id with
      | None -> []
      | Some v -> vpc_endpoint_id_to_query (List.append path [ "VpcEndpointId" ]) v);
      (match x.destination_prefix_list_id with
      | None -> []
      | Some v ->
          prefix_list_resource_id_to_query (List.append path [ "DestinationPrefixListId" ]) v);
    ]

let replace_root_volume_task_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let replace_root_volume_task_ids_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    replace_root_volume_task_id_to_query path xs

let network_acl_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let icmp_type_code_to_query path (x : icmp_type_code) =
  List.concat
    [
      (match x.type_ with None -> [] | Some v -> integer_to_query (List.append path [ "Type" ]) v);
      (match x.code with None -> [] | Some v -> integer_to_query (List.append path [ "Code" ]) v);
    ]

let replace_network_acl_entry_request_to_query path (x : replace_network_acl_entry_request) =
  List.concat
    [
      (match x.port_range with
      | None -> []
      | Some v -> port_range_to_query (List.append path [ "PortRange" ]) v);
      (match x.icmp_type_code with
      | None -> []
      | Some v -> icmp_type_code_to_query (List.append path [ "Icmp" ]) v);
      (match x.ipv6_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6CidrBlock" ]) v);
      (match x.cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrBlock" ]) v);
      boolean__to_query (List.append path [ "Egress" ]) x.egress;
      rule_action_to_query (List.append path [ "RuleAction" ]) x.rule_action;
      string__to_query (List.append path [ "Protocol" ]) x.protocol;
      integer_to_query (List.append path [ "RuleNumber" ]) x.rule_number;
      network_acl_id_to_query (List.append path [ "NetworkAclId" ]) x.network_acl_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let network_acl_association_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let replace_network_acl_association_request_to_query path
    (x : replace_network_acl_association_request) =
  List.concat
    [
      network_acl_id_to_query (List.append path [ "NetworkAclId" ]) x.network_acl_id;
      network_acl_association_id_to_query (List.append path [ "AssociationId" ]) x.association_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let image_provider_request_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let image_provider_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query image_provider_request_to_query
    path xs

let marketplace_product_code_request_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let marketplace_product_code_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    marketplace_product_code_request_to_query path xs

let image_name_criteria_request_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let image_name_criteria_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    image_name_criteria_request_to_query path xs

let maximum_days_since_deprecated_value_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let deprecation_time_condition_request_to_query path (x : deprecation_time_condition_request) =
  List.concat
    [
      (match x.maximum_days_since_deprecated with
      | None -> []
      | Some v ->
          maximum_days_since_deprecated_value_to_query
            (List.append path [ "MaximumDaysSinceDeprecated" ])
            v);
    ]

let maximum_days_since_created_value_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let creation_date_condition_request_to_query path (x : creation_date_condition_request) =
  List.concat
    [
      (match x.maximum_days_since_created with
      | None -> []
      | Some v ->
          maximum_days_since_created_value_to_query
            (List.append path [ "MaximumDaysSinceCreated" ])
            v);
    ]

let image_watermark_filter_request_to_query path (x : image_watermark_filter_request) =
  List.concat
    [
      (match x.maximum_days_since_watermark_created with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaximumDaysSinceWatermarkCreated" ]) v);
      (match x.maximum_days_since_source_image_created with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaximumDaysSinceSourceImageCreated" ]) v);
      (match x.source_image_region with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceImageRegion" ]) v);
      (match x.watermark_key with
      | None -> []
      | Some v -> string__to_query (List.append path [ "WatermarkKey" ]) v);
    ]

let image_watermark_filter_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    image_watermark_filter_request_to_query path xs

let image_criterion_request_to_query path (x : image_criterion_request) =
  List.concat
    [
      (match x.image_watermarks with
      | None -> []
      | Some v ->
          image_watermark_filter_request_list_to_query (List.append path [ "ImageWatermark" ]) v);
      (match x.creation_date_condition with
      | None -> []
      | Some v ->
          creation_date_condition_request_to_query (List.append path [ "CreationDateCondition" ]) v);
      (match x.deprecation_time_condition with
      | None -> []
      | Some v ->
          deprecation_time_condition_request_to_query
            (List.append path [ "DeprecationTimeCondition" ])
            v);
      (match x.image_names with
      | None -> []
      | Some v -> image_name_criteria_request_list_to_query (List.append path [ "ImageName" ]) v);
      (match x.marketplace_product_codes with
      | None -> []
      | Some v ->
          marketplace_product_code_request_list_to_query
            (List.append path [ "MarketplaceProductCode" ])
            v);
      (match x.image_providers with
      | None -> []
      | Some v -> image_provider_request_list_to_query (List.append path [ "ImageProvider" ]) v);
    ]

let image_criterion_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query image_criterion_request_to_query
    path xs

let replace_image_criteria_in_allowed_images_settings_request_to_query path
    (x : replace_image_criteria_in_allowed_images_settings_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.image_criteria with
      | None -> []
      | Some v -> image_criterion_request_list_to_query (List.append path [ "ImageCriterion" ]) v);
    ]

let iam_instance_profile_association_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let replace_iam_instance_profile_association_request_to_query path
    (x : replace_iam_instance_profile_association_request) =
  List.concat
    [
      iam_instance_profile_association_id_to_query
        (List.append path [ "AssociationId" ])
        x.association_id;
      iam_instance_profile_specification_to_query
        (List.append path [ "IamInstanceProfile" ])
        x.iam_instance_profile;
    ]

let remove_prefix_list_entry_to_query path (x : remove_prefix_list_entry) =
  List.concat [ string__to_query (List.append path [ "Cidr" ]) x.cidr ]

let remove_prefix_list_entries_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query remove_prefix_list_entry_to_query
    path xs

let remove_ipam_organizational_unit_exclusion_to_query path
    (x : remove_ipam_organizational_unit_exclusion) =
  List.concat
    [
      (match x.organizations_entity_path with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OrganizationsEntityPath" ]) v);
    ]

let remove_ipam_organizational_unit_exclusion_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    remove_ipam_organizational_unit_exclusion_to_query path xs

let remove_ipam_operating_region_to_query path (x : remove_ipam_operating_region) =
  List.concat
    [
      (match x.region_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RegionName" ]) v);
    ]

let remove_ipam_operating_region_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    remove_ipam_operating_region_to_query path xs

let ipam_pool_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ipam_pool_allocation_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let release_ipam_pool_allocation_request_to_query path (x : release_ipam_pool_allocation_request) =
  List.concat
    [
      ipam_pool_allocation_id_to_query
        (List.append path [ "IpamPoolAllocationId" ])
        x.ipam_pool_allocation_id;
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
      ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) x.ipam_pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let release_hosts_request_to_query path (x : release_hosts_request) =
  List.concat [ request_host_id_list_to_query (List.append path [ "HostId" ]) x.host_ids ]

let release_address_request_to_query path (x : release_address_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.network_border_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkBorderGroup" ]) v);
      (match x.public_ip with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PublicIp" ]) v);
      (match x.allocation_id with
      | None -> []
      | Some v -> allocation_id_to_query (List.append path [ "AllocationId" ]) v);
    ]

let reject_vpc_peering_connection_request_to_query path (x : reject_vpc_peering_connection_request)
    =
  List.concat
    [
      vpc_peering_connection_id_to_query
        (List.append path [ "VpcPeeringConnectionId" ])
        x.vpc_peering_connection_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let reject_vpc_endpoint_connections_request_to_query path
    (x : reject_vpc_endpoint_connections_request) =
  List.concat
    [
      vpc_endpoint_id_list_to_query (List.append path [ "VpcEndpointId" ]) x.vpc_endpoint_ids;
      vpc_endpoint_service_id_to_query (List.append path [ "ServiceId" ]) x.service_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let reject_transit_gateway_vpc_attachment_request_to_query path
    (x : reject_transit_gateway_vpc_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let reject_transit_gateway_peering_attachment_request_to_query path
    (x : reject_transit_gateway_peering_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let reject_transit_gateway_multicast_domain_associations_request_to_query path
    (x : reject_transit_gateway_multicast_domain_associations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.subnet_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "SubnetIds" ]) v);
      (match x.transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "TransitGatewayAttachmentId" ])
            v);
      (match x.transit_gateway_multicast_domain_id with
      | None -> []
      | Some v ->
          transit_gateway_multicast_domain_id_to_query
            (List.append path [ "TransitGatewayMulticastDomainId" ])
            v);
    ]

let reject_transit_gateway_client_vpn_attachment_request_to_query path
    (x : reject_transit_gateway_client_vpn_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let reject_capacity_reservation_billing_ownership_request_to_query path
    (x : reject_capacity_reservation_billing_ownership_request) =
  List.concat
    [
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let register_transit_gateway_multicast_group_sources_request_to_query path
    (x : register_transit_gateway_multicast_group_sources_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_network_interface_id_list_to_query
        (List.append path [ "NetworkInterfaceIds" ])
        x.network_interface_ids;
      (match x.group_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "GroupIpAddress" ]) v);
      transit_gateway_multicast_domain_id_to_query
        (List.append path [ "TransitGatewayMulticastDomainId" ])
        x.transit_gateway_multicast_domain_id;
    ]

let register_transit_gateway_multicast_group_members_request_to_query path
    (x : register_transit_gateway_multicast_group_members_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_network_interface_id_list_to_query
        (List.append path [ "NetworkInterfaceIds" ])
        x.network_interface_ids;
      (match x.group_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "GroupIpAddress" ]) v);
      transit_gateway_multicast_domain_id_to_query
        (List.append path [ "TransitGatewayMulticastDomainId" ])
        x.transit_gateway_multicast_domain_id;
    ]

let instance_tag_key_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let register_instance_tag_attribute_request_to_query path
    (x : register_instance_tag_attribute_request) =
  List.concat
    [
      (match x.instance_tag_keys with
      | None -> []
      | Some v -> instance_tag_key_set_to_query (List.append path [ "InstanceTagKey" ]) v);
      (match x.include_all_tags_of_instance with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeAllTagsOfInstance" ]) v);
    ]

let register_instance_event_notification_attributes_request_to_query path
    (x : register_instance_event_notification_attributes_request) =
  List.concat
    [
      register_instance_tag_attribute_request_to_query
        (List.append path [ "InstanceTagAttribute" ])
        x.instance_tag_attribute;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let billing_product_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let image_uefi_data_request_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let imds_support_values_to_query path (x : imds_support_values) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with V2_0 -> "v2.0" | Unknown_value v -> v)

let image_name_request_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let image_description_request_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let register_image_request_to_query path (x : register_image_request) =
  List.concat
    [
      (match x.ena_support with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnaSupport" ]) v);
      (match x.sriov_net_support with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SriovNetSupport" ]) v);
      (match x.virtualization_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VirtualizationType" ]) v);
      (match x.block_device_mappings with
      | None -> []
      | Some v ->
          block_device_mapping_request_list_to_query (List.append path [ "BlockDeviceMapping" ]) v);
      (match x.root_device_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RootDeviceName" ]) v);
      (match x.ramdisk_id with
      | None -> []
      | Some v -> ramdisk_id_to_query (List.append path [ "RamdiskId" ]) v);
      (match x.kernel_id with
      | None -> []
      | Some v -> kernel_id_to_query (List.append path [ "KernelId" ]) v);
      (match x.architecture with
      | None -> []
      | Some v -> architecture_values_to_query (List.append path [ "Architecture" ]) v);
      (match x.description with
      | None -> []
      | Some v -> image_description_request_to_query (List.append path [ "Description" ]) v);
      image_name_request_to_query (List.append path [ "Name" ]) x.name;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.imds_support with
      | None -> []
      | Some v -> imds_support_values_to_query (List.append path [ "ImdsSupport" ]) v);
      (match x.uefi_data with
      | None -> []
      | Some v -> image_uefi_data_request_to_query (List.append path [ "UefiData" ]) v);
      (match x.tpm_support with
      | None -> []
      | Some v -> tpm_support_values_to_query (List.append path [ "TpmSupport" ]) v);
      (match x.boot_mode with
      | None -> []
      | Some v -> boot_mode_values_to_query (List.append path [ "BootMode" ]) v);
      (match x.billing_products with
      | None -> []
      | Some v -> billing_product_list_to_query (List.append path [ "BillingProduct" ]) v);
      (match x.image_location with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ImageLocation" ]) v);
    ]

let region_names_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let region_name_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let reboot_instances_request_to_query path (x : reboot_instances_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      instance_id_string_list_to_query (List.append path [ "InstanceId" ]) x.instance_ids;
    ]

let rds_db_proxy_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let rds_db_instance_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let rds_db_cluster_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let host_reservation_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let purchase_request_to_query path (x : purchase_request) =
  List.concat
    [
      string__to_query (List.append path [ "PurchaseToken" ]) x.purchase_token;
      integer_to_query (List.append path [ "InstanceCount" ]) x.instance_count;
    ]

let purchase_request_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query purchase_request_to_query path xs

let purchase_scheduled_instances_request_to_query path (x : purchase_scheduled_instances_request) =
  List.concat
    [
      purchase_request_set_to_query (List.append path [ "PurchaseRequest" ]) x.purchase_requests;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let purchase_reserved_instances_offering_request_to_query path
    (x : purchase_reserved_instances_offering_request) =
  List.concat
    [
      (match x.limit_price with
      | None -> []
      | Some v -> reserved_instance_limit_price_to_query (List.append path [ "LimitPrice" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.purchase_time with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "PurchaseTime" ]) v);
      reserved_instances_offering_id_to_query
        (List.append path [ "ReservedInstancesOfferingId" ])
        x.reserved_instances_offering_id;
      integer_to_query (List.append path [ "InstanceCount" ]) x.instance_count;
    ]

let offering_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let purchase_host_reservation_request_to_query path (x : purchase_host_reservation_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      offering_id_to_query (List.append path [ "OfferingId" ]) x.offering_id;
      (match x.limit_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LimitPrice" ]) v);
      request_host_id_set_to_query (List.append path [ "HostIdSet" ]) x.host_id_set;
      (match x.currency_code with
      | None -> []
      | Some v -> currency_code_values_to_query (List.append path [ "CurrencyCode" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let capacity_reservation_tenancy_to_query path (x : capacity_reservation_tenancy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Dedicated -> "dedicated" | Default -> "default" | Unknown_value v -> v)

let end_date_type_to_query path (x : end_date_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Limited -> "limited" | Unlimited -> "unlimited" | Unknown_value v -> v)

let instance_match_criteria_to_query path (x : instance_match_criteria) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Targeted -> "targeted" | Open -> "open" | Unknown_value v -> v)

let outpost_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let placement_group_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v
let account_i_d_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let capacity_reservation_delivery_preference_to_query path
    (x : capacity_reservation_delivery_preference) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with INCREMENTAL -> "incremental" | FIXED -> "fixed" | Unknown_value v -> v)

let capacity_block_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let capacity_reservation_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query capacity_reservation_id_to_query
    path xs

let purchase_capacity_block_request_to_query path (x : purchase_capacity_block_request) =
  List.concat
    [
      capacity_reservation_instance_platform_to_query
        (List.append path [ "InstancePlatform" ])
        x.instance_platform;
      offering_id_to_query
        (List.append path [ "CapacityBlockOfferingId" ])
        x.capacity_block_offering_id;
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let purchase_capacity_block_extension_request_to_query path
    (x : purchase_capacity_block_extension_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
      offering_id_to_query
        (List.append path [ "CapacityBlockExtensionOfferingId" ])
        x.capacity_block_extension_offering_id;
    ]

let ipv4_pool_ec2_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let public_ipv4_pool_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query ipv4_pool_ec2_id_to_query path xs

let public_ip_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let public_ip_dns_option_to_query path (x : public_ip_dns_option) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Public_ipv6_dns_name -> "public-ipv6-dns-name"
    | Public_ipv4_dns_name -> "public-ipv4-dns-name"
    | Public_dual_stack_dns_name -> "public-dual-stack-dns-name"
    | Unknown_value v -> v)

let provision_public_ipv4_pool_cidr_request_to_query path
    (x : provision_public_ipv4_pool_cidr_request) =
  List.concat
    [
      (match x.network_border_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkBorderGroup" ]) v);
      integer_to_query (List.append path [ "NetmaskLength" ]) x.netmask_length;
      ipv4_pool_ec2_id_to_query (List.append path [ "PoolId" ]) x.pool_id;
      ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) x.ipam_pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let ipam_cidr_authorization_context_to_query path (x : ipam_cidr_authorization_context) =
  List.concat
    [
      (match x.signature with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Signature" ]) v);
      (match x.message with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Message" ]) v);
    ]

let ipam_external_resource_verification_token_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let provision_ipam_pool_cidr_request_to_query path (x : provision_ipam_pool_cidr_request) =
  List.concat
    [
      (match x.ipam_external_resource_verification_token_id with
      | None -> []
      | Some v ->
          ipam_external_resource_verification_token_id_to_query
            (List.append path [ "IpamExternalResourceVerificationTokenId" ])
            v);
      (match x.verification_method with
      | None -> []
      | Some v -> verification_method_to_query (List.append path [ "VerificationMethod" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.netmask_length with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "NetmaskLength" ]) v);
      (match x.cidr_authorization_context with
      | None -> []
      | Some v ->
          ipam_cidr_authorization_context_to_query
            (List.append path [ "CidrAuthorizationContext" ])
            v);
      (match x.cidr with None -> [] | Some v -> string__to_query (List.append path [ "Cidr" ]) v);
      ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) x.ipam_pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let ipam_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let asn_authorization_context_to_query path (x : asn_authorization_context) =
  List.concat
    [
      string__to_query (List.append path [ "Signature" ]) x.signature;
      string__to_query (List.append path [ "Message" ]) x.message;
    ]

let provision_ipam_byoasn_request_to_query path (x : provision_ipam_byoasn_request) =
  List.concat
    [
      asn_authorization_context_to_query
        (List.append path [ "AsnAuthorizationContext" ])
        x.asn_authorization_context;
      string__to_query (List.append path [ "Asn" ]) x.asn;
      ipam_id_to_query (List.append path [ "IpamId" ]) x.ipam_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let cidr_authorization_context_to_query path (x : cidr_authorization_context) =
  List.concat
    [
      string__to_query (List.append path [ "Signature" ]) x.signature;
      string__to_query (List.append path [ "Message" ]) x.message;
    ]

let provision_byoip_cidr_request_to_query path (x : provision_byoip_cidr_request) =
  List.concat
    [
      (match x.network_border_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkBorderGroup" ]) v);
      (match x.multi_region with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "MultiRegion" ]) v);
      (match x.pool_tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "PoolTagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.publicly_advertisable with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PubliclyAdvertisable" ]) v);
      (match x.cidr_authorization_context with
      | None -> []
      | Some v ->
          cidr_authorization_context_to_query (List.append path [ "CidrAuthorizationContext" ]) v);
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
    ]

let protocol_to_query path (x : protocol) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Udp -> "udp" | Tcp -> "tcp" | Unknown_value v -> v)

let protocol_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query protocol_to_query path xs

let product_description_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let product_code_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let architecture_type_to_query path (x : architecture_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Arm64_mac -> "arm64_mac"
    | X86_64_mac -> "x86_64_mac"
    | Arm64 -> "arm64"
    | X86_64 -> "x86_64"
    | I386 -> "i386"
    | Unknown_value v -> v)

let private_ip_address_count_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let price_schedule_specification_to_query path (x : price_schedule_specification) =
  List.concat
    [
      (match x.currency_code with
      | None -> []
      | Some v -> currency_code_values_to_query (List.append path [ "CurrencyCode" ]) v);
      (match x.price with None -> [] | Some v -> double_to_query (List.append path [ "Price" ]) v);
      (match x.term with None -> [] | Some v -> long_to_query (List.append path [ "Term" ]) v);
    ]

let price_schedule_specification_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    price_schedule_specification_to_query path xs

let prefix_list_resource_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query prefix_list_resource_id_to_query
    path xs

let prefix_list_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let pool_max_results_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let placement_strategy_to_query path (x : placement_strategy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Precision_time -> "precision-time"
    | Partition -> "partition"
    | Spread -> "spread"
    | Cluster -> "cluster"
    | Unknown_value v -> v)

let placement_group_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query placement_group_name_to_query path
    xs

let placement_group_name_with_resolver_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let placement_group_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query placement_group_id_to_query path xs

let permission_group_to_query path (x : permission_group) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with All -> "all" | Unknown_value v -> v)

let period_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let peering_connection_options_request_to_query path (x : peering_connection_options_request) =
  List.concat
    [
      (match x.allow_egress_from_local_vpc_to_remote_classic_link with
      | None -> []
      | Some v ->
          boolean__to_query (List.append path [ "AllowEgressFromLocalVpcToRemoteClassicLink" ]) v);
      (match x.allow_egress_from_local_classic_link_to_remote_vpc with
      | None -> []
      | Some v ->
          boolean__to_query (List.append path [ "AllowEgressFromLocalClassicLinkToRemoteVpc" ]) v);
      (match x.allow_dns_resolution_from_remote_vpc with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AllowDnsResolutionFromRemoteVpc" ]) v);
    ]

let packet_header_statement_request_to_query path (x : packet_header_statement_request) =
  List.concat
    [
      (match x.protocols with
      | None -> []
      | Some v -> protocol_list_to_query (List.append path [ "Protocol" ]) v);
      (match x.destination_prefix_lists with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "DestinationPrefixList" ]) v);
      (match x.source_prefix_lists with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "SourcePrefixList" ]) v);
      (match x.destination_ports with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "DestinationPort" ]) v);
      (match x.source_ports with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "SourcePort" ]) v);
      (match x.destination_addresses with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "DestinationAddress" ]) v);
      (match x.source_addresses with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "SourceAddress" ]) v);
    ]

let path_statement_request_to_query path (x : path_statement_request) =
  List.concat
    [
      (match x.resource_statement with
      | None -> []
      | Some v -> resource_statement_request_to_query (List.append path [ "ResourceStatement" ]) v);
      (match x.packet_header_statement with
      | None -> []
      | Some v ->
          packet_header_statement_request_to_query (List.append path [ "PacketHeaderStatement" ]) v);
    ]

let path_request_filter_to_query path (x : path_request_filter) =
  List.concat
    [
      (match x.destination_port_range with
      | None -> []
      | Some v -> request_filter_port_range_to_query (List.append path [ "DestinationPortRange" ]) v);
      (match x.destination_address with
      | None -> []
      | Some v -> ip_address_to_query (List.append path [ "DestinationAddress" ]) v);
      (match x.source_port_range with
      | None -> []
      | Some v -> request_filter_port_range_to_query (List.append path [ "SourcePortRange" ]) v);
      (match x.source_address with
      | None -> []
      | Some v -> ip_address_to_query (List.append path [ "SourceAddress" ]) v);
    ]

let partition_load_frequency_to_query path (x : partition_load_frequency) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | MONTHLY -> "monthly"
    | WEEKLY -> "weekly"
    | DAILY -> "daily"
    | NONE -> "none"
    | Unknown_value v -> v)

let owner_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let output_format_to_query path (x : output_format) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with PARQUET -> "parquet" | CSV -> "csv" | Unknown_value v -> v)

let local_gateway_virtual_interface_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let local_gateway_virtual_interface_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    local_gateway_virtual_interface_id_to_query path xs

let outpost_lag_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let outpost_lag_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query outpost_lag_id_to_query path xs

let organizational_unit_arn_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let organization_arn_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let operation_type_to_query path (x : operation_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Remove -> "remove" | Add -> "add" | Unknown_value v -> v)

let fleet_on_demand_allocation_strategy_to_query path (x : fleet_on_demand_allocation_strategy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | PRIORITIZED -> "prioritized"
    | LOWEST_PRICE -> "lowest-price"
    | Unknown_value v -> v)

let fleet_capacity_reservation_usage_strategy_to_query path
    (x : fleet_capacity_reservation_usage_strategy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | USE_CAPACITY_RESERVATIONS_FIRST -> "use-capacity-reservations-first"
    | Unknown_value v -> v)

let capacity_reservation_options_request_to_query path (x : capacity_reservation_options_request) =
  List.concat
    [
      (match x.usage_strategy with
      | None -> []
      | Some v ->
          fleet_capacity_reservation_usage_strategy_to_query
            (List.append path [ "UsageStrategy" ])
            v);
    ]

let on_demand_options_request_to_query path (x : on_demand_options_request) =
  List.concat
    [
      (match x.max_total_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MaxTotalPrice" ]) v);
      (match x.min_target_capacity with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MinTargetCapacity" ]) v);
      (match x.single_availability_zone with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SingleAvailabilityZone" ]) v);
      (match x.single_instance_type with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SingleInstanceType" ]) v);
      (match x.capacity_reservation_options with
      | None -> []
      | Some v ->
          capacity_reservation_options_request_to_query
            (List.append path [ "CapacityReservationOptions" ])
            v);
      (match x.allocation_strategy with
      | None -> []
      | Some v ->
          fleet_on_demand_allocation_strategy_to_query (List.append path [ "AllocationStrategy" ]) v);
    ]

let next_token_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let new_dhcp_configuration_to_query path (x : new_dhcp_configuration) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "Value" ]) v);
      (match x.key with None -> [] | Some v -> string__to_query (List.append path [ "Key" ]) v);
    ]

let new_dhcp_configuration_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query new_dhcp_configuration_to_query
    path xs

let interface_permission_type_to_query path (x : interface_permission_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | EIP_ASSOCIATE -> "EIP-ASSOCIATE"
    | INSTANCE_ATTACH -> "INSTANCE-ATTACH"
    | Unknown_value v -> v)

let network_interface_permission_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let network_interface_permission_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    network_interface_permission_id_to_query path xs

let network_interface_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query network_interface_id_to_query path
    xs

let network_interface_creation_type_to_query path (x : network_interface_creation_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Trunk -> "trunk"
    | Branch -> "branch"
    | Efa_only -> "efa-only"
    | Efa -> "efa"
    | Unknown_value v -> v)

let network_interface_attribute_to_query path (x : network_interface_attribute) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | AssociatePublicIpAddress -> "associatePublicIpAddress"
    | Attachment -> "attachment"
    | SourceDestCheck -> "sourceDestCheck"
    | GroupSet -> "groupSet"
    | Description -> "description"
    | Unknown_value v -> v)

let network_interface_attachment_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let network_interface_attachment_changes_to_query path (x : network_interface_attachment_changes) =
  List.concat
    [
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
      (match x.attachment_id with
      | None -> []
      | Some v -> network_interface_attachment_id_to_query (List.append path [ "AttachmentId" ]) v);
      (match x.ena_queue_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "EnaQueueCount" ]) v);
      (match x.default_ena_queue_count with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DefaultEnaQueueCount" ]) v);
    ]

let network_insights_resource_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let network_insights_path_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query network_insights_path_id_to_query
    path xs

let network_insights_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let network_insights_analysis_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    network_insights_analysis_id_to_query path xs

let network_insights_access_scope_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    network_insights_access_scope_id_to_query path xs

let network_insights_access_scope_analysis_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    network_insights_access_scope_analysis_id_to_query path xs

let network_acl_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query network_acl_id_to_query path xs

let netmask_length_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let connectivity_type_to_query path (x : connectivity_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with PUBLIC -> "public" | PRIVATE -> "private" | Unknown_value v -> v)

let availability_mode_to_query path (x : availability_mode) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with REGIONAL -> "regional" | ZONAL -> "zonal" | Unknown_value v -> v)

let nat_gateway_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query nat_gateway_id_to_query path xs

let move_capacity_reservation_instances_request_to_query path
    (x : move_capacity_reservation_instances_request) =
  List.concat
    [
      integer_to_query (List.append path [ "InstanceCount" ]) x.instance_count;
      capacity_reservation_id_to_query
        (List.append path [ "DestinationCapacityReservationId" ])
        x.destination_capacity_reservation_id;
      capacity_reservation_id_to_query
        (List.append path [ "SourceCapacityReservationId" ])
        x.source_capacity_reservation_id;
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let move_byoip_cidr_to_ipam_request_to_query path (x : move_byoip_cidr_to_ipam_request) =
  List.concat
    [
      string__to_query (List.append path [ "IpamPoolOwner" ]) x.ipam_pool_owner;
      ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) x.ipam_pool_id;
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let move_address_to_vpc_request_to_query path (x : move_address_to_vpc_request) =
  List.concat
    [
      string__to_query (List.append path [ "PublicIp" ]) x.public_ip;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let monitor_instances_request_to_query path (x : monitor_instances_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      instance_id_string_list_to_query (List.append path [ "InstanceId" ]) x.instance_ids;
    ]

let modify_vpn_tunnel_options_specification_to_query path
    (x : modify_vpn_tunnel_options_specification) =
  List.concat
    [
      (match x.enable_tunnel_lifecycle_control with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnableTunnelLifecycleControl" ]) v);
      (match x.log_options with
      | None -> []
      | Some v ->
          vpn_tunnel_log_options_specification_to_query (List.append path [ "LogOptions" ]) v);
      (match x.startup_action with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StartupAction" ]) v);
      (match x.ike_versions with
      | None -> []
      | Some v -> ike_versions_request_list_to_query (List.append path [ "IKEVersion" ]) v);
      (match x.phase2_dh_group_numbers with
      | None -> []
      | Some v ->
          phase2_dh_group_numbers_request_list_to_query
            (List.append path [ "Phase2DHGroupNumber" ])
            v);
      (match x.phase1_dh_group_numbers with
      | None -> []
      | Some v ->
          phase1_dh_group_numbers_request_list_to_query
            (List.append path [ "Phase1DHGroupNumber" ])
            v);
      (match x.phase2_integrity_algorithms with
      | None -> []
      | Some v ->
          phase2_integrity_algorithms_request_list_to_query
            (List.append path [ "Phase2IntegrityAlgorithm" ])
            v);
      (match x.phase1_integrity_algorithms with
      | None -> []
      | Some v ->
          phase1_integrity_algorithms_request_list_to_query
            (List.append path [ "Phase1IntegrityAlgorithm" ])
            v);
      (match x.phase2_encryption_algorithms with
      | None -> []
      | Some v ->
          phase2_encryption_algorithms_request_list_to_query
            (List.append path [ "Phase2EncryptionAlgorithm" ])
            v);
      (match x.phase1_encryption_algorithms with
      | None -> []
      | Some v ->
          phase1_encryption_algorithms_request_list_to_query
            (List.append path [ "Phase1EncryptionAlgorithm" ])
            v);
      (match x.dpd_timeout_action with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DPDTimeoutAction" ]) v);
      (match x.dpd_timeout_seconds with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "DPDTimeoutSeconds" ]) v);
      (match x.replay_window_size with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ReplayWindowSize" ]) v);
      (match x.rekey_fuzz_percentage with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "RekeyFuzzPercentage" ]) v);
      (match x.rekey_margin_time_seconds with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "RekeyMarginTimeSeconds" ]) v);
      (match x.phase2_lifetime_seconds with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Phase2LifetimeSeconds" ]) v);
      (match x.phase1_lifetime_seconds with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Phase1LifetimeSeconds" ]) v);
      (match x.pre_shared_key with
      | None -> []
      | Some v -> pre_shared_key_to_query (List.append path [ "PreSharedKey" ]) v);
      (match x.tunnel_inside_ipv6_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TunnelInsideIpv6Cidr" ]) v);
      (match x.tunnel_inside_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TunnelInsideCidr" ]) v);
    ]

let modify_vpn_tunnel_options_request_to_query path (x : modify_vpn_tunnel_options_request) =
  List.concat
    [
      (match x.pre_shared_key_storage with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreSharedKeyStorage" ]) v);
      (match x.skip_tunnel_replacement with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SkipTunnelReplacement" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      modify_vpn_tunnel_options_specification_to_query
        (List.append path [ "TunnelOptions" ])
        x.tunnel_options;
      string__to_query
        (List.append path [ "VpnTunnelOutsideIpAddress" ])
        x.vpn_tunnel_outside_ip_address;
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
    ]

let modify_vpn_tunnel_certificate_request_to_query path (x : modify_vpn_tunnel_certificate_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query
        (List.append path [ "VpnTunnelOutsideIpAddress" ])
        x.vpn_tunnel_outside_ip_address;
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
    ]

let customer_gateway_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let modify_vpn_connection_request_to_query path (x : modify_vpn_connection_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.vpn_gateway_id with
      | None -> []
      | Some v -> vpn_gateway_id_to_query (List.append path [ "VpnGatewayId" ]) v);
      (match x.customer_gateway_id with
      | None -> []
      | Some v -> customer_gateway_id_to_query (List.append path [ "CustomerGatewayId" ]) v);
      (match x.transit_gateway_id with
      | None -> []
      | Some v -> transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) v);
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
    ]

let modify_vpn_connection_options_request_to_query path (x : modify_vpn_connection_options_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tunnel_bandwidth with
      | None -> []
      | Some v -> vpn_tunnel_bandwidth_to_query (List.append path [ "TunnelBandwidth" ]) v);
      (match x.remote_ipv6_network_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RemoteIpv6NetworkCidr" ]) v);
      (match x.local_ipv6_network_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LocalIpv6NetworkCidr" ]) v);
      (match x.remote_ipv4_network_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RemoteIpv4NetworkCidr" ]) v);
      (match x.local_ipv4_network_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LocalIpv4NetworkCidr" ]) v);
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
    ]

let modify_vpc_tenancy_request_to_query path (x : modify_vpc_tenancy_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpc_tenancy_to_query (List.append path [ "InstanceTenancy" ]) x.instance_tenancy;
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
    ]

let modify_vpc_peering_connection_options_request_to_query path
    (x : modify_vpc_peering_connection_options_request) =
  List.concat
    [
      vpc_peering_connection_id_to_query
        (List.append path [ "VpcPeeringConnectionId" ])
        x.vpc_peering_connection_id;
      (match x.requester_peering_connection_options with
      | None -> []
      | Some v ->
          peering_connection_options_request_to_query
            (List.append path [ "RequesterPeeringConnectionOptions" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.accepter_peering_connection_options with
      | None -> []
      | Some v ->
          peering_connection_options_request_to_query
            (List.append path [ "AccepterPeeringConnectionOptions" ])
            v);
    ]

let modify_vpc_endpoint_service_permissions_request_to_query path
    (x : modify_vpc_endpoint_service_permissions_request) =
  List.concat
    [
      (match x.remove_allowed_principals with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "RemoveAllowedPrincipals" ]) v);
      (match x.add_allowed_principals with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "AddAllowedPrincipals" ]) v);
      vpc_endpoint_service_id_to_query (List.append path [ "ServiceId" ]) x.service_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_vpc_endpoint_service_payer_responsibility_request_to_query path
    (x : modify_vpc_endpoint_service_payer_responsibility_request) =
  List.concat
    [
      payer_responsibility_to_query
        (List.append path [ "PayerResponsibility" ])
        x.payer_responsibility;
      vpc_endpoint_service_id_to_query (List.append path [ "ServiceId" ]) x.service_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_vpc_endpoint_service_configuration_request_to_query path
    (x : modify_vpc_endpoint_service_configuration_request) =
  List.concat
    [
      (match x.remove_supported_regions with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "RemoveSupportedRegion" ]) v);
      (match x.add_supported_regions with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "AddSupportedRegion" ]) v);
      (match x.remove_supported_ip_address_types with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "RemoveSupportedIpAddressType" ]) v);
      (match x.add_supported_ip_address_types with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "AddSupportedIpAddressType" ]) v);
      (match x.remove_gateway_load_balancer_arns with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "RemoveGatewayLoadBalancerArn" ]) v);
      (match x.add_gateway_load_balancer_arns with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "AddGatewayLoadBalancerArn" ]) v);
      (match x.remove_network_load_balancer_arns with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "RemoveNetworkLoadBalancerArn" ]) v);
      (match x.add_network_load_balancer_arns with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "AddNetworkLoadBalancerArn" ]) v);
      (match x.acceptance_required with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AcceptanceRequired" ]) v);
      (match x.remove_private_dns_name with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "RemovePrivateDnsName" ]) v);
      (match x.private_dns_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateDnsName" ]) v);
      vpc_endpoint_service_id_to_query (List.append path [ "ServiceId" ]) x.service_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let dns_options_specification_to_query path (x : dns_options_specification) =
  List.concat
    [
      (match x.private_dns_specified_domains with
      | None -> []
      | Some v ->
          private_dns_specified_domain_set_to_query
            (List.append path [ "PrivateDnsSpecifiedDomain" ])
            v);
      (match x.private_dns_preference with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateDnsPreference" ]) v);
      (match x.private_dns_only_for_inbound_resolver_endpoint with
      | None -> []
      | Some v ->
          boolean__to_query (List.append path [ "PrivateDnsOnlyForInboundResolverEndpoint" ]) v);
      (match x.dns_record_ip_type with
      | None -> []
      | Some v -> dns_record_ip_type_to_query (List.append path [ "DnsRecordIpType" ]) v);
    ]

let modify_vpc_endpoint_request_to_query path (x : modify_vpc_endpoint_request) =
  List.concat
    [
      (match x.subnet_configurations with
      | None -> []
      | Some v -> subnet_configurations_list_to_query (List.append path [ "SubnetConfiguration" ]) v);
      (match x.private_dns_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PrivateDnsEnabled" ]) v);
      (match x.dns_options with
      | None -> []
      | Some v -> dns_options_specification_to_query (List.append path [ "DnsOptions" ]) v);
      (match x.ip_address_type with
      | None -> []
      | Some v -> ip_address_type_to_query (List.append path [ "IpAddressType" ]) v);
      (match x.remove_security_group_ids with
      | None -> []
      | Some v ->
          vpc_endpoint_security_group_id_list_to_query
            (List.append path [ "RemoveSecurityGroupId" ])
            v);
      (match x.add_security_group_ids with
      | None -> []
      | Some v ->
          vpc_endpoint_security_group_id_list_to_query (List.append path [ "AddSecurityGroupId" ]) v);
      (match x.remove_subnet_ids with
      | None -> []
      | Some v -> vpc_endpoint_subnet_id_list_to_query (List.append path [ "RemoveSubnetId" ]) v);
      (match x.add_subnet_ids with
      | None -> []
      | Some v -> vpc_endpoint_subnet_id_list_to_query (List.append path [ "AddSubnetId" ]) v);
      (match x.remove_route_table_ids with
      | None -> []
      | Some v ->
          vpc_endpoint_route_table_id_list_to_query (List.append path [ "RemoveRouteTableId" ]) v);
      (match x.add_route_table_ids with
      | None -> []
      | Some v ->
          vpc_endpoint_route_table_id_list_to_query (List.append path [ "AddRouteTableId" ]) v);
      (match x.policy_document with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PolicyDocument" ]) v);
      (match x.reset_policy with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ResetPolicy" ]) v);
      vpc_endpoint_id_to_query (List.append path [ "VpcEndpointId" ]) x.vpc_endpoint_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_vpc_endpoint_payer_responsibility_request_to_query path
    (x : modify_vpc_endpoint_payer_responsibility_request) =
  List.concat
    [
      payer_responsibility_scope_to_query (List.append path [ "Scope" ]) x.scope;
      payer_responsibility_type_to_query
        (List.append path [ "PayerResponsibility" ])
        x.payer_responsibility;
      vpc_endpoint_id_to_query (List.append path [ "VpcEndpointId" ]) x.vpc_endpoint_id;
      (match x.service_id with
      | None -> []
      | Some v -> vpc_endpoint_service_id_to_query (List.append path [ "ServiceId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let connection_notification_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let modify_vpc_endpoint_connection_notification_request_to_query path
    (x : modify_vpc_endpoint_connection_notification_request) =
  List.concat
    [
      (match x.connection_events with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "ConnectionEvents" ]) v);
      (match x.connection_notification_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ConnectionNotificationArn" ]) v);
      connection_notification_id_to_query
        (List.append path [ "ConnectionNotificationId" ])
        x.connection_notification_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_vpc_encryption_control_request_to_query path (x : modify_vpc_encryption_control_request)
    =
  List.concat
    [
      (match x.elastic_file_system_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "ElasticFileSystemExclusion" ])
            v);
      (match x.vpc_lattice_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "VpcLatticeExclusion" ])
            v);
      (match x.lambda_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "LambdaExclusion" ])
            v);
      (match x.vpc_peering_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "VpcPeeringExclusion" ])
            v);
      (match x.virtual_private_gateway_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "VirtualPrivateGatewayExclusion" ])
            v);
      (match x.nat_gateway_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "NatGatewayExclusion" ])
            v);
      (match x.egress_only_internet_gateway_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "EgressOnlyInternetGatewayExclusion" ])
            v);
      (match x.internet_gateway_exclusion with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "InternetGatewayExclusion" ])
            v);
      (match x.mode with
      | None -> []
      | Some v -> vpc_encryption_control_mode_to_query (List.append path [ "Mode" ]) v);
      vpc_encryption_control_id_to_query
        (List.append path [ "VpcEncryptionControlId" ])
        x.vpc_encryption_control_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_vpc_block_public_access_options_request_to_query path
    (x : modify_vpc_block_public_access_options_request) =
  List.concat
    [
      internet_gateway_block_mode_to_query
        (List.append path [ "InternetGatewayBlockMode" ])
        x.internet_gateway_block_mode;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_vpc_block_public_access_exclusion_request_to_query path
    (x : modify_vpc_block_public_access_exclusion_request) =
  List.concat
    [
      internet_gateway_exclusion_mode_to_query
        (List.append path [ "InternetGatewayExclusionMode" ])
        x.internet_gateway_exclusion_mode;
      vpc_block_public_access_exclusion_id_to_query
        (List.append path [ "ExclusionId" ])
        x.exclusion_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let attribute_boolean_value_to_query path (x : attribute_boolean_value) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Value" ]) v);
    ]

let modify_vpc_attribute_request_to_query path (x : modify_vpc_attribute_request) =
  List.concat
    [
      (match x.enable_network_address_usage_metrics with
      | None -> []
      | Some v ->
          attribute_boolean_value_to_query
            (List.append path [ "EnableNetworkAddressUsageMetrics" ])
            v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.enable_dns_support with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "EnableDnsSupport" ]) v);
      (match x.enable_dns_hostnames with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "EnableDnsHostnames" ]) v);
    ]

let modify_volume_request_to_query path (x : modify_volume_request) =
  List.concat
    [
      (match x.multi_attach_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "MultiAttachEnabled" ]) v);
      (match x.throughput with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Throughput" ]) v);
      (match x.iops with None -> [] | Some v -> integer_to_query (List.append path [ "Iops" ]) v);
      (match x.volume_type with
      | None -> []
      | Some v -> volume_type_to_query (List.append path [ "VolumeType" ]) v);
      (match x.size with None -> [] | Some v -> integer_to_query (List.append path [ "Size" ]) v);
      volume_id_to_query (List.append path [ "VolumeId" ]) x.volume_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_volume_attribute_request_to_query path (x : modify_volume_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      volume_id_to_query (List.append path [ "VolumeId" ]) x.volume_id;
      (match x.auto_enable_i_o with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "AutoEnableIO" ]) v);
    ]

let modify_verified_access_trust_provider_oidc_options_to_query path
    (x : modify_verified_access_trust_provider_oidc_options) =
  List.concat
    [
      (match x.scope with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Scope" ]) v);
      (match x.client_secret with
      | None -> []
      | Some v -> client_secret_type_to_query (List.append path [ "ClientSecret" ]) v);
      (match x.client_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientId" ]) v);
      (match x.user_info_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UserInfoEndpoint" ]) v);
      (match x.token_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TokenEndpoint" ]) v);
      (match x.authorization_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AuthorizationEndpoint" ]) v);
      (match x.issuer with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Issuer" ]) v);
    ]

let modify_verified_access_trust_provider_device_options_to_query path
    (x : modify_verified_access_trust_provider_device_options) =
  List.concat
    [
      (match x.public_signing_key_url with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PublicSigningKeyUrl" ]) v);
    ]

let modify_verified_access_native_application_oidc_options_to_query path
    (x : modify_verified_access_native_application_oidc_options) =
  List.concat
    [
      (match x.scope with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Scope" ]) v);
      (match x.client_secret with
      | None -> []
      | Some v -> client_secret_type_to_query (List.append path [ "ClientSecret" ]) v);
      (match x.client_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientId" ]) v);
      (match x.user_info_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UserInfoEndpoint" ]) v);
      (match x.token_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TokenEndpoint" ]) v);
      (match x.authorization_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AuthorizationEndpoint" ]) v);
      (match x.issuer with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Issuer" ]) v);
      (match x.public_signing_key_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PublicSigningKeyEndpoint" ]) v);
    ]

let modify_verified_access_trust_provider_request_to_query path
    (x : modify_verified_access_trust_provider_request) =
  List.concat
    [
      (match x.native_application_oidc_options with
      | None -> []
      | Some v ->
          modify_verified_access_native_application_oidc_options_to_query
            (List.append path [ "NativeApplicationOidcOptions" ])
            v);
      (match x.sse_specification with
      | None -> []
      | Some v ->
          verified_access_sse_specification_request_to_query
            (List.append path [ "SseSpecification" ])
            v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.device_options with
      | None -> []
      | Some v ->
          modify_verified_access_trust_provider_device_options_to_query
            (List.append path [ "DeviceOptions" ])
            v);
      (match x.oidc_options with
      | None -> []
      | Some v ->
          modify_verified_access_trust_provider_oidc_options_to_query
            (List.append path [ "OidcOptions" ])
            v);
      verified_access_trust_provider_id_to_query
        (List.append path [ "VerifiedAccessTrustProviderId" ])
        x.verified_access_trust_provider_id;
    ]

let modify_verified_access_instance_request_to_query path
    (x : modify_verified_access_instance_request) =
  List.concat
    [
      (match x.cidr_endpoints_custom_sub_domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrEndpointsCustomSubDomain" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      verified_access_instance_id_to_query
        (List.append path [ "VerifiedAccessInstanceId" ])
        x.verified_access_instance_id;
    ]

let modify_verified_access_instance_logging_configuration_request_to_query path
    (x : modify_verified_access_instance_logging_configuration_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      verified_access_log_options_to_query (List.append path [ "AccessLogs" ]) x.access_logs;
      verified_access_instance_id_to_query
        (List.append path [ "VerifiedAccessInstanceId" ])
        x.verified_access_instance_id;
    ]

let modify_verified_access_group_request_to_query path (x : modify_verified_access_group_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.verified_access_instance_id with
      | None -> []
      | Some v ->
          verified_access_instance_id_to_query (List.append path [ "VerifiedAccessInstanceId" ]) v);
      verified_access_group_id_to_query
        (List.append path [ "VerifiedAccessGroupId" ])
        x.verified_access_group_id;
    ]

let modify_verified_access_group_policy_request_to_query path
    (x : modify_verified_access_group_policy_request) =
  List.concat
    [
      (match x.sse_specification with
      | None -> []
      | Some v ->
          verified_access_sse_specification_request_to_query
            (List.append path [ "SseSpecification" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.policy_document with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PolicyDocument" ]) v);
      (match x.policy_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PolicyEnabled" ]) v);
      verified_access_group_id_to_query
        (List.append path [ "VerifiedAccessGroupId" ])
        x.verified_access_group_id;
    ]

let modify_verified_access_endpoint_subnet_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query subnet_id_to_query path xs

let modify_verified_access_endpoint_port_range_to_query path
    (x : modify_verified_access_endpoint_port_range) =
  List.concat
    [
      (match x.to_port with
      | None -> []
      | Some v -> verified_access_endpoint_port_number_to_query (List.append path [ "ToPort" ]) v);
      (match x.from_port with
      | None -> []
      | Some v -> verified_access_endpoint_port_number_to_query (List.append path [ "FromPort" ]) v);
    ]

let modify_verified_access_endpoint_port_range_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    modify_verified_access_endpoint_port_range_to_query path xs

let modify_verified_access_endpoint_load_balancer_options_to_query path
    (x : modify_verified_access_endpoint_load_balancer_options) =
  List.concat
    [
      (match x.port_ranges with
      | None -> []
      | Some v ->
          modify_verified_access_endpoint_port_range_list_to_query
            (List.append path [ "PortRange" ])
            v);
      (match x.port with
      | None -> []
      | Some v -> verified_access_endpoint_port_number_to_query (List.append path [ "Port" ]) v);
      (match x.protocol with
      | None -> []
      | Some v -> verified_access_endpoint_protocol_to_query (List.append path [ "Protocol" ]) v);
      (match x.subnet_ids with
      | None -> []
      | Some v ->
          modify_verified_access_endpoint_subnet_id_list_to_query (List.append path [ "SubnetId" ])
            v);
    ]

let modify_verified_access_endpoint_eni_options_to_query path
    (x : modify_verified_access_endpoint_eni_options) =
  List.concat
    [
      (match x.port_ranges with
      | None -> []
      | Some v ->
          modify_verified_access_endpoint_port_range_list_to_query
            (List.append path [ "PortRange" ])
            v);
      (match x.port with
      | None -> []
      | Some v -> verified_access_endpoint_port_number_to_query (List.append path [ "Port" ]) v);
      (match x.protocol with
      | None -> []
      | Some v -> verified_access_endpoint_protocol_to_query (List.append path [ "Protocol" ]) v);
    ]

let modify_verified_access_endpoint_rds_options_to_query path
    (x : modify_verified_access_endpoint_rds_options) =
  List.concat
    [
      (match x.rds_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RdsEndpoint" ]) v);
      (match x.port with
      | None -> []
      | Some v -> verified_access_endpoint_port_number_to_query (List.append path [ "Port" ]) v);
      (match x.subnet_ids with
      | None -> []
      | Some v ->
          modify_verified_access_endpoint_subnet_id_list_to_query (List.append path [ "SubnetId" ])
            v);
    ]

let modify_verified_access_endpoint_cidr_options_to_query path
    (x : modify_verified_access_endpoint_cidr_options) =
  List.concat
    [
      (match x.port_ranges with
      | None -> []
      | Some v ->
          modify_verified_access_endpoint_port_range_list_to_query
            (List.append path [ "PortRange" ])
            v);
    ]

let modify_verified_access_endpoint_request_to_query path
    (x : modify_verified_access_endpoint_request) =
  List.concat
    [
      (match x.cidr_options with
      | None -> []
      | Some v ->
          modify_verified_access_endpoint_cidr_options_to_query
            (List.append path [ "CidrOptions" ])
            v);
      (match x.rds_options with
      | None -> []
      | Some v ->
          modify_verified_access_endpoint_rds_options_to_query (List.append path [ "RdsOptions" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.network_interface_options with
      | None -> []
      | Some v ->
          modify_verified_access_endpoint_eni_options_to_query
            (List.append path [ "NetworkInterfaceOptions" ])
            v);
      (match x.load_balancer_options with
      | None -> []
      | Some v ->
          modify_verified_access_endpoint_load_balancer_options_to_query
            (List.append path [ "LoadBalancerOptions" ])
            v);
      (match x.verified_access_group_id with
      | None -> []
      | Some v -> verified_access_group_id_to_query (List.append path [ "VerifiedAccessGroupId" ]) v);
      verified_access_endpoint_id_to_query
        (List.append path [ "VerifiedAccessEndpointId" ])
        x.verified_access_endpoint_id;
    ]

let modify_verified_access_endpoint_policy_request_to_query path
    (x : modify_verified_access_endpoint_policy_request) =
  List.concat
    [
      (match x.sse_specification with
      | None -> []
      | Some v ->
          verified_access_sse_specification_request_to_query
            (List.append path [ "SseSpecification" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.policy_document with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PolicyDocument" ]) v);
      (match x.policy_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PolicyEnabled" ]) v);
      verified_access_endpoint_id_to_query
        (List.append path [ "VerifiedAccessEndpointId" ])
        x.verified_access_endpoint_id;
    ]

let modify_transit_gateway_vpc_attachment_request_options_to_query path
    (x : modify_transit_gateway_vpc_attachment_request_options) =
  List.concat
    [
      (match x.appliance_mode_support with
      | None -> []
      | Some v ->
          appliance_mode_support_value_to_query (List.append path [ "ApplianceModeSupport" ]) v);
      (match x.ipv6_support with
      | None -> []
      | Some v -> ipv6_support_value_to_query (List.append path [ "Ipv6Support" ]) v);
      (match x.security_group_referencing_support with
      | None -> []
      | Some v ->
          security_group_referencing_support_value_to_query
            (List.append path [ "SecurityGroupReferencingSupport" ])
            v);
      (match x.dns_support with
      | None -> []
      | Some v -> dns_support_value_to_query (List.append path [ "DnsSupport" ]) v);
    ]

let modify_transit_gateway_vpc_attachment_request_to_query path
    (x : modify_transit_gateway_vpc_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.options with
      | None -> []
      | Some v ->
          modify_transit_gateway_vpc_attachment_request_options_to_query
            (List.append path [ "Options" ]) v);
      (match x.remove_subnet_ids with
      | None -> []
      | Some v -> transit_gateway_subnet_id_list_to_query (List.append path [ "RemoveSubnetIds" ]) v);
      (match x.add_subnet_ids with
      | None -> []
      | Some v -> transit_gateway_subnet_id_list_to_query (List.append path [ "AddSubnetIds" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let encryption_support_option_value_to_query path (x : encryption_support_option_value) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disable -> "disable" | Enable -> "enable" | Unknown_value v -> v)

let modify_transit_gateway_options_to_query path (x : modify_transit_gateway_options) =
  List.concat
    [
      (match x.encryption_support with
      | None -> []
      | Some v ->
          encryption_support_option_value_to_query (List.append path [ "EncryptionSupport" ]) v);
      (match x.amazon_side_asn with
      | None -> []
      | Some v -> long_to_query (List.append path [ "AmazonSideAsn" ]) v);
      (match x.propagation_default_route_table_id with
      | None -> []
      | Some v ->
          transit_gateway_route_table_id_to_query
            (List.append path [ "PropagationDefaultRouteTableId" ])
            v);
      (match x.default_route_table_propagation with
      | None -> []
      | Some v ->
          default_route_table_propagation_value_to_query
            (List.append path [ "DefaultRouteTablePropagation" ])
            v);
      (match x.association_default_route_table_id with
      | None -> []
      | Some v ->
          transit_gateway_route_table_id_to_query
            (List.append path [ "AssociationDefaultRouteTableId" ])
            v);
      (match x.default_route_table_association with
      | None -> []
      | Some v ->
          default_route_table_association_value_to_query
            (List.append path [ "DefaultRouteTableAssociation" ])
            v);
      (match x.auto_accept_shared_attachments with
      | None -> []
      | Some v ->
          auto_accept_shared_attachments_value_to_query
            (List.append path [ "AutoAcceptSharedAttachments" ])
            v);
      (match x.security_group_referencing_support with
      | None -> []
      | Some v ->
          security_group_referencing_support_value_to_query
            (List.append path [ "SecurityGroupReferencingSupport" ])
            v);
      (match x.dns_support with
      | None -> []
      | Some v -> dns_support_value_to_query (List.append path [ "DnsSupport" ]) v);
      (match x.vpn_ecmp_support with
      | None -> []
      | Some v -> vpn_ecmp_support_value_to_query (List.append path [ "VpnEcmpSupport" ]) v);
      (match x.remove_transit_gateway_cidr_blocks with
      | None -> []
      | Some v ->
          transit_gateway_cidr_block_string_list_to_query
            (List.append path [ "RemoveTransitGatewayCidrBlocks" ])
            v);
      (match x.add_transit_gateway_cidr_blocks with
      | None -> []
      | Some v ->
          transit_gateway_cidr_block_string_list_to_query
            (List.append path [ "AddTransitGatewayCidrBlocks" ])
            v);
    ]

let modify_transit_gateway_request_to_query path (x : modify_transit_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.options with
      | None -> []
      | Some v -> modify_transit_gateway_options_to_query (List.append path [ "Options" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) x.transit_gateway_id;
    ]

let modify_transit_gateway_prefix_list_reference_request_to_query path
    (x : modify_transit_gateway_prefix_list_reference_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.blackhole with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Blackhole" ]) v);
      (match x.transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "TransitGatewayAttachmentId" ])
            v);
      prefix_list_resource_id_to_query (List.append path [ "PrefixListId" ]) x.prefix_list_id;
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let modify_transit_gateway_metering_policy_request_to_query path
    (x : modify_transit_gateway_metering_policy_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.remove_middlebox_attachment_ids with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_string_list_to_query
            (List.append path [ "RemoveMiddleboxAttachmentId" ])
            v);
      (match x.add_middlebox_attachment_ids with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_string_list_to_query
            (List.append path [ "AddMiddleboxAttachmentId" ])
            v);
      transit_gateway_metering_policy_id_to_query
        (List.append path [ "TransitGatewayMeteringPolicyId" ])
        x.transit_gateway_metering_policy_id;
    ]

let modify_traffic_mirror_session_request_to_query path (x : modify_traffic_mirror_session_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.remove_fields with
      | None -> []
      | Some v -> traffic_mirror_session_field_list_to_query (List.append path [ "RemoveField" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.virtual_network_id with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VirtualNetworkId" ]) v);
      (match x.session_number with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SessionNumber" ]) v);
      (match x.packet_length with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "PacketLength" ]) v);
      (match x.traffic_mirror_filter_id with
      | None -> []
      | Some v -> traffic_mirror_filter_id_to_query (List.append path [ "TrafficMirrorFilterId" ]) v);
      (match x.traffic_mirror_target_id with
      | None -> []
      | Some v -> traffic_mirror_target_id_to_query (List.append path [ "TrafficMirrorTargetId" ]) v);
      traffic_mirror_session_id_to_query
        (List.append path [ "TrafficMirrorSessionId" ])
        x.traffic_mirror_session_id;
    ]

let modify_traffic_mirror_filter_rule_request_to_query path
    (x : modify_traffic_mirror_filter_rule_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.remove_fields with
      | None -> []
      | Some v ->
          traffic_mirror_filter_rule_field_list_to_query (List.append path [ "RemoveField" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.source_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceCidrBlock" ]) v);
      (match x.destination_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationCidrBlock" ]) v);
      (match x.protocol with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Protocol" ]) v);
      (match x.source_port_range with
      | None -> []
      | Some v ->
          traffic_mirror_port_range_request_to_query (List.append path [ "SourcePortRange" ]) v);
      (match x.destination_port_range with
      | None -> []
      | Some v ->
          traffic_mirror_port_range_request_to_query (List.append path [ "DestinationPortRange" ]) v);
      (match x.rule_action with
      | None -> []
      | Some v -> traffic_mirror_rule_action_to_query (List.append path [ "RuleAction" ]) v);
      (match x.rule_number with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "RuleNumber" ]) v);
      (match x.traffic_direction with
      | None -> []
      | Some v -> traffic_direction_to_query (List.append path [ "TrafficDirection" ]) v);
      traffic_mirror_filter_rule_id_with_resolver_to_query
        (List.append path [ "TrafficMirrorFilterRuleId" ])
        x.traffic_mirror_filter_rule_id;
    ]

let modify_traffic_mirror_filter_network_services_request_to_query path
    (x : modify_traffic_mirror_filter_network_services_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.remove_network_services with
      | None -> []
      | Some v ->
          traffic_mirror_network_service_list_to_query
            (List.append path [ "RemoveNetworkService" ])
            v);
      (match x.add_network_services with
      | None -> []
      | Some v ->
          traffic_mirror_network_service_list_to_query (List.append path [ "AddNetworkService" ]) v);
      traffic_mirror_filter_id_to_query
        (List.append path [ "TrafficMirrorFilterId" ])
        x.traffic_mirror_filter_id;
    ]

let modify_subnet_attribute_request_to_query path (x : modify_subnet_attribute_request) =
  List.concat
    [
      (match x.disable_lni_at_device_index with
      | None -> []
      | Some v ->
          attribute_boolean_value_to_query (List.append path [ "DisableLniAtDeviceIndex" ]) v);
      (match x.enable_lni_at_device_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "EnableLniAtDeviceIndex" ]) v);
      (match x.enable_resource_name_dns_aaaa_record_on_launch with
      | None -> []
      | Some v ->
          attribute_boolean_value_to_query
            (List.append path [ "EnableResourceNameDnsAAAARecordOnLaunch" ])
            v);
      (match x.enable_resource_name_dns_a_record_on_launch with
      | None -> []
      | Some v ->
          attribute_boolean_value_to_query
            (List.append path [ "EnableResourceNameDnsARecordOnLaunch" ])
            v);
      (match x.private_dns_hostname_type_on_launch with
      | None -> []
      | Some v -> hostname_type_to_query (List.append path [ "PrivateDnsHostnameTypeOnLaunch" ]) v);
      (match x.enable_dns64 with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "EnableDns64" ]) v);
      (match x.customer_owned_ipv4_pool with
      | None -> []
      | Some v -> coip_pool_id_to_query (List.append path [ "CustomerOwnedIpv4Pool" ]) v);
      (match x.map_customer_owned_ip_on_launch with
      | None -> []
      | Some v ->
          attribute_boolean_value_to_query (List.append path [ "MapCustomerOwnedIpOnLaunch" ]) v);
      subnet_id_to_query (List.append path [ "SubnetId" ]) x.subnet_id;
      (match x.map_public_ip_on_launch with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "MapPublicIpOnLaunch" ]) v);
      (match x.assign_ipv6_address_on_creation with
      | None -> []
      | Some v ->
          attribute_boolean_value_to_query (List.append path [ "AssignIpv6AddressOnCreation" ]) v);
    ]

let modify_spot_fleet_request_request_to_query path (x : modify_spot_fleet_request_request) =
  List.concat
    [
      (match x.excess_capacity_termination_policy with
      | None -> []
      | Some v ->
          excess_capacity_termination_policy_to_query
            (List.append path [ "ExcessCapacityTerminationPolicy" ])
            v);
      (match x.target_capacity with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "TargetCapacity" ]) v);
      spot_fleet_request_id_to_query
        (List.append path [ "SpotFleetRequestId" ])
        x.spot_fleet_request_id;
      (match x.context with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Context" ]) v);
      (match x.on_demand_target_capacity with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "OnDemandTargetCapacity" ]) v);
      (match x.launch_template_configs with
      | None -> []
      | Some v ->
          launch_template_config_list_to_query (List.append path [ "LaunchTemplateConfig" ]) v);
    ]

let modify_snapshot_tier_request_to_query path (x : modify_snapshot_tier_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.storage_tier with
      | None -> []
      | Some v -> target_storage_tier_to_query (List.append path [ "StorageTier" ]) v);
      snapshot_id_to_query (List.append path [ "SnapshotId" ]) x.snapshot_id;
    ]

let create_volume_permission_to_query path (x : create_volume_permission) =
  List.concat
    [
      (match x.group with
      | None -> []
      | Some v -> permission_group_to_query (List.append path [ "Group" ]) v);
      (match x.user_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UserId" ]) v);
    ]

let create_volume_permission_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query create_volume_permission_to_query
    path xs

let create_volume_permission_modifications_to_query path
    (x : create_volume_permission_modifications) =
  List.concat
    [
      (match x.remove with
      | None -> []
      | Some v -> create_volume_permission_list_to_query (List.append path [ "Remove" ]) v);
      (match x.add with
      | None -> []
      | Some v -> create_volume_permission_list_to_query (List.append path [ "Add" ]) v);
    ]

let group_name_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_name_to_query path
    xs

let modify_snapshot_attribute_request_to_query path (x : modify_snapshot_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.user_ids with
      | None -> []
      | Some v -> user_id_string_list_to_query (List.append path [ "UserId" ]) v);
      snapshot_id_to_query (List.append path [ "SnapshotId" ]) x.snapshot_id;
      (match x.operation_type with
      | None -> []
      | Some v -> operation_type_to_query (List.append path [ "OperationType" ]) v);
      (match x.group_names with
      | None -> []
      | Some v -> group_name_string_list_to_query (List.append path [ "UserGroup" ]) v);
      (match x.create_volume_permission with
      | None -> []
      | Some v ->
          create_volume_permission_modifications_to_query
            (List.append path [ "CreateVolumePermission" ])
            v);
      (match x.attribute with
      | None -> []
      | Some v -> snapshot_attribute_name_to_query (List.append path [ "Attribute" ]) v);
    ]

let modify_security_group_rules_request_to_query path (x : modify_security_group_rules_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      security_group_rule_update_list_to_query
        (List.append path [ "SecurityGroupRule" ])
        x.security_group_rules;
      security_group_id_to_query (List.append path [ "GroupId" ]) x.group_id;
    ]

let modify_route_server_request_to_query path (x : modify_route_server_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.sns_notifications_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SnsNotificationsEnabled" ]) v);
      (match x.persist_routes_duration with
      | None -> []
      | Some v -> boxed_long_to_query (List.append path [ "PersistRoutesDuration" ]) v);
      (match x.persist_routes with
      | None -> []
      | Some v ->
          route_server_persist_routes_action_to_query (List.append path [ "PersistRoutes" ]) v);
      route_server_id_to_query (List.append path [ "RouteServerId" ]) x.route_server_id;
    ]

let modify_reserved_instances_request_to_query path (x : modify_reserved_instances_request) =
  List.concat
    [
      reserved_instances_configuration_list_to_query
        (List.append path [ "ReservedInstancesConfigurationSetItemType" ])
        x.target_configurations;
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      reserved_instances_id_string_list_to_query
        (List.append path [ "ReservedInstancesId" ])
        x.reserved_instances_ids;
    ]

let modify_public_ip_dns_name_options_request_to_query path
    (x : modify_public_ip_dns_name_options_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      public_ip_dns_option_to_query (List.append path [ "HostnameType" ]) x.hostname_type;
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
    ]

let modify_private_dns_name_options_request_to_query path
    (x : modify_private_dns_name_options_request) =
  List.concat
    [
      (match x.enable_resource_name_dns_aaaa_record with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnableResourceNameDnsAAAARecord" ]) v);
      (match x.enable_resource_name_dns_a_record with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnableResourceNameDnsARecord" ]) v);
      (match x.private_dns_hostname_type with
      | None -> []
      | Some v -> hostname_type_to_query (List.append path [ "PrivateDnsHostnameType" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let ena_srd_udp_specification_to_query path (x : ena_srd_udp_specification) =
  List.concat
    [
      (match x.ena_srd_udp_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnaSrdUdpEnabled" ]) v);
    ]

let ena_srd_specification_to_query path (x : ena_srd_specification) =
  List.concat
    [
      (match x.ena_srd_udp_specification with
      | None -> []
      | Some v ->
          ena_srd_udp_specification_to_query (List.append path [ "EnaSrdUdpSpecification" ]) v);
      (match x.ena_srd_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnaSrdEnabled" ]) v);
    ]

let attribute_value_to_query path (x : attribute_value) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
    ]

let modify_network_interface_attribute_request_to_query path
    (x : modify_network_interface_attribute_request) =
  List.concat
    [
      (match x.attachment with
      | None -> []
      | Some v ->
          network_interface_attachment_changes_to_query (List.append path [ "Attachment" ]) v);
      (match x.groups with
      | None -> []
      | Some v -> security_group_id_string_list_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.source_dest_check with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "SourceDestCheck" ]) v);
      (match x.description with
      | None -> []
      | Some v -> attribute_value_to_query (List.append path [ "Description" ]) v);
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.associated_subnet_ids with
      | None -> []
      | Some v -> subnet_id_list_to_query (List.append path [ "AssociatedSubnetId" ]) v);
      (match x.associate_public_ip_address with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AssociatePublicIpAddress" ]) v);
      (match x.connection_tracking_specification with
      | None -> []
      | Some v ->
          connection_tracking_specification_request_to_query
            (List.append path [ "ConnectionTrackingSpecification" ])
            v);
      (match x.enable_primary_ipv6 with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnablePrimaryIpv6" ]) v);
      (match x.ena_srd_specification with
      | None -> []
      | Some v -> ena_srd_specification_to_query (List.append path [ "EnaSrdSpecification" ]) v);
    ]

let managed_resource_default_visibility_to_query path (x : managed_resource_default_visibility) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Visible -> "visible" | Hidden -> "hidden" | Unknown_value v -> v)

let modify_managed_resource_visibility_request_to_query path
    (x : modify_managed_resource_visibility_request) =
  List.concat
    [
      managed_resource_default_visibility_to_query
        (List.append path [ "DefaultVisibility" ])
        x.default_visibility;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let add_prefix_list_entry_to_query path (x : add_prefix_list_entry) =
  List.concat
    [
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
    ]

let add_prefix_list_entries_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query add_prefix_list_entry_to_query path
    xs

let modify_managed_prefix_list_request_to_query path (x : modify_managed_prefix_list_request) =
  List.concat
    [
      (match x.ipam_prefix_list_resolver_sync_enabled with
      | None -> []
      | Some v ->
          boxed_boolean_to_query (List.append path [ "IpamPrefixListResolverSyncEnabled" ]) v);
      (match x.max_entries with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxEntries" ]) v);
      (match x.remove_entries with
      | None -> []
      | Some v -> remove_prefix_list_entries_to_query (List.append path [ "RemoveEntry" ]) v);
      (match x.add_entries with
      | None -> []
      | Some v -> add_prefix_list_entries_to_query (List.append path [ "AddEntry" ]) v);
      (match x.prefix_list_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrefixListName" ]) v);
      (match x.current_version with
      | None -> []
      | Some v -> long_to_query (List.append path [ "CurrentVersion" ]) v);
      prefix_list_resource_id_to_query (List.append path [ "PrefixListId" ]) x.prefix_list_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_local_gateway_route_request_to_query path (x : modify_local_gateway_route_request) =
  List.concat
    [
      (match x.destination_prefix_list_id with
      | None -> []
      | Some v ->
          prefix_list_resource_id_to_query (List.append path [ "DestinationPrefixListId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.network_interface_id with
      | None -> []
      | Some v -> network_interface_id_to_query (List.append path [ "NetworkInterfaceId" ]) v);
      (match x.local_gateway_virtual_interface_group_id with
      | None -> []
      | Some v ->
          local_gateway_virtual_interface_group_id_to_query
            (List.append path [ "LocalGatewayVirtualInterfaceGroupId" ])
            v);
      local_gateway_routetable_id_to_query
        (List.append path [ "LocalGatewayRouteTableId" ])
        x.local_gateway_route_table_id;
      (match x.destination_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationCidrBlock" ]) v);
    ]

let modify_launch_template_request_to_query path (x : modify_launch_template_request) =
  List.concat
    [
      (match x.default_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SetDefaultVersion" ]) v);
      (match x.launch_template_name with
      | None -> []
      | Some v -> launch_template_name_to_query (List.append path [ "LaunchTemplateName" ]) v);
      (match x.launch_template_id with
      | None -> []
      | Some v -> launch_template_id_to_query (List.append path [ "LaunchTemplateId" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let ipam_scope_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ipam_scope_external_authority_type_to_query path (x : ipam_scope_external_authority_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Infoblox -> "infoblox" | Unknown_value v -> v)

let external_authority_configuration_to_query path (x : external_authority_configuration) =
  List.concat
    [
      (match x.external_resource_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ExternalResourceIdentifier" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> ipam_scope_external_authority_type_to_query (List.append path [ "Type" ]) v);
    ]

let modify_ipam_scope_request_to_query path (x : modify_ipam_scope_request) =
  List.concat
    [
      (match x.remove_external_authority_configuration with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "RemoveExternalAuthorityConfiguration" ]) v);
      (match x.external_authority_configuration with
      | None -> []
      | Some v ->
          external_authority_configuration_to_query
            (List.append path [ "ExternalAuthorityConfiguration" ])
            v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      ipam_scope_id_to_query (List.append path [ "IpamScopeId" ]) x.ipam_scope_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let ipam_resource_discovery_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ipam_resource_discovery_association_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ipam_tier_to_query path (x : ipam_tier) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Advanced -> "advanced" | Free -> "free" | Unknown_value v -> v)

let ipam_metered_account_to_query path (x : ipam_metered_account) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Resource_owner -> "resource-owner"
    | Ipam_owner -> "ipam-owner"
    | Unknown_value v -> v)

let add_ipam_operating_region_to_query path (x : add_ipam_operating_region) =
  List.concat
    [
      (match x.region_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RegionName" ]) v);
    ]

let add_ipam_operating_region_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query add_ipam_operating_region_to_query
    path xs

let add_ipam_organizational_unit_exclusion_to_query path
    (x : add_ipam_organizational_unit_exclusion) =
  List.concat
    [
      (match x.organizations_entity_path with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OrganizationsEntityPath" ]) v);
    ]

let add_ipam_organizational_unit_exclusion_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    add_ipam_organizational_unit_exclusion_to_query path xs

let modify_ipam_resource_discovery_request_to_query path
    (x : modify_ipam_resource_discovery_request) =
  List.concat
    [
      (match x.remove_organizational_unit_exclusions with
      | None -> []
      | Some v ->
          remove_ipam_organizational_unit_exclusion_set_to_query
            (List.append path [ "RemoveOrganizationalUnitExclusion" ])
            v);
      (match x.add_organizational_unit_exclusions with
      | None -> []
      | Some v ->
          add_ipam_organizational_unit_exclusion_set_to_query
            (List.append path [ "AddOrganizationalUnitExclusion" ])
            v);
      (match x.remove_operating_regions with
      | None -> []
      | Some v ->
          remove_ipam_operating_region_set_to_query (List.append path [ "RemoveOperatingRegion" ]) v);
      (match x.add_operating_regions with
      | None -> []
      | Some v ->
          add_ipam_operating_region_set_to_query (List.append path [ "AddOperatingRegion" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      ipam_resource_discovery_id_to_query
        (List.append path [ "IpamResourceDiscoveryId" ])
        x.ipam_resource_discovery_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let ipam_resource_type_to_query path (x : ipam_resource_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Anycast_ip_list -> "anycast-ip-list"
    | Eni -> "eni"
    | Ipv6_pool -> "ipv6-pool"
    | Public_ipv4_pool -> "public-ipv4-pool"
    | Eip -> "eip"
    | Subnet -> "subnet"
    | Vpc -> "vpc"
    | Unknown_value v -> v)

let modify_ipam_resource_cidr_request_to_query path (x : modify_ipam_resource_cidr_request) =
  List.concat
    [
      boolean__to_query (List.append path [ "Monitored" ]) x.monitored;
      (match x.destination_ipam_scope_id with
      | None -> []
      | Some v -> ipam_scope_id_to_query (List.append path [ "DestinationIpamScopeId" ]) v);
      ipam_scope_id_to_query (List.append path [ "CurrentIpamScopeId" ]) x.current_ipam_scope_id;
      string__to_query (List.append path [ "ResourceRegion" ]) x.resource_region;
      string__to_query (List.append path [ "ResourceCidr" ]) x.resource_cidr;
      string__to_query (List.append path [ "ResourceId" ]) x.resource_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_ipam_request_to_query path (x : modify_ipam_request) =
  List.concat
    [
      (match x.metered_account with
      | None -> []
      | Some v -> ipam_metered_account_to_query (List.append path [ "MeteredAccount" ]) v);
      (match x.enable_private_gua with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnablePrivateGua" ]) v);
      (match x.tier with
      | None -> []
      | Some v -> ipam_tier_to_query (List.append path [ "Tier" ]) v);
      (match x.remove_operating_regions with
      | None -> []
      | Some v ->
          remove_ipam_operating_region_set_to_query (List.append path [ "RemoveOperatingRegion" ]) v);
      (match x.add_operating_regions with
      | None -> []
      | Some v ->
          add_ipam_operating_region_set_to_query (List.append path [ "AddOperatingRegion" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      ipam_id_to_query (List.append path [ "IpamId" ]) x.ipam_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let ipam_prefix_list_resolver_target_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ipam_prefix_list_resolver_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let modify_ipam_prefix_list_resolver_target_request_to_query path
    (x : modify_ipam_prefix_list_resolver_target_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.track_latest_version with
      | None -> []
      | Some v -> boxed_boolean_to_query (List.append path [ "TrackLatestVersion" ]) v);
      (match x.desired_version with
      | None -> []
      | Some v -> boxed_long_to_query (List.append path [ "DesiredVersion" ]) v);
      ipam_prefix_list_resolver_target_id_to_query
        (List.append path [ "IpamPrefixListResolverTargetId" ])
        x.ipam_prefix_list_resolver_target_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let address_family_to_query path (x : address_family) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Ipv6 -> "ipv6" | Ipv4 -> "ipv4" | Unknown_value v -> v)

let ipam_prefix_list_resolver_rule_type_to_query path (x : ipam_prefix_list_resolver_rule_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Ipam_pool_cidr -> "ipam-pool-cidr"
    | Ipam_resource_cidr -> "ipam-resource-cidr"
    | Static_cidr -> "static-cidr"
    | Unknown_value v -> v)

let ipam_prefix_list_resolver_rule_condition_operation_to_query path
    (x : ipam_prefix_list_resolver_rule_condition_operation) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Subnet_of -> "subnet-of"
    | Not_equals -> "not-equals"
    | Equals -> "equals"
    | Unknown_value v -> v)

let ipam_prefix_list_resolver_rule_condition_request_to_query path
    (x : ipam_prefix_list_resolver_rule_condition_request) =
  List.concat
    [
      (match x.cidr with None -> [] | Some v -> string__to_query (List.append path [ "Cidr" ]) v);
      (match x.resource_tag with
      | None -> []
      | Some v -> request_ipam_resource_tag_to_query (List.append path [ "ResourceTag" ]) v);
      (match x.resource_region with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceRegion" ]) v);
      (match x.resource_owner with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceOwner" ]) v);
      (match x.resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceId" ]) v);
      (match x.ipam_pool_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpamPoolId" ]) v);
      ipam_prefix_list_resolver_rule_condition_operation_to_query
        (List.append path [ "Operation" ])
        x.operation;
    ]

let ipam_prefix_list_resolver_rule_condition_request_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    ipam_prefix_list_resolver_rule_condition_request_to_query path xs

let ipam_prefix_list_resolver_rule_request_to_query path
    (x : ipam_prefix_list_resolver_rule_request) =
  List.concat
    [
      (match x.conditions with
      | None -> []
      | Some v ->
          ipam_prefix_list_resolver_rule_condition_request_set_to_query
            (List.append path [ "Condition" ])
            v);
      (match x.resource_type with
      | None -> []
      | Some v -> ipam_resource_type_to_query (List.append path [ "ResourceType" ]) v);
      (match x.ipam_scope_id with
      | None -> []
      | Some v -> ipam_scope_id_to_query (List.append path [ "IpamScopeId" ]) v);
      (match x.static_cidr with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StaticCidr" ]) v);
      ipam_prefix_list_resolver_rule_type_to_query (List.append path [ "RuleType" ]) x.rule_type;
    ]

let ipam_prefix_list_resolver_rule_request_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    ipam_prefix_list_resolver_rule_request_to_query path xs

let modify_ipam_prefix_list_resolver_request_to_query path
    (x : modify_ipam_prefix_list_resolver_request) =
  List.concat
    [
      (match x.rules with
      | None -> []
      | Some v ->
          ipam_prefix_list_resolver_rule_request_set_to_query (List.append path [ "Rule" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      ipam_prefix_list_resolver_id_to_query
        (List.append path [ "IpamPrefixListResolverId" ])
        x.ipam_prefix_list_resolver_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let ipam_netmask_length_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let ipam_pool_aws_service_to_query path (x : ipam_pool_aws_service) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Global_services -> "global-services" | Ec2 -> "ec2" | Unknown_value v -> v)

let ipam_pool_public_ip_source_to_query path (x : ipam_pool_public_ip_source) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Byoip -> "byoip" | Amazon -> "amazon" | Unknown_value v -> v)

let ipam_pool_source_resource_type_to_query path (x : ipam_pool_source_resource_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Vpc -> "vpc" | Unknown_value v -> v)

let modify_ipam_pool_request_to_query path (x : modify_ipam_pool_request) =
  List.concat
    [
      (match x.remove_allocation_resource_tags with
      | None -> []
      | Some v ->
          request_ipam_resource_tag_list_to_query
            (List.append path [ "RemoveAllocationResourceTag" ])
            v);
      (match x.add_allocation_resource_tags with
      | None -> []
      | Some v ->
          request_ipam_resource_tag_list_to_query
            (List.append path [ "AddAllocationResourceTag" ])
            v);
      (match x.clear_allocation_default_netmask_length with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ClearAllocationDefaultNetmaskLength" ]) v);
      (match x.allocation_default_netmask_length with
      | None -> []
      | Some v ->
          ipam_netmask_length_to_query (List.append path [ "AllocationDefaultNetmaskLength" ]) v);
      (match x.allocation_max_netmask_length with
      | None -> []
      | Some v -> ipam_netmask_length_to_query (List.append path [ "AllocationMaxNetmaskLength" ]) v);
      (match x.allocation_min_netmask_length with
      | None -> []
      | Some v -> ipam_netmask_length_to_query (List.append path [ "AllocationMinNetmaskLength" ]) v);
      (match x.auto_import with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AutoImport" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) x.ipam_pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_ipam_pool_allocation_request_to_query path (x : modify_ipam_pool_allocation_request) =
  List.concat
    [
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      ipam_pool_allocation_id_to_query
        (List.append path [ "IpamPoolAllocationId" ])
        x.ipam_pool_allocation_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let ipam_policy_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ipam_policy_resource_type_to_query path (x : ipam_policy_resource_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Rnat -> "rnat"
    | Rds -> "rds"
    | Eip -> "eip"
    | Alb -> "alb"
    | Unknown_value v -> v)

let ipam_policy_allocation_rule_request_to_query path (x : ipam_policy_allocation_rule_request) =
  List.concat
    [
      (match x.source_ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "SourceIpamPoolId" ]) v);
    ]

let ipam_policy_allocation_rule_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    ipam_policy_allocation_rule_request_to_query path xs

let modify_ipam_policy_allocation_rules_request_to_query path
    (x : modify_ipam_policy_allocation_rules_request) =
  List.concat
    [
      (match x.allocation_rules with
      | None -> []
      | Some v ->
          ipam_policy_allocation_rule_list_request_to_query
            (List.append path [ "AllocationRule" ])
            v);
      ipam_policy_resource_type_to_query (List.append path [ "ResourceType" ]) x.resource_type;
      string__to_query (List.append path [ "Locale" ]) x.locale;
      ipam_policy_id_to_query (List.append path [ "IpamPolicyId" ]) x.ipam_policy_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let host_tenancy_to_query path (x : host_tenancy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Host -> "host"
    | Dedicated -> "dedicated"
    | Default -> "default"
    | Unknown_value v -> v)

let affinity_to_query path (x : affinity) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Host -> "host" | Default -> "default" | Unknown_value v -> v)

let modify_instance_placement_request_to_query path (x : modify_instance_placement_request) =
  List.concat
    [
      (match x.host_id with
      | None -> []
      | Some v -> dedicated_host_id_to_query (List.append path [ "HostId" ]) v);
      (match x.affinity with
      | None -> []
      | Some v -> affinity_to_query (List.append path [ "Affinity" ]) v);
      (match x.tenancy with
      | None -> []
      | Some v -> host_tenancy_to_query (List.append path [ "Tenancy" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.group_id with
      | None -> []
      | Some v -> placement_group_id_to_query (List.append path [ "GroupId" ]) v);
      (match x.host_resource_group_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HostResourceGroupArn" ]) v);
      (match x.partition_number with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "PartitionNumber" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> placement_group_name_to_query (List.append path [ "GroupName" ]) v);
    ]

let modify_instance_network_performance_request_to_query path
    (x : modify_instance_network_performance_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      instance_bandwidth_weighting_to_query
        (List.append path [ "BandwidthWeighting" ])
        x.bandwidth_weighting;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let modify_instance_metadata_options_request_to_query path
    (x : modify_instance_metadata_options_request) =
  List.concat
    [
      (match x.instance_metadata_tags with
      | None -> []
      | Some v ->
          instance_metadata_tags_state_to_query (List.append path [ "InstanceMetadataTags" ]) v);
      (match x.http_protocol_ipv6 with
      | None -> []
      | Some v ->
          instance_metadata_protocol_state_to_query (List.append path [ "HttpProtocolIpv6" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.http_endpoint with
      | None -> []
      | Some v -> instance_metadata_endpoint_state_to_query (List.append path [ "HttpEndpoint" ]) v);
      (match x.http_put_response_hop_limit with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "HttpPutResponseHopLimit" ]) v);
      (match x.http_tokens with
      | None -> []
      | Some v -> http_tokens_state_to_query (List.append path [ "HttpTokens" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let metadata_default_http_tokens_state_to_query path (x : metadata_default_http_tokens_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | No_preference -> "no-preference"
    | Required -> "required"
    | Optional -> "optional"
    | Unknown_value v -> v)

let boxed_integer_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let default_instance_metadata_endpoint_state_to_query path
    (x : default_instance_metadata_endpoint_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | No_preference -> "no-preference"
    | Enabled -> "enabled"
    | Disabled -> "disabled"
    | Unknown_value v -> v)

let default_instance_metadata_tags_state_to_query path (x : default_instance_metadata_tags_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | No_preference -> "no-preference"
    | Enabled -> "enabled"
    | Disabled -> "disabled"
    | Unknown_value v -> v)

let default_http_tokens_enforced_state_to_query path (x : default_http_tokens_enforced_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | No_preference -> "no-preference"
    | Enabled -> "enabled"
    | Disabled -> "disabled"
    | Unknown_value v -> v)

let modify_instance_metadata_defaults_request_to_query path
    (x : modify_instance_metadata_defaults_request) =
  List.concat
    [
      (match x.http_tokens_enforced with
      | None -> []
      | Some v ->
          default_http_tokens_enforced_state_to_query (List.append path [ "HttpTokensEnforced" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.instance_metadata_tags with
      | None -> []
      | Some v ->
          default_instance_metadata_tags_state_to_query
            (List.append path [ "InstanceMetadataTags" ])
            v);
      (match x.http_endpoint with
      | None -> []
      | Some v ->
          default_instance_metadata_endpoint_state_to_query (List.append path [ "HttpEndpoint" ]) v);
      (match x.http_put_response_hop_limit with
      | None -> []
      | Some v -> boxed_integer_to_query (List.append path [ "HttpPutResponseHopLimit" ]) v);
      (match x.http_tokens with
      | None -> []
      | Some v -> metadata_default_http_tokens_state_to_query (List.append path [ "HttpTokens" ]) v);
    ]

let modify_instance_maintenance_options_request_to_query path
    (x : modify_instance_maintenance_options_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.reboot_migration with
      | None -> []
      | Some v ->
          instance_reboot_migration_state_to_query (List.append path [ "RebootMigration" ]) v);
      (match x.auto_recovery with
      | None -> []
      | Some v -> instance_auto_recovery_state_to_query (List.append path [ "AutoRecovery" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let instance_event_window_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let hour_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let instance_event_window_cron_expression_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let instance_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query instance_id_to_query path xs

let dedicated_host_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query dedicated_host_id_to_query path xs

let instance_event_window_time_range_request_to_query path
    (x : instance_event_window_time_range_request) =
  List.concat
    [
      (match x.end_hour with
      | None -> []
      | Some v -> hour_to_query (List.append path [ "EndHour" ]) v);
      (match x.end_week_day with
      | None -> []
      | Some v -> week_day_to_query (List.append path [ "EndWeekDay" ]) v);
      (match x.start_hour with
      | None -> []
      | Some v -> hour_to_query (List.append path [ "StartHour" ]) v);
      (match x.start_week_day with
      | None -> []
      | Some v -> week_day_to_query (List.append path [ "StartWeekDay" ]) v);
    ]

let instance_event_window_time_range_request_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    instance_event_window_time_range_request_to_query path xs

let modify_instance_event_window_request_to_query path (x : modify_instance_event_window_request) =
  List.concat
    [
      (match x.cron_expression with
      | None -> []
      | Some v ->
          instance_event_window_cron_expression_to_query (List.append path [ "CronExpression" ]) v);
      (match x.time_ranges with
      | None -> []
      | Some v ->
          instance_event_window_time_range_request_set_to_query (List.append path [ "TimeRange" ]) v);
      instance_event_window_id_to_query
        (List.append path [ "InstanceEventWindowId" ])
        x.instance_event_window_id;
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_instance_event_start_time_request_to_query path
    (x : modify_instance_event_start_time_request) =
  List.concat
    [
      date_time_to_query (List.append path [ "NotBefore" ]) x.not_before;
      string__to_query (List.append path [ "InstanceEventId" ]) x.instance_event_id;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let instance_credit_specification_request_to_query path (x : instance_credit_specification_request)
    =
  List.concat
    [
      (match x.cpu_credits with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CpuCredits" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let instance_credit_specification_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    instance_credit_specification_request_to_query path xs

let modify_instance_credit_specification_request_to_query path
    (x : modify_instance_credit_specification_request) =
  List.concat
    [
      instance_credit_specification_list_request_to_query
        (List.append path [ "InstanceCreditSpecification" ])
        x.instance_credit_specifications;
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_instance_cpu_options_request_to_query path (x : modify_instance_cpu_options_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.nested_virtualization with
      | None -> []
      | Some v ->
          nested_virtualization_specification_to_query
            (List.append path [ "NestedVirtualization" ])
            v);
      (match x.threads_per_core with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ThreadsPerCore" ]) v);
      (match x.core_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "CoreCount" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let instance_connect_endpoint_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let modify_instance_connect_endpoint_request_to_query path
    (x : modify_instance_connect_endpoint_request) =
  List.concat
    [
      (match x.preserve_client_ip with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PreserveClientIp" ]) v);
      (match x.security_group_ids with
      | None -> []
      | Some v ->
          security_group_id_string_list_request_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.ip_address_type with
      | None -> []
      | Some v -> ip_address_type_to_query (List.append path [ "IpAddressType" ]) v);
      instance_connect_endpoint_id_to_query
        (List.append path [ "InstanceConnectEndpointId" ])
        x.instance_connect_endpoint_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_instance_capacity_reservation_attributes_request_to_query path
    (x : modify_instance_capacity_reservation_attributes_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      capacity_reservation_specification_to_query
        (List.append path [ "CapacityReservationSpecification" ])
        x.capacity_reservation_specification;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let modify_instance_attribute_value_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ebs_instance_block_device_specification_to_query path
    (x : ebs_instance_block_device_specification) =
  List.concat
    [
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
      (match x.volume_id with
      | None -> []
      | Some v -> volume_id_to_query (List.append path [ "VolumeId" ]) v);
    ]

let instance_block_device_mapping_specification_to_query path
    (x : instance_block_device_mapping_specification) =
  List.concat
    [
      (match x.no_device with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NoDevice" ]) v);
      (match x.virtual_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VirtualName" ]) v);
      (match x.ebs with
      | None -> []
      | Some v -> ebs_instance_block_device_specification_to_query (List.append path [ "Ebs" ]) v);
      (match x.device_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeviceName" ]) v);
    ]

let instance_block_device_mapping_specification_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    instance_block_device_mapping_specification_to_query path xs

let blob_attribute_value_to_query path (x : blob_attribute_value) =
  List.concat
    [ (match x.value with None -> [] | Some v -> blob_to_query (List.append path [ "Value" ]) v) ]

let modify_instance_attribute_request_to_query path (x : modify_instance_attribute_request) =
  List.concat
    [
      (match x.ena_support with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "EnaSupport" ]) v);
      (match x.sriov_net_support with
      | None -> []
      | Some v -> attribute_value_to_query (List.append path [ "SriovNetSupport" ]) v);
      (match x.ebs_optimized with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "EbsOptimized" ]) v);
      (match x.groups with
      | None -> []
      | Some v -> group_id_string_list_to_query (List.append path [ "GroupId" ]) v);
      (match x.instance_initiated_shutdown_behavior with
      | None -> []
      | Some v ->
          attribute_value_to_query (List.append path [ "InstanceInitiatedShutdownBehavior" ]) v);
      (match x.user_data with
      | None -> []
      | Some v -> blob_attribute_value_to_query (List.append path [ "UserData" ]) v);
      (match x.ramdisk with
      | None -> []
      | Some v -> attribute_value_to_query (List.append path [ "Ramdisk" ]) v);
      (match x.kernel with
      | None -> []
      | Some v -> attribute_value_to_query (List.append path [ "Kernel" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> attribute_value_to_query (List.append path [ "InstanceType" ]) v);
      (match x.disable_api_termination with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "DisableApiTermination" ]) v);
      (match x.block_device_mappings with
      | None -> []
      | Some v ->
          instance_block_device_mapping_specification_list_to_query
            (List.append path [ "BlockDeviceMapping" ])
            v);
      (match x.value with
      | None -> []
      | Some v -> modify_instance_attribute_value_to_query (List.append path [ "Value" ]) v);
      (match x.attribute with
      | None -> []
      | Some v -> instance_attribute_name_to_query (List.append path [ "Attribute" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.disable_api_stop with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "DisableApiStop" ]) v);
      (match x.enclave_options with
      | None -> []
      | Some v -> enclave_options_request_to_query (List.append path [ "EnclaveOptions" ]) v);
      (match x.source_dest_check with
      | None -> []
      | Some v -> attribute_boolean_value_to_query (List.append path [ "SourceDestCheck" ]) v);
    ]

let launch_permission_to_query path (x : launch_permission) =
  List.concat
    [
      (match x.group with
      | None -> []
      | Some v -> permission_group_to_query (List.append path [ "Group" ]) v);
      (match x.user_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UserId" ]) v);
      (match x.organizational_unit_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OrganizationalUnitArn" ]) v);
      (match x.organization_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OrganizationArn" ]) v);
    ]

let launch_permission_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query launch_permission_to_query path xs

let launch_permission_modifications_to_query path (x : launch_permission_modifications) =
  List.concat
    [
      (match x.remove with
      | None -> []
      | Some v -> launch_permission_list_to_query (List.append path [ "Remove" ]) v);
      (match x.add with
      | None -> []
      | Some v -> launch_permission_list_to_query (List.append path [ "Add" ]) v);
    ]

let modify_image_attribute_request_to_query path (x : modify_image_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.imds_support with
      | None -> []
      | Some v -> attribute_value_to_query (List.append path [ "ImdsSupport" ]) v);
      (match x.organizational_unit_arns with
      | None -> []
      | Some v ->
          organizational_unit_arn_string_list_to_query
            (List.append path [ "OrganizationalUnitArn" ])
            v);
      (match x.organization_arns with
      | None -> []
      | Some v -> organization_arn_string_list_to_query (List.append path [ "OrganizationArn" ]) v);
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
      (match x.user_ids with
      | None -> []
      | Some v -> user_id_string_list_to_query (List.append path [ "UserId" ]) v);
      (match x.user_groups with
      | None -> []
      | Some v -> user_group_string_list_to_query (List.append path [ "UserGroup" ]) v);
      (match x.product_codes with
      | None -> []
      | Some v -> product_code_string_list_to_query (List.append path [ "ProductCode" ]) v);
      (match x.operation_type with
      | None -> []
      | Some v -> operation_type_to_query (List.append path [ "OperationType" ]) v);
      (match x.launch_permission with
      | None -> []
      | Some v ->
          launch_permission_modifications_to_query (List.append path [ "LaunchPermission" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
      (match x.description with
      | None -> []
      | Some v -> attribute_value_to_query (List.append path [ "Description" ]) v);
      (match x.attribute with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Attribute" ]) v);
    ]

let modify_identity_id_format_request_to_query path (x : modify_identity_id_format_request) =
  List.concat
    [
      string__to_query (List.append path [ "PrincipalArn" ]) x.principal_arn;
      boolean__to_query (List.append path [ "UseLongIds" ]) x.use_long_ids;
      string__to_query (List.append path [ "Resource" ]) x.resource;
    ]

let modify_id_format_request_to_query path (x : modify_id_format_request) =
  List.concat
    [
      boolean__to_query (List.append path [ "UseLongIds" ]) x.use_long_ids;
      string__to_query (List.append path [ "Resource" ]) x.resource;
    ]

let host_recovery_to_query path (x : host_recovery) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Off -> "off" | On -> "on" | Unknown_value v -> v)

let host_maintenance_to_query path (x : host_maintenance) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Off -> "off" | On -> "on" | Unknown_value v -> v)

let auto_placement_to_query path (x : auto_placement) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Off -> "off" | On -> "on" | Unknown_value v -> v)

let modify_hosts_request_to_query path (x : modify_hosts_request) =
  List.concat
    [
      (match x.auto_placement with
      | None -> []
      | Some v -> auto_placement_to_query (List.append path [ "AutoPlacement" ]) v);
      request_host_id_list_to_query (List.append path [ "HostId" ]) x.host_ids;
      (match x.host_maintenance with
      | None -> []
      | Some v -> host_maintenance_to_query (List.append path [ "HostMaintenance" ]) v);
      (match x.instance_family with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InstanceFamily" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InstanceType" ]) v);
      (match x.host_recovery with
      | None -> []
      | Some v -> host_recovery_to_query (List.append path [ "HostRecovery" ]) v);
    ]

let fpga_image_attribute_name_to_query path (x : fpga_image_attribute_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | ProductCodes -> "productCodes"
    | LoadPermission -> "loadPermission"
    | Name -> "name"
    | Description -> "description"
    | Unknown_value v -> v)

let load_permission_request_to_query path (x : load_permission_request) =
  List.concat
    [
      (match x.user_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UserId" ]) v);
      (match x.group with
      | None -> []
      | Some v -> permission_group_to_query (List.append path [ "Group" ]) v);
    ]

let load_permission_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query load_permission_request_to_query
    path xs

let load_permission_modifications_to_query path (x : load_permission_modifications) =
  List.concat
    [
      (match x.remove with
      | None -> []
      | Some v -> load_permission_list_request_to_query (List.append path [ "Remove" ]) v);
      (match x.add with
      | None -> []
      | Some v -> load_permission_list_request_to_query (List.append path [ "Add" ]) v);
    ]

let modify_fpga_image_attribute_request_to_query path (x : modify_fpga_image_attribute_request) =
  List.concat
    [
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.load_permission with
      | None -> []
      | Some v -> load_permission_modifications_to_query (List.append path [ "LoadPermission" ]) v);
      (match x.product_codes with
      | None -> []
      | Some v -> product_code_string_list_to_query (List.append path [ "ProductCode" ]) v);
      (match x.user_groups with
      | None -> []
      | Some v -> user_group_string_list_to_query (List.append path [ "UserGroup" ]) v);
      (match x.user_ids with
      | None -> []
      | Some v -> user_id_string_list_to_query (List.append path [ "UserId" ]) v);
      (match x.operation_type with
      | None -> []
      | Some v -> operation_type_to_query (List.append path [ "OperationType" ]) v);
      (match x.attribute with
      | None -> []
      | Some v -> fpga_image_attribute_name_to_query (List.append path [ "Attribute" ]) v);
      fpga_image_id_to_query (List.append path [ "FpgaImageId" ]) x.fpga_image_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let fleet_excess_capacity_termination_policy_to_query path
    (x : fleet_excess_capacity_termination_policy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | TERMINATION -> "termination"
    | NO_TERMINATION -> "no-termination"
    | Unknown_value v -> v)

let fleet_launch_template_specification_request_to_query path
    (x : fleet_launch_template_specification_request) =
  List.concat
    [
      (match x.version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Version" ]) v);
      (match x.launch_template_name with
      | None -> []
      | Some v -> launch_template_name_to_query (List.append path [ "LaunchTemplateName" ]) v);
      (match x.launch_template_id with
      | None -> []
      | Some v -> launch_template_id_to_query (List.append path [ "LaunchTemplateId" ]) v);
    ]

let fleet_ebs_block_device_request_to_query path (x : fleet_ebs_block_device_request) =
  List.concat
    [
      (match x.volume_type with
      | None -> []
      | Some v -> volume_type_to_query (List.append path [ "VolumeType" ]) v);
      (match x.volume_size with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VolumeSize" ]) v);
      (match x.snapshot_id with
      | None -> []
      | Some v -> snapshot_id_to_query (List.append path [ "SnapshotId" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> kms_key_id_to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.throughput with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Throughput" ]) v);
      (match x.iops with None -> [] | Some v -> integer_to_query (List.append path [ "Iops" ]) v);
      (match x.delete_on_termination with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteOnTermination" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Encrypted" ]) v);
    ]

let fleet_block_device_mapping_request_to_query path (x : fleet_block_device_mapping_request) =
  List.concat
    [
      (match x.no_device with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NoDevice" ]) v);
      (match x.ebs with
      | None -> []
      | Some v -> fleet_ebs_block_device_request_to_query (List.append path [ "Ebs" ]) v);
      (match x.virtual_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VirtualName" ]) v);
      (match x.device_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeviceName" ]) v);
    ]

let fleet_block_device_mapping_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    fleet_block_device_mapping_request_to_query path xs

let fleet_launch_template_overrides_request_to_query path
    (x : fleet_launch_template_overrides_request) =
  List.concat
    [
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.image_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ImageId" ]) v);
      (match x.instance_requirements with
      | None -> []
      | Some v ->
          instance_requirements_request_to_query (List.append path [ "InstanceRequirements" ]) v);
      (match x.block_device_mappings with
      | None -> []
      | Some v ->
          fleet_block_device_mapping_request_list_to_query
            (List.append path [ "BlockDeviceMapping" ])
            v);
      (match x.placement with
      | None -> []
      | Some v -> placement_to_query (List.append path [ "Placement" ]) v);
      (match x.priority with
      | None -> []
      | Some v -> double_to_query (List.append path [ "Priority" ]) v);
      (match x.weighted_capacity with
      | None -> []
      | Some v -> double_to_query (List.append path [ "WeightedCapacity" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> availability_zone_name_to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.max_price with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MaxPrice" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> instance_type_to_query (List.append path [ "InstanceType" ]) v);
    ]

let fleet_launch_template_overrides_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    fleet_launch_template_overrides_request_to_query path xs

let fleet_launch_template_config_request_to_query path (x : fleet_launch_template_config_request) =
  List.concat
    [
      (match x.overrides with
      | None -> []
      | Some v ->
          fleet_launch_template_overrides_list_request_to_query (List.append path [ "Overrides" ]) v);
      (match x.launch_template_specification with
      | None -> []
      | Some v ->
          fleet_launch_template_specification_request_to_query
            (List.append path [ "LaunchTemplateSpecification" ])
            v);
    ]

let fleet_launch_template_config_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    fleet_launch_template_config_request_to_query path xs

let fleet_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let modify_fleet_request_to_query path (x : modify_fleet_request) =
  List.concat
    [
      (match x.context with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Context" ]) v);
      (match x.target_capacity_specification with
      | None -> []
      | Some v ->
          target_capacity_specification_request_to_query
            (List.append path [ "TargetCapacitySpecification" ])
            v);
      fleet_id_to_query (List.append path [ "FleetId" ]) x.fleet_id;
      (match x.launch_template_configs with
      | None -> []
      | Some v ->
          fleet_launch_template_config_list_request_to_query
            (List.append path [ "LaunchTemplateConfig" ])
            v);
      (match x.excess_capacity_termination_policy with
      | None -> []
      | Some v ->
          fleet_excess_capacity_termination_policy_to_query
            (List.append path [ "ExcessCapacityTerminationPolicy" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let modify_ebs_default_kms_key_id_request_to_query path (x : modify_ebs_default_kms_key_id_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      kms_key_id_to_query (List.append path [ "KmsKeyId" ]) x.kms_key_id;
    ]

let modify_default_credit_specification_request_to_query path
    (x : modify_default_credit_specification_request) =
  List.concat
    [
      string__to_query (List.append path [ "CpuCredits" ]) x.cpu_credits;
      unlimited_supported_instance_family_to_query
        (List.append path [ "InstanceFamily" ])
        x.instance_family;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let connection_log_options_to_query path (x : connection_log_options) =
  List.concat
    [
      (match x.cloudwatch_log_stream with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CloudwatchLogStream" ]) v);
      (match x.cloudwatch_log_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CloudwatchLogGroup" ]) v);
      (match x.enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Enabled" ]) v);
    ]

let dns_servers_options_modify_structure_to_query path (x : dns_servers_options_modify_structure) =
  List.concat
    [
      (match x.enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Enabled" ]) v);
      (match x.custom_dns_servers with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "CustomDnsServers" ]) v);
    ]

let client_vpn_security_group_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_id_to_query path xs

let client_connect_options_to_query path (x : client_connect_options) =
  List.concat
    [
      (match x.lambda_function_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LambdaFunctionArn" ]) v);
      (match x.enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Enabled" ]) v);
    ]

let client_login_banner_options_to_query path (x : client_login_banner_options) =
  List.concat
    [
      (match x.banner_text with
      | None -> []
      | Some v -> string__to_query (List.append path [ "BannerText" ]) v);
      (match x.enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Enabled" ]) v);
    ]

let client_route_enforcement_options_to_query path (x : client_route_enforcement_options) =
  List.concat
    [
      (match x.enforced with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Enforced" ]) v);
    ]

let modify_client_vpn_endpoint_request_to_query path (x : modify_client_vpn_endpoint_request) =
  List.concat
    [
      (match x.transit_gateway_configuration with
      | None -> []
      | Some v ->
          transit_gateway_configuration_input_structure_to_query
            (List.append path [ "TransitGatewayConfiguration" ])
            v);
      (match x.disconnect_on_session_timeout with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DisconnectOnSessionTimeout" ]) v);
      (match x.client_route_enforcement_options with
      | None -> []
      | Some v ->
          client_route_enforcement_options_to_query
            (List.append path [ "ClientRouteEnforcementOptions" ])
            v);
      (match x.client_login_banner_options with
      | None -> []
      | Some v ->
          client_login_banner_options_to_query (List.append path [ "ClientLoginBannerOptions" ]) v);
      (match x.session_timeout_hours with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SessionTimeoutHours" ]) v);
      (match x.client_connect_options with
      | None -> []
      | Some v -> client_connect_options_to_query (List.append path [ "ClientConnectOptions" ]) v);
      (match x.self_service_portal with
      | None -> []
      | Some v -> self_service_portal_to_query (List.append path [ "SelfServicePortal" ]) v);
      (match x.vpc_id with
      | None -> []
      | Some v -> vpc_id_to_query (List.append path [ "VpcId" ]) v);
      (match x.security_group_ids with
      | None -> []
      | Some v ->
          client_vpn_security_group_id_set_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.split_tunnel with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SplitTunnel" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.vpn_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VpnPort" ]) v);
      (match x.dns_servers with
      | None -> []
      | Some v ->
          dns_servers_options_modify_structure_to_query (List.append path [ "DnsServers" ]) v);
      (match x.connection_log_options with
      | None -> []
      | Some v -> connection_log_options_to_query (List.append path [ "ConnectionLogOptions" ]) v);
      (match x.server_certificate_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ServerCertificateArn" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let modify_capacity_reservation_request_to_query path (x : modify_capacity_reservation_request) =
  List.concat
    [
      (match x.instance_match_criteria with
      | None -> []
      | Some v -> instance_match_criteria_to_query (List.append path [ "InstanceMatchCriteria" ]) v);
      (match x.additional_info with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AdditionalInfo" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.accept with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Accept" ]) v);
      (match x.end_date_type with
      | None -> []
      | Some v -> end_date_type_to_query (List.append path [ "EndDateType" ]) v);
      (match x.end_date with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "EndDate" ]) v);
      (match x.instance_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "InstanceCount" ]) v);
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
    ]

let capacity_reservation_fleet_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let modify_capacity_reservation_fleet_request_to_query path
    (x : modify_capacity_reservation_fleet_request) =
  List.concat
    [
      (match x.remove_end_date with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "RemoveEndDate" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.end_date with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "EndDate" ]) v);
      (match x.total_target_capacity with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "TotalTargetCapacity" ]) v);
      capacity_reservation_fleet_id_to_query
        (List.append path [ "CapacityReservationFleetId" ])
        x.capacity_reservation_fleet_id;
    ]

let modify_availability_zone_opt_in_status_to_query path
    (x : modify_availability_zone_opt_in_status) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Not_opted_in -> "not-opted-in" | Opted_in -> "opted-in" | Unknown_value v -> v)

let modify_availability_zone_group_request_to_query path
    (x : modify_availability_zone_group_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      modify_availability_zone_opt_in_status_to_query
        (List.append path [ "OptInStatus" ])
        x.opt_in_status;
      string__to_query (List.append path [ "GroupName" ]) x.group_name;
    ]

let modify_address_attribute_request_to_query path (x : modify_address_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.domain_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainName" ]) v);
      allocation_id_to_query (List.append path [ "AllocationId" ]) x.allocation_id;
    ]

let account_vpc_encryption_control_mode_to_query path (x : account_vpc_encryption_control_mode) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Attempt_enforce -> "attempt-enforce"
    | Attempt_monitor -> "attempt-monitor"
    | Unmanaged -> "unmanaged"
    | Unknown_value v -> v)

let modify_account_vpc_encryption_control_request_to_query path
    (x : modify_account_vpc_encryption_control_request) =
  List.concat
    [
      (match x.elastic_file_system with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "ElasticFileSystem" ])
            v);
      (match x.vpc_lattice with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "VpcLattice" ])
            v);
      (match x.lambda with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query (List.append path [ "Lambda" ]) v);
      (match x.vpc_peering with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "VpcPeering" ])
            v);
      (match x.virtual_private_gateway with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "VirtualPrivateGateway" ])
            v);
      (match x.nat_gateway with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "NatGateway" ])
            v);
      (match x.egress_only_internet_gateway with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "EgressOnlyInternetGateway" ])
            v);
      (match x.internet_gateway with
      | None -> []
      | Some v ->
          vpc_encryption_control_exclusion_state_input_to_query
            (List.append path [ "InternetGateway" ])
            v);
      (match x.mode with
      | None -> []
      | Some v -> account_vpc_encryption_control_mode_to_query (List.append path [ "Mode" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let metric_to_query path (x : metric) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | SPOT_INTERRUPTION_RATE_VCPU -> "spot-interruption-rate-vcpu"
    | SPOT_INTERRUPTION_RATE_INST -> "spot-interruption-rate-inst"
    | SPOT_TOTAL_COUNT_VCPU -> "spot-total-count-vcpu"
    | SPOT_TOTAL_COUNT_INST -> "spot-total-count-inst"
    | SPOT_TOTAL_INTERRUPTIONS_VCPU -> "spot-total-interruptions-vcpu"
    | SPOT_TOTAL_INTERRUPTIONS_INST -> "spot-total-interruptions-inst"
    | SPOT_MIN_RUN_TIME_BEFORE_INTERRUPTION_INST -> "spot-min-run-time-before-interruption-inst"
    | SPOT_MAX_RUN_TIME_BEFORE_INTERRUPTION_INST -> "spot-max-run-time-before-interruption-inst"
    | SPOT_AVG_RUN_TIME_BEFORE_INTERRUPTION_INST -> "spot-avg-run-time-before-interruption-inst"
    | SPOT_TOTAL_ESTIMATED_COST -> "spot-total-estimated-cost"
    | SPOT_TOTAL_USAGE_HRS_INST -> "spot-total-usage-hrs-inst"
    | SPOT_TOTAL_USAGE_HRS_VCPU -> "spot-total-usage-hrs-vcpu"
    | UNRESERVED_TOTAL_ESTIMATED_COST -> "unreserved-total-estimated-cost"
    | UNRESERVED_TOTAL_USAGE_HRS_INST -> "unreserved-total-usage-hrs-inst"
    | UNRESERVED_TOTAL_USAGE_HRS_VCPU -> "unreserved-total-usage-hrs-vcpu"
    | RESERVED_TOTAL_ESTIMATED_COST -> "reserved-total-estimated-cost"
    | RESERVED_TOTAL_USAGE_HRS_INST -> "reserved-total-usage-hrs-inst"
    | RESERVED_TOTAL_USAGE_HRS_VCPU -> "reserved-total-usage-hrs-vcpu"
    | RESERVATION_MIN_COMMITTED_SIZE_INST -> "reservation-min-committed-size-inst"
    | RESERVATION_MIN_COMMITTED_SIZE_VCPU -> "reservation-min-committed-size-vcpu"
    | RESERVATION_MAX_COMMITTED_SIZE_INST -> "reservation-max-committed-size-inst"
    | RESERVATION_MAX_COMMITTED_SIZE_VCPU -> "reservation-max-committed-size-vcpu"
    | RESERVATION_AVG_COMMITTED_SIZE_INST -> "reservation-avg-committed-size-inst"
    | RESERVATION_AVG_COMMITTED_SIZE_VCPU -> "reservation-avg-committed-size-vcpu"
    | RESERVATION_MAX_FUTURE_SIZE_INST -> "reservation-max-future-size-inst"
    | RESERVATION_MAX_FUTURE_SIZE_VCPU -> "reservation-max-future-size-vcpu"
    | RESERVATION_MIN_FUTURE_SIZE_INST -> "reservation-min-future-size-inst"
    | RESERVATION_MIN_FUTURE_SIZE_VCPU -> "reservation-min-future-size-vcpu"
    | RESERVATION_AVG_FUTURE_SIZE_INST -> "reservation-avg-future-size-inst"
    | RESERVATION_AVG_FUTURE_SIZE_VCPU -> "reservation-avg-future-size-vcpu"
    | RESERVATION_TOTAL_ESTIMATED_COST -> "reservation-total-estimated-cost"
    | RESERVATION_TOTAL_COUNT -> "reservation-total-count"
    | RESERVATION_AVG_UTILIZATION_INST -> "reservation-avg-utilization-inst"
    | RESERVATION_AVG_UTILIZATION_VCPU -> "reservation-avg-utilization-vcpu"
    | RESERVATION_MIN_UTILIZATION -> "reservation-min-utilization"
    | RESERVATION_MAX_UTILIZATION -> "reservation-max-utilization"
    | RESERVATION_MIN_UNUSED_SIZE_INST -> "reservation-min-unused-size-inst"
    | RESERVATION_MIN_UNUSED_SIZE_VCPU -> "reservation-min-unused-size-vcpu"
    | RESERVATION_MAX_UNUSED_SIZE_INST -> "reservation-max-unused-size-inst"
    | RESERVATION_MAX_UNUSED_SIZE_VCPU -> "reservation-max-unused-size-vcpu"
    | RESERVATION_UNUSED_TOTAL_ESTIMATED_COST -> "reservation-unused-total-estimated-cost"
    | RESERVATION_UNUSED_TOTAL_CAPACITY_HRS_INST -> "reservation-unused-total-capacity-hrs-inst"
    | RESERVATION_UNUSED_TOTAL_CAPACITY_HRS_VCPU -> "reservation-unused-total-capacity-hrs-vcpu"
    | RESERVATION_MIN_SIZE_INST -> "reservation-min-size-inst"
    | RESERVATION_MIN_SIZE_VCPU -> "reservation-min-size-vcpu"
    | RESERVATION_MAX_SIZE_INST -> "reservation-max-size-inst"
    | RESERVATION_MAX_SIZE_VCPU -> "reservation-max-size-vcpu"
    | RESERVATION_TOTAL_CAPACITY_HRS_INST -> "reservation-total-capacity-hrs-inst"
    | RESERVATION_TOTAL_CAPACITY_HRS_VCPU -> "reservation-total-capacity-hrs-vcpu"
    | Unknown_value v -> v)

let metric_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query metric_to_query path xs

let max_results_param_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v
let max_results2_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let mac_system_integrity_protection_setting_status_to_query path
    (x : mac_system_integrity_protection_setting_status) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disabled -> "disabled" | Enabled -> "enabled" | Unknown_value v -> v)

let mac_system_integrity_protection_configuration_request_to_query path
    (x : mac_system_integrity_protection_configuration_request) =
  List.concat
    [
      (match x.nvram_protections with
      | None -> []
      | Some v ->
          mac_system_integrity_protection_setting_status_to_query
            (List.append path [ "NvramProtections" ])
            v);
      (match x.kext_signing with
      | None -> []
      | Some v ->
          mac_system_integrity_protection_setting_status_to_query
            (List.append path [ "KextSigning" ])
            v);
      (match x.filesystem_protections with
      | None -> []
      | Some v ->
          mac_system_integrity_protection_setting_status_to_query
            (List.append path [ "FilesystemProtections" ])
            v);
      (match x.d_trace_restrictions with
      | None -> []
      | Some v ->
          mac_system_integrity_protection_setting_status_to_query
            (List.append path [ "DTraceRestrictions" ])
            v);
      (match x.debugging_restrictions with
      | None -> []
      | Some v ->
          mac_system_integrity_protection_setting_status_to_query
            (List.append path [ "DebuggingRestrictions" ])
            v);
      (match x.base_system with
      | None -> []
      | Some v ->
          mac_system_integrity_protection_setting_status_to_query
            (List.append path [ "BaseSystem" ])
            v);
      (match x.apple_internal with
      | None -> []
      | Some v ->
          mac_system_integrity_protection_setting_status_to_query
            (List.append path [ "AppleInternal" ])
            v);
    ]

let mac_modification_task_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let mac_modification_task_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query mac_modification_task_id_to_query
    path xs

let log_destination_type_to_query path (x : log_destination_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Kinesis_data_firehose -> "kinesis-data-firehose"
    | S3 -> "s3"
    | Cloud_watch_logs -> "cloud-watch-logs"
    | Unknown_value v -> v)

let lock_mode_to_query path (x : lock_mode) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Governance -> "governance" | Compliance -> "compliance" | Unknown_value v -> v)

let cool_off_period_request_hours_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let lock_snapshot_request_to_query path (x : lock_snapshot_request) =
  List.concat
    [
      (match x.expiration_date with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "ExpirationDate" ]) v);
      (match x.lock_duration with
      | None -> []
      | Some v -> retention_period_request_days_to_query (List.append path [ "LockDuration" ]) v);
      (match x.cool_off_period with
      | None -> []
      | Some v -> cool_off_period_request_hours_to_query (List.append path [ "CoolOffPeriod" ]) v);
      lock_mode_to_query (List.append path [ "LockMode" ]) x.lock_mode;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      snapshot_id_to_query (List.append path [ "SnapshotId" ]) x.snapshot_id;
    ]

let location_type_to_query path (x : location_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Outpost -> "outpost"
    | Availability_zone_id -> "availability-zone-id"
    | Availability_zone -> "availability-zone"
    | Region -> "region"
    | Unknown_value v -> v)

let local_gateway_virtual_interface_group_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    local_gateway_virtual_interface_group_id_to_query path xs

let local_gateway_route_table_vpc_association_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let local_gateway_route_table_vpc_association_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    local_gateway_route_table_vpc_association_id_to_query path xs

let local_gateway_route_table_virtual_interface_group_association_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let local_gateway_route_table_virtual_interface_group_association_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    local_gateway_route_table_virtual_interface_group_association_id_to_query path xs

let local_gateway_route_table_mode_to_query path (x : local_gateway_route_table_mode) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Coip -> "coip"
    | Direct_vpc_routing -> "direct-vpc-routing"
    | Unknown_value v -> v)

let local_gateway_route_table_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    local_gateway_routetable_id_to_query path xs

let local_gateway_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let local_gateway_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query local_gateway_id_to_query path xs

let load_balancer_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let list_volumes_in_recycle_bin_request_to_query path (x : list_volumes_in_recycle_bin_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.volume_ids with
      | None -> []
      | Some v -> volume_id_string_list_to_query (List.append path [ "VolumeId" ]) v);
    ]

let list_snapshots_in_recycle_bin_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let list_snapshots_in_recycle_bin_request_to_query path (x : list_snapshots_in_recycle_bin_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.snapshot_ids with
      | None -> []
      | Some v -> snapshot_id_string_list_to_query (List.append path [ "SnapshotId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          list_snapshots_in_recycle_bin_max_results_to_query (List.append path [ "MaxResults" ]) v);
    ]

let image_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query image_id_to_query path xs

let list_images_in_recycle_bin_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let list_images_in_recycle_bin_request_to_query path (x : list_images_in_recycle_bin_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          list_images_in_recycle_bin_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.image_ids with
      | None -> []
      | Some v -> image_id_string_list_to_query (List.append path [ "ImageId" ]) v);
    ]

let launch_template_name_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query launch_template_name_to_query path
    xs

let launch_template_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query launch_template_id_to_query path xs

let key_type_to_query path (x : key_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Ed25519 -> "ed25519" | Rsa -> "rsa" | Unknown_value v -> v)

let key_pair_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let key_pair_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query key_pair_id_to_query path xs

let key_name_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query key_pair_name_to_query path xs

let key_format_to_query path (x : key_format) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Ppk -> "ppk" | Pem -> "pem" | Unknown_value v -> v)

let ipv6_pool_max_results_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v
let ipv6_pool_ec2_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ipv6_pool_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query ipv6_pool_ec2_id_to_query path xs

let ipv4_pool_coip_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let ipam_prefix_list_resolver_version_number_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query long_to_query path xs

let ipam_pool_source_resource_request_to_query path (x : ipam_pool_source_resource_request) =
  List.concat
    [
      (match x.resource_owner with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceOwner" ]) v);
      (match x.resource_region with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceRegion" ]) v);
      (match x.resource_type with
      | None -> []
      | Some v -> ipam_pool_source_resource_type_to_query (List.append path [ "ResourceType" ]) v);
      (match x.resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceId" ]) v);
    ]

let ipam_pool_allocation_disallowed_cidrs_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let ipam_pool_allocation_allowed_cidrs_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let ipam_max_results_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let ipam_address_history_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let internet_gateway_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let internet_gateway_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query internet_gateway_id_to_query path
    xs

let athena_integration_to_query path (x : athena_integration) =
  List.concat
    [
      (match x.partition_end_date with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "PartitionEndDate" ]) v);
      (match x.partition_start_date with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "PartitionStartDate" ]) v);
      partition_load_frequency_to_query
        (List.append path [ "PartitionLoadFrequency" ])
        x.partition_load_frequency;
      string__to_query
        (List.append path [ "IntegrationResultS3DestinationArn" ])
        x.integration_result_s3_destination_arn;
    ]

let athena_integrations_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query athena_integration_to_query path xs

let integrate_services_to_query path (x : integrate_services) =
  List.concat
    [
      (match x.athena_integrations with
      | None -> []
      | Some v -> athena_integrations_set_to_query (List.append path [ "AthenaIntegration" ]) v);
    ]

let instance_types_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let instance_type_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query instance_type_to_query path xs

let instance_id_with_volume_resolver_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let instance_specification_to_query path (x : instance_specification) =
  List.concat
    [
      (match x.exclude_data_volume_ids with
      | None -> []
      | Some v -> volume_id_string_list_to_query (List.append path [ "ExcludeDataVolumeId" ]) v);
      (match x.exclude_boot_volume with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ExcludeBootVolume" ]) v);
      instance_id_with_volume_resolver_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let architecture_type_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query architecture_type_to_query path xs

let instance_requirements_with_metadata_request_to_query path
    (x : instance_requirements_with_metadata_request) =
  List.concat
    [
      (match x.instance_requirements with
      | None -> []
      | Some v ->
          instance_requirements_request_to_query (List.append path [ "InstanceRequirements" ]) v);
      (match x.virtualization_types with
      | None -> []
      | Some v -> virtualization_type_set_to_query (List.append path [ "VirtualizationType" ]) v);
      (match x.architecture_types with
      | None -> []
      | Some v -> architecture_type_set_to_query (List.append path [ "ArchitectureType" ]) v);
    ]

let instance_id_update_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query instance_id_to_query path xs

let instance_id_for_resolver_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let export_environment_to_query path (x : export_environment) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Microsoft -> "microsoft"
    | Vmware -> "vmware"
    | Citrix -> "citrix"
    | Unknown_value v -> v)

let instance_event_window_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query instance_event_window_id_to_query
    path xs

let instance_event_window_disassociation_request_to_query path
    (x : instance_event_window_disassociation_request) =
  List.concat
    [
      (match x.dedicated_host_ids with
      | None -> []
      | Some v -> dedicated_host_id_list_to_query (List.append path [ "DedicatedHostId" ]) v);
      (match x.instance_tags with
      | None -> []
      | Some v -> tag_list_to_query (List.append path [ "InstanceTag" ]) v);
      (match x.instance_ids with
      | None -> []
      | Some v -> instance_id_list_to_query (List.append path [ "InstanceId" ]) v);
    ]

let instance_event_window_association_request_to_query path
    (x : instance_event_window_association_request) =
  List.concat
    [
      (match x.dedicated_host_ids with
      | None -> []
      | Some v -> dedicated_host_id_list_to_query (List.append path [ "DedicatedHostId" ]) v);
      (match x.instance_tags with
      | None -> []
      | Some v -> tag_list_to_query (List.append path [ "InstanceTag" ]) v);
      (match x.instance_ids with
      | None -> []
      | Some v -> instance_id_list_to_query (List.append path [ "InstanceId" ]) v);
    ]

let instance_connect_endpoint_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let include_unsupported_in_region_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.bool_field path v

let disk_image_format_to_query path (x : disk_image_format) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with VHD -> "VHD" | RAW -> "RAW" | VMDK -> "VMDK" | Unknown_value v -> v)

let import_manifest_url_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let disk_image_detail_to_query path (x : disk_image_detail) =
  List.concat
    [
      import_manifest_url_to_query (List.append path [ "ImportManifestUrl" ]) x.import_manifest_url;
      long_to_query (List.append path [ "Bytes" ]) x.bytes;
      disk_image_format_to_query (List.append path [ "Format" ]) x.format;
    ]

let import_volume_request_to_query path (x : import_volume_request) =
  List.concat
    [
      volume_detail_to_query (List.append path [ "Volume" ]) x.volume;
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      disk_image_detail_to_query (List.append path [ "Image" ]) x.image;
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
    ]

let import_image_task_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let import_task_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query import_image_task_id_to_query path
    xs

let import_task_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let import_snapshot_task_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let import_snapshot_task_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query import_snapshot_task_id_to_query
    path xs

let client_data_to_query path (x : client_data) =
  List.concat
    [
      (match x.upload_start with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "UploadStart" ]) v);
      (match x.upload_size with
      | None -> []
      | Some v -> double_to_query (List.append path [ "UploadSize" ]) v);
      (match x.upload_end with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "UploadEnd" ]) v);
      (match x.comment with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Comment" ]) v);
    ]

let import_snapshot_request_to_query path (x : import_snapshot_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RoleName" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> kms_key_id_to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Encrypted" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.disk_container with
      | None -> []
      | Some v -> snapshot_disk_container_to_query (List.append path [ "DiskContainer" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.client_data with
      | None -> []
      | Some v -> client_data_to_query (List.append path [ "ClientData" ]) v);
    ]

let import_key_pair_request_to_query path (x : import_key_pair_request) =
  List.concat
    [
      blob_to_query (List.append path [ "PublicKeyMaterial" ]) x.public_key_material;
      string__to_query (List.append path [ "KeyName" ]) x.key_name;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
    ]

let import_instance_launch_specification_to_query path (x : import_instance_launch_specification) =
  List.concat
    [
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
      (match x.instance_initiated_shutdown_behavior with
      | None -> []
      | Some v ->
          shutdown_behavior_to_query (List.append path [ "InstanceInitiatedShutdownBehavior" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.monitoring with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Monitoring" ]) v);
      (match x.placement with
      | None -> []
      | Some v -> placement_to_query (List.append path [ "Placement" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> instance_type_to_query (List.append path [ "InstanceType" ]) v);
      (match x.user_data with
      | None -> []
      | Some v -> user_data_to_query (List.append path [ "UserData" ]) v);
      (match x.additional_info with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AdditionalInfo" ]) v);
      (match x.group_ids with
      | None -> []
      | Some v -> security_group_id_string_list_to_query (List.append path [ "GroupId" ]) v);
      (match x.group_names with
      | None -> []
      | Some v -> security_group_string_list_to_query (List.append path [ "GroupName" ]) v);
      (match x.architecture with
      | None -> []
      | Some v -> architecture_values_to_query (List.append path [ "Architecture" ]) v);
    ]

let disk_image_to_query path (x : disk_image) =
  List.concat
    [
      (match x.volume with
      | None -> []
      | Some v -> volume_detail_to_query (List.append path [ "Volume" ]) v);
      (match x.image with
      | None -> []
      | Some v -> disk_image_detail_to_query (List.append path [ "Image" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let disk_image_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query disk_image_to_query path xs

let import_instance_request_to_query path (x : import_instance_request) =
  List.concat
    [
      platform_values_to_query (List.append path [ "Platform" ]) x.platform;
      (match x.disk_images with
      | None -> []
      | Some v -> disk_image_list_to_query (List.append path [ "DiskImage" ]) v);
      (match x.launch_specification with
      | None -> []
      | Some v ->
          import_instance_launch_specification_to_query
            (List.append path [ "LaunchSpecification" ])
            v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let image_disk_container_to_query path (x : image_disk_container) =
  List.concat
    [
      (match x.user_bucket with
      | None -> []
      | Some v -> user_bucket_to_query (List.append path [ "UserBucket" ]) v);
      (match x.url with
      | None -> []
      | Some v -> sensitive_url_to_query (List.append path [ "Url" ]) v);
      (match x.snapshot_id with
      | None -> []
      | Some v -> snapshot_id_to_query (List.append path [ "SnapshotId" ]) v);
      (match x.format with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Format" ]) v);
      (match x.device_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeviceName" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let image_disk_container_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query image_disk_container_to_query path
    xs

let import_image_license_configuration_request_to_query path
    (x : import_image_license_configuration_request) =
  List.concat
    [
      (match x.license_configuration_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LicenseConfigurationArn" ]) v);
    ]

let import_image_license_specification_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    import_image_license_configuration_request_to_query path xs

let import_image_request_to_query path (x : import_image_request) =
  List.concat
    [
      (match x.boot_mode with
      | None -> []
      | Some v -> boot_mode_values_to_query (List.append path [ "BootMode" ]) v);
      (match x.usage_operation with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UsageOperation" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.license_specifications with
      | None -> []
      | Some v ->
          import_image_license_specification_list_request_to_query
            (List.append path [ "LicenseSpecifications" ])
            v);
      (match x.role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RoleName" ]) v);
      (match x.platform with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Platform" ]) v);
      (match x.license_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LicenseType" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> kms_key_id_to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.hypervisor with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Hypervisor" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Encrypted" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.disk_containers with
      | None -> []
      | Some v -> image_disk_container_list_to_query (List.append path [ "DiskContainer" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.client_data with
      | None -> []
      | Some v -> client_data_to_query (List.append path [ "ClientData" ]) v);
      (match x.architecture with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Architecture" ]) v);
    ]

let import_client_vpn_client_certificate_revocation_list_request_to_query path
    (x : import_client_vpn_client_certificate_revocation_list_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query
        (List.append path [ "CertificateRevocationList" ])
        x.certificate_revocation_list;
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let image_watermark_name_request_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let image_usage_resource_type_name_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let image_usage_resource_type_option_value_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let image_usage_resource_type_option_values_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    image_usage_resource_type_option_value_to_query path xs

let image_usage_resource_type_option_request_to_query path
    (x : image_usage_resource_type_option_request) =
  List.concat
    [
      (match x.option_values with
      | None -> []
      | Some v ->
          image_usage_resource_type_option_values_list_to_query
            (List.append path [ "OptionValue" ])
            v);
      (match x.option_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionName" ]) v);
    ]

let image_usage_resource_type_option_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    image_usage_resource_type_option_request_to_query path xs

let image_usage_resource_type_request_to_query path (x : image_usage_resource_type_request) =
  List.concat
    [
      (match x.resource_type_options with
      | None -> []
      | Some v ->
          image_usage_resource_type_option_request_list_to_query
            (List.append path [ "ResourceTypeOption" ])
            v);
      (match x.resource_type with
      | None -> []
      | Some v -> image_usage_resource_type_name_to_query (List.append path [ "ResourceType" ]) v);
    ]

let image_usage_resource_type_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    image_usage_resource_type_request_to_query path xs

let image_usage_report_user_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let image_usage_report_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let image_usage_report_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query image_usage_report_id_to_query path
    xs

let image_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query image_id_to_query path xs

let image_block_public_access_enabled_state_to_query path
    (x : image_block_public_access_enabled_state) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Block_new_sharing -> "block-new-sharing" | Unknown_value v -> v)

let image_attribute_name_to_query path (x : image_attribute_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | DeregistrationProtection -> "deregistrationProtection"
    | ImdsSupport -> "imdsSupport"
    | LastLaunchedTime -> "lastLaunchedTime"
    | UefiData -> "uefiData"
    | TpmSupport -> "tpmSupport"
    | BootMode -> "bootMode"
    | SriovNetSupport -> "sriovNetSupport"
    | BlockDeviceMapping -> "blockDeviceMapping"
    | ProductCodes -> "productCodes"
    | LaunchPermission -> "launchPermission"
    | Ramdisk -> "ramdisk"
    | Kernel -> "kernel"
    | Description -> "description"
    | Unknown_value v -> v)

let host_reservation_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query host_reservation_id_to_query path
    xs

let asset_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let amd_sev_snp_to_query path (x : amd_sev_snp) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Disabled -> "disabled" | Enabled -> "enabled" | Unknown_value v -> v)

let host_cpu_options_request_to_query path (x : host_cpu_options_request) =
  List.concat
    [
      (match x.amd_sev_snp with
      | None -> []
      | Some v -> amd_sev_snp_to_query (List.append path [ "AmdSevSnp" ]) v);
    ]

let event_type_to_query path (x : event_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | INFORMATION -> "information"
    | ERROR -> "error"
    | BATCH_CHANGE -> "fleetRequestChange"
    | INSTANCE_CHANGE -> "instanceChange"
    | Unknown_value v -> v)

let fleet_event_type_to_query path (x : fleet_event_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | SERVICE_ERROR -> "service-error"
    | FLEET_CHANGE -> "fleet-change"
    | INSTANCE_CHANGE -> "instance-change"
    | Unknown_value v -> v)

let group_ids_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query security_group_id_to_query path xs

let group_by_to_query path (x : group_by) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | RESERVATION_UNUSED_FINANCIAL_OWNER -> "reservation-unused-financial-owner"
    | RESERVATION_INSTANCE_MATCH_CRITERIA -> "reservation-instance-match-criteria"
    | RESERVATION_STATE -> "reservation-state"
    | TENANCY -> "tenancy"
    | RESERVATION_END_DATE_TYPE -> "reservation-end-date-type"
    | RESERVATION_END_TIMESTAMP -> "reservation-end-timestamp"
    | RESERVATION_START_TIMESTAMP -> "reservation-start-timestamp"
    | RESERVATION_CREATE_TIMESTAMP -> "reservation-create-timestamp"
    | RESERVATION_TYPE -> "reservation-type"
    | RESERVATION_ID -> "reservation-id"
    | RESERVATION_ARN -> "reservation-arn"
    | INSTANCE_PLATFORM -> "instance-platform"
    | INSTANCE_TYPE -> "instance-type"
    | INSTANCE_FAMILY -> "instance-family"
    | ACCOUNT_NAME -> "account-name"
    | ACCOUNT_ID -> "account-id"
    | AVAILABILITY_ZONE_ID -> "availability-zone-id"
    | RESOURCE_REGION -> "resource-region"
    | Unknown_value v -> v)

let group_by_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query group_by_to_query path xs

let get_vpn_tunnel_replacement_status_request_to_query path
    (x : get_vpn_tunnel_replacement_status_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query
        (List.append path [ "VpnTunnelOutsideIpAddress" ])
        x.vpn_tunnel_outside_ip_address;
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
    ]

let gvcd_max_results_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_vpn_connection_device_types_request_to_query path
    (x : get_vpn_connection_device_types_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> gvcd_max_results_to_query (List.append path [ "MaxResults" ]) v);
    ]

let get_vpn_connection_device_sample_configuration_request_to_query path
    (x : get_vpn_connection_device_sample_configuration_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.sample_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SampleType" ]) v);
      (match x.internet_key_exchange_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InternetKeyExchangeVersion" ]) v);
      vpn_connection_device_type_id_to_query
        (List.append path [ "VpnConnectionDeviceTypeId" ])
        x.vpn_connection_device_type_id;
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
    ]

let get_vpc_resources_blocking_encryption_enforcement_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_vpc_resources_blocking_encryption_enforcement_request_to_query path
    (x : get_vpc_resources_blocking_encryption_enforcement_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          get_vpc_resources_blocking_encryption_enforcement_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
    ]

let get_verified_access_group_policy_request_to_query path
    (x : get_verified_access_group_policy_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      verified_access_group_id_to_query
        (List.append path [ "VerifiedAccessGroupId" ])
        x.verified_access_group_id;
    ]

let get_verified_access_endpoint_targets_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_verified_access_endpoint_targets_request_to_query path
    (x : get_verified_access_endpoint_targets_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          get_verified_access_endpoint_targets_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      verified_access_endpoint_id_to_query
        (List.append path [ "VerifiedAccessEndpointId" ])
        x.verified_access_endpoint_id;
    ]

let get_verified_access_endpoint_policy_request_to_query path
    (x : get_verified_access_endpoint_policy_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      verified_access_endpoint_id_to_query
        (List.append path [ "VerifiedAccessEndpointId" ])
        x.verified_access_endpoint_id;
    ]

let get_transit_gateway_route_table_propagations_request_to_query path
    (x : get_transit_gateway_route_table_propagations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let get_transit_gateway_route_table_associations_request_to_query path
    (x : get_transit_gateway_route_table_associations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let get_transit_gateway_prefix_list_references_request_to_query path
    (x : get_transit_gateway_prefix_list_references_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let get_transit_gateway_policy_table_entries_request_to_query path
    (x : get_transit_gateway_policy_table_entries_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      transit_gateway_policy_table_id_to_query
        (List.append path [ "TransitGatewayPolicyTableId" ])
        x.transit_gateway_policy_table_id;
    ]

let get_transit_gateway_policy_table_associations_request_to_query path
    (x : get_transit_gateway_policy_table_associations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      transit_gateway_policy_table_id_to_query
        (List.append path [ "TransitGatewayPolicyTableId" ])
        x.transit_gateway_policy_table_id;
    ]

let get_transit_gateway_multicast_domain_associations_request_to_query path
    (x : get_transit_gateway_multicast_domain_associations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      transit_gateway_multicast_domain_id_to_query
        (List.append path [ "TransitGatewayMulticastDomainId" ])
        x.transit_gateway_multicast_domain_id;
    ]

let get_transit_gateway_metering_policy_entries_request_to_query path
    (x : get_transit_gateway_metering_policy_entries_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      transit_gateway_metering_policy_id_to_query
        (List.append path [ "TransitGatewayMeteringPolicyId" ])
        x.transit_gateway_metering_policy_id;
    ]

let get_transit_gateway_attachment_propagations_request_to_query path
    (x : get_transit_gateway_attachment_propagations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let get_subnet_cidr_reservations_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_subnet_cidr_reservations_request_to_query path (x : get_subnet_cidr_reservations_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          get_subnet_cidr_reservations_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      subnet_id_to_query (List.append path [ "SubnetId" ]) x.subnet_id;
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let get_spot_placement_scores_request_to_query path (x : get_spot_placement_scores_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> spot_placement_scores_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.instance_requirements_with_metadata with
      | None -> []
      | Some v ->
          instance_requirements_with_metadata_request_to_query
            (List.append path [ "InstanceRequirementsWithMetadata" ])
            v);
      (match x.region_names with
      | None -> []
      | Some v -> region_names_to_query (List.append path [ "RegionName" ]) v);
      (match x.single_availability_zone with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SingleAvailabilityZone" ]) v);
      (match x.target_capacity_unit_type with
      | None -> []
      | Some v ->
          target_capacity_unit_type_to_query (List.append path [ "TargetCapacityUnitType" ]) v);
      spot_placement_scores_target_capacity_to_query
        (List.append path [ "TargetCapacity" ])
        x.target_capacity;
      (match x.instance_types with
      | None -> []
      | Some v -> instance_types_to_query (List.append path [ "InstanceType" ]) v);
    ]

let get_snapshot_block_public_access_state_request_to_query path
    (x : get_snapshot_block_public_access_state_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_serial_console_access_status_request_to_query path
    (x : get_serial_console_access_status_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_security_groups_for_vpc_request_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_security_groups_for_vpc_request_to_query path (x : get_security_groups_for_vpc_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          get_security_groups_for_vpc_request_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
    ]

let get_route_server_routing_database_request_to_query path
    (x : get_route_server_routing_database_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> route_server_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      route_server_id_to_query (List.append path [ "RouteServerId" ]) x.route_server_id;
    ]

let get_route_server_propagations_request_to_query path (x : get_route_server_propagations_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.route_table_id with
      | None -> []
      | Some v -> route_table_id_to_query (List.append path [ "RouteTableId" ]) v);
      route_server_id_to_query (List.append path [ "RouteServerId" ]) x.route_server_id;
    ]

let get_route_server_associations_request_to_query path (x : get_route_server_associations_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      route_server_id_to_query (List.append path [ "RouteServerId" ]) x.route_server_id;
    ]

let get_reserved_instances_exchange_quote_request_to_query path
    (x : get_reserved_instances_exchange_quote_request) =
  List.concat
    [
      (match x.target_configurations with
      | None -> []
      | Some v ->
          target_configuration_request_set_to_query (List.append path [ "TargetConfiguration" ]) v);
      reserved_instance_id_set_to_query
        (List.append path [ "ReservedInstanceId" ])
        x.reserved_instance_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_password_data_request_to_query path (x : get_password_data_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let get_network_insights_access_scope_content_request_to_query path
    (x : get_network_insights_access_scope_content_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      network_insights_access_scope_id_to_query
        (List.append path [ "NetworkInsightsAccessScopeId" ])
        x.network_insights_access_scope_id;
    ]

let get_network_insights_access_scope_analysis_findings_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_network_insights_access_scope_analysis_findings_request_to_query path
    (x : get_network_insights_access_scope_analysis_findings_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          get_network_insights_access_scope_analysis_findings_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      network_insights_access_scope_analysis_id_to_query
        (List.append path [ "NetworkInsightsAccessScopeAnalysisId" ])
        x.network_insights_access_scope_analysis_id;
    ]

let get_managed_resource_visibility_request_to_query path
    (x : get_managed_resource_visibility_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_managed_prefix_list_entries_request_to_query path
    (x : get_managed_prefix_list_entries_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> prefix_list_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.target_version with
      | None -> []
      | Some v -> long_to_query (List.append path [ "TargetVersion" ]) v);
      prefix_list_resource_id_to_query (List.append path [ "PrefixListId" ]) x.prefix_list_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_managed_prefix_list_associations_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_managed_prefix_list_associations_request_to_query path
    (x : get_managed_prefix_list_associations_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          get_managed_prefix_list_associations_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      prefix_list_resource_id_to_query (List.append path [ "PrefixListId" ]) x.prefix_list_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_launch_template_data_request_to_query path (x : get_launch_template_data_request) =
  List.concat
    [
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_resource_cidrs_request_to_query path (x : get_ipam_resource_cidrs_request) =
  List.concat
    [
      (match x.resource_owner with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceOwner" ]) v);
      (match x.resource_tag with
      | None -> []
      | Some v -> request_ipam_resource_tag_to_query (List.append path [ "ResourceTag" ]) v);
      (match x.resource_type with
      | None -> []
      | Some v -> ipam_resource_type_to_query (List.append path [ "ResourceType" ]) v);
      (match x.resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceId" ]) v);
      (match x.ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) v);
      ipam_scope_id_to_query (List.append path [ "IpamScopeId" ]) x.ipam_scope_id;
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_prefix_list_resolver_versions_request_to_query path
    (x : get_ipam_prefix_list_resolver_versions_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.ipam_prefix_list_resolver_versions with
      | None -> []
      | Some v ->
          ipam_prefix_list_resolver_version_number_set_to_query
            (List.append path [ "IpamPrefixListResolverVersion" ])
            v);
      ipam_prefix_list_resolver_id_to_query
        (List.append path [ "IpamPrefixListResolverId" ])
        x.ipam_prefix_list_resolver_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_prefix_list_resolver_version_entries_request_to_query path
    (x : get_ipam_prefix_list_resolver_version_entries_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      long_to_query
        (List.append path [ "IpamPrefixListResolverVersion" ])
        x.ipam_prefix_list_resolver_version;
      ipam_prefix_list_resolver_id_to_query
        (List.append path [ "IpamPrefixListResolverId" ])
        x.ipam_prefix_list_resolver_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_prefix_list_resolver_rules_request_to_query path
    (x : get_ipam_prefix_list_resolver_rules_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      ipam_prefix_list_resolver_id_to_query
        (List.append path [ "IpamPrefixListResolverId" ])
        x.ipam_prefix_list_resolver_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_pool_cidrs_request_to_query path (x : get_ipam_pool_cidrs_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) x.ipam_pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_pool_allocations_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_ipam_pool_allocations_request_to_query path (x : get_ipam_pool_allocations_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          get_ipam_pool_allocations_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.ipam_pool_allocation_id with
      | None -> []
      | Some v -> ipam_pool_allocation_id_to_query (List.append path [ "IpamPoolAllocationId" ]) v);
      ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) x.ipam_pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_policy_organization_targets_request_to_query path
    (x : get_ipam_policy_organization_targets_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      ipam_policy_id_to_query (List.append path [ "IpamPolicyId" ]) x.ipam_policy_id;
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_policy_allocation_rules_request_to_query path
    (x : get_ipam_policy_allocation_rules_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.resource_type with
      | None -> []
      | Some v -> ipam_policy_resource_type_to_query (List.append path [ "ResourceType" ]) v);
      (match x.locale with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Locale" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      ipam_policy_id_to_query (List.append path [ "IpamPolicyId" ]) x.ipam_policy_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_discovered_resource_cidrs_request_to_query path
    (x : get_ipam_discovered_resource_cidrs_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      string__to_query (List.append path [ "ResourceRegion" ]) x.resource_region;
      ipam_resource_discovery_id_to_query
        (List.append path [ "IpamResourceDiscoveryId" ])
        x.ipam_resource_discovery_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_discovered_public_addresses_request_to_query path
    (x : get_ipam_discovered_public_addresses_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      string__to_query (List.append path [ "AddressRegion" ]) x.address_region;
      ipam_resource_discovery_id_to_query
        (List.append path [ "IpamResourceDiscoveryId" ])
        x.ipam_resource_discovery_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_discovered_accounts_request_to_query path (x : get_ipam_discovered_accounts_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      string__to_query (List.append path [ "DiscoveryRegion" ]) x.discovery_region;
      ipam_resource_discovery_id_to_query
        (List.append path [ "IpamResourceDiscoveryId" ])
        x.ipam_resource_discovery_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ipam_address_history_request_to_query path (x : get_ipam_address_history_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_address_history_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.end_time with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "StartTime" ]) v);
      (match x.vpc_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VpcId" ]) v);
      ipam_scope_id_to_query (List.append path [ "IpamScopeId" ]) x.ipam_scope_id;
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_instance_uefi_data_request_to_query path (x : get_instance_uefi_data_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let get_instance_types_from_instance_requirements_request_to_query path
    (x : get_instance_types_from_instance_requirements_request) =
  List.concat
    [
      (match x.context with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Context" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      instance_requirements_request_to_query
        (List.append path [ "InstanceRequirements" ])
        x.instance_requirements;
      virtualization_type_set_to_query
        (List.append path [ "VirtualizationType" ])
        x.virtualization_types;
      architecture_type_set_to_query (List.append path [ "ArchitectureType" ]) x.architecture_types;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let ek_pub_key_type_to_query path (x : ek_pub_key_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with ECC_SEC_P384 -> "ecc-sec-p384" | RSA_2048 -> "rsa-2048" | Unknown_value v -> v)

let ek_pub_key_format_to_query path (x : ek_pub_key_format) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Tpmt -> "tpmt" | Der -> "der" | Unknown_value v -> v)

let get_instance_tpm_ek_pub_request_to_query path (x : get_instance_tpm_ek_pub_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      ek_pub_key_format_to_query (List.append path [ "KeyFormat" ]) x.key_format;
      ek_pub_key_type_to_query (List.append path [ "KeyType" ]) x.key_type;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let get_instance_metadata_defaults_request_to_query path
    (x : get_instance_metadata_defaults_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_image_block_public_access_state_request_to_query path
    (x : get_image_block_public_access_state_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_image_ancestry_request_to_query path (x : get_image_ancestry_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let get_host_reservation_purchase_preview_request_to_query path
    (x : get_host_reservation_purchase_preview_request) =
  List.concat
    [
      offering_id_to_query (List.append path [ "OfferingId" ]) x.offering_id;
      request_host_id_set_to_query (List.append path [ "HostIdSet" ]) x.host_id_set;
    ]

let get_groups_for_capacity_reservation_request_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_groups_for_capacity_reservation_request_to_query path
    (x : get_groups_for_capacity_reservation_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          get_groups_for_capacity_reservation_request_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
    ]

let get_flow_logs_integration_template_request_to_query path
    (x : get_flow_logs_integration_template_request) =
  List.concat
    [
      integrate_services_to_query (List.append path [ "IntegrateService" ]) x.integrate_services;
      string__to_query
        (List.append path [ "ConfigDeliveryS3DestinationArn" ])
        x.config_delivery_s3_destination_arn;
      vpc_flow_log_id_to_query (List.append path [ "FlowLogId" ]) x.flow_log_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_enabled_ipam_policy_request_to_query path (x : get_enabled_ipam_policy_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ebs_encryption_by_default_request_to_query path (x : get_ebs_encryption_by_default_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_ebs_default_kms_key_id_request_to_query path (x : get_ebs_default_kms_key_id_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_default_credit_specification_request_to_query path
    (x : get_default_credit_specification_request) =
  List.concat
    [
      unlimited_supported_instance_family_to_query
        (List.append path [ "InstanceFamily" ])
        x.instance_family;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let declarative_policies_report_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let get_declarative_policies_report_summary_request_to_query path
    (x : get_declarative_policies_report_summary_request) =
  List.concat
    [
      declarative_policies_report_id_to_query (List.append path [ "ReportId" ]) x.report_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_console_screenshot_request_to_query path (x : get_console_screenshot_request) =
  List.concat
    [
      (match x.wake_up with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "WakeUp" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_console_output_request_to_query path (x : get_console_output_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.latest with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Latest" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let coip_pool_max_results_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_coip_pool_usage_request_to_query path (x : get_coip_pool_usage_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> coip_pool_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      ipv4_pool_coip_id_to_query (List.append path [ "PoolId" ]) x.pool_id;
    ]

let get_capacity_reservation_usage_request_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_capacity_reservation_usage_request_to_query path
    (x : get_capacity_reservation_usage_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          get_capacity_reservation_usage_request_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
    ]

let get_capacity_manager_monitored_tag_keys_request_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let get_capacity_manager_monitored_tag_keys_request_to_query path
    (x : get_capacity_manager_monitored_tag_keys_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          get_capacity_manager_monitored_tag_keys_request_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
    ]

let filter_by_dimension_to_query path (x : filter_by_dimension) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | RESERVATION_UNUSED_FINANCIAL_OWNER -> "reservation-unused-financial-owner"
    | RESERVATION_INSTANCE_MATCH_CRITERIA -> "reservation-instance-match-criteria"
    | RESERVATION_STATE -> "reservation-state"
    | TENANCY -> "tenancy"
    | RESERVATION_END_DATE_TYPE -> "reservation-end-date-type"
    | RESERVATION_END_TIMESTAMP -> "reservation-end-timestamp"
    | RESERVATION_START_TIMESTAMP -> "reservation-start-timestamp"
    | RESERVATION_CREATE_TIMESTAMP -> "reservation-create-timestamp"
    | RESERVATION_TYPE -> "reservation-type"
    | RESERVATION_ID -> "reservation-id"
    | RESERVATION_ARN -> "reservation-arn"
    | INSTANCE_PLATFORM -> "instance-platform"
    | INSTANCE_TYPE -> "instance-type"
    | INSTANCE_FAMILY -> "instance-family"
    | ACCOUNT_NAME -> "account-name"
    | ACCOUNT_ID -> "account-id"
    | AVAILABILITY_ZONE_ID -> "availability-zone-id"
    | RESOURCE_REGION -> "resource-region"
    | Unknown_value v -> v)

let comparison_to_query path (x : comparison) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with IN -> "in" | EQUALS -> "equals" | Unknown_value v -> v)

let condition_value_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let condition_value_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query condition_value_to_query path xs

let dimension_condition_to_query path (x : dimension_condition) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> condition_value_list_to_query (List.append path [ "Value" ]) v);
      (match x.comparison with
      | None -> []
      | Some v -> comparison_to_query (List.append path [ "Comparison" ]) v);
      (match x.dimension with
      | None -> []
      | Some v -> filter_by_dimension_to_query (List.append path [ "Dimension" ]) v);
    ]

let capacity_manager_condition_to_query path (x : capacity_manager_condition) =
  List.concat
    [
      (match x.dimension_condition with
      | None -> []
      | Some v -> dimension_condition_to_query (List.append path [ "DimensionCondition" ]) v);
    ]

let capacity_manager_condition_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query capacity_manager_condition_to_query
    path xs

let get_capacity_manager_metric_dimensions_request_to_query path
    (x : get_capacity_manager_metric_dimensions_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      metric_set_to_query (List.append path [ "MetricName" ]) x.metric_names;
      millisecond_date_time_to_query (List.append path [ "EndTime" ]) x.end_time;
      millisecond_date_time_to_query (List.append path [ "StartTime" ]) x.start_time;
      (match x.filter_by with
      | None -> []
      | Some v -> capacity_manager_condition_set_to_query (List.append path [ "FilterBy" ]) v);
      group_by_set_to_query (List.append path [ "GroupBy" ]) x.group_by;
    ]

let get_capacity_manager_metric_data_request_to_query path
    (x : get_capacity_manager_metric_data_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filter_by with
      | None -> []
      | Some v -> capacity_manager_condition_set_to_query (List.append path [ "FilterBy" ]) v);
      (match x.group_by with
      | None -> []
      | Some v -> group_by_set_to_query (List.append path [ "GroupBy" ]) v);
      period_to_query (List.append path [ "Period" ]) x.period;
      millisecond_date_time_to_query (List.append path [ "EndTime" ]) x.end_time;
      millisecond_date_time_to_query (List.append path [ "StartTime" ]) x.start_time;
      metric_set_to_query (List.append path [ "MetricName" ]) x.metric_names;
    ]

let get_capacity_manager_attributes_request_to_query path
    (x : get_capacity_manager_attributes_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let data_query_to_query path (x : data_query) =
  List.concat
    [
      (match x.period with
      | None -> []
      | Some v -> period_type_to_query (List.append path [ "Period" ]) v);
      (match x.statistic with
      | None -> []
      | Some v -> statistic_type_to_query (List.append path [ "Statistic" ]) v);
      (match x.metric with
      | None -> []
      | Some v -> metric_type_to_query (List.append path [ "Metric" ]) v);
      (match x.destination with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Destination" ]) v);
      (match x.source with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Source" ]) v);
      (match x.id with None -> [] | Some v -> string__to_query (List.append path [ "Id" ]) v);
    ]

let data_queries_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query data_query_to_query path xs

let get_aws_network_performance_data_request_to_query path
    (x : get_aws_network_performance_data_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.end_time with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "StartTime" ]) v);
      (match x.data_queries with
      | None -> []
      | Some v -> data_queries_to_query (List.append path [ "DataQuery" ]) v);
    ]

let get_associated_ipv6_pool_cidrs_request_to_query path
    (x : get_associated_ipv6_pool_cidrs_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipv6_pool_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      ipv6_pool_ec2_id_to_query (List.append path [ "PoolId" ]) x.pool_id;
    ]

let certificate_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let get_associated_enclave_certificate_iam_roles_request_to_query path
    (x : get_associated_enclave_certificate_iam_roles_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      certificate_id_to_query (List.append path [ "CertificateArn" ]) x.certificate_arn;
    ]

let get_allowed_images_settings_request_to_query path (x : get_allowed_images_settings_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let get_active_vpn_tunnel_status_request_to_query path (x : get_active_vpn_tunnel_status_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query
        (List.append path [ "VpnTunnelOutsideIpAddress" ])
        x.vpn_tunnel_outside_ip_address;
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
    ]

let fpga_image_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query fpga_image_id_to_query path xs

let flow_logs_resource_type_to_query path (x : flow_logs_resource_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | RegionalNatGateway -> "RegionalNatGateway"
    | TransitGatewayAttachment -> "TransitGatewayAttachment"
    | TransitGateway -> "TransitGateway"
    | NetworkInterface -> "NetworkInterface"
    | Subnet -> "Subnet"
    | VPC -> "VPC"
    | Unknown_value v -> v)

let destination_file_format_to_query path (x : destination_file_format) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Parquet -> "parquet" | Plain_text -> "plain-text" | Unknown_value v -> v)

let flow_log_resource_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let flow_log_resource_ids_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query flow_log_resource_id_to_query path
    xs

let flow_log_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query vpc_flow_log_id_to_query path xs

let fleet_instance_match_criteria_to_query path (x : fleet_instance_match_criteria) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Open -> "open" | Unknown_value v -> v)

let fleet_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query fleet_id_to_query path xs

let fleet_capacity_reservation_tenancy_to_query path (x : fleet_capacity_reservation_tenancy) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Default -> "default" | Unknown_value v -> v)

let federated_authentication_request_to_query path (x : federated_authentication_request) =
  List.concat
    [
      (match x.self_service_saml_provider_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SelfServiceSAMLProviderArn" ]) v);
      (match x.saml_provider_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SAMLProviderArn" ]) v);
    ]

let fast_launch_snapshot_configuration_request_to_query path
    (x : fast_launch_snapshot_configuration_request) =
  List.concat
    [
      (match x.target_resource_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "TargetResourceCount" ]) v);
    ]

let fast_launch_launch_template_specification_request_to_query path
    (x : fast_launch_launch_template_specification_request) =
  List.concat
    [
      string__to_query (List.append path [ "Version" ]) x.version;
      (match x.launch_template_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LaunchTemplateName" ]) v);
      (match x.launch_template_id with
      | None -> []
      | Some v -> launch_template_id_to_query (List.append path [ "LaunchTemplateId" ]) v);
    ]

let fast_launch_image_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query image_id_to_query path xs

let export_vm_task_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let export_verified_access_instance_client_configuration_request_to_query path
    (x : export_verified_access_instance_client_configuration_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      verified_access_instance_id_to_query
        (List.append path [ "VerifiedAccessInstanceId" ])
        x.verified_access_instance_id;
    ]

let export_transit_gateway_routes_request_to_query path (x : export_transit_gateway_routes_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query (List.append path [ "S3Bucket" ]) x.s3_bucket;
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let container_format_to_query path (x : container_format) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Ova -> "ova" | Unknown_value v -> v)

let export_to_s3_task_specification_to_query path (x : export_to_s3_task_specification) =
  List.concat
    [
      (match x.s3_prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "S3Prefix" ]) v);
      (match x.s3_bucket with
      | None -> []
      | Some v -> string__to_query (List.append path [ "S3Bucket" ]) v);
      (match x.container_format with
      | None -> []
      | Some v -> container_format_to_query (List.append path [ "ContainerFormat" ]) v);
      (match x.disk_image_format with
      | None -> []
      | Some v -> disk_image_format_to_query (List.append path [ "DiskImageFormat" ]) v);
    ]

let export_task_s3_location_request_to_query path (x : export_task_s3_location_request) =
  List.concat
    [
      (match x.s3_prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "S3Prefix" ]) v);
      string__to_query (List.append path [ "S3Bucket" ]) x.s3_bucket;
    ]

let export_task_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let export_task_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query export_task_id_to_query path xs

let export_image_task_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let export_image_task_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query export_image_task_id_to_query path
    xs

let export_image_request_to_query path (x : export_image_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RoleName" ]) v);
      export_task_s3_location_request_to_query
        (List.append path [ "S3ExportLocation" ])
        x.s3_export_location;
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      disk_image_format_to_query (List.append path [ "DiskImageFormat" ]) x.disk_image_format;
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let export_client_vpn_client_configuration_request_to_query path
    (x : export_client_vpn_client_configuration_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let export_client_vpn_client_certificate_revocation_list_request_to_query path
    (x : export_client_vpn_client_certificate_revocation_list_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let executable_by_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let client_vpn_authentication_type_to_query path (x : client_vpn_authentication_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Federated_authentication -> "federated-authentication"
    | Directory_service_authentication -> "directory-service-authentication"
    | Certificate_authentication -> "certificate-authentication"
    | Unknown_value v -> v)

let endpoint_ip_address_type_to_query path (x : endpoint_ip_address_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Dual_stack -> "dual-stack"
    | Ipv6 -> "ipv6"
    | Ipv4 -> "ipv4"
    | Unknown_value v -> v)

let enable_vpc_classic_link_request_to_query path (x : enable_vpc_classic_link_request) =
  List.concat
    [
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let enable_vpc_classic_link_dns_support_request_to_query path
    (x : enable_vpc_classic_link_dns_support_request) =
  List.concat
    [
      (match x.vpc_id with
      | None -> []
      | Some v -> vpc_id_to_query (List.append path [ "VpcId" ]) v);
    ]

let enable_volume_io_request_to_query path (x : enable_volume_io_request) =
  List.concat
    [
      volume_id_to_query (List.append path [ "VolumeId" ]) x.volume_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let enable_vgw_route_propagation_request_to_query path (x : enable_vgw_route_propagation_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      route_table_id_to_query (List.append path [ "RouteTableId" ]) x.route_table_id;
      vpn_gateway_id_to_query (List.append path [ "GatewayId" ]) x.gateway_id;
    ]

let enable_transit_gateway_route_table_propagation_request_to_query path
    (x : enable_transit_gateway_route_table_propagation_request) =
  List.concat
    [
      (match x.transit_gateway_route_table_announcement_id with
      | None -> []
      | Some v ->
          transit_gateway_route_table_announcement_id_to_query
            (List.append path [ "TransitGatewayRouteTableAnnouncementId" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "TransitGatewayAttachmentId" ])
            v);
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let enable_snapshot_block_public_access_request_to_query path
    (x : enable_snapshot_block_public_access_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      snapshot_block_public_access_state_to_query (List.append path [ "State" ]) x.state;
    ]

let enable_serial_console_access_request_to_query path (x : enable_serial_console_access_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let enable_route_server_propagation_request_to_query path
    (x : enable_route_server_propagation_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      route_table_id_to_query (List.append path [ "RouteTableId" ]) x.route_table_id;
      route_server_id_to_query (List.append path [ "RouteServerId" ]) x.route_server_id;
    ]

let enable_reachability_analyzer_organization_sharing_request_to_query path
    (x : enable_reachability_analyzer_organization_sharing_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let enable_ipam_policy_request_to_query path (x : enable_ipam_policy_request) =
  List.concat
    [
      (match x.organization_target_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OrganizationTargetId" ]) v);
      ipam_policy_id_to_query (List.append path [ "IpamPolicyId" ]) x.ipam_policy_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let enable_ipam_organization_admin_account_request_to_query path
    (x : enable_ipam_organization_admin_account_request) =
  List.concat
    [
      string__to_query (List.append path [ "DelegatedAdminAccountId" ]) x.delegated_admin_account_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let enable_instance_sql_ha_standby_detections_request_to_query path
    (x : enable_instance_sql_ha_standby_detections_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.sql_server_credentials with
      | None -> []
      | Some v -> secret_arn_to_query (List.append path [ "SqlServerCredentials" ]) v);
      instance_id_update_string_list_to_query (List.append path [ "InstanceId" ]) x.instance_ids;
    ]

let enable_image_request_to_query path (x : enable_image_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let enable_image_deregistration_protection_request_to_query path
    (x : enable_image_deregistration_protection_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.with_cooldown with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "WithCooldown" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let enable_image_deprecation_request_to_query path (x : enable_image_deprecation_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      millisecond_date_time_to_query (List.append path [ "DeprecateAt" ]) x.deprecate_at;
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let enable_image_block_public_access_request_to_query path
    (x : enable_image_block_public_access_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_block_public_access_enabled_state_to_query
        (List.append path [ "ImageBlockPublicAccessState" ])
        x.image_block_public_access_state;
    ]

let availability_zone_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let availability_zone_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query string__to_query path xs

let enable_fast_snapshot_restores_request_to_query path (x : enable_fast_snapshot_restores_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      snapshot_id_string_list_to_query
        (List.append path [ "SourceSnapshotId" ])
        x.source_snapshot_ids;
      (match x.availability_zone_ids with
      | None -> []
      | Some v ->
          availability_zone_id_string_list_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zones with
      | None -> []
      | Some v -> availability_zone_string_list_to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let enable_fast_launch_request_to_query path (x : enable_fast_launch_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_parallel_launches with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxParallelLaunches" ]) v);
      (match x.launch_template with
      | None -> []
      | Some v ->
          fast_launch_launch_template_specification_request_to_query
            (List.append path [ "LaunchTemplate" ])
            v);
      (match x.snapshot_configuration with
      | None -> []
      | Some v ->
          fast_launch_snapshot_configuration_request_to_query
            (List.append path [ "SnapshotConfiguration" ])
            v);
      (match x.resource_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceType" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let enable_ebs_encryption_by_default_request_to_query path
    (x : enable_ebs_encryption_by_default_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let enable_capacity_manager_request_to_query path (x : enable_capacity_manager_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.organizations_access with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "OrganizationsAccess" ]) v);
    ]

let enable_aws_network_performance_metric_subscription_request_to_query path
    (x : enable_aws_network_performance_metric_subscription_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.statistic with
      | None -> []
      | Some v -> statistic_type_to_query (List.append path [ "Statistic" ]) v);
      (match x.metric with
      | None -> []
      | Some v -> metric_type_to_query (List.append path [ "Metric" ]) v);
      (match x.destination with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Destination" ]) v);
      (match x.source with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Source" ]) v);
    ]

let allowed_images_settings_enabled_state_to_query path (x : allowed_images_settings_enabled_state)
    =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Audit_mode -> "audit-mode" | Enabled -> "enabled" | Unknown_value v -> v)

let enable_allowed_images_settings_request_to_query path
    (x : enable_allowed_images_settings_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      allowed_images_settings_enabled_state_to_query
        (List.append path [ "AllowedImagesSettingsState" ])
        x.allowed_images_settings_state;
    ]

let enable_address_transfer_request_to_query path (x : enable_address_transfer_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query (List.append path [ "TransferAccountId" ]) x.transfer_account_id;
      allocation_id_to_query (List.append path [ "AllocationId" ]) x.allocation_id;
    ]

let elastic_ip_association_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let elastic_gpu_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query elastic_gpu_id_to_query path xs

let eip_association_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query elastic_ip_association_id_to_query
    path xs

let eip_allocation_public_ip_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let egress_only_internet_gateway_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    egress_only_internet_gateway_id_to_query path xs

let domain_type_to_query path (x : domain_type) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Standard -> "standard" | Vpc -> "vpc" | Unknown_value v -> v)

let disassociate_vpc_cidr_block_request_to_query path (x : disassociate_vpc_cidr_block_request) =
  List.concat
    [ vpc_cidr_association_id_to_query (List.append path [ "AssociationId" ]) x.association_id ]

let disassociate_trunk_interface_request_to_query path (x : disassociate_trunk_interface_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      trunk_interface_association_id_to_query
        (List.append path [ "AssociationId" ])
        x.association_id;
    ]

let disassociate_transit_gateway_route_table_request_to_query path
    (x : disassociate_transit_gateway_route_table_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let disassociate_transit_gateway_policy_table_request_to_query path
    (x : disassociate_transit_gateway_policy_table_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
      transit_gateway_policy_table_id_to_query
        (List.append path [ "TransitGatewayPolicyTableId" ])
        x.transit_gateway_policy_table_id;
    ]

let disassociate_transit_gateway_multicast_domain_request_to_query path
    (x : disassociate_transit_gateway_multicast_domain_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_subnet_id_list_to_query (List.append path [ "SubnetIds" ]) x.subnet_ids;
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
      transit_gateway_multicast_domain_id_to_query
        (List.append path [ "TransitGatewayMulticastDomainId" ])
        x.transit_gateway_multicast_domain_id;
    ]

let disassociate_subnet_cidr_block_request_to_query path
    (x : disassociate_subnet_cidr_block_request) =
  List.concat
    [ subnet_cidr_association_id_to_query (List.append path [ "AssociationId" ]) x.association_id ]

let disassociate_security_group_vpc_security_group_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let disassociate_security_group_vpc_request_to_query path
    (x : disassociate_security_group_vpc_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query (List.append path [ "VpcId" ]) x.vpc_id;
      disassociate_security_group_vpc_security_group_id_to_query (List.append path [ "GroupId" ])
        x.group_id;
    ]

let disassociate_route_table_request_to_query path (x : disassociate_route_table_request) =
  List.concat
    [
      route_table_association_id_to_query (List.append path [ "AssociationId" ]) x.association_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disassociate_route_server_request_to_query path (x : disassociate_route_server_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      route_server_id_to_query (List.append path [ "RouteServerId" ]) x.route_server_id;
    ]

let disassociate_nat_gateway_address_request_to_query path
    (x : disassociate_nat_gateway_address_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_drain_duration_seconds with
      | None -> []
      | Some v -> drain_seconds_to_query (List.append path [ "MaxDrainDurationSeconds" ]) v);
      eip_association_id_list_to_query (List.append path [ "AssociationId" ]) x.association_ids;
      nat_gateway_id_to_query (List.append path [ "NatGatewayId" ]) x.nat_gateway_id;
    ]

let disassociate_ipam_resource_discovery_request_to_query path
    (x : disassociate_ipam_resource_discovery_request) =
  List.concat
    [
      ipam_resource_discovery_association_id_to_query
        (List.append path [ "IpamResourceDiscoveryAssociationId" ])
        x.ipam_resource_discovery_association_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disassociate_ipam_byoasn_request_to_query path (x : disassociate_ipam_byoasn_request) =
  List.concat
    [
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
      string__to_query (List.append path [ "Asn" ]) x.asn;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disassociate_instance_event_window_request_to_query path
    (x : disassociate_instance_event_window_request) =
  List.concat
    [
      instance_event_window_disassociation_request_to_query
        (List.append path [ "AssociationTarget" ])
        x.association_target;
      instance_event_window_id_to_query
        (List.append path [ "InstanceEventWindowId" ])
        x.instance_event_window_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disassociate_iam_instance_profile_request_to_query path
    (x : disassociate_iam_instance_profile_request) =
  List.concat
    [
      iam_instance_profile_association_id_to_query
        (List.append path [ "AssociationId" ])
        x.association_id;
    ]

let disassociate_enclave_certificate_iam_role_request_to_query path
    (x : disassociate_enclave_certificate_iam_role_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      role_id_to_query (List.append path [ "RoleArn" ]) x.role_arn;
      certificate_id_to_query (List.append path [ "CertificateArn" ]) x.certificate_arn;
    ]

let disassociate_client_vpn_target_network_request_to_query path
    (x : disassociate_client_vpn_target_network_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query (List.append path [ "AssociationId" ]) x.association_id;
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let disassociate_capacity_reservation_billing_owner_request_to_query path
    (x : disassociate_capacity_reservation_billing_owner_request) =
  List.concat
    [
      account_i_d_to_query
        (List.append path [ "UnusedReservationBillingOwnerId" ])
        x.unused_reservation_billing_owner_id;
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disassociate_address_request_to_query path (x : disassociate_address_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.public_ip with
      | None -> []
      | Some v -> eip_allocation_public_ip_to_query (List.append path [ "PublicIp" ]) v);
      (match x.association_id with
      | None -> []
      | Some v -> elastic_ip_association_id_to_query (List.append path [ "AssociationId" ]) v);
    ]

let disable_vpc_classic_link_request_to_query path (x : disable_vpc_classic_link_request) =
  List.concat
    [
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disable_vpc_classic_link_dns_support_request_to_query path
    (x : disable_vpc_classic_link_dns_support_request) =
  List.concat
    [
      (match x.vpc_id with
      | None -> []
      | Some v -> vpc_id_to_query (List.append path [ "VpcId" ]) v);
    ]

let disable_vgw_route_propagation_request_to_query path (x : disable_vgw_route_propagation_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      route_table_id_to_query (List.append path [ "RouteTableId" ]) x.route_table_id;
      vpn_gateway_id_to_query (List.append path [ "GatewayId" ]) x.gateway_id;
    ]

let disable_transit_gateway_route_table_propagation_request_to_query path
    (x : disable_transit_gateway_route_table_propagation_request) =
  List.concat
    [
      (match x.transit_gateway_route_table_announcement_id with
      | None -> []
      | Some v ->
          transit_gateway_route_table_announcement_id_to_query
            (List.append path [ "TransitGatewayRouteTableAnnouncementId" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "TransitGatewayAttachmentId" ])
            v);
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let disable_snapshot_block_public_access_request_to_query path
    (x : disable_snapshot_block_public_access_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disable_serial_console_access_request_to_query path (x : disable_serial_console_access_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disable_route_server_propagation_request_to_query path
    (x : disable_route_server_propagation_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      route_table_id_to_query (List.append path [ "RouteTableId" ]) x.route_table_id;
      route_server_id_to_query (List.append path [ "RouteServerId" ]) x.route_server_id;
    ]

let disable_ipam_policy_request_to_query path (x : disable_ipam_policy_request) =
  List.concat
    [
      (match x.organization_target_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OrganizationTargetId" ]) v);
      ipam_policy_id_to_query (List.append path [ "IpamPolicyId" ]) x.ipam_policy_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disable_ipam_organization_admin_account_request_to_query path
    (x : disable_ipam_organization_admin_account_request) =
  List.concat
    [
      string__to_query (List.append path [ "DelegatedAdminAccountId" ]) x.delegated_admin_account_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disable_instance_sql_ha_standby_detections_request_to_query path
    (x : disable_instance_sql_ha_standby_detections_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      instance_id_update_string_list_to_query (List.append path [ "InstanceId" ]) x.instance_ids;
    ]

let disable_image_request_to_query path (x : disable_image_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let disable_image_deregistration_protection_request_to_query path
    (x : disable_image_deregistration_protection_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let disable_image_deprecation_request_to_query path (x : disable_image_deprecation_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let disable_image_block_public_access_request_to_query path
    (x : disable_image_block_public_access_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disable_fast_snapshot_restores_request_to_query path
    (x : disable_fast_snapshot_restores_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      snapshot_id_string_list_to_query
        (List.append path [ "SourceSnapshotId" ])
        x.source_snapshot_ids;
      (match x.availability_zone_ids with
      | None -> []
      | Some v ->
          availability_zone_id_string_list_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zones with
      | None -> []
      | Some v -> availability_zone_string_list_to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let disable_fast_launch_request_to_query path (x : disable_fast_launch_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.force with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Force" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let disable_ebs_encryption_by_default_request_to_query path
    (x : disable_ebs_encryption_by_default_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disable_capacity_manager_request_to_query path (x : disable_capacity_manager_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disable_aws_network_performance_metric_subscription_request_to_query path
    (x : disable_aws_network_performance_metric_subscription_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.statistic with
      | None -> []
      | Some v -> statistic_type_to_query (List.append path [ "Statistic" ]) v);
      (match x.metric with
      | None -> []
      | Some v -> metric_type_to_query (List.append path [ "Metric" ]) v);
      (match x.destination with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Destination" ]) v);
      (match x.source with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Source" ]) v);
    ]

let disable_allowed_images_settings_request_to_query path
    (x : disable_allowed_images_settings_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let disable_address_transfer_request_to_query path (x : disable_address_transfer_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      allocation_id_to_query (List.append path [ "AllocationId" ]) x.allocation_id;
    ]

let directory_service_authentication_request_to_query path
    (x : directory_service_authentication_request) =
  List.concat
    [
      (match x.directory_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DirectoryId" ]) v);
    ]

let dhcp_options_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let dhcp_options_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query dhcp_options_id_to_query path xs

let detach_vpn_gateway_request_to_query path (x : detach_vpn_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpn_gateway_id_to_query (List.append path [ "VpnGatewayId" ]) x.vpn_gateway_id;
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
    ]

let detach_volume_request_to_query path (x : detach_volume_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      volume_id_with_resolver_to_query (List.append path [ "VolumeId" ]) x.volume_id;
      (match x.instance_id with
      | None -> []
      | Some v -> instance_id_for_resolver_to_query (List.append path [ "InstanceId" ]) v);
      (match x.force with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Force" ]) v);
      (match x.device with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Device" ]) v);
    ]

let detach_verified_access_trust_provider_request_to_query path
    (x : detach_verified_access_trust_provider_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      verified_access_trust_provider_id_to_query
        (List.append path [ "VerifiedAccessTrustProviderId" ])
        x.verified_access_trust_provider_id;
      verified_access_instance_id_to_query
        (List.append path [ "VerifiedAccessInstanceId" ])
        x.verified_access_instance_id;
    ]

let detach_network_interface_request_to_query path (x : detach_network_interface_request) =
  List.concat
    [
      (match x.force with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Force" ]) v);
      network_interface_attachment_id_to_query (List.append path [ "AttachmentId" ]) x.attachment_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let detach_internet_gateway_request_to_query path (x : detach_internet_gateway_request) =
  List.concat
    [
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      internet_gateway_id_to_query (List.append path [ "InternetGatewayId" ]) x.internet_gateway_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let detach_image_watermark_request_to_query path (x : detach_image_watermark_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query (List.append path [ "WatermarkKey" ]) x.watermark_key;
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let detach_classic_link_vpc_request_to_query path (x : detach_classic_link_vpc_request) =
  List.concat
    [
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let destination_options_request_to_query path (x : destination_options_request) =
  List.concat
    [
      (match x.per_hour_partition with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PerHourPartition" ]) v);
      (match x.hive_compatible_partitions with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "HiveCompatiblePartitions" ]) v);
      (match x.file_format with
      | None -> []
      | Some v -> destination_file_format_to_query (List.append path [ "FileFormat" ]) v);
    ]

let describe_vpn_gateways_request_to_query path (x : describe_vpn_gateways_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.vpn_gateway_ids with
      | None -> []
      | Some v -> vpn_gateway_id_string_list_to_query (List.append path [ "VpnGatewayId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_vpn_connections_request_to_query path (x : describe_vpn_connections_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.vpn_connection_ids with
      | None -> []
      | Some v -> vpn_connection_id_string_list_to_query (List.append path [ "VpnConnectionId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_vpn_concentrators_request_to_query path (x : describe_vpn_concentrators_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> gvcd_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.vpn_concentrator_ids with
      | None -> []
      | Some v ->
          vpn_concentrator_id_string_list_to_query (List.append path [ "VpnConcentratorId" ]) v);
    ]

let describe_vpcs_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_vpcs_request_to_query path (x : describe_vpcs_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> describe_vpcs_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.vpc_ids with
      | None -> []
      | Some v -> vpc_id_string_list_to_query (List.append path [ "VpcId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_vpc_peering_connections_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_vpc_peering_connections_request_to_query path
    (x : describe_vpc_peering_connections_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.vpc_peering_connection_ids with
      | None -> []
      | Some v ->
          vpc_peering_connection_id_list_to_query (List.append path [ "VpcPeeringConnectionId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_vpc_peering_connections_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
    ]

let describe_vpc_endpoints_request_to_query path (x : describe_vpc_endpoints_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.vpc_endpoint_ids with
      | None -> []
      | Some v -> vpc_endpoint_id_list_to_query (List.append path [ "VpcEndpointId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_endpoint_services_request_to_query path
    (x : describe_vpc_endpoint_services_request) =
  List.concat
    [
      (match x.service_regions with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "ServiceRegion" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.service_names with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "ServiceName" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_endpoint_service_permissions_request_to_query path
    (x : describe_vpc_endpoint_service_permissions_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      vpc_endpoint_service_id_to_query (List.append path [ "ServiceId" ]) x.service_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_endpoint_service_configurations_request_to_query path
    (x : describe_vpc_endpoint_service_configurations_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.service_ids with
      | None -> []
      | Some v -> vpc_endpoint_service_id_list_to_query (List.append path [ "ServiceId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_endpoint_connections_request_to_query path
    (x : describe_vpc_endpoint_connections_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_endpoint_connection_notifications_request_to_query path
    (x : describe_vpc_endpoint_connection_notifications_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.connection_notification_id with
      | None -> []
      | Some v ->
          connection_notification_id_to_query (List.append path [ "ConnectionNotificationId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_endpoint_associations_request_to_query path
    (x : describe_vpc_endpoint_associations_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results2_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.vpc_endpoint_ids with
      | None -> []
      | Some v -> vpc_endpoint_id_list_to_query (List.append path [ "VpcEndpointId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_encryption_controls_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_vpc_encryption_controls_request_to_query path
    (x : describe_vpc_encryption_controls_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_vpc_encryption_controls_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.vpc_ids with
      | None -> []
      | Some v -> vpc_id_string_list_to_query (List.append path [ "VpcId" ]) v);
      (match x.vpc_encryption_control_ids with
      | None -> []
      | Some v ->
          vpc_encryption_control_id_list_to_query (List.append path [ "VpcEncryptionControlId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_classic_link_request_to_query path (x : describe_vpc_classic_link_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.vpc_ids with
      | None -> []
      | Some v -> vpc_classic_link_id_list_to_query (List.append path [ "VpcId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_classic_link_dns_support_next_token_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let describe_vpc_classic_link_dns_support_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_vpc_classic_link_dns_support_request_to_query path
    (x : describe_vpc_classic_link_dns_support_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v ->
          describe_vpc_classic_link_dns_support_next_token_to_query
            (List.append path [ "NextToken" ])
            v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_vpc_classic_link_dns_support_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.vpc_ids with
      | None -> []
      | Some v -> vpc_classic_link_id_list_to_query (List.append path [ "VpcIds" ]) v);
    ]

let describe_vpc_block_public_access_options_request_to_query path
    (x : describe_vpc_block_public_access_options_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_block_public_access_exclusions_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_vpc_block_public_access_exclusions_request_to_query path
    (x : describe_vpc_block_public_access_exclusions_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_vpc_block_public_access_exclusions_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.exclusion_ids with
      | None -> []
      | Some v ->
          vpc_block_public_access_exclusion_id_list_to_query (List.append path [ "ExclusionId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_vpc_attribute_request_to_query path (x : describe_vpc_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      vpc_attribute_name_to_query (List.append path [ "Attribute" ]) x.attribute;
    ]

let describe_volumes_request_to_query path (x : describe_volumes_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.include_managed_resources with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeManagedResources" ]) v);
      (match x.volume_ids with
      | None -> []
      | Some v -> volume_id_string_list_to_query (List.append path [ "VolumeId" ]) v);
    ]

let describe_volumes_modifications_request_to_query path
    (x : describe_volumes_modifications_request) =
  List.concat
    [
      (match x.include_managed_resources with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeManagedResources" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.volume_ids with
      | None -> []
      | Some v -> volume_id_string_list_to_query (List.append path [ "VolumeId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_volume_status_request_to_query path (x : describe_volume_status_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.include_managed_resources with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeManagedResources" ]) v);
      (match x.volume_ids with
      | None -> []
      | Some v -> volume_id_string_list_to_query (List.append path [ "VolumeId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
    ]

let describe_volume_attribute_request_to_query path (x : describe_volume_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      volume_id_to_query (List.append path [ "VolumeId" ]) x.volume_id;
      volume_attribute_name_to_query (List.append path [ "Attribute" ]) x.attribute;
    ]

let describe_verified_access_trust_providers_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_verified_access_trust_providers_request_to_query path
    (x : describe_verified_access_trust_providers_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_verified_access_trust_providers_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.verified_access_trust_provider_ids with
      | None -> []
      | Some v ->
          verified_access_trust_provider_id_list_to_query
            (List.append path [ "VerifiedAccessTrustProviderId" ])
            v);
    ]

let describe_verified_access_instances_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_verified_access_instances_request_to_query path
    (x : describe_verified_access_instances_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_verified_access_instances_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.verified_access_instance_ids with
      | None -> []
      | Some v ->
          verified_access_instance_id_list_to_query
            (List.append path [ "VerifiedAccessInstanceId" ])
            v);
    ]

let describe_verified_access_instance_logging_configurations_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_verified_access_instance_logging_configurations_request_to_query path
    (x : describe_verified_access_instance_logging_configurations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_verified_access_instance_logging_configurations_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.verified_access_instance_ids with
      | None -> []
      | Some v ->
          verified_access_instance_id_list_to_query
            (List.append path [ "VerifiedAccessInstanceId" ])
            v);
    ]

let describe_verified_access_group_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_verified_access_groups_request_to_query path
    (x : describe_verified_access_groups_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_verified_access_group_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.verified_access_instance_id with
      | None -> []
      | Some v ->
          verified_access_instance_id_to_query (List.append path [ "VerifiedAccessInstanceId" ]) v);
      (match x.verified_access_group_ids with
      | None -> []
      | Some v ->
          verified_access_group_id_list_to_query (List.append path [ "VerifiedAccessGroupId" ]) v);
    ]

let describe_verified_access_endpoints_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_verified_access_endpoints_request_to_query path
    (x : describe_verified_access_endpoints_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_verified_access_endpoints_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.verified_access_group_id with
      | None -> []
      | Some v -> verified_access_group_id_to_query (List.append path [ "VerifiedAccessGroupId" ]) v);
      (match x.verified_access_instance_id with
      | None -> []
      | Some v ->
          verified_access_instance_id_to_query (List.append path [ "VerifiedAccessInstanceId" ]) v);
      (match x.verified_access_endpoint_ids with
      | None -> []
      | Some v ->
          verified_access_endpoint_id_list_to_query
            (List.append path [ "VerifiedAccessEndpointId" ])
            v);
    ]

let describe_trunk_interface_associations_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_trunk_interface_associations_request_to_query path
    (x : describe_trunk_interface_associations_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_trunk_interface_associations_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.association_ids with
      | None -> []
      | Some v ->
          trunk_interface_association_id_list_to_query (List.append path [ "AssociationId" ]) v);
    ]

let describe_transit_gateways_request_to_query path (x : describe_transit_gateways_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_ids with
      | None -> []
      | Some v ->
          transit_gateway_id_string_list_to_query (List.append path [ "TransitGatewayIds" ]) v);
    ]

let describe_transit_gateway_vpc_attachments_request_to_query path
    (x : describe_transit_gateway_vpc_attachments_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_attachment_ids with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_string_list_to_query
            (List.append path [ "TransitGatewayAttachmentIds" ])
            v);
    ]

let describe_transit_gateway_route_tables_request_to_query path
    (x : describe_transit_gateway_route_tables_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_route_table_ids with
      | None -> []
      | Some v ->
          transit_gateway_route_table_id_string_list_to_query
            (List.append path [ "TransitGatewayRouteTableIds" ])
            v);
    ]

let describe_transit_gateway_route_table_announcements_request_to_query path
    (x : describe_transit_gateway_route_table_announcements_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_route_table_announcement_ids with
      | None -> []
      | Some v ->
          transit_gateway_route_table_announcement_id_string_list_to_query
            (List.append path [ "TransitGatewayRouteTableAnnouncementIds" ])
            v);
    ]

let describe_transit_gateway_policy_tables_request_to_query path
    (x : describe_transit_gateway_policy_tables_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_policy_table_ids with
      | None -> []
      | Some v ->
          transit_gateway_policy_table_id_string_list_to_query
            (List.append path [ "TransitGatewayPolicyTableIds" ])
            v);
    ]

let describe_transit_gateway_peering_attachments_request_to_query path
    (x : describe_transit_gateway_peering_attachments_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_attachment_ids with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_string_list_to_query
            (List.append path [ "TransitGatewayAttachmentIds" ])
            v);
    ]

let describe_transit_gateway_multicast_domains_request_to_query path
    (x : describe_transit_gateway_multicast_domains_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_multicast_domain_ids with
      | None -> []
      | Some v ->
          transit_gateway_multicast_domain_id_string_list_to_query
            (List.append path [ "TransitGatewayMulticastDomainIds" ])
            v);
    ]

let describe_transit_gateway_metering_policies_request_to_query path
    (x : describe_transit_gateway_metering_policies_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_metering_policy_ids with
      | None -> []
      | Some v ->
          transit_gateway_metering_policy_id_string_list_to_query
            (List.append path [ "TransitGatewayMeteringPolicyIds" ])
            v);
    ]

let describe_transit_gateway_connects_request_to_query path
    (x : describe_transit_gateway_connects_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_attachment_ids with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_string_list_to_query
            (List.append path [ "TransitGatewayAttachmentIds" ])
            v);
    ]

let describe_transit_gateway_connect_peers_request_to_query path
    (x : describe_transit_gateway_connect_peers_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_connect_peer_ids with
      | None -> []
      | Some v ->
          transit_gateway_connect_peer_id_string_list_to_query
            (List.append path [ "TransitGatewayConnectPeerIds" ])
            v);
    ]

let describe_transit_gateway_attachments_request_to_query path
    (x : describe_transit_gateway_attachments_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> transit_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.transit_gateway_attachment_ids with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_string_list_to_query
            (List.append path [ "TransitGatewayAttachmentIds" ])
            v);
    ]

let describe_traffic_mirror_targets_request_to_query path
    (x : describe_traffic_mirror_targets_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> traffic_mirroring_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.traffic_mirror_target_ids with
      | None -> []
      | Some v ->
          traffic_mirror_target_id_list_to_query (List.append path [ "TrafficMirrorTargetId" ]) v);
    ]

let describe_traffic_mirror_sessions_request_to_query path
    (x : describe_traffic_mirror_sessions_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> traffic_mirroring_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.traffic_mirror_session_ids with
      | None -> []
      | Some v ->
          traffic_mirror_session_id_list_to_query (List.append path [ "TrafficMirrorSessionId" ]) v);
    ]

let describe_traffic_mirror_filters_request_to_query path
    (x : describe_traffic_mirror_filters_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> traffic_mirroring_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.traffic_mirror_filter_ids with
      | None -> []
      | Some v ->
          traffic_mirror_filter_id_list_to_query (List.append path [ "TrafficMirrorFilterId" ]) v);
    ]

let describe_traffic_mirror_filter_rules_request_to_query path
    (x : describe_traffic_mirror_filter_rules_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> traffic_mirroring_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.traffic_mirror_filter_id with
      | None -> []
      | Some v -> traffic_mirror_filter_id_to_query (List.append path [ "TrafficMirrorFilterId" ]) v);
      (match x.traffic_mirror_filter_rule_ids with
      | None -> []
      | Some v ->
          traffic_mirror_filter_rule_id_list_to_query
            (List.append path [ "TrafficMirrorFilterRuleId" ])
            v);
    ]

let describe_tags_request_to_query path (x : describe_tags_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_subnets_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_subnets_request_to_query path (x : describe_subnets_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> describe_subnets_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.subnet_ids with
      | None -> []
      | Some v -> subnet_id_string_list_to_query (List.append path [ "SubnetId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_store_image_tasks_request_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_store_image_tasks_request_to_query path (x : describe_store_image_tasks_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_store_image_tasks_request_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.image_ids with
      | None -> []
      | Some v -> image_id_list_to_query (List.append path [ "ImageId" ]) v);
    ]

let describe_stale_security_groups_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_stale_security_groups_next_token_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let describe_stale_security_groups_request_to_query path
    (x : describe_stale_security_groups_request) =
  List.concat
    [
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.next_token with
      | None -> []
      | Some v ->
          describe_stale_security_groups_next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_stale_security_groups_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_spot_price_history_request_to_query path (x : describe_spot_price_history_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.product_descriptions with
      | None -> []
      | Some v -> product_description_list_to_query (List.append path [ "ProductDescription" ]) v);
      (match x.instance_types with
      | None -> []
      | Some v -> instance_type_list_to_query (List.append path [ "InstanceType" ]) v);
      (match x.end_time with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "StartTime" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
    ]

let describe_spot_instance_requests_request_to_query path
    (x : describe_spot_instance_requests_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.spot_instance_request_ids with
      | None -> []
      | Some v ->
          spot_instance_request_id_list_to_query (List.append path [ "SpotInstanceRequestId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
    ]

let describe_spot_fleet_requests_request_to_query path (x : describe_spot_fleet_requests_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.spot_fleet_request_ids with
      | None -> []
      | Some v -> spot_fleet_request_id_list_to_query (List.append path [ "SpotFleetRequestId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_spot_fleet_request_history_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_spot_fleet_request_history_request_to_query path
    (x : describe_spot_fleet_request_history_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_spot_fleet_request_history_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      date_time_to_query (List.append path [ "StartTime" ]) x.start_time;
      (match x.event_type with
      | None -> []
      | Some v -> event_type_to_query (List.append path [ "EventType" ]) v);
      spot_fleet_request_id_to_query
        (List.append path [ "SpotFleetRequestId" ])
        x.spot_fleet_request_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_spot_fleet_instances_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_spot_fleet_instances_request_to_query path (x : describe_spot_fleet_instances_request)
    =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_spot_fleet_instances_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      spot_fleet_request_id_to_query
        (List.append path [ "SpotFleetRequestId" ])
        x.spot_fleet_request_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_spot_datafeed_subscription_request_to_query path
    (x : describe_spot_datafeed_subscription_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_snapshots_request_to_query path (x : describe_snapshots_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.snapshot_ids with
      | None -> []
      | Some v -> snapshot_id_string_list_to_query (List.append path [ "SnapshotId" ]) v);
      (match x.restorable_by_user_ids with
      | None -> []
      | Some v -> restorable_by_string_list_to_query (List.append path [ "RestorableBy" ]) v);
      (match x.owner_ids with
      | None -> []
      | Some v -> owner_string_list_to_query (List.append path [ "Owner" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
    ]

let describe_snapshot_tier_status_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_snapshot_tier_status_request_to_query path (x : describe_snapshot_tier_status_request)
    =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_snapshot_tier_status_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_snapshot_attribute_request_to_query path (x : describe_snapshot_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      snapshot_id_to_query (List.append path [ "SnapshotId" ]) x.snapshot_id;
      snapshot_attribute_name_to_query (List.append path [ "Attribute" ]) x.attribute;
    ]

let describe_service_link_virtual_interfaces_request_to_query path
    (x : describe_service_link_virtual_interfaces_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> service_link_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.service_link_virtual_interface_ids with
      | None -> []
      | Some v ->
          service_link_virtual_interface_id_set_to_query
            (List.append path [ "ServiceLinkVirtualInterfaceId" ])
            v);
    ]

let describe_security_groups_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_security_groups_request_to_query path (x : describe_security_groups_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_security_groups_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.group_names with
      | None -> []
      | Some v -> group_name_string_list_to_query (List.append path [ "GroupName" ]) v);
      (match x.group_ids with
      | None -> []
      | Some v -> group_id_string_list_to_query (List.append path [ "GroupId" ]) v);
    ]

let describe_security_group_vpc_associations_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_security_group_vpc_associations_request_to_query path
    (x : describe_security_group_vpc_associations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_security_group_vpc_associations_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_security_group_rules_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_security_group_rules_request_to_query path (x : describe_security_group_rules_request)
    =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_security_group_rules_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.security_group_rule_ids with
      | None -> []
      | Some v ->
          security_group_rule_id_list_to_query (List.append path [ "SecurityGroupRuleId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_security_group_references_request_to_query path
    (x : describe_security_group_references_request) =
  List.concat
    [
      group_ids_to_query (List.append path [ "GroupId" ]) x.group_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_secondary_subnets_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_secondary_subnets_request_to_query path (x : describe_secondary_subnets_request) =
  List.concat
    [
      (match x.secondary_subnet_ids with
      | None -> []
      | Some v -> secondary_subnet_id_list_to_query (List.append path [ "SecondarySubnetId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_secondary_subnets_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_secondary_networks_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_secondary_networks_request_to_query path (x : describe_secondary_networks_request) =
  List.concat
    [
      (match x.secondary_network_ids with
      | None -> []
      | Some v -> secondary_network_id_list_to_query (List.append path [ "SecondaryNetworkId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_secondary_networks_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_secondary_interfaces_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_secondary_interfaces_request_to_query path (x : describe_secondary_interfaces_request)
    =
  List.concat
    [
      (match x.secondary_interface_ids with
      | None -> []
      | Some v ->
          secondary_interface_id_list_to_query (List.append path [ "SecondaryInterfaceId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_secondary_interfaces_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_scheduled_instances_request_to_query path (x : describe_scheduled_instances_request) =
  List.concat
    [
      (match x.slot_start_time_range with
      | None -> []
      | Some v ->
          slot_start_time_range_request_to_query (List.append path [ "SlotStartTimeRange" ]) v);
      (match x.scheduled_instance_ids with
      | None -> []
      | Some v ->
          scheduled_instance_id_request_set_to_query (List.append path [ "ScheduledInstanceId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_scheduled_instance_availability_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_scheduled_instance_availability_request_to_query path
    (x : describe_scheduled_instance_availability_request) =
  List.concat
    [
      scheduled_instance_recurrence_request_to_query
        (List.append path [ "Recurrence" ])
        x.recurrence;
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.min_slot_duration_in_hours with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MinSlotDurationInHours" ]) v);
      (match x.max_slot_duration_in_hours with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxSlotDurationInHours" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_scheduled_instance_availability_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      slot_date_time_range_request_to_query
        (List.append path [ "FirstSlotStartTimeRange" ])
        x.first_slot_start_time_range;
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_route_tables_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_route_tables_request_to_query path (x : describe_route_tables_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.route_table_ids with
      | None -> []
      | Some v -> route_table_id_string_list_to_query (List.append path [ "RouteTableId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> describe_route_tables_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
    ]

let describe_route_servers_request_to_query path (x : describe_route_servers_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> route_server_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.route_server_ids with
      | None -> []
      | Some v -> route_server_ids_list_to_query (List.append path [ "RouteServerId" ]) v);
    ]

let describe_route_server_peers_request_to_query path (x : describe_route_server_peers_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> route_server_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.route_server_peer_ids with
      | None -> []
      | Some v -> route_server_peer_ids_list_to_query (List.append path [ "RouteServerPeerId" ]) v);
    ]

let describe_route_server_endpoints_request_to_query path
    (x : describe_route_server_endpoints_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> route_server_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.route_server_endpoint_ids with
      | None -> []
      | Some v ->
          route_server_endpoint_ids_list_to_query (List.append path [ "RouteServerEndpointId" ]) v);
    ]

let describe_reserved_instances_request_to_query path (x : describe_reserved_instances_request) =
  List.concat
    [
      (match x.offering_type with
      | None -> []
      | Some v -> offering_type_values_to_query (List.append path [ "OfferingType" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.reserved_instances_ids with
      | None -> []
      | Some v ->
          reserved_instances_id_string_list_to_query (List.append path [ "ReservedInstancesId" ]) v);
      (match x.offering_class with
      | None -> []
      | Some v -> offering_class_type_to_query (List.append path [ "OfferingClass" ]) v);
    ]

let describe_reserved_instances_offerings_request_to_query path
    (x : describe_reserved_instances_offerings_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.offering_type with
      | None -> []
      | Some v -> offering_type_values_to_query (List.append path [ "OfferingType" ]) v);
      (match x.instance_tenancy with
      | None -> []
      | Some v -> tenancy_to_query (List.append path [ "InstanceTenancy" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.reserved_instances_offering_ids with
      | None -> []
      | Some v ->
          reserved_instances_offering_id_string_list_to_query
            (List.append path [ "ReservedInstancesOfferingId" ])
            v);
      (match x.product_description with
      | None -> []
      | Some v -> ri_product_description_to_query (List.append path [ "ProductDescription" ]) v);
      (match x.offering_class with
      | None -> []
      | Some v -> offering_class_type_to_query (List.append path [ "OfferingClass" ]) v);
      (match x.min_duration with
      | None -> []
      | Some v -> long_to_query (List.append path [ "MinDuration" ]) v);
      (match x.max_instance_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxInstanceCount" ]) v);
      (match x.max_duration with
      | None -> []
      | Some v -> long_to_query (List.append path [ "MaxDuration" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> instance_type_to_query (List.append path [ "InstanceType" ]) v);
      (match x.include_marketplace with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeMarketplace" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let describe_reserved_instances_modifications_request_to_query path
    (x : describe_reserved_instances_modifications_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.reserved_instances_modification_ids with
      | None -> []
      | Some v ->
          reserved_instances_modification_id_string_list_to_query
            (List.append path [ "ReservedInstancesModificationId" ])
            v);
    ]

let describe_reserved_instances_listings_request_to_query path
    (x : describe_reserved_instances_listings_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.reserved_instances_listing_id with
      | None -> []
      | Some v ->
          reserved_instances_listing_id_to_query
            (List.append path [ "ReservedInstancesListingId" ])
            v);
      (match x.reserved_instances_id with
      | None -> []
      | Some v -> reservation_id_to_query (List.append path [ "ReservedInstancesId" ]) v);
    ]

let describe_replace_root_volume_tasks_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_replace_root_volume_tasks_request_to_query path
    (x : describe_replace_root_volume_tasks_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_replace_root_volume_tasks_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.replace_root_volume_task_ids with
      | None -> []
      | Some v ->
          replace_root_volume_task_ids_to_query (List.append path [ "ReplaceRootVolumeTaskId" ]) v);
    ]

let describe_regions_request_to_query path (x : describe_regions_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.all_regions with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AllRegions" ]) v);
      (match x.region_names with
      | None -> []
      | Some v -> region_name_string_list_to_query (List.append path [ "RegionName" ]) v);
    ]

let describe_public_ipv4_pools_request_to_query path (x : describe_public_ipv4_pools_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> pool_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.pool_ids with
      | None -> []
      | Some v -> public_ipv4_pool_id_string_list_to_query (List.append path [ "PoolId" ]) v);
    ]

let describe_principal_id_format_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_principal_id_format_request_to_query path (x : describe_principal_id_format_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_principal_id_format_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.resources with
      | None -> []
      | Some v -> resource_list_to_query (List.append path [ "Resource" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_prefix_lists_request_to_query path (x : describe_prefix_lists_request) =
  List.concat
    [
      (match x.prefix_list_ids with
      | None -> []
      | Some v ->
          prefix_list_resource_id_string_list_to_query (List.append path [ "PrefixListId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_placement_groups_request_to_query path (x : describe_placement_groups_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.group_names with
      | None -> []
      | Some v -> placement_group_string_list_to_query (List.append path [ "GroupName" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.group_ids with
      | None -> []
      | Some v -> placement_group_id_string_list_to_query (List.append path [ "GroupId" ]) v);
    ]

let describe_outpost_lags_request_to_query path (x : describe_outpost_lags_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> outpost_lag_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.outpost_lag_ids with
      | None -> []
      | Some v -> outpost_lag_id_set_to_query (List.append path [ "OutpostLagId" ]) v);
    ]

let describe_network_interfaces_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_network_interfaces_request_to_query path (x : describe_network_interfaces_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.network_interface_ids with
      | None -> []
      | Some v -> network_interface_id_list_to_query (List.append path [ "NetworkInterfaceId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.include_managed_resources with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeManagedResources" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_network_interfaces_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
    ]

let describe_network_interface_permissions_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_network_interface_permissions_request_to_query path
    (x : describe_network_interface_permissions_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_network_interface_permissions_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.network_interface_permission_ids with
      | None -> []
      | Some v ->
          network_interface_permission_id_list_to_query
            (List.append path [ "NetworkInterfacePermissionId" ])
            v);
    ]

let describe_network_interface_attribute_request_to_query path
    (x : describe_network_interface_attribute_request) =
  List.concat
    [
      (match x.attribute with
      | None -> []
      | Some v -> network_interface_attribute_to_query (List.append path [ "Attribute" ]) v);
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_network_insights_paths_request_to_query path
    (x : describe_network_insights_paths_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> network_insights_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.network_insights_path_ids with
      | None -> []
      | Some v ->
          network_insights_path_id_list_to_query (List.append path [ "NetworkInsightsPathId" ]) v);
    ]

let describe_network_insights_analyses_request_to_query path
    (x : describe_network_insights_analyses_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> network_insights_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.analysis_end_time with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "AnalysisEndTime" ]) v);
      (match x.analysis_start_time with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "AnalysisStartTime" ]) v);
      (match x.network_insights_path_id with
      | None -> []
      | Some v -> network_insights_path_id_to_query (List.append path [ "NetworkInsightsPathId" ]) v);
      (match x.network_insights_analysis_ids with
      | None -> []
      | Some v ->
          network_insights_analysis_id_list_to_query
            (List.append path [ "NetworkInsightsAnalysisId" ])
            v);
    ]

let describe_network_insights_access_scopes_request_to_query path
    (x : describe_network_insights_access_scopes_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> network_insights_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.network_insights_access_scope_ids with
      | None -> []
      | Some v ->
          network_insights_access_scope_id_list_to_query
            (List.append path [ "NetworkInsightsAccessScopeId" ])
            v);
    ]

let describe_network_insights_access_scope_analyses_request_to_query path
    (x : describe_network_insights_access_scope_analyses_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> network_insights_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.analysis_start_time_end with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "AnalysisStartTimeEnd" ]) v);
      (match x.analysis_start_time_begin with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "AnalysisStartTimeBegin" ]) v);
      (match x.network_insights_access_scope_id with
      | None -> []
      | Some v ->
          network_insights_access_scope_id_to_query
            (List.append path [ "NetworkInsightsAccessScopeId" ])
            v);
      (match x.network_insights_access_scope_analysis_ids with
      | None -> []
      | Some v ->
          network_insights_access_scope_analysis_id_list_to_query
            (List.append path [ "NetworkInsightsAccessScopeAnalysisId" ])
            v);
    ]

let describe_network_acls_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_network_acls_request_to_query path (x : describe_network_acls_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.network_acl_ids with
      | None -> []
      | Some v -> network_acl_id_string_list_to_query (List.append path [ "NetworkAclId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> describe_network_acls_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
    ]

let describe_nat_gateways_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_nat_gateways_request_to_query path (x : describe_nat_gateways_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.nat_gateway_ids with
      | None -> []
      | Some v -> nat_gateway_id_string_list_to_query (List.append path [ "NatGatewayId" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> describe_nat_gateways_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filter with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_moving_addresses_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_moving_addresses_request_to_query path (x : describe_moving_addresses_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_moving_addresses_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.public_ips with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "PublicIp" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_managed_prefix_lists_request_to_query path (x : describe_managed_prefix_lists_request)
    =
  List.concat
    [
      (match x.prefix_list_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "PrefixListId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> prefix_list_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_mac_modification_tasks_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_mac_modification_tasks_request_to_query path
    (x : describe_mac_modification_tasks_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_mac_modification_tasks_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.mac_modification_task_ids with
      | None -> []
      | Some v ->
          mac_modification_task_id_list_to_query (List.append path [ "MacModificationTaskId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_mac_hosts_request_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_mac_hosts_request_to_query path (x : describe_mac_hosts_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_mac_hosts_request_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.host_ids with
      | None -> []
      | Some v -> request_host_id_list_to_query (List.append path [ "HostId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_locked_snapshots_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_locked_snapshots_request_to_query path (x : describe_locked_snapshots_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.snapshot_ids with
      | None -> []
      | Some v -> snapshot_id_string_list_to_query (List.append path [ "SnapshotId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_locked_snapshots_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_local_gateways_request_to_query path (x : describe_local_gateways_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> local_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.local_gateway_ids with
      | None -> []
      | Some v -> local_gateway_id_set_to_query (List.append path [ "LocalGatewayId" ]) v);
    ]

let describe_local_gateway_virtual_interfaces_request_to_query path
    (x : describe_local_gateway_virtual_interfaces_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> local_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.local_gateway_virtual_interface_ids with
      | None -> []
      | Some v ->
          local_gateway_virtual_interface_id_set_to_query
            (List.append path [ "LocalGatewayVirtualInterfaceId" ])
            v);
    ]

let describe_local_gateway_virtual_interface_groups_request_to_query path
    (x : describe_local_gateway_virtual_interface_groups_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> local_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.local_gateway_virtual_interface_group_ids with
      | None -> []
      | Some v ->
          local_gateway_virtual_interface_group_id_set_to_query
            (List.append path [ "LocalGatewayVirtualInterfaceGroupId" ])
            v);
    ]

let describe_local_gateway_route_tables_request_to_query path
    (x : describe_local_gateway_route_tables_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> local_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.local_gateway_route_table_ids with
      | None -> []
      | Some v ->
          local_gateway_route_table_id_set_to_query
            (List.append path [ "LocalGatewayRouteTableId" ])
            v);
    ]

let describe_local_gateway_route_table_vpc_associations_request_to_query path
    (x : describe_local_gateway_route_table_vpc_associations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> local_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.local_gateway_route_table_vpc_association_ids with
      | None -> []
      | Some v ->
          local_gateway_route_table_vpc_association_id_set_to_query
            (List.append path [ "LocalGatewayRouteTableVpcAssociationId" ])
            v);
    ]

let describe_local_gateway_route_table_virtual_interface_group_associations_request_to_query path
    (x : describe_local_gateway_route_table_virtual_interface_group_associations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> local_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.local_gateway_route_table_virtual_interface_group_association_ids with
      | None -> []
      | Some v ->
          local_gateway_route_table_virtual_interface_group_association_id_set_to_query
            (List.append path [ "LocalGatewayRouteTableVirtualInterfaceGroupAssociationId" ])
            v);
    ]

let describe_launch_templates_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_launch_templates_request_to_query path (x : describe_launch_templates_request) =
  List.concat
    [
      (match x.include_managed_resources with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeManagedResources" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_launch_templates_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.launch_template_names with
      | None -> []
      | Some v ->
          launch_template_name_string_list_to_query (List.append path [ "LaunchTemplateName" ]) v);
      (match x.launch_template_ids with
      | None -> []
      | Some v ->
          launch_template_id_string_list_to_query (List.append path [ "LaunchTemplateId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_launch_template_versions_request_to_query path
    (x : describe_launch_template_versions_request) =
  List.concat
    [
      (match x.include_managed_resources with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeManagedResources" ]) v);
      (match x.resolve_alias with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ResolveAlias" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MaxVersion" ]) v);
      (match x.min_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MinVersion" ]) v);
      (match x.versions with
      | None -> []
      | Some v -> version_string_list_to_query (List.append path [ "LaunchTemplateVersion" ]) v);
      (match x.launch_template_name with
      | None -> []
      | Some v -> launch_template_name_to_query (List.append path [ "LaunchTemplateName" ]) v);
      (match x.launch_template_id with
      | None -> []
      | Some v -> launch_template_id_to_query (List.append path [ "LaunchTemplateId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_key_pairs_request_to_query path (x : describe_key_pairs_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.include_public_key with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludePublicKey" ]) v);
      (match x.key_pair_ids with
      | None -> []
      | Some v -> key_pair_id_string_list_to_query (List.append path [ "KeyPairId" ]) v);
      (match x.key_names with
      | None -> []
      | Some v -> key_name_string_list_to_query (List.append path [ "KeyName" ]) v);
    ]

let describe_ipv6_pools_request_to_query path (x : describe_ipv6_pools_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipv6_pool_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.pool_ids with
      | None -> []
      | Some v -> ipv6_pool_id_list_to_query (List.append path [ "PoolId" ]) v);
    ]

let describe_ipams_request_to_query path (x : describe_ipams_request) =
  List.concat
    [
      (match x.ipam_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "IpamId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_ipam_scopes_request_to_query path (x : describe_ipam_scopes_request) =
  List.concat
    [
      (match x.ipam_scope_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "IpamScopeId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_ipam_resource_discovery_associations_request_to_query path
    (x : describe_ipam_resource_discovery_associations_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.ipam_resource_discovery_association_ids with
      | None -> []
      | Some v ->
          value_string_list_to_query (List.append path [ "IpamResourceDiscoveryAssociationId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_ipam_resource_discoveries_request_to_query path
    (x : describe_ipam_resource_discoveries_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.ipam_resource_discovery_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "IpamResourceDiscoveryId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_ipam_prefix_list_resolvers_request_to_query path
    (x : describe_ipam_prefix_list_resolvers_request) =
  List.concat
    [
      (match x.ipam_prefix_list_resolver_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "IpamPrefixListResolverId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_ipam_prefix_list_resolver_targets_request_to_query path
    (x : describe_ipam_prefix_list_resolver_targets_request) =
  List.concat
    [
      (match x.ipam_prefix_list_resolver_id with
      | None -> []
      | Some v ->
          ipam_prefix_list_resolver_id_to_query (List.append path [ "IpamPrefixListResolverId" ]) v);
      (match x.ipam_prefix_list_resolver_target_ids with
      | None -> []
      | Some v ->
          value_string_list_to_query (List.append path [ "IpamPrefixListResolverTargetId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_ipam_pools_request_to_query path (x : describe_ipam_pools_request) =
  List.concat
    [
      (match x.ipam_pool_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "IpamPoolId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_ipam_pool_allocations_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_ipam_pool_allocations_request_to_query path
    (x : describe_ipam_pool_allocations_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_ipam_pool_allocations_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.ipam_pool_allocation_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "IpamPoolAllocationId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_ipam_policies_request_to_query path (x : describe_ipam_policies_request) =
  List.concat
    [
      (match x.ipam_policy_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "IpamPolicyId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_ipam_external_resource_verification_tokens_request_to_query path
    (x : describe_ipam_external_resource_verification_tokens_request) =
  List.concat
    [
      (match x.ipam_external_resource_verification_token_ids with
      | None -> []
      | Some v ->
          value_string_list_to_query
            (List.append path [ "IpamExternalResourceVerificationTokenId" ])
            v);
      (match x.max_results with
      | None -> []
      | Some v -> ipam_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_ipam_byoasn_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_ipam_byoasn_request_to_query path (x : describe_ipam_byoasn_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> describe_ipam_byoasn_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_internet_gateways_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_internet_gateways_request_to_query path (x : describe_internet_gateways_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.internet_gateway_ids with
      | None -> []
      | Some v -> internet_gateway_id_list_to_query (List.append path [ "InternetGatewayId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_internet_gateways_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
    ]

let describe_instances_request_to_query path (x : describe_instances_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.include_managed_resources with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeManagedResources" ]) v);
      (match x.instance_ids with
      | None -> []
      | Some v -> instance_id_string_list_to_query (List.append path [ "InstanceId" ]) v);
    ]

let dit_max_results_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_instance_types_request_to_query path (x : describe_instance_types_request) =
  List.concat
    [
      (match x.include_unsupported_in_region with
      | None -> []
      | Some v ->
          include_unsupported_in_region_to_query
            (List.append path [ "IncludeUnsupportedInRegion" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> dit_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.instance_types with
      | None -> []
      | Some v -> request_instance_type_list_to_query (List.append path [ "InstanceType" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let dito_max_results_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_instance_type_offerings_request_to_query path
    (x : describe_instance_type_offerings_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> dito_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.location_type with
      | None -> []
      | Some v -> location_type_to_query (List.append path [ "LocationType" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_instance_topology_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_instance_topology_instance_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query instance_id_to_query path xs

let describe_instance_topology_group_name_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query placement_group_name_to_query path
    xs

let describe_instance_topology_request_to_query path (x : describe_instance_topology_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.group_names with
      | None -> []
      | Some v ->
          describe_instance_topology_group_name_set_to_query (List.append path [ "GroupName" ]) v);
      (match x.instance_ids with
      | None -> []
      | Some v ->
          describe_instance_topology_instance_id_set_to_query (List.append path [ "InstanceId" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_instance_topology_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_instance_status_request_to_query path (x : describe_instance_status_request) =
  List.concat
    [
      (match x.include_all_instances with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeAllInstances" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.include_managed_resources with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeManagedResources" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.instance_ids with
      | None -> []
      | Some v -> instance_id_string_list_to_query (List.append path [ "InstanceId" ]) v);
    ]

let describe_instance_sql_ha_states_request_max_results_integer_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_instance_sql_ha_states_request_to_query path
    (x : describe_instance_sql_ha_states_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_instance_sql_ha_states_request_max_results_integer_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.instance_ids with
      | None -> []
      | Some v -> instance_id_string_list_to_query (List.append path [ "InstanceId" ]) v);
    ]

let describe_instance_sql_ha_history_states_request_to_query path
    (x : describe_instance_sql_ha_history_states_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_instance_sql_ha_states_request_max_results_integer_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.end_time with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "StartTime" ]) v);
      (match x.instance_ids with
      | None -> []
      | Some v -> instance_id_string_list_to_query (List.append path [ "InstanceId" ]) v);
    ]

let describe_instance_image_metadata_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_instance_image_metadata_request_to_query path
    (x : describe_instance_image_metadata_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_instance_image_metadata_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.instance_ids with
      | None -> []
      | Some v -> instance_id_string_list_to_query (List.append path [ "InstanceId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_instance_event_windows_request_to_query path
    (x : describe_instance_event_windows_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> result_range_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.instance_event_window_ids with
      | None -> []
      | Some v ->
          instance_event_window_id_set_to_query (List.append path [ "InstanceEventWindowId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_instance_event_notification_attributes_request_to_query path
    (x : describe_instance_event_notification_attributes_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_instance_credit_specifications_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_instance_credit_specifications_request_to_query path
    (x : describe_instance_credit_specifications_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_instance_credit_specifications_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.instance_ids with
      | None -> []
      | Some v -> instance_id_string_list_to_query (List.append path [ "InstanceId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_instance_connect_endpoints_request_to_query path
    (x : describe_instance_connect_endpoints_request) =
  List.concat
    [
      (match x.instance_connect_endpoint_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "InstanceConnectEndpointId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          instance_connect_endpoint_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_instance_attribute_request_to_query path (x : describe_instance_attribute_request) =
  List.concat
    [
      instance_attribute_name_to_query (List.append path [ "Attribute" ]) x.attribute;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_import_snapshot_tasks_request_to_query path
    (x : describe_import_snapshot_tasks_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.import_task_ids with
      | None -> []
      | Some v -> import_snapshot_task_id_list_to_query (List.append path [ "ImportTaskId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_import_image_tasks_request_to_query path (x : describe_import_image_tasks_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.import_task_ids with
      | None -> []
      | Some v -> import_task_id_list_to_query (List.append path [ "ImportTaskId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_images_request_to_query path (x : describe_images_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.include_disabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeDisabled" ]) v);
      (match x.include_deprecated with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeDeprecated" ]) v);
      (match x.owners with
      | None -> []
      | Some v -> owner_string_list_to_query (List.append path [ "Owner" ]) v);
      (match x.image_ids with
      | None -> []
      | Some v -> image_id_string_list_to_query (List.append path [ "ImageId" ]) v);
      (match x.executable_users with
      | None -> []
      | Some v -> executable_by_string_list_to_query (List.append path [ "ExecutableBy" ]) v);
    ]

let describe_image_usage_reports_image_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query image_id_to_query path xs

let describe_image_usage_reports_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_image_usage_reports_request_to_query path (x : describe_image_usage_reports_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_image_usage_reports_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.report_ids with
      | None -> []
      | Some v -> image_usage_report_id_string_list_to_query (List.append path [ "ReportId" ]) v);
      (match x.image_ids with
      | None -> []
      | Some v ->
          describe_image_usage_reports_image_id_string_list_to_query
            (List.append path [ "ImageId" ]) v);
    ]

let describe_image_usage_report_entries_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_image_usage_report_entries_request_to_query path
    (x : describe_image_usage_report_entries_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_image_usage_report_entries_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.report_ids with
      | None -> []
      | Some v -> image_usage_report_id_string_list_to_query (List.append path [ "ReportId" ]) v);
      (match x.image_ids with
      | None -> []
      | Some v ->
          describe_image_usage_reports_image_id_string_list_to_query
            (List.append path [ "ImageId" ]) v);
    ]

let describe_image_references_image_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query image_id_to_query path xs

let describe_image_references_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_image_references_request_to_query path (x : describe_image_references_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_image_references_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.resource_types with
      | None -> []
      | Some v -> resource_type_request_list_to_query (List.append path [ "ResourceType" ]) v);
      (match x.include_all_resource_types with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeAllResourceTypes" ]) v);
      describe_image_references_image_id_string_list_to_query (List.append path [ "ImageId" ])
        x.image_ids;
    ]

let describe_image_attribute_request_to_query path (x : describe_image_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
      image_attribute_name_to_query (List.append path [ "Attribute" ]) x.attribute;
    ]

let describe_identity_id_format_request_to_query path (x : describe_identity_id_format_request) =
  List.concat
    [
      string__to_query (List.append path [ "PrincipalArn" ]) x.principal_arn;
      (match x.resource with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Resource" ]) v);
    ]

let describe_id_format_request_to_query path (x : describe_id_format_request) =
  List.concat
    [
      (match x.resource with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Resource" ]) v);
    ]

let association_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    iam_instance_profile_association_id_to_query path xs

let describe_iam_instance_profile_associations_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_iam_instance_profile_associations_request_to_query path
    (x : describe_iam_instance_profile_associations_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_iam_instance_profile_associations_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.association_ids with
      | None -> []
      | Some v -> association_id_list_to_query (List.append path [ "AssociationId" ]) v);
    ]

let describe_hosts_request_to_query path (x : describe_hosts_request) =
  List.concat
    [
      (match x.filter with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.host_ids with
      | None -> []
      | Some v -> request_host_id_list_to_query (List.append path [ "HostId" ]) v);
    ]

let describe_host_reservations_request_to_query path (x : describe_host_reservations_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.host_reservation_id_set with
      | None -> []
      | Some v -> host_reservation_id_set_to_query (List.append path [ "HostReservationIdSet" ]) v);
      (match x.filter with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_host_reservations_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_host_reservation_offerings_request_to_query path
    (x : describe_host_reservation_offerings_request) =
  List.concat
    [
      (match x.offering_id with
      | None -> []
      | Some v -> offering_id_to_query (List.append path [ "OfferingId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.min_duration with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MinDuration" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_host_reservations_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.max_duration with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxDuration" ]) v);
      (match x.filter with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_future_capacity_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_fpga_images_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_fpga_images_request_to_query path (x : describe_fpga_images_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v -> describe_fpga_images_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.owners with
      | None -> []
      | Some v -> owner_string_list_to_query (List.append path [ "Owner" ]) v);
      (match x.fpga_image_ids with
      | None -> []
      | Some v -> fpga_image_id_list_to_query (List.append path [ "FpgaImageId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_fpga_image_attribute_request_to_query path (x : describe_fpga_image_attribute_request)
    =
  List.concat
    [
      fpga_image_attribute_name_to_query (List.append path [ "Attribute" ]) x.attribute;
      fpga_image_id_to_query (List.append path [ "FpgaImageId" ]) x.fpga_image_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_flow_logs_request_to_query path (x : describe_flow_logs_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.flow_log_ids with
      | None -> []
      | Some v -> flow_log_id_list_to_query (List.append path [ "FlowLogId" ]) v);
      (match x.filter with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_fleets_request_to_query path (x : describe_fleets_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.fleet_ids with
      | None -> []
      | Some v -> fleet_id_set_to_query (List.append path [ "FleetId" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_fleet_instances_request_to_query path (x : describe_fleet_instances_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      fleet_id_to_query (List.append path [ "FleetId" ]) x.fleet_id;
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_fleet_history_request_to_query path (x : describe_fleet_history_request) =
  List.concat
    [
      date_time_to_query (List.append path [ "StartTime" ]) x.start_time;
      fleet_id_to_query (List.append path [ "FleetId" ]) x.fleet_id;
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxResults" ]) v);
      (match x.event_type with
      | None -> []
      | Some v -> fleet_event_type_to_query (List.append path [ "EventType" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_fast_snapshot_restores_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_fast_snapshot_restores_request_to_query path
    (x : describe_fast_snapshot_restores_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_fast_snapshot_restores_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_fast_launch_images_request_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_fast_launch_images_request_to_query path (x : describe_fast_launch_images_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_fast_launch_images_request_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.image_ids with
      | None -> []
      | Some v -> fast_launch_image_id_list_to_query (List.append path [ "ImageId" ]) v);
    ]

let describe_export_tasks_request_to_query path (x : describe_export_tasks_request) =
  List.concat
    [
      (match x.export_task_ids with
      | None -> []
      | Some v -> export_task_id_string_list_to_query (List.append path [ "ExportTaskId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
    ]

let describe_export_image_tasks_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_export_image_tasks_request_to_query path (x : describe_export_image_tasks_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_export_image_tasks_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.export_image_task_ids with
      | None -> []
      | Some v -> export_image_task_id_list_to_query (List.append path [ "ExportImageTaskId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_elastic_gpus_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_elastic_gpus_request_to_query path (x : describe_elastic_gpus_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> describe_elastic_gpus_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.elastic_gpu_ids with
      | None -> []
      | Some v -> elastic_gpu_id_set_to_query (List.append path [ "ElasticGpuId" ]) v);
    ]

let describe_egress_only_internet_gateways_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_egress_only_internet_gateways_request_to_query path
    (x : describe_egress_only_internet_gateways_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_egress_only_internet_gateways_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.egress_only_internet_gateway_ids with
      | None -> []
      | Some v ->
          egress_only_internet_gateway_id_list_to_query
            (List.append path [ "EgressOnlyInternetGatewayId" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_dhcp_options_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_dhcp_options_request_to_query path (x : describe_dhcp_options_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> describe_dhcp_options_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.dhcp_options_ids with
      | None -> []
      | Some v -> dhcp_options_id_string_list_to_query (List.append path [ "DhcpOptionsId" ]) v);
    ]

let declarative_policies_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_declarative_policies_reports_request_to_query path
    (x : describe_declarative_policies_reports_request) =
  List.concat
    [
      (match x.report_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "ReportId" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> declarative_policies_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let customer_gateway_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query customer_gateway_id_to_query path
    xs

let describe_customer_gateways_request_to_query path (x : describe_customer_gateways_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.customer_gateway_ids with
      | None -> []
      | Some v ->
          customer_gateway_id_string_list_to_query (List.append path [ "CustomerGatewayId" ]) v);
    ]

let conversion_task_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let conversion_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query conversion_task_id_to_query path xs

let describe_conversion_tasks_request_to_query path (x : describe_conversion_tasks_request) =
  List.concat
    [
      (match x.conversion_task_ids with
      | None -> []
      | Some v -> conversion_id_string_list_to_query (List.append path [ "ConversionTaskId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let coip_pool_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query ipv4_pool_coip_id_to_query path xs

let describe_coip_pools_request_to_query path (x : describe_coip_pools_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> coip_pool_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.pool_ids with
      | None -> []
      | Some v -> coip_pool_id_set_to_query (List.append path [ "PoolId" ]) v);
    ]

let describe_client_vpn_target_networks_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_client_vpn_target_networks_request_to_query path
    (x : describe_client_vpn_target_networks_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_client_vpn_target_networks_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.association_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "AssociationIds" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let describe_client_vpn_routes_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_client_vpn_routes_request_to_query path (x : describe_client_vpn_routes_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_client_vpn_routes_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let client_vpn_endpoint_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query client_vpn_endpoint_id_to_query
    path xs

let describe_client_vpn_endpoint_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_client_vpn_endpoints_request_to_query path (x : describe_client_vpn_endpoints_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_client_vpn_endpoint_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.client_vpn_endpoint_ids with
      | None -> []
      | Some v ->
          client_vpn_endpoint_id_list_to_query (List.append path [ "ClientVpnEndpointId" ]) v);
    ]

let describe_client_vpn_connections_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_client_vpn_connections_request_to_query path
    (x : describe_client_vpn_connections_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_client_vpn_connections_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let describe_client_vpn_authorization_rules_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_client_vpn_authorization_rules_request_to_query path
    (x : describe_client_vpn_authorization_rules_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_client_vpn_authorization_rules_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let describe_classic_link_instances_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_classic_link_instances_request_to_query path
    (x : describe_classic_link_instances_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_classic_link_instances_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.instance_ids with
      | None -> []
      | Some v -> instance_id_string_list_to_query (List.append path [ "InstanceId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let carrier_gateway_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query carrier_gateway_id_to_query path xs

let carrier_gateway_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_carrier_gateways_request_to_query path (x : describe_carrier_gateways_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> carrier_gateway_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.carrier_gateway_ids with
      | None -> []
      | Some v -> carrier_gateway_id_set_to_query (List.append path [ "CarrierGatewayId" ]) v);
    ]

let describe_capacity_reservations_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_capacity_reservations_request_to_query path
    (x : describe_capacity_reservations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_capacity_reservations_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.capacity_reservation_ids with
      | None -> []
      | Some v ->
          capacity_reservation_id_set_to_query (List.append path [ "CapacityReservationId" ]) v);
    ]

let describe_capacity_reservation_topology_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_capacity_reservation_topology_request_to_query path
    (x : describe_capacity_reservation_topology_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.capacity_reservation_ids with
      | None -> []
      | Some v ->
          capacity_reservation_id_set_to_query (List.append path [ "CapacityReservationId" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_capacity_reservation_topology_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let capacity_reservation_fleet_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    capacity_reservation_fleet_id_to_query path xs

let describe_capacity_reservation_fleets_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_capacity_reservation_fleets_request_to_query path
    (x : describe_capacity_reservation_fleets_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_capacity_reservation_fleets_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.capacity_reservation_fleet_ids with
      | None -> []
      | Some v ->
          capacity_reservation_fleet_id_set_to_query
            (List.append path [ "CapacityReservationFleetId" ])
            v);
    ]

let capacity_reservation_cancellation_quote_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let apply_cancellation_charges_to_query path (x : apply_cancellation_charges) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with COMMITMENT_WIND_DOWN -> "commitment-wind-down" | Unknown_value v -> v)

let describe_capacity_reservation_cancellation_quotes_request_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let capacity_reservation_cancellation_quote_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    capacity_reservation_cancellation_quote_id_to_query path xs

let describe_capacity_reservation_cancellation_quotes_request_to_query path
    (x : describe_capacity_reservation_cancellation_quotes_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_capacity_reservation_cancellation_quotes_request_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.capacity_reservation_cancellation_quote_ids with
      | None -> []
      | Some v ->
          capacity_reservation_cancellation_quote_id_set_to_query
            (List.append path [ "CapacityReservationCancellationQuoteId" ])
            v);
    ]

let describe_capacity_reservation_billing_requests_request_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let caller_role_to_query path (x : caller_role) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Unused_reservation_billing_owner -> "unused-reservation-billing-owner"
    | Odcr_owner -> "odcr-owner"
    | Unknown_value v -> v)

let describe_capacity_reservation_billing_requests_request_to_query path
    (x : describe_capacity_reservation_billing_requests_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_capacity_reservation_billing_requests_request_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      caller_role_to_query (List.append path [ "Role" ]) x.role;
      (match x.capacity_reservation_ids with
      | None -> []
      | Some v ->
          capacity_reservation_id_set_to_query (List.append path [ "CapacityReservationId" ]) v);
    ]

let capacity_manager_data_export_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let describe_capacity_manager_data_exports_request_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let capacity_manager_data_export_id_set_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    capacity_manager_data_export_id_to_query path xs

let describe_capacity_manager_data_exports_request_to_query path
    (x : describe_capacity_manager_data_exports_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_capacity_manager_data_exports_request_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.capacity_manager_data_export_ids with
      | None -> []
      | Some v ->
          capacity_manager_data_export_id_set_to_query
            (List.append path [ "CapacityManagerDataExportId" ])
            v);
    ]

let capacity_block_ids_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query capacity_block_id_to_query path xs

let describe_capacity_blocks_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_capacity_blocks_request_to_query path (x : describe_capacity_blocks_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_capacity_blocks_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.capacity_block_ids with
      | None -> []
      | Some v -> capacity_block_ids_to_query (List.append path [ "CapacityBlockId" ]) v);
    ]

let describe_capacity_block_status_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_capacity_block_status_request_to_query path
    (x : describe_capacity_block_status_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_capacity_block_status_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.capacity_block_ids with
      | None -> []
      | Some v -> capacity_block_ids_to_query (List.append path [ "CapacityBlockId" ]) v);
    ]

let describe_capacity_block_offerings_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_capacity_block_offerings_request_to_query path
    (x : describe_capacity_block_offerings_request) =
  List.concat
    [
      (match x.all_availability_zones with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AllAvailabilityZones" ]) v);
      (match x.ultraserver_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "UltraserverCount" ]) v);
      (match x.ultraserver_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UltraserverType" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_capacity_block_offerings_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      integer_to_query (List.append path [ "CapacityDurationHours" ]) x.capacity_duration_hours;
      (match x.end_date_range with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "EndDateRange" ]) v);
      (match x.start_date_range with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "StartDateRange" ]) v);
      (match x.instance_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "InstanceCount" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InstanceType" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_capacity_block_extension_offerings_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_capacity_block_extension_offerings_request_to_query path
    (x : describe_capacity_block_extension_offerings_request) =
  List.concat
    [
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_capacity_block_extension_offerings_max_results_to_query
            (List.append path [ "MaxResults" ])
            v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
      integer_to_query
        (List.append path [ "CapacityBlockExtensionDurationHours" ])
        x.capacity_block_extension_duration_hours;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let describe_capacity_block_extension_history_request_to_query path
    (x : describe_capacity_block_extension_history_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_future_capacity_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.capacity_reservation_ids with
      | None -> []
      | Some v ->
          capacity_reservation_id_set_to_query (List.append path [ "CapacityReservationId" ]) v);
    ]

let describe_byoip_cidrs_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_byoip_cidrs_request_to_query path (x : describe_byoip_cidrs_request) =
  List.concat
    [
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      describe_byoip_cidrs_max_results_to_query (List.append path [ "MaxResults" ]) x.max_results;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let bundle_id_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let bundle_id_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query bundle_id_to_query path xs

let describe_bundle_tasks_request_to_query path (x : describe_bundle_tasks_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.bundle_ids with
      | None -> []
      | Some v -> bundle_id_string_list_to_query (List.append path [ "BundleId" ]) v);
    ]

let describe_aws_network_performance_metric_subscriptions_request_to_query path
    (x : describe_aws_network_performance_metric_subscriptions_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> max_results_param_to_query (List.append path [ "MaxResults" ]) v);
    ]

let describe_availability_zones_request_to_query path (x : describe_availability_zones_request) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.all_availability_zones with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AllAvailabilityZones" ]) v);
      (match x.zone_ids with
      | None -> []
      | Some v -> zone_id_string_list_to_query (List.append path [ "ZoneId" ]) v);
      (match x.zone_names with
      | None -> []
      | Some v -> zone_name_string_list_to_query (List.append path [ "ZoneName" ]) v);
    ]

let describe_aggregate_id_format_request_to_query path (x : describe_aggregate_id_format_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let allocation_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query allocation_id_to_query path xs

let describe_addresses_request_to_query path (x : describe_addresses_request) =
  List.concat
    [
      (match x.allocation_ids with
      | None -> []
      | Some v -> allocation_id_list_to_query (List.append path [ "AllocationId" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.public_ips with
      | None -> []
      | Some v -> public_ip_string_list_to_query (List.append path [ "PublicIp" ]) v);
    ]

let allocation_ids_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query allocation_id_to_query path xs

let address_max_results_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_addresses_attribute_request_to_query path (x : describe_addresses_attribute_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v -> address_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> next_token_to_query (List.append path [ "NextToken" ]) v);
      (match x.attribute with
      | None -> []
      | Some v -> address_attribute_name_to_query (List.append path [ "Attribute" ]) v);
      (match x.allocation_ids with
      | None -> []
      | Some v -> allocation_ids_to_query (List.append path [ "AllocationId" ]) v);
    ]

let describe_address_transfers_max_results_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.int_field path v

let describe_address_transfers_request_to_query path (x : describe_address_transfers_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.max_results with
      | None -> []
      | Some v ->
          describe_address_transfers_max_results_to_query (List.append path [ "MaxResults" ]) v);
      (match x.next_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NextToken" ]) v);
      (match x.allocation_ids with
      | None -> []
      | Some v -> allocation_id_list_to_query (List.append path [ "AllocationId" ]) v);
    ]

let describe_account_vpc_encryption_control_request_to_query path
    (x : describe_account_vpc_encryption_control_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let account_attribute_name_to_query path (x : account_attribute_name) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with
    | Default_vpc -> "default-vpc"
    | Supported_platforms -> "supported-platforms"
    | Unknown_value v -> v)

let account_attribute_name_string_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query account_attribute_name_to_query
    path xs

let describe_account_attributes_request_to_query path (x : describe_account_attributes_request) =
  List.concat
    [
      (match x.attribute_names with
      | None -> []
      | Some v ->
          account_attribute_name_string_list_to_query (List.append path [ "AttributeName" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let deregister_transit_gateway_multicast_group_sources_request_to_query path
    (x : deregister_transit_gateway_multicast_group_sources_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.network_interface_ids with
      | None -> []
      | Some v ->
          transit_gateway_network_interface_id_list_to_query
            (List.append path [ "NetworkInterfaceIds" ])
            v);
      (match x.group_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "GroupIpAddress" ]) v);
      (match x.transit_gateway_multicast_domain_id with
      | None -> []
      | Some v ->
          transit_gateway_multicast_domain_id_to_query
            (List.append path [ "TransitGatewayMulticastDomainId" ])
            v);
    ]

let deregister_transit_gateway_multicast_group_members_request_to_query path
    (x : deregister_transit_gateway_multicast_group_members_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.network_interface_ids with
      | None -> []
      | Some v ->
          transit_gateway_network_interface_id_list_to_query
            (List.append path [ "NetworkInterfaceIds" ])
            v);
      (match x.group_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "GroupIpAddress" ]) v);
      (match x.transit_gateway_multicast_domain_id with
      | None -> []
      | Some v ->
          transit_gateway_multicast_domain_id_to_query
            (List.append path [ "TransitGatewayMulticastDomainId" ])
            v);
    ]

let deregister_instance_tag_attribute_request_to_query path
    (x : deregister_instance_tag_attribute_request) =
  List.concat
    [
      (match x.instance_tag_keys with
      | None -> []
      | Some v -> instance_tag_key_set_to_query (List.append path [ "InstanceTagKey" ]) v);
      (match x.include_all_tags_of_instance with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeAllTagsOfInstance" ]) v);
    ]

let deregister_instance_event_notification_attributes_request_to_query path
    (x : deregister_instance_event_notification_attributes_request) =
  List.concat
    [
      deregister_instance_tag_attribute_request_to_query
        (List.append path [ "InstanceTagAttribute" ])
        x.instance_tag_attribute;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let deregister_image_request_to_query path (x : deregister_image_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.delete_associated_snapshots with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteAssociatedSnapshots" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let deprovision_public_ipv4_pool_cidr_request_to_query path
    (x : deprovision_public_ipv4_pool_cidr_request) =
  List.concat
    [
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
      ipv4_pool_ec2_id_to_query (List.append path [ "PoolId" ]) x.pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let deprovision_ipam_pool_cidr_request_to_query path (x : deprovision_ipam_pool_cidr_request) =
  List.concat
    [
      (match x.cidr with None -> [] | Some v -> string__to_query (List.append path [ "Cidr" ]) v);
      ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) x.ipam_pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let deprovision_ipam_byoasn_request_to_query path (x : deprovision_ipam_byoasn_request) =
  List.concat
    [
      string__to_query (List.append path [ "Asn" ]) x.asn;
      ipam_id_to_query (List.append path [ "IpamId" ]) x.ipam_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let deprovision_byoip_cidr_request_to_query path (x : deprovision_byoip_cidr_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
    ]

let delete_vpn_gateway_request_to_query path (x : delete_vpn_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpn_gateway_id_to_query (List.append path [ "VpnGatewayId" ]) x.vpn_gateway_id;
    ]

let delete_vpn_connection_route_request_to_query path (x : delete_vpn_connection_route_request) =
  List.concat
    [
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
      string__to_query (List.append path [ "DestinationCidrBlock" ]) x.destination_cidr_block;
    ]

let delete_vpn_connection_request_to_query path (x : delete_vpn_connection_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
    ]

let delete_vpn_concentrator_request_to_query path (x : delete_vpn_concentrator_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpn_concentrator_id_to_query (List.append path [ "VpnConcentratorId" ]) x.vpn_concentrator_id;
    ]

let delete_vpc_request_to_query path (x : delete_vpc_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
    ]

let delete_vpc_peering_connection_request_to_query path (x : delete_vpc_peering_connection_request)
    =
  List.concat
    [
      vpc_peering_connection_id_to_query
        (List.append path [ "VpcPeeringConnectionId" ])
        x.vpc_peering_connection_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_vpc_endpoints_request_to_query path (x : delete_vpc_endpoints_request) =
  List.concat
    [
      vpc_endpoint_id_list_to_query (List.append path [ "VpcEndpointId" ]) x.vpc_endpoint_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_vpc_endpoint_service_configurations_request_to_query path
    (x : delete_vpc_endpoint_service_configurations_request) =
  List.concat
    [
      vpc_endpoint_service_id_list_to_query (List.append path [ "ServiceId" ]) x.service_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let connection_notification_ids_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query connection_notification_id_to_query
    path xs

let delete_vpc_endpoint_connection_notifications_request_to_query path
    (x : delete_vpc_endpoint_connection_notifications_request) =
  List.concat
    [
      connection_notification_ids_list_to_query
        (List.append path [ "ConnectionNotificationId" ])
        x.connection_notification_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_vpc_encryption_control_request_to_query path (x : delete_vpc_encryption_control_request)
    =
  List.concat
    [
      vpc_encryption_control_id_to_query
        (List.append path [ "VpcEncryptionControlId" ])
        x.vpc_encryption_control_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_vpc_block_public_access_exclusion_request_to_query path
    (x : delete_vpc_block_public_access_exclusion_request) =
  List.concat
    [
      vpc_block_public_access_exclusion_id_to_query
        (List.append path [ "ExclusionId" ])
        x.exclusion_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_volume_request_to_query path (x : delete_volume_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      volume_id_to_query (List.append path [ "VolumeId" ]) x.volume_id;
    ]

let delete_verified_access_trust_provider_request_to_query path
    (x : delete_verified_access_trust_provider_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      verified_access_trust_provider_id_to_query
        (List.append path [ "VerifiedAccessTrustProviderId" ])
        x.verified_access_trust_provider_id;
    ]

let delete_verified_access_instance_request_to_query path
    (x : delete_verified_access_instance_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      verified_access_instance_id_to_query
        (List.append path [ "VerifiedAccessInstanceId" ])
        x.verified_access_instance_id;
    ]

let delete_verified_access_group_request_to_query path (x : delete_verified_access_group_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      verified_access_group_id_to_query
        (List.append path [ "VerifiedAccessGroupId" ])
        x.verified_access_group_id;
    ]

let delete_verified_access_endpoint_request_to_query path
    (x : delete_verified_access_endpoint_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      verified_access_endpoint_id_to_query
        (List.append path [ "VerifiedAccessEndpointId" ])
        x.verified_access_endpoint_id;
    ]

let delete_transit_gateway_vpc_attachment_request_to_query path
    (x : delete_transit_gateway_vpc_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let delete_transit_gateway_route_table_request_to_query path
    (x : delete_transit_gateway_route_table_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let delete_transit_gateway_route_table_announcement_request_to_query path
    (x : delete_transit_gateway_route_table_announcement_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_route_table_announcement_id_to_query
        (List.append path [ "TransitGatewayRouteTableAnnouncementId" ])
        x.transit_gateway_route_table_announcement_id;
    ]

let delete_transit_gateway_route_request_to_query path (x : delete_transit_gateway_route_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query (List.append path [ "DestinationCidrBlock" ]) x.destination_cidr_block;
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let delete_transit_gateway_request_to_query path (x : delete_transit_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) x.transit_gateway_id;
    ]

let delete_transit_gateway_prefix_list_reference_request_to_query path
    (x : delete_transit_gateway_prefix_list_reference_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      prefix_list_resource_id_to_query (List.append path [ "PrefixListId" ]) x.prefix_list_id;
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let delete_transit_gateway_policy_table_request_to_query path
    (x : delete_transit_gateway_policy_table_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_policy_table_id_to_query
        (List.append path [ "TransitGatewayPolicyTableId" ])
        x.transit_gateway_policy_table_id;
    ]

let delete_transit_gateway_peering_attachment_request_to_query path
    (x : delete_transit_gateway_peering_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let delete_transit_gateway_multicast_domain_request_to_query path
    (x : delete_transit_gateway_multicast_domain_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_multicast_domain_id_to_query
        (List.append path [ "TransitGatewayMulticastDomainId" ])
        x.transit_gateway_multicast_domain_id;
    ]

let delete_transit_gateway_metering_policy_request_to_query path
    (x : delete_transit_gateway_metering_policy_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_metering_policy_id_to_query
        (List.append path [ "TransitGatewayMeteringPolicyId" ])
        x.transit_gateway_metering_policy_id;
    ]

let delete_transit_gateway_metering_policy_entry_request_to_query path
    (x : delete_transit_gateway_metering_policy_entry_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      integer_to_query (List.append path [ "PolicyRuleNumber" ]) x.policy_rule_number;
      transit_gateway_metering_policy_id_to_query
        (List.append path [ "TransitGatewayMeteringPolicyId" ])
        x.transit_gateway_metering_policy_id;
    ]

let delete_transit_gateway_connect_request_to_query path
    (x : delete_transit_gateway_connect_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let delete_transit_gateway_connect_peer_request_to_query path
    (x : delete_transit_gateway_connect_peer_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_connect_peer_id_to_query
        (List.append path [ "TransitGatewayConnectPeerId" ])
        x.transit_gateway_connect_peer_id;
    ]

let delete_transit_gateway_client_vpn_attachment_request_to_query path
    (x : delete_transit_gateway_client_vpn_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let delete_traffic_mirror_target_request_to_query path (x : delete_traffic_mirror_target_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      traffic_mirror_target_id_to_query
        (List.append path [ "TrafficMirrorTargetId" ])
        x.traffic_mirror_target_id;
    ]

let delete_traffic_mirror_session_request_to_query path (x : delete_traffic_mirror_session_request)
    =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      traffic_mirror_session_id_to_query
        (List.append path [ "TrafficMirrorSessionId" ])
        x.traffic_mirror_session_id;
    ]

let delete_traffic_mirror_filter_rule_request_to_query path
    (x : delete_traffic_mirror_filter_rule_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      traffic_mirror_filter_rule_id_with_resolver_to_query
        (List.append path [ "TrafficMirrorFilterRuleId" ])
        x.traffic_mirror_filter_rule_id;
    ]

let delete_traffic_mirror_filter_request_to_query path (x : delete_traffic_mirror_filter_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      traffic_mirror_filter_id_to_query
        (List.append path [ "TrafficMirrorFilterId" ])
        x.traffic_mirror_filter_id;
    ]

let delete_tags_request_to_query path (x : delete_tags_request) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tag" ]) v);
      resource_id_list_to_query (List.append path [ "ResourceId" ]) x.resources;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_subnet_request_to_query path (x : delete_subnet_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      subnet_id_to_query (List.append path [ "SubnetId" ]) x.subnet_id;
    ]

let delete_subnet_cidr_reservation_request_to_query path
    (x : delete_subnet_cidr_reservation_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      subnet_cidr_reservation_id_to_query
        (List.append path [ "SubnetCidrReservationId" ])
        x.subnet_cidr_reservation_id;
    ]

let delete_spot_datafeed_subscription_request_to_query path
    (x : delete_spot_datafeed_subscription_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_snapshot_request_to_query path (x : delete_snapshot_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      snapshot_id_to_query (List.append path [ "SnapshotId" ]) x.snapshot_id;
    ]

let delete_security_group_request_to_query path (x : delete_security_group_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> security_group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.group_id with
      | None -> []
      | Some v -> security_group_id_to_query (List.append path [ "GroupId" ]) v);
    ]

let delete_secondary_subnet_request_to_query path (x : delete_secondary_subnet_request) =
  List.concat
    [
      secondary_subnet_id_to_query (List.append path [ "SecondarySubnetId" ]) x.secondary_subnet_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let delete_secondary_network_request_to_query path (x : delete_secondary_network_request) =
  List.concat
    [
      secondary_network_id_to_query
        (List.append path [ "SecondaryNetworkId" ])
        x.secondary_network_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let delete_route_table_request_to_query path (x : delete_route_table_request) =
  List.concat
    [
      route_table_id_to_query (List.append path [ "RouteTableId" ]) x.route_table_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_route_server_request_to_query path (x : delete_route_server_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      route_server_id_to_query (List.append path [ "RouteServerId" ]) x.route_server_id;
    ]

let delete_route_server_peer_request_to_query path (x : delete_route_server_peer_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      route_server_peer_id_to_query
        (List.append path [ "RouteServerPeerId" ])
        x.route_server_peer_id;
    ]

let delete_route_server_endpoint_request_to_query path (x : delete_route_server_endpoint_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      route_server_endpoint_id_to_query
        (List.append path [ "RouteServerEndpointId" ])
        x.route_server_endpoint_id;
    ]

let delete_route_request_to_query path (x : delete_route_request) =
  List.concat
    [
      (match x.destination_ipv6_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationIpv6CidrBlock" ]) v);
      (match x.destination_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationCidrBlock" ]) v);
      route_table_id_to_query (List.append path [ "RouteTableId" ]) x.route_table_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.destination_prefix_list_id with
      | None -> []
      | Some v ->
          prefix_list_resource_id_to_query (List.append path [ "DestinationPrefixListId" ]) v);
    ]

let delete_queued_reserved_instances_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query reservation_id_to_query path xs

let delete_queued_reserved_instances_request_to_query path
    (x : delete_queued_reserved_instances_request) =
  List.concat
    [
      delete_queued_reserved_instances_id_list_to_query
        (List.append path [ "ReservedInstancesId" ])
        x.reserved_instances_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_public_ipv4_pool_request_to_query path (x : delete_public_ipv4_pool_request) =
  List.concat
    [
      (match x.network_border_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkBorderGroup" ]) v);
      ipv4_pool_ec2_id_to_query (List.append path [ "PoolId" ]) x.pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_placement_group_request_to_query path (x : delete_placement_group_request) =
  List.concat
    [
      placement_group_name_with_resolver_to_query (List.append path [ "GroupName" ]) x.group_name;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_network_interface_request_to_query path (x : delete_network_interface_request) =
  List.concat
    [
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_network_interface_permission_request_to_query path
    (x : delete_network_interface_permission_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.force with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Force" ]) v);
      network_interface_permission_id_to_query
        (List.append path [ "NetworkInterfacePermissionId" ])
        x.network_interface_permission_id;
    ]

let delete_network_insights_path_request_to_query path (x : delete_network_insights_path_request) =
  List.concat
    [
      network_insights_path_id_to_query
        (List.append path [ "NetworkInsightsPathId" ])
        x.network_insights_path_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_network_insights_analysis_request_to_query path
    (x : delete_network_insights_analysis_request) =
  List.concat
    [
      network_insights_analysis_id_to_query
        (List.append path [ "NetworkInsightsAnalysisId" ])
        x.network_insights_analysis_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_network_insights_access_scope_request_to_query path
    (x : delete_network_insights_access_scope_request) =
  List.concat
    [
      network_insights_access_scope_id_to_query
        (List.append path [ "NetworkInsightsAccessScopeId" ])
        x.network_insights_access_scope_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_network_insights_access_scope_analysis_request_to_query path
    (x : delete_network_insights_access_scope_analysis_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      network_insights_access_scope_analysis_id_to_query
        (List.append path [ "NetworkInsightsAccessScopeAnalysisId" ])
        x.network_insights_access_scope_analysis_id;
    ]

let delete_network_acl_request_to_query path (x : delete_network_acl_request) =
  List.concat
    [
      network_acl_id_to_query (List.append path [ "NetworkAclId" ]) x.network_acl_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_network_acl_entry_request_to_query path (x : delete_network_acl_entry_request) =
  List.concat
    [
      boolean__to_query (List.append path [ "Egress" ]) x.egress;
      integer_to_query (List.append path [ "RuleNumber" ]) x.rule_number;
      network_acl_id_to_query (List.append path [ "NetworkAclId" ]) x.network_acl_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_nat_gateway_request_to_query path (x : delete_nat_gateway_request) =
  List.concat
    [
      nat_gateway_id_to_query (List.append path [ "NatGatewayId" ]) x.nat_gateway_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_managed_prefix_list_request_to_query path (x : delete_managed_prefix_list_request) =
  List.concat
    [
      prefix_list_resource_id_to_query (List.append path [ "PrefixListId" ]) x.prefix_list_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_local_gateway_virtual_interface_request_to_query path
    (x : delete_local_gateway_virtual_interface_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      local_gateway_virtual_interface_id_to_query
        (List.append path [ "LocalGatewayVirtualInterfaceId" ])
        x.local_gateway_virtual_interface_id;
    ]

let delete_local_gateway_virtual_interface_group_request_to_query path
    (x : delete_local_gateway_virtual_interface_group_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      local_gateway_virtual_interface_group_id_to_query
        (List.append path [ "LocalGatewayVirtualInterfaceGroupId" ])
        x.local_gateway_virtual_interface_group_id;
    ]

let delete_local_gateway_route_table_vpc_association_request_to_query path
    (x : delete_local_gateway_route_table_vpc_association_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      local_gateway_route_table_vpc_association_id_to_query
        (List.append path [ "LocalGatewayRouteTableVpcAssociationId" ])
        x.local_gateway_route_table_vpc_association_id;
    ]

let delete_local_gateway_route_table_virtual_interface_group_association_request_to_query path
    (x : delete_local_gateway_route_table_virtual_interface_group_association_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      local_gateway_route_table_virtual_interface_group_association_id_to_query
        (List.append path [ "LocalGatewayRouteTableVirtualInterfaceGroupAssociationId" ])
        x.local_gateway_route_table_virtual_interface_group_association_id;
    ]

let delete_local_gateway_route_table_request_to_query path
    (x : delete_local_gateway_route_table_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      local_gateway_routetable_id_to_query
        (List.append path [ "LocalGatewayRouteTableId" ])
        x.local_gateway_route_table_id;
    ]

let delete_local_gateway_route_request_to_query path (x : delete_local_gateway_route_request) =
  List.concat
    [
      (match x.destination_prefix_list_id with
      | None -> []
      | Some v ->
          prefix_list_resource_id_to_query (List.append path [ "DestinationPrefixListId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      local_gateway_routetable_id_to_query
        (List.append path [ "LocalGatewayRouteTableId" ])
        x.local_gateway_route_table_id;
      (match x.destination_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationCidrBlock" ]) v);
    ]

let delete_launch_template_versions_request_to_query path
    (x : delete_launch_template_versions_request) =
  List.concat
    [
      version_string_list_to_query (List.append path [ "LaunchTemplateVersion" ]) x.versions;
      (match x.launch_template_name with
      | None -> []
      | Some v -> launch_template_name_to_query (List.append path [ "LaunchTemplateName" ]) v);
      (match x.launch_template_id with
      | None -> []
      | Some v -> launch_template_id_to_query (List.append path [ "LaunchTemplateId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_launch_template_request_to_query path (x : delete_launch_template_request) =
  List.concat
    [
      (match x.launch_template_name with
      | None -> []
      | Some v -> launch_template_name_to_query (List.append path [ "LaunchTemplateName" ]) v);
      (match x.launch_template_id with
      | None -> []
      | Some v -> launch_template_id_to_query (List.append path [ "LaunchTemplateId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_key_pair_request_to_query path (x : delete_key_pair_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.key_pair_id with
      | None -> []
      | Some v -> key_pair_id_to_query (List.append path [ "KeyPairId" ]) v);
      (match x.key_name with
      | None -> []
      | Some v -> key_pair_name_with_resolver_to_query (List.append path [ "KeyName" ]) v);
    ]

let delete_ipam_scope_request_to_query path (x : delete_ipam_scope_request) =
  List.concat
    [
      ipam_scope_id_to_query (List.append path [ "IpamScopeId" ]) x.ipam_scope_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_ipam_resource_discovery_request_to_query path
    (x : delete_ipam_resource_discovery_request) =
  List.concat
    [
      ipam_resource_discovery_id_to_query
        (List.append path [ "IpamResourceDiscoveryId" ])
        x.ipam_resource_discovery_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_ipam_request_to_query path (x : delete_ipam_request) =
  List.concat
    [
      (match x.cascade with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Cascade" ]) v);
      ipam_id_to_query (List.append path [ "IpamId" ]) x.ipam_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_ipam_prefix_list_resolver_target_request_to_query path
    (x : delete_ipam_prefix_list_resolver_target_request) =
  List.concat
    [
      ipam_prefix_list_resolver_target_id_to_query
        (List.append path [ "IpamPrefixListResolverTargetId" ])
        x.ipam_prefix_list_resolver_target_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_ipam_prefix_list_resolver_request_to_query path
    (x : delete_ipam_prefix_list_resolver_request) =
  List.concat
    [
      ipam_prefix_list_resolver_id_to_query
        (List.append path [ "IpamPrefixListResolverId" ])
        x.ipam_prefix_list_resolver_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_ipam_pool_request_to_query path (x : delete_ipam_pool_request) =
  List.concat
    [
      (match x.cascade with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Cascade" ]) v);
      ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) x.ipam_pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_ipam_policy_request_to_query path (x : delete_ipam_policy_request) =
  List.concat
    [
      ipam_policy_id_to_query (List.append path [ "IpamPolicyId" ]) x.ipam_policy_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_ipam_external_resource_verification_token_request_to_query path
    (x : delete_ipam_external_resource_verification_token_request) =
  List.concat
    [
      ipam_external_resource_verification_token_id_to_query
        (List.append path [ "IpamExternalResourceVerificationTokenId" ])
        x.ipam_external_resource_verification_token_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_internet_gateway_request_to_query path (x : delete_internet_gateway_request) =
  List.concat
    [
      internet_gateway_id_to_query (List.append path [ "InternetGatewayId" ]) x.internet_gateway_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_instance_event_window_request_to_query path (x : delete_instance_event_window_request) =
  List.concat
    [
      instance_event_window_id_to_query
        (List.append path [ "InstanceEventWindowId" ])
        x.instance_event_window_id;
      (match x.force_delete with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ForceDelete" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_instance_connect_endpoint_request_to_query path
    (x : delete_instance_connect_endpoint_request) =
  List.concat
    [
      instance_connect_endpoint_id_to_query
        (List.append path [ "InstanceConnectEndpointId" ])
        x.instance_connect_endpoint_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_image_usage_report_request_to_query path (x : delete_image_usage_report_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_usage_report_id_to_query (List.append path [ "ReportId" ]) x.report_id;
    ]

let delete_fpga_image_request_to_query path (x : delete_fpga_image_request) =
  List.concat
    [
      fpga_image_id_to_query (List.append path [ "FpgaImageId" ]) x.fpga_image_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_flow_logs_request_to_query path (x : delete_flow_logs_request) =
  List.concat
    [
      flow_log_id_list_to_query (List.append path [ "FlowLogId" ]) x.flow_log_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_fleets_request_to_query path (x : delete_fleets_request) =
  List.concat
    [
      boolean__to_query (List.append path [ "TerminateInstances" ]) x.terminate_instances;
      fleet_id_set_to_query (List.append path [ "FleetId" ]) x.fleet_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_egress_only_internet_gateway_request_to_query path
    (x : delete_egress_only_internet_gateway_request) =
  List.concat
    [
      egress_only_internet_gateway_id_to_query
        (List.append path [ "EgressOnlyInternetGatewayId" ])
        x.egress_only_internet_gateway_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let delete_dhcp_options_request_to_query path (x : delete_dhcp_options_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      dhcp_options_id_to_query (List.append path [ "DhcpOptionsId" ]) x.dhcp_options_id;
    ]

let delete_customer_gateway_request_to_query path (x : delete_customer_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      customer_gateway_id_to_query (List.append path [ "CustomerGatewayId" ]) x.customer_gateway_id;
    ]

let delete_coip_pool_request_to_query path (x : delete_coip_pool_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      ipv4_pool_coip_id_to_query (List.append path [ "CoipPoolId" ]) x.coip_pool_id;
    ]

let delete_coip_cidr_request_to_query path (x : delete_coip_cidr_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      ipv4_pool_coip_id_to_query (List.append path [ "CoipPoolId" ]) x.coip_pool_id;
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
    ]

let delete_client_vpn_route_request_to_query path (x : delete_client_vpn_route_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query (List.append path [ "DestinationCidrBlock" ]) x.destination_cidr_block;
      (match x.target_vpc_subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "TargetVpcSubnetId" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let delete_client_vpn_endpoint_request_to_query path (x : delete_client_vpn_endpoint_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let delete_carrier_gateway_request_to_query path (x : delete_carrier_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      carrier_gateway_id_to_query (List.append path [ "CarrierGatewayId" ]) x.carrier_gateway_id;
    ]

let delete_capacity_manager_data_export_request_to_query path
    (x : delete_capacity_manager_data_export_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      capacity_manager_data_export_id_to_query
        (List.append path [ "CapacityManagerDataExportId" ])
        x.capacity_manager_data_export_id;
    ]

let defaulting_dhcp_options_id_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let create_vpn_gateway_request_to_query path (x : create_vpn_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.amazon_side_asn with
      | None -> []
      | Some v -> long_to_query (List.append path [ "AmazonSideAsn" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      gateway_type_to_query (List.append path [ "Type" ]) x.type_;
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let create_vpn_connection_route_request_to_query path (x : create_vpn_connection_route_request) =
  List.concat
    [
      vpn_connection_id_to_query (List.append path [ "VpnConnectionId" ]) x.vpn_connection_id;
      string__to_query (List.append path [ "DestinationCidrBlock" ]) x.destination_cidr_block;
    ]

let create_vpn_connection_request_to_query path (x : create_vpn_connection_request) =
  List.concat
    [
      (match x.options with
      | None -> []
      | Some v -> vpn_connection_options_specification_to_query (List.append path [ "Options" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.pre_shared_key_storage with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreSharedKeyStorage" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.vpn_concentrator_id with
      | None -> []
      | Some v -> vpn_concentrator_id_to_query (List.append path [ "VpnConcentratorId" ]) v);
      (match x.transit_gateway_id with
      | None -> []
      | Some v -> transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) v);
      (match x.vpn_gateway_id with
      | None -> []
      | Some v -> vpn_gateway_id_to_query (List.append path [ "VpnGatewayId" ]) v);
      string__to_query (List.append path [ "Type" ]) x.type_;
      customer_gateway_id_to_query (List.append path [ "CustomerGatewayId" ]) x.customer_gateway_id;
    ]

let create_vpn_concentrator_request_to_query path (x : create_vpn_concentrator_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.transit_gateway_id with
      | None -> []
      | Some v -> transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) v);
      vpn_concentrator_type_to_query (List.append path [ "Type" ]) x.type_;
    ]

let create_vpc_request_to_query path (x : create_vpc_request) =
  List.concat
    [
      (match x.amazon_provided_ipv6_cidr_block with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AmazonProvidedIpv6CidrBlock" ]) v);
      (match x.instance_tenancy with
      | None -> []
      | Some v -> tenancy_to_query (List.append path [ "InstanceTenancy" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.vpc_encryption_control with
      | None -> []
      | Some v ->
          vpc_encryption_control_configuration_to_query
            (List.append path [ "VpcEncryptionControl" ])
            v);
      (match x.ipv6_cidr_block_network_border_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6CidrBlockNetworkBorderGroup" ]) v);
      (match x.ipv6_netmask_length with
      | None -> []
      | Some v -> netmask_length_to_query (List.append path [ "Ipv6NetmaskLength" ]) v);
      (match x.ipv6_ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "Ipv6IpamPoolId" ]) v);
      (match x.ipv4_netmask_length with
      | None -> []
      | Some v -> netmask_length_to_query (List.append path [ "Ipv4NetmaskLength" ]) v);
      (match x.ipv4_ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "Ipv4IpamPoolId" ]) v);
      (match x.ipv6_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6CidrBlock" ]) v);
      (match x.ipv6_pool with
      | None -> []
      | Some v -> ipv6_pool_ec2_id_to_query (List.append path [ "Ipv6Pool" ]) v);
      (match x.cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrBlock" ]) v);
    ]

let create_vpc_peering_connection_request_to_query path (x : create_vpc_peering_connection_request)
    =
  List.concat
    [
      (match x.peer_owner_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PeerOwnerId" ]) v);
      (match x.peer_vpc_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PeerVpcId" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.peer_region with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PeerRegion" ]) v);
    ]

let create_vpc_endpoint_service_configuration_request_to_query path
    (x : create_vpc_endpoint_service_configuration_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.supported_regions with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "SupportedRegion" ]) v);
      (match x.supported_ip_address_types with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "SupportedIpAddressType" ]) v);
      (match x.gateway_load_balancer_arns with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "GatewayLoadBalancerArn" ]) v);
      (match x.network_load_balancer_arns with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "NetworkLoadBalancerArn" ]) v);
      (match x.private_dns_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateDnsName" ]) v);
      (match x.acceptance_required with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AcceptanceRequired" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_vpc_endpoint_request_to_query path (x : create_vpc_endpoint_request) =
  List.concat
    [
      (match x.service_region with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ServiceRegion" ]) v);
      (match x.resource_configuration_arn with
      | None -> []
      | Some v ->
          resource_configuration_arn_to_query (List.append path [ "ResourceConfigurationArn" ]) v);
      (match x.service_network_arn with
      | None -> []
      | Some v -> service_network_arn_to_query (List.append path [ "ServiceNetworkArn" ]) v);
      (match x.subnet_configurations with
      | None -> []
      | Some v -> subnet_configurations_list_to_query (List.append path [ "SubnetConfiguration" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.private_dns_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PrivateDnsEnabled" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dns_options with
      | None -> []
      | Some v -> dns_options_specification_to_query (List.append path [ "DnsOptions" ]) v);
      (match x.ip_address_type with
      | None -> []
      | Some v -> ip_address_type_to_query (List.append path [ "IpAddressType" ]) v);
      (match x.security_group_ids with
      | None -> []
      | Some v ->
          vpc_endpoint_security_group_id_list_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.subnet_ids with
      | None -> []
      | Some v -> vpc_endpoint_subnet_id_list_to_query (List.append path [ "SubnetId" ]) v);
      (match x.route_table_ids with
      | None -> []
      | Some v -> vpc_endpoint_route_table_id_list_to_query (List.append path [ "RouteTableId" ]) v);
      (match x.policy_document with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PolicyDocument" ]) v);
      (match x.service_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ServiceName" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.vpc_endpoint_type with
      | None -> []
      | Some v -> vpc_endpoint_type_to_query (List.append path [ "VpcEndpointType" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_vpc_endpoint_connection_notification_request_to_query path
    (x : create_vpc_endpoint_connection_notification_request) =
  List.concat
    [
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      value_string_list_to_query (List.append path [ "ConnectionEvents" ]) x.connection_events;
      string__to_query
        (List.append path [ "ConnectionNotificationArn" ])
        x.connection_notification_arn;
      (match x.vpc_endpoint_id with
      | None -> []
      | Some v -> vpc_endpoint_id_to_query (List.append path [ "VpcEndpointId" ]) v);
      (match x.service_id with
      | None -> []
      | Some v -> vpc_endpoint_service_id_to_query (List.append path [ "ServiceId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_vpc_encryption_control_request_to_query path (x : create_vpc_encryption_control_request)
    =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_vpc_block_public_access_exclusion_request_to_query path
    (x : create_vpc_block_public_access_exclusion_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      internet_gateway_exclusion_mode_to_query
        (List.append path [ "InternetGatewayExclusionMode" ])
        x.internet_gateway_exclusion_mode;
      (match x.vpc_id with
      | None -> []
      | Some v -> vpc_id_to_query (List.append path [ "VpcId" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_volume_request_to_query path (x : create_volume_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.operator with
      | None -> []
      | Some v -> operator_request_to_query (List.append path [ "Operator" ]) v);
      (match x.volume_initialization_rate with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VolumeInitializationRate" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.throughput with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Throughput" ]) v);
      (match x.multi_attach_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "MultiAttachEnabled" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.volume_type with
      | None -> []
      | Some v -> volume_type_to_query (List.append path [ "VolumeType" ]) v);
      (match x.snapshot_id with
      | None -> []
      | Some v -> snapshot_id_to_query (List.append path [ "SnapshotId" ]) v);
      (match x.size with None -> [] | Some v -> integer_to_query (List.append path [ "Size" ]) v);
      (match x.outpost_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OutpostArn" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> kms_key_id_to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.iops with None -> [] | Some v -> integer_to_query (List.append path [ "Iops" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Encrypted" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> availability_zone_name_to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let create_verified_access_trust_provider_oidc_options_to_query path
    (x : create_verified_access_trust_provider_oidc_options) =
  List.concat
    [
      (match x.scope with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Scope" ]) v);
      (match x.client_secret with
      | None -> []
      | Some v -> client_secret_type_to_query (List.append path [ "ClientSecret" ]) v);
      (match x.client_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientId" ]) v);
      (match x.user_info_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UserInfoEndpoint" ]) v);
      (match x.token_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TokenEndpoint" ]) v);
      (match x.authorization_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AuthorizationEndpoint" ]) v);
      (match x.issuer with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Issuer" ]) v);
    ]

let create_verified_access_trust_provider_device_options_to_query path
    (x : create_verified_access_trust_provider_device_options) =
  List.concat
    [
      (match x.public_signing_key_url with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PublicSigningKeyUrl" ]) v);
      (match x.tenant_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TenantId" ]) v);
    ]

let create_verified_access_native_application_oidc_options_to_query path
    (x : create_verified_access_native_application_oidc_options) =
  List.concat
    [
      (match x.scope with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Scope" ]) v);
      (match x.client_secret with
      | None -> []
      | Some v -> client_secret_type_to_query (List.append path [ "ClientSecret" ]) v);
      (match x.client_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientId" ]) v);
      (match x.user_info_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UserInfoEndpoint" ]) v);
      (match x.token_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TokenEndpoint" ]) v);
      (match x.authorization_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AuthorizationEndpoint" ]) v);
      (match x.issuer with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Issuer" ]) v);
      (match x.public_signing_key_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PublicSigningKeyEndpoint" ]) v);
    ]

let create_verified_access_trust_provider_request_to_query path
    (x : create_verified_access_trust_provider_request) =
  List.concat
    [
      (match x.native_application_oidc_options with
      | None -> []
      | Some v ->
          create_verified_access_native_application_oidc_options_to_query
            (List.append path [ "NativeApplicationOidcOptions" ])
            v);
      (match x.sse_specification with
      | None -> []
      | Some v ->
          verified_access_sse_specification_request_to_query
            (List.append path [ "SseSpecification" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      string__to_query (List.append path [ "PolicyReferenceName" ]) x.policy_reference_name;
      (match x.device_options with
      | None -> []
      | Some v ->
          create_verified_access_trust_provider_device_options_to_query
            (List.append path [ "DeviceOptions" ])
            v);
      (match x.oidc_options with
      | None -> []
      | Some v ->
          create_verified_access_trust_provider_oidc_options_to_query
            (List.append path [ "OidcOptions" ])
            v);
      (match x.device_trust_provider_type with
      | None -> []
      | Some v ->
          device_trust_provider_type_to_query (List.append path [ "DeviceTrustProviderType" ]) v);
      (match x.user_trust_provider_type with
      | None -> []
      | Some v -> user_trust_provider_type_to_query (List.append path [ "UserTrustProviderType" ]) v);
      trust_provider_type_to_query (List.append path [ "TrustProviderType" ]) x.trust_provider_type;
    ]

let create_verified_access_instance_request_to_query path
    (x : create_verified_access_instance_request) =
  List.concat
    [
      (match x.cidr_endpoints_custom_sub_domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrEndpointsCustomSubDomain" ]) v);
      (match x.fips_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "FIPSEnabled" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let create_verified_access_group_request_to_query path (x : create_verified_access_group_request) =
  List.concat
    [
      (match x.sse_specification with
      | None -> []
      | Some v ->
          verified_access_sse_specification_request_to_query
            (List.append path [ "SseSpecification" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.policy_document with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PolicyDocument" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      verified_access_instance_id_to_query
        (List.append path [ "VerifiedAccessInstanceId" ])
        x.verified_access_instance_id;
    ]

let create_verified_access_endpoint_subnet_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query subnet_id_to_query path xs

let certificate_arn_to_query path v = Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let create_verified_access_endpoint_port_range_to_query path
    (x : create_verified_access_endpoint_port_range) =
  List.concat
    [
      (match x.to_port with
      | None -> []
      | Some v -> verified_access_endpoint_port_number_to_query (List.append path [ "ToPort" ]) v);
      (match x.from_port with
      | None -> []
      | Some v -> verified_access_endpoint_port_number_to_query (List.append path [ "FromPort" ]) v);
    ]

let create_verified_access_endpoint_port_range_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    create_verified_access_endpoint_port_range_to_query path xs

let create_verified_access_endpoint_load_balancer_options_to_query path
    (x : create_verified_access_endpoint_load_balancer_options) =
  List.concat
    [
      (match x.port_ranges with
      | None -> []
      | Some v ->
          create_verified_access_endpoint_port_range_list_to_query
            (List.append path [ "PortRange" ])
            v);
      (match x.subnet_ids with
      | None -> []
      | Some v ->
          create_verified_access_endpoint_subnet_id_list_to_query (List.append path [ "SubnetId" ])
            v);
      (match x.load_balancer_arn with
      | None -> []
      | Some v -> load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) v);
      (match x.port with
      | None -> []
      | Some v -> verified_access_endpoint_port_number_to_query (List.append path [ "Port" ]) v);
      (match x.protocol with
      | None -> []
      | Some v -> verified_access_endpoint_protocol_to_query (List.append path [ "Protocol" ]) v);
    ]

let create_verified_access_endpoint_eni_options_to_query path
    (x : create_verified_access_endpoint_eni_options) =
  List.concat
    [
      (match x.port_ranges with
      | None -> []
      | Some v ->
          create_verified_access_endpoint_port_range_list_to_query
            (List.append path [ "PortRange" ])
            v);
      (match x.port with
      | None -> []
      | Some v -> verified_access_endpoint_port_number_to_query (List.append path [ "Port" ]) v);
      (match x.protocol with
      | None -> []
      | Some v -> verified_access_endpoint_protocol_to_query (List.append path [ "Protocol" ]) v);
      (match x.network_interface_id with
      | None -> []
      | Some v -> network_interface_id_to_query (List.append path [ "NetworkInterfaceId" ]) v);
    ]

let create_verified_access_endpoint_rds_options_to_query path
    (x : create_verified_access_endpoint_rds_options) =
  List.concat
    [
      (match x.subnet_ids with
      | None -> []
      | Some v ->
          create_verified_access_endpoint_subnet_id_list_to_query (List.append path [ "SubnetId" ])
            v);
      (match x.rds_endpoint with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RdsEndpoint" ]) v);
      (match x.rds_db_proxy_arn with
      | None -> []
      | Some v -> rds_db_proxy_arn_to_query (List.append path [ "RdsDbProxyArn" ]) v);
      (match x.rds_db_cluster_arn with
      | None -> []
      | Some v -> rds_db_cluster_arn_to_query (List.append path [ "RdsDbClusterArn" ]) v);
      (match x.rds_db_instance_arn with
      | None -> []
      | Some v -> rds_db_instance_arn_to_query (List.append path [ "RdsDbInstanceArn" ]) v);
      (match x.port with
      | None -> []
      | Some v -> verified_access_endpoint_port_number_to_query (List.append path [ "Port" ]) v);
      (match x.protocol with
      | None -> []
      | Some v -> verified_access_endpoint_protocol_to_query (List.append path [ "Protocol" ]) v);
    ]

let create_verified_access_endpoint_cidr_options_to_query path
    (x : create_verified_access_endpoint_cidr_options) =
  List.concat
    [
      (match x.port_ranges with
      | None -> []
      | Some v ->
          create_verified_access_endpoint_port_range_list_to_query
            (List.append path [ "PortRange" ])
            v);
      (match x.cidr with None -> [] | Some v -> string__to_query (List.append path [ "Cidr" ]) v);
      (match x.subnet_ids with
      | None -> []
      | Some v ->
          create_verified_access_endpoint_subnet_id_list_to_query (List.append path [ "SubnetId" ])
            v);
      (match x.protocol with
      | None -> []
      | Some v -> verified_access_endpoint_protocol_to_query (List.append path [ "Protocol" ]) v);
    ]

let create_verified_access_endpoint_request_to_query path
    (x : create_verified_access_endpoint_request) =
  List.concat
    [
      (match x.cidr_options with
      | None -> []
      | Some v ->
          create_verified_access_endpoint_cidr_options_to_query
            (List.append path [ "CidrOptions" ])
            v);
      (match x.rds_options with
      | None -> []
      | Some v ->
          create_verified_access_endpoint_rds_options_to_query (List.append path [ "RdsOptions" ]) v);
      (match x.sse_specification with
      | None -> []
      | Some v ->
          verified_access_sse_specification_request_to_query
            (List.append path [ "SseSpecification" ])
            v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.policy_document with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PolicyDocument" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.network_interface_options with
      | None -> []
      | Some v ->
          create_verified_access_endpoint_eni_options_to_query
            (List.append path [ "NetworkInterfaceOptions" ])
            v);
      (match x.load_balancer_options with
      | None -> []
      | Some v ->
          create_verified_access_endpoint_load_balancer_options_to_query
            (List.append path [ "LoadBalancerOptions" ])
            v);
      (match x.security_group_ids with
      | None -> []
      | Some v -> security_group_id_list_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.endpoint_domain_prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EndpointDomainPrefix" ]) v);
      (match x.application_domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ApplicationDomain" ]) v);
      (match x.domain_certificate_arn with
      | None -> []
      | Some v -> certificate_arn_to_query (List.append path [ "DomainCertificateArn" ]) v);
      verified_access_endpoint_attachment_type_to_query
        (List.append path [ "AttachmentType" ])
        x.attachment_type;
      verified_access_endpoint_type_to_query (List.append path [ "EndpointType" ]) x.endpoint_type;
      verified_access_group_id_to_query
        (List.append path [ "VerifiedAccessGroupId" ])
        x.verified_access_group_id;
    ]

let create_transit_gateway_vpc_attachment_request_options_to_query path
    (x : create_transit_gateway_vpc_attachment_request_options) =
  List.concat
    [
      (match x.appliance_mode_support with
      | None -> []
      | Some v ->
          appliance_mode_support_value_to_query (List.append path [ "ApplianceModeSupport" ]) v);
      (match x.ipv6_support with
      | None -> []
      | Some v -> ipv6_support_value_to_query (List.append path [ "Ipv6Support" ]) v);
      (match x.security_group_referencing_support with
      | None -> []
      | Some v ->
          security_group_referencing_support_value_to_query
            (List.append path [ "SecurityGroupReferencingSupport" ])
            v);
      (match x.dns_support with
      | None -> []
      | Some v -> dns_support_value_to_query (List.append path [ "DnsSupport" ]) v);
    ]

let create_transit_gateway_vpc_attachment_request_to_query path
    (x : create_transit_gateway_vpc_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.options with
      | None -> []
      | Some v ->
          create_transit_gateway_vpc_attachment_request_options_to_query
            (List.append path [ "Options" ]) v);
      transit_gateway_subnet_id_list_to_query (List.append path [ "SubnetIds" ]) x.subnet_ids;
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) x.transit_gateway_id;
    ]

let create_transit_gateway_route_table_request_to_query path
    (x : create_transit_gateway_route_table_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) x.transit_gateway_id;
    ]

let create_transit_gateway_route_table_announcement_request_to_query path
    (x : create_transit_gateway_route_table_announcement_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "PeeringAttachmentId" ])
        x.peering_attachment_id;
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let create_transit_gateway_route_request_to_query path (x : create_transit_gateway_route_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.blackhole with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Blackhole" ]) v);
      (match x.transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "TransitGatewayAttachmentId" ])
            v);
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
      string__to_query (List.append path [ "DestinationCidrBlock" ]) x.destination_cidr_block;
    ]

let create_transit_gateway_request_to_query path (x : create_transit_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.options with
      | None -> []
      | Some v -> transit_gateway_request_options_to_query (List.append path [ "Options" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let create_transit_gateway_prefix_list_reference_request_to_query path
    (x : create_transit_gateway_prefix_list_reference_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.blackhole with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Blackhole" ]) v);
      (match x.transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "TransitGatewayAttachmentId" ])
            v);
      prefix_list_resource_id_to_query (List.append path [ "PrefixListId" ]) x.prefix_list_id;
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let create_transit_gateway_policy_table_request_to_query path
    (x : create_transit_gateway_policy_table_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) x.transit_gateway_id;
    ]

let create_transit_gateway_peering_attachment_request_options_to_query path
    (x : create_transit_gateway_peering_attachment_request_options) =
  List.concat
    [
      (match x.dynamic_routing with
      | None -> []
      | Some v -> dynamic_routing_value_to_query (List.append path [ "DynamicRouting" ]) v);
    ]

let create_transit_gateway_peering_attachment_request_to_query path
    (x : create_transit_gateway_peering_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.options with
      | None -> []
      | Some v ->
          create_transit_gateway_peering_attachment_request_options_to_query
            (List.append path [ "Options" ]) v);
      string__to_query (List.append path [ "PeerRegion" ]) x.peer_region;
      string__to_query (List.append path [ "PeerAccountId" ]) x.peer_account_id;
      transit_association_gateway_id_to_query
        (List.append path [ "PeerTransitGatewayId" ])
        x.peer_transit_gateway_id;
      transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) x.transit_gateway_id;
    ]

let create_transit_gateway_multicast_domain_request_options_to_query path
    (x : create_transit_gateway_multicast_domain_request_options) =
  List.concat
    [
      (match x.auto_accept_shared_associations with
      | None -> []
      | Some v ->
          auto_accept_shared_associations_value_to_query
            (List.append path [ "AutoAcceptSharedAssociations" ])
            v);
      (match x.static_sources_support with
      | None -> []
      | Some v ->
          static_sources_support_value_to_query (List.append path [ "StaticSourcesSupport" ]) v);
      (match x.igmpv2_support with
      | None -> []
      | Some v -> igmpv2_support_value_to_query (List.append path [ "Igmpv2Support" ]) v);
    ]

let create_transit_gateway_multicast_domain_request_to_query path
    (x : create_transit_gateway_multicast_domain_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.options with
      | None -> []
      | Some v ->
          create_transit_gateway_multicast_domain_request_options_to_query
            (List.append path [ "Options" ]) v);
      transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) x.transit_gateway_id;
    ]

let create_transit_gateway_metering_policy_request_to_query path
    (x : create_transit_gateway_metering_policy_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.middlebox_attachment_ids with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_string_list_to_query
            (List.append path [ "MiddleboxAttachmentId" ])
            v);
      transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) x.transit_gateway_id;
    ]

let create_transit_gateway_metering_policy_entry_request_to_query path
    (x : create_transit_gateway_metering_policy_entry_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_metering_payer_type_to_query
        (List.append path [ "MeteredAccount" ])
        x.metered_account;
      (match x.protocol with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Protocol" ]) v);
      (match x.destination_port_range with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationPortRange" ]) v);
      (match x.destination_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationCidrBlock" ]) v);
      (match x.destination_transit_gateway_attachment_type with
      | None -> []
      | Some v ->
          transit_gateway_attachment_resource_type_to_query
            (List.append path [ "DestinationTransitGatewayAttachmentType" ])
            v);
      (match x.destination_transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "DestinationTransitGatewayAttachmentId" ])
            v);
      (match x.source_port_range with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourcePortRange" ]) v);
      (match x.source_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceCidrBlock" ]) v);
      (match x.source_transit_gateway_attachment_type with
      | None -> []
      | Some v ->
          transit_gateway_attachment_resource_type_to_query
            (List.append path [ "SourceTransitGatewayAttachmentType" ])
            v);
      (match x.source_transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "SourceTransitGatewayAttachmentId" ])
            v);
      integer_to_query (List.append path [ "PolicyRuleNumber" ]) x.policy_rule_number;
      transit_gateway_metering_policy_id_to_query
        (List.append path [ "TransitGatewayMeteringPolicyId" ])
        x.transit_gateway_metering_policy_id;
    ]

let create_transit_gateway_connect_request_options_to_query path
    (x : create_transit_gateway_connect_request_options) =
  List.concat [ protocol_value_to_query (List.append path [ "Protocol" ]) x.protocol ]

let create_transit_gateway_connect_request_to_query path
    (x : create_transit_gateway_connect_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      create_transit_gateway_connect_request_options_to_query (List.append path [ "Options" ])
        x.options;
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransportTransitGatewayAttachmentId" ])
        x.transport_transit_gateway_attachment_id;
    ]

let create_transit_gateway_connect_peer_request_to_query path
    (x : create_transit_gateway_connect_peer_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      inside_cidr_blocks_string_list_to_query
        (List.append path [ "InsideCidrBlocks" ])
        x.inside_cidr_blocks;
      (match x.bgp_options with
      | None -> []
      | Some v ->
          transit_gateway_connect_request_bgp_options_to_query (List.append path [ "BgpOptions" ]) v);
      string__to_query (List.append path [ "PeerAddress" ]) x.peer_address;
      (match x.transit_gateway_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TransitGatewayAddress" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let create_traffic_mirror_target_request_to_query path (x : create_traffic_mirror_target_request) =
  List.concat
    [
      (match x.gateway_load_balancer_endpoint_id with
      | None -> []
      | Some v -> vpc_endpoint_id_to_query (List.append path [ "GatewayLoadBalancerEndpointId" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.network_load_balancer_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkLoadBalancerArn" ]) v);
      (match x.network_interface_id with
      | None -> []
      | Some v -> network_interface_id_to_query (List.append path [ "NetworkInterfaceId" ]) v);
    ]

let create_traffic_mirror_session_request_to_query path (x : create_traffic_mirror_session_request)
    =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.virtual_network_id with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VirtualNetworkId" ]) v);
      integer_to_query (List.append path [ "SessionNumber" ]) x.session_number;
      (match x.packet_length with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "PacketLength" ]) v);
      traffic_mirror_filter_id_to_query
        (List.append path [ "TrafficMirrorFilterId" ])
        x.traffic_mirror_filter_id;
      traffic_mirror_target_id_to_query
        (List.append path [ "TrafficMirrorTargetId" ])
        x.traffic_mirror_target_id;
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
    ]

let create_traffic_mirror_filter_rule_request_to_query path
    (x : create_traffic_mirror_filter_rule_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      string__to_query (List.append path [ "SourceCidrBlock" ]) x.source_cidr_block;
      string__to_query (List.append path [ "DestinationCidrBlock" ]) x.destination_cidr_block;
      (match x.protocol with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Protocol" ]) v);
      (match x.source_port_range with
      | None -> []
      | Some v ->
          traffic_mirror_port_range_request_to_query (List.append path [ "SourcePortRange" ]) v);
      (match x.destination_port_range with
      | None -> []
      | Some v ->
          traffic_mirror_port_range_request_to_query (List.append path [ "DestinationPortRange" ]) v);
      traffic_mirror_rule_action_to_query (List.append path [ "RuleAction" ]) x.rule_action;
      integer_to_query (List.append path [ "RuleNumber" ]) x.rule_number;
      traffic_direction_to_query (List.append path [ "TrafficDirection" ]) x.traffic_direction;
      traffic_mirror_filter_id_to_query
        (List.append path [ "TrafficMirrorFilterId" ])
        x.traffic_mirror_filter_id;
    ]

let create_traffic_mirror_filter_request_to_query path (x : create_traffic_mirror_filter_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let create_tags_request_to_query path (x : create_tags_request) =
  List.concat
    [
      tag_list_to_query (List.append path [ "Tag" ]) x.tags;
      resource_id_list_to_query (List.append path [ "ResourceId" ]) x.resources;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_subnet_request_to_query path (x : create_subnet_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.ipv6_netmask_length with
      | None -> []
      | Some v -> netmask_length_to_query (List.append path [ "Ipv6NetmaskLength" ]) v);
      (match x.ipv6_ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "Ipv6IpamPoolId" ]) v);
      (match x.ipv4_netmask_length with
      | None -> []
      | Some v -> netmask_length_to_query (List.append path [ "Ipv4NetmaskLength" ]) v);
      (match x.ipv4_ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "Ipv4IpamPoolId" ]) v);
      (match x.ipv6_native with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Ipv6Native" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.outpost_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OutpostArn" ]) v);
      (match x.ipv6_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6CidrBlock" ]) v);
      (match x.cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrBlock" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
    ]

let create_subnet_cidr_reservation_request_to_query path
    (x : create_subnet_cidr_reservation_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      subnet_cidr_reservation_type_to_query
        (List.append path [ "ReservationType" ])
        x.reservation_type;
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
      subnet_id_to_query (List.append path [ "SubnetId" ]) x.subnet_id;
    ]

let create_store_image_task_request_to_query path (x : create_store_image_task_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.s3_object_tags with
      | None -> []
      | Some v -> s3_object_tag_list_to_query (List.append path [ "S3ObjectTag" ]) v);
      string__to_query (List.append path [ "Bucket" ]) x.bucket;
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let create_spot_datafeed_subscription_request_to_query path
    (x : create_spot_datafeed_subscription_request) =
  List.concat
    [
      (match x.prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Prefix" ]) v);
      string__to_query (List.append path [ "Bucket" ]) x.bucket;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let copy_tags_from_source_to_query path (x : copy_tags_from_source) =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path
    (match x with Volume -> "volume" | Unknown_value v -> v)

let create_snapshots_request_to_query path (x : create_snapshots_request) =
  List.concat
    [
      (match x.location with
      | None -> []
      | Some v -> snapshot_location_enum_to_query (List.append path [ "Location" ]) v);
      (match x.copy_tags_from_source with
      | None -> []
      | Some v -> copy_tags_from_source_to_query (List.append path [ "CopyTagsFromSource" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.outpost_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OutpostArn" ]) v);
      instance_specification_to_query
        (List.append path [ "InstanceSpecification" ])
        x.instance_specification;
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let create_snapshot_request_to_query path (x : create_snapshot_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.location with
      | None -> []
      | Some v -> snapshot_location_enum_to_query (List.append path [ "Location" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      volume_id_to_query (List.append path [ "VolumeId" ]) x.volume_id;
      (match x.outpost_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OutpostArn" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let create_security_group_request_to_query path (x : create_security_group_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.vpc_id with
      | None -> []
      | Some v -> vpc_id_to_query (List.append path [ "VpcId" ]) v);
      string__to_query (List.append path [ "GroupName" ]) x.group_name;
      string__to_query (List.append path [ "GroupDescription" ]) x.description;
    ]

let create_secondary_subnet_request_to_query path (x : create_secondary_subnet_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      secondary_network_id_to_query
        (List.append path [ "SecondaryNetworkId" ])
        x.secondary_network_id;
      string__to_query (List.append path [ "Ipv4CidrBlock" ]) x.ipv4_cidr_block;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> availability_zone_name_to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let create_secondary_network_request_to_query path (x : create_secondary_network_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      secondary_network_type_to_query (List.append path [ "NetworkType" ]) x.network_type;
      string__to_query (List.append path [ "Ipv4CidrBlock" ]) x.ipv4_cidr_block;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let create_route_table_request_to_query path (x : create_route_table_request) =
  List.concat
    [
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
    ]

let create_route_server_request_to_query path (x : create_route_server_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.sns_notifications_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SnsNotificationsEnabled" ]) v);
      (match x.persist_routes_duration with
      | None -> []
      | Some v -> boxed_long_to_query (List.append path [ "PersistRoutesDuration" ]) v);
      (match x.persist_routes with
      | None -> []
      | Some v ->
          route_server_persist_routes_action_to_query (List.append path [ "PersistRoutes" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      long_to_query (List.append path [ "AmazonSideAsn" ]) x.amazon_side_asn;
    ]

let create_route_server_peer_request_to_query path (x : create_route_server_peer_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      route_server_bgp_options_request_to_query (List.append path [ "BgpOptions" ]) x.bgp_options;
      string__to_query (List.append path [ "PeerAddress" ]) x.peer_address;
      route_server_endpoint_id_to_query
        (List.append path [ "RouteServerEndpointId" ])
        x.route_server_endpoint_id;
    ]

let create_route_server_endpoint_request_to_query path (x : create_route_server_endpoint_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      subnet_id_to_query (List.append path [ "SubnetId" ]) x.subnet_id;
      route_server_id_to_query (List.append path [ "RouteServerId" ]) x.route_server_id;
    ]

let create_route_request_to_query path (x : create_route_request) =
  List.concat
    [
      (match x.nat_gateway_id with
      | None -> []
      | Some v -> nat_gateway_id_to_query (List.append path [ "NatGatewayId" ]) v);
      (match x.vpc_peering_connection_id with
      | None -> []
      | Some v ->
          vpc_peering_connection_id_to_query (List.append path [ "VpcPeeringConnectionId" ]) v);
      (match x.network_interface_id with
      | None -> []
      | Some v -> network_interface_id_to_query (List.append path [ "NetworkInterfaceId" ]) v);
      (match x.instance_id with
      | None -> []
      | Some v -> instance_id_to_query (List.append path [ "InstanceId" ]) v);
      (match x.egress_only_internet_gateway_id with
      | None -> []
      | Some v ->
          egress_only_internet_gateway_id_to_query
            (List.append path [ "EgressOnlyInternetGatewayId" ])
            v);
      (match x.destination_ipv6_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationIpv6CidrBlock" ]) v);
      (match x.gateway_id with
      | None -> []
      | Some v -> route_gateway_id_to_query (List.append path [ "GatewayId" ]) v);
      (match x.destination_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationCidrBlock" ]) v);
      route_table_id_to_query (List.append path [ "RouteTableId" ]) x.route_table_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.odb_network_arn with
      | None -> []
      | Some v -> odb_network_arn_to_query (List.append path [ "OdbNetworkArn" ]) v);
      (match x.core_network_arn with
      | None -> []
      | Some v -> core_network_arn_to_query (List.append path [ "CoreNetworkArn" ]) v);
      (match x.carrier_gateway_id with
      | None -> []
      | Some v -> carrier_gateway_id_to_query (List.append path [ "CarrierGatewayId" ]) v);
      (match x.local_gateway_id with
      | None -> []
      | Some v -> local_gateway_id_to_query (List.append path [ "LocalGatewayId" ]) v);
      (match x.transit_gateway_id with
      | None -> []
      | Some v -> transit_gateway_id_to_query (List.append path [ "TransitGatewayId" ]) v);
      (match x.vpc_endpoint_id with
      | None -> []
      | Some v -> vpc_endpoint_id_to_query (List.append path [ "VpcEndpointId" ]) v);
      (match x.destination_prefix_list_id with
      | None -> []
      | Some v ->
          prefix_list_resource_id_to_query (List.append path [ "DestinationPrefixListId" ]) v);
    ]

let create_restore_image_task_request_to_query path (x : create_restore_image_task_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.name with
      | None -> []
      | Some v -> image_name_request_to_query (List.append path [ "Name" ]) v);
      string__to_query (List.append path [ "ObjectKey" ]) x.object_key;
      string__to_query (List.append path [ "Bucket" ]) x.bucket;
    ]

let create_reserved_instances_listing_request_to_query path
    (x : create_reserved_instances_listing_request) =
  List.concat
    [
      string__to_query (List.append path [ "ClientToken" ]) x.client_token;
      price_schedule_specification_list_to_query
        (List.append path [ "PriceSchedules" ])
        x.price_schedules;
      integer_to_query (List.append path [ "InstanceCount" ]) x.instance_count;
      reservation_id_to_query (List.append path [ "ReservedInstancesId" ]) x.reserved_instances_id;
    ]

let create_replace_root_volume_task_request_to_query path
    (x : create_replace_root_volume_task_request) =
  List.concat
    [
      (match x.volume_initialization_rate with
      | None -> []
      | Some v -> long_to_query (List.append path [ "VolumeInitializationRate" ]) v);
      (match x.delete_replaced_root_volume with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DeleteReplacedRootVolume" ]) v);
      (match x.image_id with
      | None -> []
      | Some v -> image_id_to_query (List.append path [ "ImageId" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.snapshot_id with
      | None -> []
      | Some v -> snapshot_id_to_query (List.append path [ "SnapshotId" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let create_public_ipv4_pool_request_to_query path (x : create_public_ipv4_pool_request) =
  List.concat
    [
      (match x.network_border_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkBorderGroup" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_placement_group_request_to_query path (x : create_placement_group_request) =
  List.concat
    [
      (match x.strategy with
      | None -> []
      | Some v -> placement_strategy_to_query (List.append path [ "Strategy" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "GroupName" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.parent_group_id with
      | None -> []
      | Some v -> placement_group_id_to_query (List.append path [ "ParentGroupId" ]) v);
      (match x.operator with
      | None -> []
      | Some v -> operator_request_to_query (List.append path [ "Operator" ]) v);
      (match x.linked_group_id with
      | None -> []
      | Some v -> placement_group_id_to_query (List.append path [ "LinkedGroupId" ]) v);
      (match x.spread_level with
      | None -> []
      | Some v -> spread_level_to_query (List.append path [ "SpreadLevel" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.partition_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "PartitionCount" ]) v);
    ]

let create_network_interface_request_to_query path (x : create_network_interface_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.ipv6_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv6AddressCount" ]) v);
      (match x.ipv6_addresses with
      | None -> []
      | Some v -> instance_ipv6_address_list_to_query (List.append path [ "Ipv6Addresses" ]) v);
      (match x.secondary_private_ip_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SecondaryPrivateIpAddressCount" ]) v);
      (match x.private_ip_addresses with
      | None -> []
      | Some v ->
          private_ip_address_specification_list_to_query
            (List.append path [ "PrivateIpAddresses" ])
            v);
      (match x.groups with
      | None -> []
      | Some v -> security_group_id_string_list_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      subnet_id_to_query (List.append path [ "SubnetId" ]) x.subnet_id;
      (match x.operator with
      | None -> []
      | Some v -> operator_request_to_query (List.append path [ "Operator" ]) v);
      (match x.connection_tracking_specification with
      | None -> []
      | Some v ->
          connection_tracking_specification_request_to_query
            (List.append path [ "ConnectionTrackingSpecification" ])
            v);
      (match x.enable_primary_ipv6 with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnablePrimaryIpv6" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.interface_type with
      | None -> []
      | Some v -> network_interface_creation_type_to_query (List.append path [ "InterfaceType" ]) v);
      (match x.ipv6_prefix_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv6PrefixCount" ]) v);
      (match x.ipv6_prefixes with
      | None -> []
      | Some v -> ipv6_prefix_list_to_query (List.append path [ "Ipv6Prefix" ]) v);
      (match x.ipv4_prefix_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv4PrefixCount" ]) v);
      (match x.ipv4_prefixes with
      | None -> []
      | Some v -> ipv4_prefix_list_to_query (List.append path [ "Ipv4Prefix" ]) v);
    ]

let create_network_interface_permission_request_to_query path
    (x : create_network_interface_permission_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      interface_permission_type_to_query (List.append path [ "Permission" ]) x.permission;
      (match x.aws_service with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AwsService" ]) v);
      (match x.aws_account_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AwsAccountId" ]) v);
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
    ]

let create_network_insights_path_request_to_query path (x : create_network_insights_path_request) =
  List.concat
    [
      (match x.filter_at_destination with
      | None -> []
      | Some v -> path_request_filter_to_query (List.append path [ "FilterAtDestination" ]) v);
      (match x.filter_at_source with
      | None -> []
      | Some v -> path_request_filter_to_query (List.append path [ "FilterAtSource" ]) v);
      string__to_query (List.append path [ "ClientToken" ]) x.client_token;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.destination_port with
      | None -> []
      | Some v -> port_to_query (List.append path [ "DestinationPort" ]) v);
      protocol_to_query (List.append path [ "Protocol" ]) x.protocol;
      (match x.destination with
      | None -> []
      | Some v -> network_insights_resource_id_to_query (List.append path [ "Destination" ]) v);
      network_insights_resource_id_to_query (List.append path [ "Source" ]) x.source;
      (match x.destination_ip with
      | None -> []
      | Some v -> ip_address_to_query (List.append path [ "DestinationIp" ]) v);
      (match x.source_ip with
      | None -> []
      | Some v -> ip_address_to_query (List.append path [ "SourceIp" ]) v);
    ]

let access_scope_path_request_to_query path (x : access_scope_path_request) =
  List.concat
    [
      (match x.through_resources with
      | None -> []
      | Some v ->
          through_resources_statement_request_list_to_query
            (List.append path [ "ThroughResource" ])
            v);
      (match x.destination with
      | None -> []
      | Some v -> path_statement_request_to_query (List.append path [ "Destination" ]) v);
      (match x.source with
      | None -> []
      | Some v -> path_statement_request_to_query (List.append path [ "Source" ]) v);
    ]

let access_scope_path_list_request_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query access_scope_path_request_to_query
    path xs

let create_network_insights_access_scope_request_to_query path
    (x : create_network_insights_access_scope_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      string__to_query (List.append path [ "ClientToken" ]) x.client_token;
      (match x.exclude_paths with
      | None -> []
      | Some v -> access_scope_path_list_request_to_query (List.append path [ "ExcludePath" ]) v);
      (match x.match_paths with
      | None -> []
      | Some v -> access_scope_path_list_request_to_query (List.append path [ "MatchPath" ]) v);
    ]

let create_network_acl_request_to_query path (x : create_network_acl_request) =
  List.concat
    [
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
    ]

let create_network_acl_entry_request_to_query path (x : create_network_acl_entry_request) =
  List.concat
    [
      (match x.port_range with
      | None -> []
      | Some v -> port_range_to_query (List.append path [ "PortRange" ]) v);
      (match x.icmp_type_code with
      | None -> []
      | Some v -> icmp_type_code_to_query (List.append path [ "Icmp" ]) v);
      (match x.ipv6_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6CidrBlock" ]) v);
      (match x.cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrBlock" ]) v);
      boolean__to_query (List.append path [ "Egress" ]) x.egress;
      rule_action_to_query (List.append path [ "RuleAction" ]) x.rule_action;
      string__to_query (List.append path [ "Protocol" ]) x.protocol;
      integer_to_query (List.append path [ "RuleNumber" ]) x.rule_number;
      network_acl_id_to_query (List.append path [ "NetworkAclId" ]) x.network_acl_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let availability_zone_address_to_query path (x : availability_zone_address) =
  List.concat
    [
      (match x.allocation_ids with
      | None -> []
      | Some v -> allocation_id_list_to_query (List.append path [ "AllocationId" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> availability_zone_name_to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let availability_zone_addresses_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query availability_zone_address_to_query
    path xs

let create_nat_gateway_request_to_query path (x : create_nat_gateway_request) =
  List.concat
    [
      (match x.secondary_private_ip_address_count with
      | None -> []
      | Some v ->
          private_ip_address_count_to_query
            (List.append path [ "SecondaryPrivateIpAddressCount" ])
            v);
      (match x.secondary_private_ip_addresses with
      | None -> []
      | Some v -> ip_list_to_query (List.append path [ "SecondaryPrivateIpAddress" ]) v);
      (match x.secondary_allocation_ids with
      | None -> []
      | Some v -> allocation_id_list_to_query (List.append path [ "SecondaryAllocationId" ]) v);
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
      (match x.connectivity_type with
      | None -> []
      | Some v -> connectivity_type_to_query (List.append path [ "ConnectivityType" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.availability_zone_addresses with
      | None -> []
      | Some v ->
          availability_zone_addresses_to_query (List.append path [ "AvailabilityZoneAddress" ]) v);
      (match x.vpc_id with
      | None -> []
      | Some v -> vpc_id_to_query (List.append path [ "VpcId" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.allocation_id with
      | None -> []
      | Some v -> allocation_id_to_query (List.append path [ "AllocationId" ]) v);
      (match x.availability_mode with
      | None -> []
      | Some v -> availability_mode_to_query (List.append path [ "AvailabilityMode" ]) v);
    ]

let create_managed_prefix_list_request_to_query path (x : create_managed_prefix_list_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      string__to_query (List.append path [ "AddressFamily" ]) x.address_family;
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      integer_to_query (List.append path [ "MaxEntries" ]) x.max_entries;
      (match x.entries with
      | None -> []
      | Some v -> add_prefix_list_entries_to_query (List.append path [ "Entry" ]) v);
      string__to_query (List.append path [ "PrefixListName" ]) x.prefix_list_name;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_mac_system_integrity_protection_modification_task_request_to_query path
    (x : create_mac_system_integrity_protection_modification_task_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      mac_system_integrity_protection_setting_status_to_query
        (List.append path [ "MacSystemIntegrityProtectionStatus" ])
        x.mac_system_integrity_protection_status;
      (match x.mac_system_integrity_protection_configuration with
      | None -> []
      | Some v ->
          mac_system_integrity_protection_configuration_request_to_query
            (List.append path [ "MacSystemIntegrityProtectionConfiguration" ])
            v);
      (match x.mac_credentials with
      | None -> []
      | Some v -> sensitive_mac_credentials_to_query (List.append path [ "MacCredentials" ]) v);
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let create_local_gateway_virtual_interface_request_to_query path
    (x : create_local_gateway_virtual_interface_request) =
  List.concat
    [
      (match x.peer_bgp_asn_extended with
      | None -> []
      | Some v -> long_to_query (List.append path [ "PeerBgpAsnExtended" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.peer_bgp_asn with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "PeerBgpAsn" ]) v);
      string__to_query (List.append path [ "PeerAddress" ]) x.peer_address;
      string__to_query (List.append path [ "LocalAddress" ]) x.local_address;
      integer_to_query (List.append path [ "Vlan" ]) x.vlan;
      outpost_lag_id_to_query (List.append path [ "OutpostLagId" ]) x.outpost_lag_id;
      local_gateway_virtual_interface_group_id_to_query
        (List.append path [ "LocalGatewayVirtualInterfaceGroupId" ])
        x.local_gateway_virtual_interface_group_id;
    ]

let create_local_gateway_virtual_interface_group_request_to_query path
    (x : create_local_gateway_virtual_interface_group_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.local_bgp_asn_extended with
      | None -> []
      | Some v -> long_to_query (List.append path [ "LocalBgpAsnExtended" ]) v);
      (match x.local_bgp_asn with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "LocalBgpAsn" ]) v);
      local_gateway_id_to_query (List.append path [ "LocalGatewayId" ]) x.local_gateway_id;
    ]

let create_local_gateway_route_table_vpc_association_request_to_query path
    (x : create_local_gateway_route_table_vpc_association_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      local_gateway_routetable_id_to_query
        (List.append path [ "LocalGatewayRouteTableId" ])
        x.local_gateway_route_table_id;
    ]

let create_local_gateway_route_table_virtual_interface_group_association_request_to_query path
    (x : create_local_gateway_route_table_virtual_interface_group_association_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      local_gateway_virtual_interface_group_id_to_query
        (List.append path [ "LocalGatewayVirtualInterfaceGroupId" ])
        x.local_gateway_virtual_interface_group_id;
      local_gateway_routetable_id_to_query
        (List.append path [ "LocalGatewayRouteTableId" ])
        x.local_gateway_route_table_id;
    ]

let create_local_gateway_route_table_request_to_query path
    (x : create_local_gateway_route_table_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.mode with
      | None -> []
      | Some v -> local_gateway_route_table_mode_to_query (List.append path [ "Mode" ]) v);
      local_gateway_id_to_query (List.append path [ "LocalGatewayId" ]) x.local_gateway_id;
    ]

let create_local_gateway_route_request_to_query path (x : create_local_gateway_route_request) =
  List.concat
    [
      (match x.destination_prefix_list_id with
      | None -> []
      | Some v ->
          prefix_list_resource_id_to_query (List.append path [ "DestinationPrefixListId" ]) v);
      (match x.network_interface_id with
      | None -> []
      | Some v -> network_interface_id_to_query (List.append path [ "NetworkInterfaceId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.local_gateway_virtual_interface_group_id with
      | None -> []
      | Some v ->
          local_gateway_virtual_interface_group_id_to_query
            (List.append path [ "LocalGatewayVirtualInterfaceGroupId" ])
            v);
      local_gateway_routetable_id_to_query
        (List.append path [ "LocalGatewayRouteTableId" ])
        x.local_gateway_route_table_id;
      (match x.destination_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationCidrBlock" ]) v);
    ]

let create_launch_template_version_request_to_query path
    (x : create_launch_template_version_request) =
  List.concat
    [
      (match x.resolve_alias with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ResolveAlias" ]) v);
      request_launch_template_data_to_query
        (List.append path [ "LaunchTemplateData" ])
        x.launch_template_data;
      (match x.version_description with
      | None -> []
      | Some v -> version_description_to_query (List.append path [ "VersionDescription" ]) v);
      (match x.source_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceVersion" ]) v);
      (match x.launch_template_name with
      | None -> []
      | Some v -> launch_template_name_to_query (List.append path [ "LaunchTemplateName" ]) v);
      (match x.launch_template_id with
      | None -> []
      | Some v -> launch_template_id_to_query (List.append path [ "LaunchTemplateId" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_launch_template_request_to_query path (x : create_launch_template_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.operator with
      | None -> []
      | Some v -> operator_request_to_query (List.append path [ "Operator" ]) v);
      request_launch_template_data_to_query
        (List.append path [ "LaunchTemplateData" ])
        x.launch_template_data;
      (match x.version_description with
      | None -> []
      | Some v -> version_description_to_query (List.append path [ "VersionDescription" ]) v);
      string__to_query (List.append path [ "LaunchTemplateName" ]) x.launch_template_name;
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_key_pair_request_to_query path (x : create_key_pair_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.key_format with
      | None -> []
      | Some v -> key_format_to_query (List.append path [ "KeyFormat" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.key_type with
      | None -> []
      | Some v -> key_type_to_query (List.append path [ "KeyType" ]) v);
      string__to_query (List.append path [ "KeyName" ]) x.key_name;
    ]

let create_ipam_scope_request_to_query path (x : create_ipam_scope_request) =
  List.concat
    [
      (match x.external_authority_configuration with
      | None -> []
      | Some v ->
          external_authority_configuration_to_query
            (List.append path [ "ExternalAuthorityConfiguration" ])
            v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      ipam_id_to_query (List.append path [ "IpamId" ]) x.ipam_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_ipam_resource_discovery_request_to_query path
    (x : create_ipam_resource_discovery_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.operating_regions with
      | None -> []
      | Some v -> add_ipam_operating_region_set_to_query (List.append path [ "OperatingRegion" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_ipam_request_to_query path (x : create_ipam_request) =
  List.concat
    [
      (match x.metered_account with
      | None -> []
      | Some v -> ipam_metered_account_to_query (List.append path [ "MeteredAccount" ]) v);
      (match x.enable_private_gua with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EnablePrivateGua" ]) v);
      (match x.tier with
      | None -> []
      | Some v -> ipam_tier_to_query (List.append path [ "Tier" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.operating_regions with
      | None -> []
      | Some v -> add_ipam_operating_region_set_to_query (List.append path [ "OperatingRegion" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_ipam_prefix_list_resolver_target_request_to_query path
    (x : create_ipam_prefix_list_resolver_target_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      boolean__to_query (List.append path [ "TrackLatestVersion" ]) x.track_latest_version;
      (match x.desired_version with
      | None -> []
      | Some v -> boxed_long_to_query (List.append path [ "DesiredVersion" ]) v);
      string__to_query (List.append path [ "PrefixListRegion" ]) x.prefix_list_region;
      string__to_query (List.append path [ "PrefixListId" ]) x.prefix_list_id;
      ipam_prefix_list_resolver_id_to_query
        (List.append path [ "IpamPrefixListResolverId" ])
        x.ipam_prefix_list_resolver_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_ipam_prefix_list_resolver_request_to_query path
    (x : create_ipam_prefix_list_resolver_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.rules with
      | None -> []
      | Some v ->
          ipam_prefix_list_resolver_rule_request_set_to_query (List.append path [ "Rule" ]) v);
      address_family_to_query (List.append path [ "AddressFamily" ]) x.address_family;
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      ipam_id_to_query (List.append path [ "IpamId" ]) x.ipam_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_ipam_pool_request_to_query path (x : create_ipam_pool_request) =
  List.concat
    [
      (match x.source_resource with
      | None -> []
      | Some v ->
          ipam_pool_source_resource_request_to_query (List.append path [ "SourceResource" ]) v);
      (match x.public_ip_source with
      | None -> []
      | Some v -> ipam_pool_public_ip_source_to_query (List.append path [ "PublicIpSource" ]) v);
      (match x.aws_service with
      | None -> []
      | Some v -> ipam_pool_aws_service_to_query (List.append path [ "AwsService" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.allocation_resource_tags with
      | None -> []
      | Some v ->
          request_ipam_resource_tag_list_to_query (List.append path [ "AllocationResourceTag" ]) v);
      (match x.allocation_default_netmask_length with
      | None -> []
      | Some v ->
          ipam_netmask_length_to_query (List.append path [ "AllocationDefaultNetmaskLength" ]) v);
      (match x.allocation_max_netmask_length with
      | None -> []
      | Some v -> ipam_netmask_length_to_query (List.append path [ "AllocationMaxNetmaskLength" ]) v);
      (match x.allocation_min_netmask_length with
      | None -> []
      | Some v -> ipam_netmask_length_to_query (List.append path [ "AllocationMinNetmaskLength" ]) v);
      (match x.publicly_advertisable with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PubliclyAdvertisable" ]) v);
      (match x.auto_import with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AutoImport" ]) v);
      address_family_to_query (List.append path [ "AddressFamily" ]) x.address_family;
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.source_ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "SourceIpamPoolId" ]) v);
      (match x.locale with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Locale" ]) v);
      ipam_scope_id_to_query (List.append path [ "IpamScopeId" ]) x.ipam_scope_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_ipam_policy_request_to_query path (x : create_ipam_policy_request) =
  List.concat
    [
      ipam_id_to_query (List.append path [ "IpamId" ]) x.ipam_id;
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_ipam_external_resource_verification_token_request_to_query path
    (x : create_ipam_external_resource_verification_token_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      ipam_id_to_query (List.append path [ "IpamId" ]) x.ipam_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_interruptible_capacity_reservation_allocation_request_to_query path
    (x : create_interruptible_capacity_reservation_allocation_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      integer_to_query (List.append path [ "InstanceCount" ]) x.instance_count;
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
    ]

let create_internet_gateway_request_to_query path (x : create_internet_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
    ]

let create_instance_export_task_request_to_query path (x : create_instance_export_task_request) =
  List.concat
    [
      export_to_s3_task_specification_to_query
        (List.append path [ "ExportToS3" ])
        x.export_to_s3_task;
      export_environment_to_query (List.append path [ "TargetEnvironment" ]) x.target_environment;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
    ]

let create_instance_event_window_request_to_query path (x : create_instance_event_window_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.cron_expression with
      | None -> []
      | Some v ->
          instance_event_window_cron_expression_to_query (List.append path [ "CronExpression" ]) v);
      (match x.time_ranges with
      | None -> []
      | Some v ->
          instance_event_window_time_range_request_set_to_query (List.append path [ "TimeRange" ]) v);
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_instance_connect_endpoint_request_to_query path
    (x : create_instance_connect_endpoint_request) =
  List.concat
    [
      (match x.ip_address_type with
      | None -> []
      | Some v -> ip_address_type_to_query (List.append path [ "IpAddressType" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.preserve_client_ip with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PreserveClientIp" ]) v);
      (match x.security_group_ids with
      | None -> []
      | Some v ->
          security_group_id_string_list_request_to_query (List.append path [ "SecurityGroupId" ]) v);
      subnet_id_to_query (List.append path [ "SubnetId" ]) x.subnet_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_image_usage_report_client_token_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let create_image_usage_report_request_to_query path (x : create_image_usage_report_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.client_token with
      | None ->
          create_image_usage_report_client_token_to_query
            (List.append path [ "ClientToken" ])
            (Smaws_Lib.Uuid.generate ())
      | Some v ->
          create_image_usage_report_client_token_to_query (List.append path [ "ClientToken" ]) v);
      (match x.account_ids with
      | None -> []
      | Some v ->
          image_usage_report_user_id_string_list_to_query (List.append path [ "AccountId" ]) v);
      image_usage_resource_type_request_list_to_query
        (List.append path [ "ResourceType" ])
        x.resource_types;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let create_image_request_to_query path (x : create_image_request) =
  List.concat
    [
      (match x.block_device_mappings with
      | None -> []
      | Some v ->
          block_device_mapping_request_list_to_query (List.append path [ "BlockDeviceMapping" ]) v);
      (match x.no_reboot with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "NoReboot" ]) v);
      (match x.description with
      | None -> []
      | Some v -> image_description_request_to_query (List.append path [ "Description" ]) v);
      image_name_request_to_query (List.append path [ "Name" ]) x.name;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.snapshot_location with
      | None -> []
      | Some v -> snapshot_location_enum_to_query (List.append path [ "SnapshotLocation" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
    ]

let create_fpga_image_request_to_query path (x : create_fpga_image_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.logs_storage_location with
      | None -> []
      | Some v -> storage_location_to_query (List.append path [ "LogsStorageLocation" ]) v);
      storage_location_to_query
        (List.append path [ "InputStorageLocation" ])
        x.input_storage_location;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_flow_logs_request_to_query path (x : create_flow_logs_request) =
  List.concat
    [
      (match x.tag_field_specifications with
      | None -> []
      | Some v ->
          tag_field_specification_list_request_to_query
            (List.append path [ "TagFieldSpecification" ])
            v);
      (match x.destination_options with
      | None -> []
      | Some v -> destination_options_request_to_query (List.append path [ "DestinationOptions" ]) v);
      (match x.max_aggregation_interval with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "MaxAggregationInterval" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.log_format with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LogFormat" ]) v);
      (match x.log_destination with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LogDestination" ]) v);
      (match x.log_destination_type with
      | None -> []
      | Some v -> log_destination_type_to_query (List.append path [ "LogDestinationType" ]) v);
      (match x.traffic_type with
      | None -> []
      | Some v -> traffic_type_to_query (List.append path [ "TrafficType" ]) v);
      flow_logs_resource_type_to_query (List.append path [ "ResourceType" ]) x.resource_type;
      flow_log_resource_ids_to_query (List.append path [ "ResourceId" ]) x.resource_ids;
      (match x.log_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LogGroupName" ]) v);
      (match x.deliver_cross_account_role with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeliverCrossAccountRole" ]) v);
      (match x.deliver_logs_permission_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeliverLogsPermissionArn" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_fleet_request_to_query path (x : create_fleet_request) =
  List.concat
    [
      (match x.context with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Context" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.replace_unhealthy_instances with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ReplaceUnhealthyInstances" ]) v);
      (match x.valid_until with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "ValidUntil" ]) v);
      (match x.valid_from with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "ValidFrom" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> fleet_type_to_query (List.append path [ "Type" ]) v);
      (match x.terminate_instances_with_expiration with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "TerminateInstancesWithExpiration" ]) v);
      target_capacity_specification_request_to_query
        (List.append path [ "TargetCapacitySpecification" ])
        x.target_capacity_specification;
      fleet_launch_template_config_list_request_to_query
        (List.append path [ "LaunchTemplateConfigs" ])
        x.launch_template_configs;
      (match x.excess_capacity_termination_policy with
      | None -> []
      | Some v ->
          fleet_excess_capacity_termination_policy_to_query
            (List.append path [ "ExcessCapacityTerminationPolicy" ])
            v);
      (match x.reserved_capacity_options with
      | None -> []
      | Some v ->
          reserved_capacity_options_request_to_query
            (List.append path [ "ReservedCapacityOptions" ])
            v);
      (match x.on_demand_options with
      | None -> []
      | Some v -> on_demand_options_request_to_query (List.append path [ "OnDemandOptions" ]) v);
      (match x.spot_options with
      | None -> []
      | Some v -> spot_options_request_to_query (List.append path [ "SpotOptions" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_egress_only_internet_gateway_request_to_query path
    (x : create_egress_only_internet_gateway_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let create_dhcp_options_request_to_query path (x : create_dhcp_options_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      new_dhcp_configuration_list_to_query
        (List.append path [ "DhcpConfiguration" ])
        x.dhcp_configurations;
    ]

let create_delegate_mac_volume_ownership_task_request_to_query path
    (x : create_delegate_mac_volume_ownership_task_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      sensitive_mac_credentials_to_query (List.append path [ "MacCredentials" ]) x.mac_credentials;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let create_default_vpc_request_to_query path (x : create_default_vpc_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_default_subnet_request_to_query path (x : create_default_subnet_request) =
  List.concat
    [
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.ipv6_native with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Ipv6Native" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> availability_zone_name_to_query (List.append path [ "AvailabilityZone" ]) v);
    ]

let create_customer_gateway_request_to_query path (x : create_customer_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.bgp_asn_extended with
      | None -> []
      | Some v -> long_to_query (List.append path [ "BgpAsnExtended" ]) v);
      (match x.ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpAddress" ]) v);
      (match x.device_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeviceName" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      gateway_type_to_query (List.append path [ "Type" ]) x.type_;
      (match x.certificate_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CertificateArn" ]) v);
      (match x.public_ip with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PublicIp" ]) v);
      (match x.bgp_asn with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "BgpAsn" ]) v);
    ]

let create_coip_pool_request_to_query path (x : create_coip_pool_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      local_gateway_routetable_id_to_query
        (List.append path [ "LocalGatewayRouteTableId" ])
        x.local_gateway_route_table_id;
    ]

let create_coip_cidr_request_to_query path (x : create_coip_cidr_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      ipv4_pool_coip_id_to_query (List.append path [ "CoipPoolId" ]) x.coip_pool_id;
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
    ]

let create_client_vpn_route_request_to_query path (x : create_client_vpn_route_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.target_vpc_subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "TargetVpcSubnetId" ]) v);
      string__to_query (List.append path [ "DestinationCidrBlock" ]) x.destination_cidr_block;
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let certificate_authentication_request_to_query path (x : certificate_authentication_request) =
  List.concat
    [
      (match x.client_root_certificate_chain_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientRootCertificateChainArn" ]) v);
    ]

let client_vpn_authentication_request_to_query path (x : client_vpn_authentication_request) =
  List.concat
    [
      (match x.federated_authentication with
      | None -> []
      | Some v ->
          federated_authentication_request_to_query
            (List.append path [ "FederatedAuthentication" ])
            v);
      (match x.mutual_authentication with
      | None -> []
      | Some v ->
          certificate_authentication_request_to_query
            (List.append path [ "MutualAuthentication" ])
            v);
      (match x.active_directory with
      | None -> []
      | Some v ->
          directory_service_authentication_request_to_query
            (List.append path [ "ActiveDirectory" ])
            v);
      (match x.type_ with
      | None -> []
      | Some v -> client_vpn_authentication_type_to_query (List.append path [ "Type" ]) v);
    ]

let client_vpn_authentication_request_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query
    client_vpn_authentication_request_to_query path xs

let create_client_vpn_endpoint_request_to_query path (x : create_client_vpn_endpoint_request) =
  List.concat
    [
      (match x.transit_gateway_configuration with
      | None -> []
      | Some v ->
          transit_gateway_configuration_input_structure_to_query
            (List.append path [ "TransitGatewayConfiguration" ])
            v);
      (match x.traffic_ip_address_type with
      | None -> []
      | Some v -> traffic_ip_address_type_to_query (List.append path [ "TrafficIpAddressType" ]) v);
      (match x.endpoint_ip_address_type with
      | None -> []
      | Some v -> endpoint_ip_address_type_to_query (List.append path [ "EndpointIpAddressType" ]) v);
      (match x.disconnect_on_session_timeout with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DisconnectOnSessionTimeout" ]) v);
      (match x.client_route_enforcement_options with
      | None -> []
      | Some v ->
          client_route_enforcement_options_to_query
            (List.append path [ "ClientRouteEnforcementOptions" ])
            v);
      (match x.client_login_banner_options with
      | None -> []
      | Some v ->
          client_login_banner_options_to_query (List.append path [ "ClientLoginBannerOptions" ]) v);
      (match x.session_timeout_hours with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SessionTimeoutHours" ]) v);
      (match x.client_connect_options with
      | None -> []
      | Some v -> client_connect_options_to_query (List.append path [ "ClientConnectOptions" ]) v);
      (match x.self_service_portal with
      | None -> []
      | Some v -> self_service_portal_to_query (List.append path [ "SelfServicePortal" ]) v);
      (match x.vpc_id with
      | None -> []
      | Some v -> vpc_id_to_query (List.append path [ "VpcId" ]) v);
      (match x.security_group_ids with
      | None -> []
      | Some v ->
          client_vpn_security_group_id_set_to_query (List.append path [ "SecurityGroupId" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.split_tunnel with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SplitTunnel" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.vpn_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VpnPort" ]) v);
      (match x.transport_protocol with
      | None -> []
      | Some v -> transport_protocol_to_query (List.append path [ "TransportProtocol" ]) v);
      (match x.dns_servers with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "DnsServers" ]) v);
      connection_log_options_to_query
        (List.append path [ "ConnectionLogOptions" ])
        x.connection_log_options;
      client_vpn_authentication_request_list_to_query
        (List.append path [ "Authentication" ])
        x.authentication_options;
      string__to_query (List.append path [ "ServerCertificateArn" ]) x.server_certificate_arn;
      (match x.client_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientCidrBlock" ]) v);
    ]

let create_carrier_gateway_request_to_query path (x : create_carrier_gateway_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
    ]

let capacity_reservation_commitment_duration_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.long_field path v

let create_capacity_reservation_request_to_query path (x : create_capacity_reservation_request) =
  List.concat
    [
      (match x.delivery_preference with
      | None -> []
      | Some v ->
          capacity_reservation_delivery_preference_to_query
            (List.append path [ "DeliveryPreference" ])
            v);
      (match x.commitment_duration with
      | None -> []
      | Some v ->
          capacity_reservation_commitment_duration_to_query
            (List.append path [ "CommitmentDuration" ])
            v);
      (match x.start_date with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "StartDate" ]) v);
      (match x.placement_group_arn with
      | None -> []
      | Some v -> placement_group_arn_to_query (List.append path [ "PlacementGroupArn" ]) v);
      (match x.outpost_arn with
      | None -> []
      | Some v -> outpost_arn_to_query (List.append path [ "OutpostArn" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.instance_match_criteria with
      | None -> []
      | Some v -> instance_match_criteria_to_query (List.append path [ "InstanceMatchCriteria" ]) v);
      (match x.end_date_type with
      | None -> []
      | Some v -> end_date_type_to_query (List.append path [ "EndDateType" ]) v);
      (match x.end_date with
      | None -> []
      | Some v -> date_time_to_query (List.append path [ "EndDate" ]) v);
      (match x.ephemeral_storage with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EphemeralStorage" ]) v);
      (match x.ebs_optimized with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "EbsOptimized" ]) v);
      integer_to_query (List.append path [ "InstanceCount" ]) x.instance_count;
      (match x.tenancy with
      | None -> []
      | Some v -> capacity_reservation_tenancy_to_query (List.append path [ "Tenancy" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> availability_zone_name_to_query (List.append path [ "AvailabilityZone" ]) v);
      capacity_reservation_instance_platform_to_query
        (List.append path [ "InstancePlatform" ])
        x.instance_platform;
      string__to_query (List.append path [ "InstanceType" ]) x.instance_type;
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
    ]

let create_capacity_reservation_fleet_request_to_query path
    (x : create_capacity_reservation_fleet_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.instance_match_criteria with
      | None -> []
      | Some v ->
          fleet_instance_match_criteria_to_query (List.append path [ "InstanceMatchCriteria" ]) v);
      (match x.end_date with
      | None -> []
      | Some v -> millisecond_date_time_to_query (List.append path [ "EndDate" ]) v);
      integer_to_query (List.append path [ "TotalTargetCapacity" ]) x.total_target_capacity;
      (match x.tenancy with
      | None -> []
      | Some v -> fleet_capacity_reservation_tenancy_to_query (List.append path [ "Tenancy" ]) v);
      (match x.instance_type_specifications with
      | None -> []
      | Some v ->
          reservation_fleet_instance_specification_list_to_query
            (List.append path [ "InstanceTypeSpecification" ])
            v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.allocation_strategy with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AllocationStrategy" ]) v);
    ]

let create_capacity_reservation_cancellation_quote_request_to_query path
    (x : create_capacity_reservation_cancellation_quote_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
    ]

let create_capacity_reservation_by_splitting_request_to_query path
    (x : create_capacity_reservation_by_splitting_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      integer_to_query (List.append path [ "InstanceCount" ]) x.instance_count;
      capacity_reservation_id_to_query
        (List.append path [ "SourceCapacityReservationId" ])
        x.source_capacity_reservation_id;
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let create_capacity_manager_data_export_request_to_query path
    (x : create_capacity_manager_data_export_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      output_format_to_query (List.append path [ "OutputFormat" ]) x.output_format;
      schedule_to_query (List.append path [ "Schedule" ]) x.schedule;
      (match x.s3_bucket_prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "S3BucketPrefix" ]) v);
      string__to_query (List.append path [ "S3BucketName" ]) x.s3_bucket_name;
    ]

let copy_volumes_request_to_query path (x : copy_volumes_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.throughput with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Throughput" ]) v);
      (match x.multi_attach_enabled with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "MultiAttachEnabled" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.volume_type with
      | None -> []
      | Some v -> volume_type_to_query (List.append path [ "VolumeType" ]) v);
      (match x.size with None -> [] | Some v -> integer_to_query (List.append path [ "Size" ]) v);
      (match x.iops with None -> [] | Some v -> integer_to_query (List.append path [ "Iops" ]) v);
      volume_id_to_query (List.append path [ "SourceVolumeId" ]) x.source_volume_id;
    ]

let copy_snapshot_request_ps_u_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let copy_snapshot_request_to_query path (x : copy_snapshot_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.destination_availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationAvailabilityZone" ]) v);
      (match x.completion_duration_minutes with
      | None -> []
      | Some v ->
          snapshot_completion_duration_minutes_request_to_query
            (List.append path [ "CompletionDurationMinutes" ])
            v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      string__to_query (List.append path [ "SourceSnapshotId" ]) x.source_snapshot_id;
      string__to_query (List.append path [ "SourceRegion" ]) x.source_region;
      (match x.presigned_url with
      | None -> []
      | Some v -> copy_snapshot_request_ps_u_to_query (List.append path [ "PresignedUrl" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> kms_key_id_to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Encrypted" ]) v);
      (match x.destination_region with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationRegion" ]) v);
      (match x.destination_outpost_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationOutpostArn" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
    ]

let copy_image_client_token_to_query path v =
  Smaws_Lib.Protocols.Ec2Query.Serialize.string_field path v

let copy_image_request_to_query path (x : copy_image_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.destination_availability_zone_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationAvailabilityZoneId" ]) v);
      (match x.destination_availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationAvailabilityZone" ]) v);
      (match x.snapshot_copy_completion_duration_minutes with
      | None -> []
      | Some v -> long_to_query (List.append path [ "SnapshotCopyCompletionDurationMinutes" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.copy_image_tags with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "CopyImageTags" ]) v);
      (match x.destination_outpost_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DestinationOutpostArn" ]) v);
      string__to_query (List.append path [ "SourceRegion" ]) x.source_region;
      string__to_query (List.append path [ "SourceImageId" ]) x.source_image_id;
      image_name_request_to_query (List.append path [ "Name" ]) x.name;
      (match x.kms_key_id with
      | None -> []
      | Some v -> kms_key_id_to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Encrypted" ]) v);
      (match x.description with
      | None -> []
      | Some v -> image_description_request_to_query (List.append path [ "Description" ]) v);
      (match x.client_token with
      | None ->
          copy_image_client_token_to_query
            (List.append path [ "ClientToken" ])
            (Smaws_Lib.Uuid.generate ())
      | Some v -> copy_image_client_token_to_query (List.append path [ "ClientToken" ]) v);
    ]

let copy_fpga_image_request_to_query path (x : copy_fpga_image_request) =
  List.concat
    [
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      string__to_query (List.append path [ "SourceRegion" ]) x.source_region;
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      string__to_query (List.append path [ "SourceFpgaImageId" ]) x.source_fpga_image_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let confirm_product_instance_request_to_query path (x : confirm_product_instance_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      string__to_query (List.append path [ "ProductCode" ]) x.product_code;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let cancel_spot_instance_requests_request_to_query path (x : cancel_spot_instance_requests_request)
    =
  List.concat
    [
      spot_instance_request_id_list_to_query
        (List.append path [ "SpotInstanceRequestId" ])
        x.spot_instance_request_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let cancel_spot_fleet_requests_request_to_query path (x : cancel_spot_fleet_requests_request) =
  List.concat
    [
      boolean__to_query (List.append path [ "TerminateInstances" ]) x.terminate_instances;
      spot_fleet_request_id_list_to_query
        (List.append path [ "SpotFleetRequestId" ])
        x.spot_fleet_request_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let cancel_reserved_instances_listing_request_to_query path
    (x : cancel_reserved_instances_listing_request) =
  List.concat
    [
      reserved_instances_listing_id_to_query
        (List.append path [ "ReservedInstancesListingId" ])
        x.reserved_instances_listing_id;
    ]

let cancel_import_task_request_to_query path (x : cancel_import_task_request) =
  List.concat
    [
      (match x.import_task_id with
      | None -> []
      | Some v -> import_task_id_to_query (List.append path [ "ImportTaskId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.cancel_reason with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CancelReason" ]) v);
    ]

let cancel_image_launch_permission_request_to_query path
    (x : cancel_image_launch_permission_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let cancel_export_task_request_to_query path (x : cancel_export_task_request) =
  List.concat [ export_vm_task_id_to_query (List.append path [ "ExportTaskId" ]) x.export_task_id ]

let cancel_declarative_policies_report_request_to_query path
    (x : cancel_declarative_policies_report_request) =
  List.concat
    [
      declarative_policies_report_id_to_query (List.append path [ "ReportId" ]) x.report_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let cancel_conversion_request_to_query path (x : cancel_conversion_request) =
  List.concat
    [
      (match x.reason_message with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReasonMessage" ]) v);
      conversion_task_id_to_query (List.append path [ "ConversionTaskId" ]) x.conversion_task_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let cancel_capacity_reservation_request_to_query path (x : cancel_capacity_reservation_request) =
  List.concat
    [
      (match x.quote_id with
      | None -> []
      | Some v ->
          capacity_reservation_cancellation_quote_id_to_query (List.append path [ "QuoteId" ]) v);
      (match x.apply_cancellation_charges with
      | None -> []
      | Some v ->
          apply_cancellation_charges_to_query (List.append path [ "ApplyCancellationCharges" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
    ]

let cancel_capacity_reservation_fleets_request_to_query path
    (x : cancel_capacity_reservation_fleets_request) =
  List.concat
    [
      capacity_reservation_fleet_id_set_to_query
        (List.append path [ "CapacityReservationFleetId" ])
        x.capacity_reservation_fleet_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let cancel_bundle_task_request_to_query path (x : cancel_bundle_task_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      bundle_id_to_query (List.append path [ "BundleId" ]) x.bundle_id;
    ]

let bundle_instance_request_to_query path (x : bundle_instance_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      storage_to_query (List.append path [ "Storage" ]) x.storage;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
    ]

let authorize_security_group_ingress_request_to_query path
    (x : authorize_security_group_ingress_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.to_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ToPort" ]) v);
      (match x.source_security_group_owner_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceSecurityGroupOwnerId" ]) v);
      (match x.source_security_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceSecurityGroupName" ]) v);
      (match x.ip_protocol with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpProtocol" ]) v);
      (match x.ip_permissions with
      | None -> []
      | Some v -> ip_permission_list_to_query (List.append path [ "IpPermissions" ]) v);
      (match x.group_name with
      | None -> []
      | Some v -> security_group_name_to_query (List.append path [ "GroupName" ]) v);
      (match x.group_id with
      | None -> []
      | Some v -> security_group_id_to_query (List.append path [ "GroupId" ]) v);
      (match x.from_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "FromPort" ]) v);
      (match x.cidr_ip with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrIp" ]) v);
    ]

let authorize_security_group_egress_request_to_query path
    (x : authorize_security_group_egress_request) =
  List.concat
    [
      (match x.ip_permissions with
      | None -> []
      | Some v -> ip_permission_list_to_query (List.append path [ "IpPermissions" ]) v);
      (match x.cidr_ip with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrIp" ]) v);
      (match x.to_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "ToPort" ]) v);
      (match x.from_port with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "FromPort" ]) v);
      (match x.ip_protocol with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpProtocol" ]) v);
      (match x.source_security_group_owner_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceSecurityGroupOwnerId" ]) v);
      (match x.source_security_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceSecurityGroupName" ]) v);
      security_group_id_to_query (List.append path [ "GroupId" ]) x.group_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
    ]

let authorize_client_vpn_ingress_request_to_query path (x : authorize_client_vpn_ingress_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.authorize_all_groups with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AuthorizeAllGroups" ]) v);
      (match x.access_group_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AccessGroupId" ]) v);
      string__to_query (List.append path [ "TargetNetworkCidr" ]) x.target_network_cidr;
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let attach_vpn_gateway_request_to_query path (x : attach_vpn_gateway_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpn_gateway_id_to_query (List.append path [ "VpnGatewayId" ]) x.vpn_gateway_id;
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
    ]

let attach_volume_request_to_query path (x : attach_volume_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.ebs_card_index with
      | None -> []
      | Some v -> boxed_integer_to_query (List.append path [ "EbsCardIndex" ]) v);
      volume_id_to_query (List.append path [ "VolumeId" ]) x.volume_id;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      string__to_query (List.append path [ "Device" ]) x.device;
    ]

let attach_verified_access_trust_provider_request_to_query path
    (x : attach_verified_access_trust_provider_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      verified_access_trust_provider_id_to_query
        (List.append path [ "VerifiedAccessTrustProviderId" ])
        x.verified_access_trust_provider_id;
      verified_access_instance_id_to_query
        (List.append path [ "VerifiedAccessInstanceId" ])
        x.verified_access_instance_id;
    ]

let attach_network_interface_request_to_query path (x : attach_network_interface_request) =
  List.concat
    [
      integer_to_query (List.append path [ "DeviceIndex" ]) x.device_index;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.ena_queue_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "EnaQueueCount" ]) v);
      (match x.ena_srd_specification with
      | None -> []
      | Some v -> ena_srd_specification_to_query (List.append path [ "EnaSrdSpecification" ]) v);
      (match x.network_card_index with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "NetworkCardIndex" ]) v);
    ]

let attach_internet_gateway_request_to_query path (x : attach_internet_gateway_request) =
  List.concat
    [
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      internet_gateway_id_to_query (List.append path [ "InternetGatewayId" ]) x.internet_gateway_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let attach_image_watermark_request_to_query path (x : attach_image_watermark_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      image_watermark_name_request_to_query (List.append path [ "WatermarkName" ]) x.watermark_name;
      image_id_to_query (List.append path [ "ImageId" ]) x.image_id;
    ]

let attach_classic_link_vpc_request_to_query path (x : attach_classic_link_vpc_request) =
  List.concat
    [
      group_id_string_list_to_query (List.append path [ "SecurityGroupId" ]) x.groups;
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let associate_vpc_cidr_block_request_to_query path (x : associate_vpc_cidr_block_request) =
  List.concat
    [
      (match x.amazon_provided_ipv6_cidr_block with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AmazonProvidedIpv6CidrBlock" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      (match x.ipv6_netmask_length with
      | None -> []
      | Some v -> netmask_length_to_query (List.append path [ "Ipv6NetmaskLength" ]) v);
      (match x.ipv6_ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "Ipv6IpamPoolId" ]) v);
      (match x.ipv4_netmask_length with
      | None -> []
      | Some v -> netmask_length_to_query (List.append path [ "Ipv4NetmaskLength" ]) v);
      (match x.ipv4_ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "Ipv4IpamPoolId" ]) v);
      (match x.ipv6_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6CidrBlock" ]) v);
      (match x.ipv6_pool with
      | None -> []
      | Some v -> ipv6_pool_ec2_id_to_query (List.append path [ "Ipv6Pool" ]) v);
      (match x.ipv6_cidr_block_network_border_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6CidrBlockNetworkBorderGroup" ]) v);
      (match x.cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CidrBlock" ]) v);
    ]

let associate_trunk_interface_request_to_query path (x : associate_trunk_interface_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.gre_key with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "GreKey" ]) v);
      (match x.vlan_id with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "VlanId" ]) v);
      network_interface_id_to_query (List.append path [ "TrunkInterfaceId" ]) x.trunk_interface_id;
      network_interface_id_to_query (List.append path [ "BranchInterfaceId" ]) x.branch_interface_id;
    ]

let associate_transit_gateway_route_table_request_to_query path
    (x : associate_transit_gateway_route_table_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
      transit_gateway_route_table_id_to_query
        (List.append path [ "TransitGatewayRouteTableId" ])
        x.transit_gateway_route_table_id;
    ]

let associate_transit_gateway_policy_table_request_to_query path
    (x : associate_transit_gateway_policy_table_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
      transit_gateway_policy_table_id_to_query
        (List.append path [ "TransitGatewayPolicyTableId" ])
        x.transit_gateway_policy_table_id;
    ]

let associate_transit_gateway_multicast_domain_request_to_query path
    (x : associate_transit_gateway_multicast_domain_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_subnet_id_list_to_query (List.append path [ "SubnetIds" ]) x.subnet_ids;
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
      transit_gateway_multicast_domain_id_to_query
        (List.append path [ "TransitGatewayMulticastDomainId" ])
        x.transit_gateway_multicast_domain_id;
    ]

let associate_subnet_cidr_block_request_to_query path (x : associate_subnet_cidr_block_request) =
  List.concat
    [
      (match x.ipv6_cidr_block with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Ipv6CidrBlock" ]) v);
      subnet_id_to_query (List.append path [ "SubnetId" ]) x.subnet_id;
      (match x.ipv6_netmask_length with
      | None -> []
      | Some v -> netmask_length_to_query (List.append path [ "Ipv6NetmaskLength" ]) v);
      (match x.ipv6_ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "Ipv6IpamPoolId" ]) v);
    ]

let associate_security_group_vpc_request_to_query path (x : associate_security_group_vpc_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      security_group_id_to_query (List.append path [ "GroupId" ]) x.group_id;
    ]

let associate_route_table_request_to_query path (x : associate_route_table_request) =
  List.concat
    [
      route_table_id_to_query (List.append path [ "RouteTableId" ]) x.route_table_id;
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.public_ipv4_pool with
      | None -> []
      | Some v -> ipv4_pool_ec2_id_to_query (List.append path [ "PublicIpv4Pool" ]) v);
      (match x.gateway_id with
      | None -> []
      | Some v -> route_gateway_id_to_query (List.append path [ "GatewayId" ]) v);
    ]

let associate_route_server_request_to_query path (x : associate_route_server_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      route_server_id_to_query (List.append path [ "RouteServerId" ]) x.route_server_id;
    ]

let associate_nat_gateway_address_request_to_query path (x : associate_nat_gateway_address_request)
    =
  List.concat
    [
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> availability_zone_name_to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.private_ip_addresses with
      | None -> []
      | Some v -> ip_list_to_query (List.append path [ "PrivateIpAddress" ]) v);
      allocation_id_list_to_query (List.append path [ "AllocationId" ]) x.allocation_ids;
      nat_gateway_id_to_query (List.append path [ "NatGatewayId" ]) x.nat_gateway_id;
    ]

let associate_ipam_resource_discovery_request_to_query path
    (x : associate_ipam_resource_discovery_request) =
  List.concat
    [
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      ipam_resource_discovery_id_to_query
        (List.append path [ "IpamResourceDiscoveryId" ])
        x.ipam_resource_discovery_id;
      ipam_id_to_query (List.append path [ "IpamId" ]) x.ipam_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let associate_ipam_byoasn_request_to_query path (x : associate_ipam_byoasn_request) =
  List.concat
    [
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
      string__to_query (List.append path [ "Asn" ]) x.asn;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let associate_instance_event_window_request_to_query path
    (x : associate_instance_event_window_request) =
  List.concat
    [
      instance_event_window_association_request_to_query
        (List.append path [ "AssociationTarget" ])
        x.association_target;
      instance_event_window_id_to_query
        (List.append path [ "InstanceEventWindowId" ])
        x.instance_event_window_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let associate_iam_instance_profile_request_to_query path
    (x : associate_iam_instance_profile_request) =
  List.concat
    [
      instance_id_to_query (List.append path [ "InstanceId" ]) x.instance_id;
      iam_instance_profile_specification_to_query
        (List.append path [ "IamInstanceProfile" ])
        x.iam_instance_profile;
    ]

let associate_enclave_certificate_iam_role_request_to_query path
    (x : associate_enclave_certificate_iam_role_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      role_id_to_query (List.append path [ "RoleArn" ]) x.role_arn;
      certificate_id_to_query (List.append path [ "CertificateArn" ]) x.certificate_arn;
    ]

let associate_dhcp_options_request_to_query path (x : associate_dhcp_options_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      defaulting_dhcp_options_id_to_query (List.append path [ "DhcpOptionsId" ]) x.dhcp_options_id;
    ]

let associate_client_vpn_target_network_request_to_query path
    (x : associate_client_vpn_target_network_request) =
  List.concat
    [
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> availability_zone_name_to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let associate_capacity_reservation_billing_owner_request_to_query path
    (x : associate_capacity_reservation_billing_owner_request) =
  List.concat
    [
      account_i_d_to_query
        (List.append path [ "UnusedReservationBillingOwnerId" ])
        x.unused_reservation_billing_owner_id;
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let associate_address_request_to_query path (x : associate_address_request) =
  List.concat
    [
      (match x.allow_reassociation with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AllowReassociation" ]) v);
      (match x.private_ip_address with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PrivateIpAddress" ]) v);
      (match x.network_interface_id with
      | None -> []
      | Some v -> network_interface_id_to_query (List.append path [ "NetworkInterfaceId" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.public_ip with
      | None -> []
      | Some v -> eip_allocation_public_ip_to_query (List.append path [ "PublicIp" ]) v);
      (match x.instance_id with
      | None -> []
      | Some v -> instance_id_to_query (List.append path [ "InstanceId" ]) v);
      (match x.allocation_id with
      | None -> []
      | Some v -> allocation_id_to_query (List.append path [ "AllocationId" ]) v);
    ]

let assign_private_nat_gateway_address_request_to_query path
    (x : assign_private_nat_gateway_address_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.private_ip_address_count with
      | None -> []
      | Some v -> private_ip_address_count_to_query (List.append path [ "PrivateIpAddressCount" ]) v);
      (match x.private_ip_addresses with
      | None -> []
      | Some v -> ip_list_to_query (List.append path [ "PrivateIpAddress" ]) v);
      nat_gateway_id_to_query (List.append path [ "NatGatewayId" ]) x.nat_gateway_id;
    ]

let assign_private_ip_addresses_request_to_query path (x : assign_private_ip_addresses_request) =
  List.concat
    [
      (match x.allow_reassignment with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AllowReassignment" ]) v);
      (match x.secondary_private_ip_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "SecondaryPrivateIpAddressCount" ]) v);
      (match x.private_ip_addresses with
      | None -> []
      | Some v ->
          private_ip_address_string_list_to_query (List.append path [ "PrivateIpAddress" ]) v);
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
      (match x.ipv4_prefix_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv4PrefixCount" ]) v);
      (match x.ipv4_prefixes with
      | None -> []
      | Some v -> ip_prefix_list_to_query (List.append path [ "Ipv4Prefix" ]) v);
    ]

let assign_ipv6_addresses_request_to_query path (x : assign_ipv6_addresses_request) =
  List.concat
    [
      (match x.ipv6_address_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv6AddressCount" ]) v);
      (match x.ipv6_addresses with
      | None -> []
      | Some v -> ipv6_address_list_to_query (List.append path [ "Ipv6Addresses" ]) v);
      network_interface_id_to_query
        (List.append path [ "NetworkInterfaceId" ])
        x.network_interface_id;
      (match x.ipv6_prefixes with
      | None -> []
      | Some v -> ip_prefix_list_to_query (List.append path [ "Ipv6Prefix" ]) v);
      (match x.ipv6_prefix_count with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Ipv6PrefixCount" ]) v);
    ]

let asset_id_list_to_query path xs =
  Smaws_Lib.Protocols.Ec2Query.Serialize.flattened_list_to_query asset_id_to_query path xs

let apply_security_groups_to_client_vpn_target_network_request_to_query path
    (x : apply_security_groups_to_client_vpn_target_network_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      client_vpn_security_group_id_set_to_query
        (List.append path [ "SecurityGroupId" ])
        x.security_group_ids;
      vpc_id_to_query (List.append path [ "VpcId" ]) x.vpc_id;
      client_vpn_endpoint_id_to_query
        (List.append path [ "ClientVpnEndpointId" ])
        x.client_vpn_endpoint_id;
    ]

let allocate_ipam_pool_cidr_request_to_query path (x : allocate_ipam_pool_cidr_request) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.disallowed_cidrs with
      | None -> []
      | Some v ->
          ipam_pool_allocation_disallowed_cidrs_to_query (List.append path [ "DisallowedCidr" ]) v);
      (match x.allowed_cidrs with
      | None -> []
      | Some v -> ipam_pool_allocation_allowed_cidrs_to_query (List.append path [ "AllowedCidr" ]) v);
      (match x.preview_next_cidr with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "PreviewNextCidr" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.client_token with
      | None -> string__to_query (List.append path [ "ClientToken" ]) (Smaws_Lib.Uuid.generate ())
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.netmask_length with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "NetmaskLength" ]) v);
      (match x.cidr with None -> [] | Some v -> string__to_query (List.append path [ "Cidr" ]) v);
      ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) x.ipam_pool_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let allocate_hosts_request_to_query path (x : allocate_hosts_request) =
  List.concat
    [
      (match x.availability_zone with
      | None -> []
      | Some v -> availability_zone_name_to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.quantity with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "Quantity" ]) v);
      (match x.instance_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InstanceType" ]) v);
      (match x.client_token with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClientToken" ]) v);
      (match x.auto_placement with
      | None -> []
      | Some v -> auto_placement_to_query (List.append path [ "AutoPlacement" ]) v);
      (match x.cpu_options with
      | None -> []
      | Some v -> host_cpu_options_request_to_query (List.append path [ "CpuOptions" ]) v);
      (match x.availability_zone_id with
      | None -> []
      | Some v -> availability_zone_id_to_query (List.append path [ "AvailabilityZoneId" ]) v);
      (match x.asset_ids with
      | None -> []
      | Some v -> asset_id_list_to_query (List.append path [ "AssetId" ]) v);
      (match x.host_maintenance with
      | None -> []
      | Some v -> host_maintenance_to_query (List.append path [ "HostMaintenance" ]) v);
      (match x.outpost_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OutpostArn" ]) v);
      (match x.host_recovery with
      | None -> []
      | Some v -> host_recovery_to_query (List.append path [ "HostRecovery" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.instance_family with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InstanceFamily" ]) v);
    ]

let allocate_address_request_to_query path (x : allocate_address_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "IpamPoolId" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      (match x.customer_owned_ipv4_pool with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CustomerOwnedIpv4Pool" ]) v);
      (match x.network_border_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkBorderGroup" ]) v);
      (match x.public_ipv4_pool with
      | None -> []
      | Some v -> ipv4_pool_ec2_id_to_query (List.append path [ "PublicIpv4Pool" ]) v);
      (match x.address with
      | None -> []
      | Some v -> public_ip_address_to_query (List.append path [ "Address" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> domain_type_to_query (List.append path [ "Domain" ]) v);
    ]

let advertise_byoip_cidr_request_to_query path (x : advertise_byoip_cidr_request) =
  List.concat
    [
      (match x.network_border_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkBorderGroup" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.asn with None -> [] | Some v -> string__to_query (List.append path [ "Asn" ]) v);
      string__to_query (List.append path [ "Cidr" ]) x.cidr;
    ]

let accept_vpc_peering_connection_request_to_query path (x : accept_vpc_peering_connection_request)
    =
  List.concat
    [
      vpc_peering_connection_id_with_resolver_to_query
        (List.append path [ "VpcPeeringConnectionId" ])
        x.vpc_peering_connection_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let accept_vpc_endpoint_connections_request_to_query path
    (x : accept_vpc_endpoint_connections_request) =
  List.concat
    [
      vpc_endpoint_id_list_to_query (List.append path [ "VpcEndpointId" ]) x.vpc_endpoint_ids;
      vpc_endpoint_service_id_to_query (List.append path [ "ServiceId" ]) x.service_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let accept_transit_gateway_vpc_attachment_request_to_query path
    (x : accept_transit_gateway_vpc_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let accept_transit_gateway_peering_attachment_request_to_query path
    (x : accept_transit_gateway_peering_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let accept_transit_gateway_multicast_domain_associations_request_to_query path
    (x : accept_transit_gateway_multicast_domain_associations_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.subnet_ids with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "SubnetIds" ]) v);
      (match x.transit_gateway_attachment_id with
      | None -> []
      | Some v ->
          transit_gateway_attachment_id_to_query
            (List.append path [ "TransitGatewayAttachmentId" ])
            v);
      (match x.transit_gateway_multicast_domain_id with
      | None -> []
      | Some v ->
          transit_gateway_multicast_domain_id_to_query
            (List.append path [ "TransitGatewayMulticastDomainId" ])
            v);
    ]

let accept_transit_gateway_client_vpn_attachment_request_to_query path
    (x : accept_transit_gateway_client_vpn_attachment_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      transit_gateway_attachment_id_to_query
        (List.append path [ "TransitGatewayAttachmentId" ])
        x.transit_gateway_attachment_id;
    ]

let accept_reserved_instances_exchange_quote_request_to_query path
    (x : accept_reserved_instances_exchange_quote_request) =
  List.concat
    [
      (match x.target_configurations with
      | None -> []
      | Some v ->
          target_configuration_request_set_to_query (List.append path [ "TargetConfiguration" ]) v);
      reserved_instance_id_set_to_query
        (List.append path [ "ReservedInstanceId" ])
        x.reserved_instance_ids;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let accept_capacity_reservation_billing_ownership_request_to_query path
    (x : accept_capacity_reservation_billing_ownership_request) =
  List.concat
    [
      capacity_reservation_id_to_query
        (List.append path [ "CapacityReservationId" ])
        x.capacity_reservation_id;
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
    ]

let accept_address_transfer_request_to_query path (x : accept_address_transfer_request) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DryRun" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecification" ]) v);
      string__to_query (List.append path [ "Address" ]) x.address;
    ]
