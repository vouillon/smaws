open Types

val make_tag : ?value:string_ -> ?key:string_ -> unit -> tag

val make_snapshot_tier_status :
  ?restore_expiry_time:millisecond_date_time ->
  ?archival_complete_time:millisecond_date_time ->
  ?last_tiering_operation_status_detail:string_ ->
  ?last_tiering_operation_status:tiering_operation_status ->
  ?last_tiering_progress:integer ->
  ?last_tiering_start_time:millisecond_date_time ->
  ?storage_tier:storage_tier ->
  ?tags:tag_list ->
  ?owner_id:string_ ->
  ?status:snapshot_state ->
  ?volume_id:volume_id ->
  ?snapshot_id:snapshot_id ->
  unit ->
  snapshot_tier_status

val make_asn_association :
  ?state:asn_association_state ->
  ?status_message:string_ ->
  ?cidr:string_ ->
  ?asn:string_ ->
  unit ->
  asn_association

val make_byoip_cidr :
  ?advertisement_type:string_ ->
  ?network_border_group:string_ ->
  ?state:byoip_cidr_state ->
  ?status_message:string_ ->
  ?asn_associations:asn_association_set ->
  ?description:string_ ->
  ?cidr:string_ ->
  unit ->
  byoip_cidr

val make_withdraw_byoip_cidr_request :
  ?dry_run:boolean_ -> cidr:string_ -> unit -> withdraw_byoip_cidr_request

val make_phase1_encryption_algorithms_request_list_value :
  ?value:string_ -> unit -> phase1_encryption_algorithms_request_list_value

val make_phase2_encryption_algorithms_request_list_value :
  ?value:string_ -> unit -> phase2_encryption_algorithms_request_list_value

val make_phase1_integrity_algorithms_request_list_value :
  ?value:string_ -> unit -> phase1_integrity_algorithms_request_list_value

val make_phase2_integrity_algorithms_request_list_value :
  ?value:string_ -> unit -> phase2_integrity_algorithms_request_list_value

val make_phase1_dh_group_numbers_request_list_value :
  ?value:integer -> unit -> phase1_dh_group_numbers_request_list_value

val make_phase2_dh_group_numbers_request_list_value :
  ?value:integer -> unit -> phase2_dh_group_numbers_request_list_value

val make_ike_versions_request_list_value : ?value:string_ -> unit -> ike_versions_request_list_value

val make_cloud_watch_log_options_specification :
  ?bgp_log_output_format:string_ ->
  ?bgp_log_group_arn:cloud_watch_log_group_arn ->
  ?bgp_log_enabled:boolean_ ->
  ?log_output_format:string_ ->
  ?log_group_arn:cloud_watch_log_group_arn ->
  ?log_enabled:boolean_ ->
  unit ->
  cloud_watch_log_options_specification

val make_vpn_tunnel_log_options_specification :
  ?cloud_watch_log_options:cloud_watch_log_options_specification ->
  unit ->
  vpn_tunnel_log_options_specification

val make_vpn_tunnel_options_specification :
  ?enable_tunnel_lifecycle_control:boolean_ ->
  ?log_options:vpn_tunnel_log_options_specification ->
  ?startup_action:string_ ->
  ?ike_versions:ike_versions_request_list ->
  ?phase2_dh_group_numbers:phase2_dh_group_numbers_request_list ->
  ?phase1_dh_group_numbers:phase1_dh_group_numbers_request_list ->
  ?phase2_integrity_algorithms:phase2_integrity_algorithms_request_list ->
  ?phase1_integrity_algorithms:phase1_integrity_algorithms_request_list ->
  ?phase2_encryption_algorithms:phase2_encryption_algorithms_request_list ->
  ?phase1_encryption_algorithms:phase1_encryption_algorithms_request_list ->
  ?dpd_timeout_action:string_ ->
  ?dpd_timeout_seconds:integer ->
  ?replay_window_size:integer ->
  ?rekey_fuzz_percentage:integer ->
  ?rekey_margin_time_seconds:integer ->
  ?phase2_lifetime_seconds:integer ->
  ?phase1_lifetime_seconds:integer ->
  ?pre_shared_key:pre_shared_key ->
  ?tunnel_inside_ipv6_cidr:string_ ->
  ?tunnel_inside_cidr:string_ ->
  unit ->
  vpn_tunnel_options_specification

val make_cloud_watch_log_options :
  ?bgp_log_output_format:string_ ->
  ?bgp_log_group_arn:string_ ->
  ?bgp_log_enabled:boolean_ ->
  ?log_output_format:string_ ->
  ?log_group_arn:string_ ->
  ?log_enabled:boolean_ ->
  unit ->
  cloud_watch_log_options

val make_vpn_tunnel_log_options :
  ?cloud_watch_log_options:cloud_watch_log_options -> unit -> vpn_tunnel_log_options

val make_vpn_static_route :
  ?state:vpn_state ->
  ?source:vpn_static_route_source ->
  ?destination_cidr_block:string_ ->
  unit ->
  vpn_static_route

val make_vpc_attachment : ?state:attachment_status -> ?vpc_id:string_ -> unit -> vpc_attachment

val make_vpn_gateway :
  ?vpc_attachments:vpc_attachment_list ->
  ?availability_zone:string_ ->
  ?type_:gateway_type ->
  ?state:vpn_state ->
  ?vpn_gateway_id:string_ ->
  ?tags:tag_list ->
  ?amazon_side_asn:long ->
  unit ->
  vpn_gateway

val make_vpn_connection_options_specification :
  ?static_routes_only:boolean_ ->
  ?tunnel_bandwidth:vpn_tunnel_bandwidth ->
  ?transport_transit_gateway_attachment_id:transit_gateway_attachment_id ->
  ?outside_ip_address_type:string_ ->
  ?remote_ipv6_network_cidr:string_ ->
  ?local_ipv6_network_cidr:string_ ->
  ?remote_ipv4_network_cidr:string_ ->
  ?local_ipv4_network_cidr:string_ ->
  ?tunnel_options:vpn_tunnel_options_specifications_list ->
  ?tunnel_inside_ip_version:tunnel_inside_ip_version ->
  ?enable_acceleration:boolean_ ->
  unit ->
  vpn_connection_options_specification

val make_phase1_encryption_algorithms_list_value :
  ?value:string_ -> unit -> phase1_encryption_algorithms_list_value

val make_phase2_encryption_algorithms_list_value :
  ?value:string_ -> unit -> phase2_encryption_algorithms_list_value

val make_phase1_integrity_algorithms_list_value :
  ?value:string_ -> unit -> phase1_integrity_algorithms_list_value

val make_phase2_integrity_algorithms_list_value :
  ?value:string_ -> unit -> phase2_integrity_algorithms_list_value

val make_phase1_dh_group_numbers_list_value :
  ?value:integer -> unit -> phase1_dh_group_numbers_list_value

val make_phase2_dh_group_numbers_list_value :
  ?value:integer -> unit -> phase2_dh_group_numbers_list_value

val make_ike_versions_list_value : ?value:string_ -> unit -> ike_versions_list_value

val make_tunnel_option :
  ?enable_tunnel_lifecycle_control:boolean_ ->
  ?log_options:vpn_tunnel_log_options ->
  ?startup_action:string_ ->
  ?ike_versions:ike_versions_list ->
  ?phase2_dh_group_numbers:phase2_dh_group_numbers_list ->
  ?phase1_dh_group_numbers:phase1_dh_group_numbers_list ->
  ?phase2_integrity_algorithms:phase2_integrity_algorithms_list ->
  ?phase1_integrity_algorithms:phase1_integrity_algorithms_list ->
  ?phase2_encryption_algorithms:phase2_encryption_algorithms_list ->
  ?phase1_encryption_algorithms:phase1_encryption_algorithms_list ->
  ?dpd_timeout_action:string_ ->
  ?dpd_timeout_seconds:integer ->
  ?replay_window_size:integer ->
  ?rekey_fuzz_percentage:integer ->
  ?rekey_margin_time_seconds:integer ->
  ?phase2_lifetime_seconds:integer ->
  ?phase1_lifetime_seconds:integer ->
  ?pre_shared_key:pre_shared_key ->
  ?tunnel_inside_ipv6_cidr:string_ ->
  ?tunnel_inside_cidr:string_ ->
  ?outside_ip_address:string_ ->
  unit ->
  tunnel_option

val make_vpn_connection_options :
  ?tunnel_bandwidth:vpn_tunnel_bandwidth ->
  ?tunnel_options:tunnel_options_list ->
  ?tunnel_inside_ip_version:tunnel_inside_ip_version ->
  ?transport_transit_gateway_attachment_id:string_ ->
  ?outside_ip_address_type:string_ ->
  ?remote_ipv6_network_cidr:string_ ->
  ?local_ipv6_network_cidr:string_ ->
  ?remote_ipv4_network_cidr:string_ ->
  ?local_ipv4_network_cidr:string_ ->
  ?static_routes_only:boolean_ ->
  ?enable_acceleration:boolean_ ->
  unit ->
  vpn_connection_options

val make_vgw_telemetry :
  ?certificate_arn:string_ ->
  ?status_message:string_ ->
  ?status:telemetry_status ->
  ?outside_ip_address:string_ ->
  ?last_status_change:date_time ->
  ?accepted_route_count:integer ->
  unit ->
  vgw_telemetry

val make_vpn_connection :
  ?vpn_gateway_id:string_ ->
  ?customer_gateway_id:string_ ->
  ?type_:gateway_type ->
  ?customer_gateway_configuration:customer_gateway_configuration ->
  ?state:vpn_state ->
  ?vpn_connection_id:string_ ->
  ?pre_shared_key_arn:string_ ->
  ?vgw_telemetry:vgw_telemetry_list ->
  ?tags:tag_list ->
  ?routes:vpn_static_route_list ->
  ?options:vpn_connection_options ->
  ?gateway_association_state:gateway_association_state ->
  ?core_network_attachment_arn:string_ ->
  ?core_network_arn:string_ ->
  ?vpn_concentrator_id:string_ ->
  ?transit_gateway_id:string_ ->
  ?category:string_ ->
  unit ->
  vpn_connection

val make_vpn_connection_device_type :
  ?software:string_ ->
  ?platform:string_ ->
  ?vendor:string_ ->
  ?vpn_connection_device_type_id:string_ ->
  unit ->
  vpn_connection_device_type

val make_vpn_concentrator :
  ?tags:tag_list ->
  ?type_:string_ ->
  ?transit_gateway_attachment_id:string_ ->
  ?transit_gateway_id:string_ ->
  ?state:string_ ->
  ?vpn_concentrator_id:string_ ->
  unit ->
  vpn_concentrator

val make_ipv6_cidr_block : ?ipv6_cidr_block:string_ -> unit -> ipv6_cidr_block
val make_cidr_block : ?cidr_block:string_ -> unit -> cidr_block

val make_vpc_peering_connection_options_description :
  ?allow_egress_from_local_vpc_to_remote_classic_link:boolean_ ->
  ?allow_egress_from_local_classic_link_to_remote_vpc:boolean_ ->
  ?allow_dns_resolution_from_remote_vpc:boolean_ ->
  unit ->
  vpc_peering_connection_options_description

val make_vpc_peering_connection_vpc_info :
  ?region:string_ ->
  ?vpc_id:string_ ->
  ?peering_options:vpc_peering_connection_options_description ->
  ?owner_id:string_ ->
  ?cidr_block_set:cidr_block_set ->
  ?ipv6_cidr_block_set:ipv6_cidr_block_set ->
  ?cidr_block:string_ ->
  unit ->
  vpc_peering_connection_vpc_info

val make_vpc_peering_connection_state_reason :
  ?message:string_ ->
  ?code:vpc_peering_connection_state_reason_code ->
  unit ->
  vpc_peering_connection_state_reason

val make_vpc_peering_connection :
  ?vpc_peering_connection_id:string_ ->
  ?tags:tag_list ->
  ?status:vpc_peering_connection_state_reason ->
  ?requester_vpc_info:vpc_peering_connection_vpc_info ->
  ?expiration_time:date_time ->
  ?accepter_vpc_info:vpc_peering_connection_vpc_info ->
  unit ->
  vpc_peering_connection

val make_vpc_cidr_block_state :
  ?status_message:string_ -> ?state:vpc_cidr_block_state_code -> unit -> vpc_cidr_block_state

val make_vpc_ipv6_cidr_block_association :
  ?ip_source:ip_source ->
  ?ipv6_address_attribute:ipv6_address_attribute ->
  ?ipv6_pool:string_ ->
  ?network_border_group:string_ ->
  ?ipv6_cidr_block_state:vpc_cidr_block_state ->
  ?ipv6_cidr_block:string_ ->
  ?association_id:string_ ->
  unit ->
  vpc_ipv6_cidr_block_association

val make_vpc_cidr_block_association :
  ?cidr_block_state:vpc_cidr_block_state ->
  ?cidr_block:string_ ->
  ?association_id:string_ ->
  unit ->
  vpc_cidr_block_association

val make_vpc_encryption_control_exclusion :
  ?state_message:string_ ->
  ?state:vpc_encryption_control_exclusion_state ->
  unit ->
  vpc_encryption_control_exclusion

val make_vpc_encryption_control_exclusions :
  ?elastic_file_system:vpc_encryption_control_exclusion ->
  ?vpc_lattice:vpc_encryption_control_exclusion ->
  ?lambda:vpc_encryption_control_exclusion ->
  ?vpc_peering:vpc_encryption_control_exclusion ->
  ?virtual_private_gateway:vpc_encryption_control_exclusion ->
  ?nat_gateway:vpc_encryption_control_exclusion ->
  ?egress_only_internet_gateway:vpc_encryption_control_exclusion ->
  ?internet_gateway:vpc_encryption_control_exclusion ->
  unit ->
  vpc_encryption_control_exclusions

val make_vpc_encryption_control :
  ?tags:tag_list ->
  ?resource_exclusions:vpc_encryption_control_exclusions ->
  ?state_message:string_ ->
  ?state:vpc_encryption_control_state ->
  ?mode:vpc_encryption_control_mode ->
  ?vpc_encryption_control_id:vpc_encryption_control_id ->
  ?vpc_id:vpc_id ->
  unit ->
  vpc_encryption_control

val make_block_public_access_states :
  ?internet_gateway_block_mode:block_public_access_mode -> unit -> block_public_access_states

val make_vpc :
  ?dhcp_options_id:string_ ->
  ?cidr_block:string_ ->
  ?state:vpc_state ->
  ?vpc_id:string_ ->
  ?block_public_access_states:block_public_access_states ->
  ?tags:tag_list ->
  ?encryption_control:vpc_encryption_control ->
  ?is_default:boolean_ ->
  ?cidr_block_association_set:vpc_cidr_block_association_set ->
  ?ipv6_cidr_block_association_set:vpc_ipv6_cidr_block_association_set ->
  ?instance_tenancy:tenancy ->
  ?owner_id:string_ ->
  unit ->
  vpc

val make_security_group_identifier :
  ?group_name:string_ -> ?group_id:string_ -> unit -> security_group_identifier

val make_dns_options :
  ?private_dns_specified_domains:private_dns_specified_domain_set ->
  ?private_dns_preference:string_ ->
  ?private_dns_only_for_inbound_resolver_endpoint:boolean_ ->
  ?dns_record_ip_type:dns_record_ip_type ->
  unit ->
  dns_options

val make_dns_entry : ?hosted_zone_id:string_ -> ?dns_name:string_ -> unit -> dns_entry
val make_last_error : ?code:string_ -> ?message:string_ -> unit -> last_error

val make_subnet_ip_prefixes :
  ?ip_prefixes:value_string_list -> ?subnet_id:string_ -> unit -> subnet_ip_prefixes

val make_payer_responsibility_entry :
  ?payer_responsibility_type:payer_responsibility_type ->
  ?scope:payer_responsibility_scope ->
  unit ->
  payer_responsibility_entry

val make_vpc_endpoint :
  ?payer_responsibilities:payer_responsibility_set ->
  ?service_region:string_ ->
  ?resource_configuration_arn:resource_configuration_arn ->
  ?service_network_arn:service_network_arn ->
  ?failure_reason:string_ ->
  ?ipv6_prefixes:subnet_ip_prefixes_list ->
  ?ipv4_prefixes:subnet_ip_prefixes_list ->
  ?last_error:last_error ->
  ?owner_id:string_ ->
  ?tags:tag_list ->
  ?creation_timestamp:millisecond_date_time ->
  ?dns_entries:dns_entry_set ->
  ?network_interface_ids:value_string_list ->
  ?requester_managed:boolean_ ->
  ?private_dns_enabled:boolean_ ->
  ?dns_options:dns_options ->
  ?ip_address_type:ip_address_type ->
  ?groups:group_identifier_set ->
  ?subnet_ids:value_string_list ->
  ?route_table_ids:value_string_list ->
  ?policy_document:string_ ->
  ?state:state ->
  ?service_name:string_ ->
  ?vpc_id:string_ ->
  ?vpc_endpoint_type:vpc_endpoint_type ->
  ?vpc_endpoint_id:string_ ->
  unit ->
  vpc_endpoint

val make_vpc_endpoint_connection :
  ?payer_responsibilities:payer_responsibility_set ->
  ?vpc_endpoint_region:string_ ->
  ?tags:tag_list ->
  ?vpc_endpoint_connection_id:string_ ->
  ?ip_address_type:ip_address_type ->
  ?gateway_load_balancer_arns:value_string_list ->
  ?network_load_balancer_arns:value_string_list ->
  ?dns_entries:dns_entry_set ->
  ?creation_timestamp:millisecond_date_time ->
  ?vpc_endpoint_state:state ->
  ?vpc_endpoint_owner:string_ ->
  ?vpc_endpoint_id:string_ ->
  ?service_id:string_ ->
  unit ->
  vpc_endpoint_connection

val make_vpc_endpoint_association :
  ?tags:tag_list ->
  ?resource_configuration_group_arn:string_ ->
  ?associated_resource_arn:string_ ->
  ?private_dns_entry:dns_entry ->
  ?dns_entry:dns_entry ->
  ?failure_code:string_ ->
  ?failure_reason:string_ ->
  ?associated_resource_accessibility:string_ ->
  ?service_network_name:string_ ->
  ?service_network_arn:service_network_arn ->
  ?vpc_endpoint_id:vpc_endpoint_id ->
  ?id:string_ ->
  unit ->
  vpc_endpoint_association

val make_vpc_encryption_non_compliant_resource :
  ?is_excludable:boolean_ ->
  ?description:string_ ->
  ?type_:string_ ->
  ?id:string_ ->
  unit ->
  vpc_encryption_non_compliant_resource

val make_vpc_encryption_control_configuration :
  ?elastic_file_system_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?vpc_lattice_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?lambda_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?vpc_peering_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?virtual_private_gateway_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?nat_gateway_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?egress_only_internet_gateway_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?internet_gateway_exclusion:vpc_encryption_control_exclusion_state_input ->
  mode:vpc_encryption_control_mode ->
  unit ->
  vpc_encryption_control_configuration

val make_vpc_classic_link :
  ?vpc_id:string_ -> ?tags:tag_list -> ?classic_link_enabled:boolean_ -> unit -> vpc_classic_link

val make_vpc_block_public_access_options :
  ?exclusions_allowed:vpc_block_public_access_exclusions_allowed ->
  ?managed_by:managed_by ->
  ?last_update_timestamp:millisecond_date_time ->
  ?reason:string_ ->
  ?internet_gateway_block_mode:internet_gateway_block_mode ->
  ?state:vpc_block_public_access_state ->
  ?aws_region:string_ ->
  ?aws_account_id:string_ ->
  unit ->
  vpc_block_public_access_options

val make_vpc_block_public_access_exclusion :
  ?tags:tag_list ->
  ?deletion_timestamp:millisecond_date_time ->
  ?last_update_timestamp:millisecond_date_time ->
  ?creation_timestamp:millisecond_date_time ->
  ?reason:string_ ->
  ?state:vpc_block_public_access_exclusion_state ->
  ?resource_arn:resource_arn ->
  ?internet_gateway_exclusion_mode:internet_gateway_exclusion_mode ->
  ?exclusion_id:vpc_block_public_access_exclusion_id ->
  unit ->
  vpc_block_public_access_exclusion

val make_volume_status_action :
  ?event_type:string_ ->
  ?event_id:string_ ->
  ?description:string_ ->
  ?code:string_ ->
  unit ->
  volume_status_action

val make_volume_status_event :
  ?instance_id:string_ ->
  ?not_before:millisecond_date_time ->
  ?not_after:millisecond_date_time ->
  ?event_type:string_ ->
  ?event_id:string_ ->
  ?description:string_ ->
  unit ->
  volume_status_event

val make_volume_status_details :
  ?status:string_ -> ?name:volume_status_name -> unit -> volume_status_details

val make_volume_status_info :
  ?status:volume_status_info_status ->
  ?details:volume_status_details_list ->
  unit ->
  volume_status_info

val make_volume_status_attachment_status :
  ?instance_id:string_ -> ?io_performance:string_ -> unit -> volume_status_attachment_status

val make_initialization_status_details :
  ?estimated_time_to_complete_in_seconds:long ->
  ?progress:long ->
  ?initialization_type:initialization_type ->
  unit ->
  initialization_status_details

val make_operator_response :
  ?hidden_by_default:boolean_ ->
  ?principal:string_ ->
  ?managed:boolean_ ->
  unit ->
  operator_response

val make_volume_status_item :
  ?operator:operator_response ->
  ?availability_zone_id:string_ ->
  ?initialization_status_details:initialization_status_details ->
  ?attachment_statuses:volume_status_attachment_status_list ->
  ?volume_status:volume_status_info ->
  ?volume_id:string_ ->
  ?events:volume_status_events_list ->
  ?outpost_arn:string_ ->
  ?availability_zone:string_ ->
  ?actions:volume_status_actions_list ->
  unit ->
  volume_status_item

val make_volume_recycle_bin_info :
  ?recycle_bin_exit_time:millisecond_date_time ->
  ?recycle_bin_enter_time:millisecond_date_time ->
  ?create_time:date_time ->
  ?operator:operator_response ->
  ?snapshot_id:string_ ->
  ?source_volume_id:string_ ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  ?outpost_arn:string_ ->
  ?throughput:integer ->
  ?iops:integer ->
  ?size:integer ->
  ?state:volume_state ->
  ?volume_type:volume_type ->
  ?volume_id:volume_id ->
  unit ->
  volume_recycle_bin_info

val make_volume_modification :
  ?operator:operator_response ->
  ?end_time:date_time ->
  ?start_time:date_time ->
  ?progress:long ->
  ?original_multi_attach_enabled:boolean_ ->
  ?original_throughput:integer ->
  ?original_volume_type:volume_type ->
  ?original_iops:integer ->
  ?original_size:integer ->
  ?target_multi_attach_enabled:boolean_ ->
  ?target_throughput:integer ->
  ?target_volume_type:volume_type ->
  ?target_iops:integer ->
  ?target_size:integer ->
  ?status_message:string_ ->
  ?modification_state:volume_modification_state ->
  ?volume_id:string_ ->
  unit ->
  volume_modification

val make_volume_attachment :
  ?attach_time:date_time ->
  ?state:volume_attachment_state ->
  ?device:string_ ->
  ?instance_id:string_ ->
  ?volume_id:string_ ->
  ?ebs_card_index:integer ->
  ?instance_owning_service:string_ ->
  ?associated_resource:string_ ->
  ?delete_on_termination:boolean_ ->
  unit ->
  volume_attachment

val make_volume :
  ?kms_key_id:string_ ->
  ?encrypted:boolean_ ->
  ?attachments:volume_attachment_list ->
  ?create_time:date_time ->
  ?state:volume_state ->
  ?availability_zone:string_ ->
  ?snapshot_id:string_ ->
  ?size:integer ->
  ?volume_id:string_ ->
  ?volume_initialization_rate:integer ->
  ?operator:operator_response ->
  ?sse_type:sse_type ->
  ?throughput:integer ->
  ?multi_attach_enabled:boolean_ ->
  ?fast_restored:boolean_ ->
  ?volume_type:volume_type ->
  ?tags:tag_list ->
  ?iops:integer ->
  ?source_volume_id:string_ ->
  ?outpost_arn:string_ ->
  ?availability_zone_id:string_ ->
  unit ->
  volume

val make_volume_detail : size:long -> unit -> volume_detail

val make_oidc_options :
  ?scope:string_ ->
  ?client_secret:client_secret_type ->
  ?client_id:string_ ->
  ?user_info_endpoint:string_ ->
  ?token_endpoint:string_ ->
  ?authorization_endpoint:string_ ->
  ?issuer:string_ ->
  unit ->
  oidc_options

val make_device_options :
  ?public_signing_key_url:string_ -> ?tenant_id:string_ -> unit -> device_options

val make_verified_access_sse_specification_response :
  ?kms_key_arn:kms_key_arn ->
  ?customer_managed_key_enabled:boolean_ ->
  unit ->
  verified_access_sse_specification_response

val make_native_application_oidc_options :
  ?scope:string_ ->
  ?client_id:string_ ->
  ?user_info_endpoint:string_ ->
  ?token_endpoint:string_ ->
  ?authorization_endpoint:string_ ->
  ?issuer:string_ ->
  ?public_signing_key_endpoint:string_ ->
  unit ->
  native_application_oidc_options

val make_verified_access_trust_provider :
  ?native_application_oidc_options:native_application_oidc_options ->
  ?sse_specification:verified_access_sse_specification_response ->
  ?tags:tag_list ->
  ?last_updated_time:string_ ->
  ?creation_time:string_ ->
  ?policy_reference_name:string_ ->
  ?device_options:device_options ->
  ?oidc_options:oidc_options ->
  ?device_trust_provider_type:device_trust_provider_type ->
  ?user_trust_provider_type:user_trust_provider_type ->
  ?trust_provider_type:trust_provider_type ->
  ?description:string_ ->
  ?verified_access_trust_provider_id:string_ ->
  unit ->
  verified_access_trust_provider

val make_verified_access_trust_provider_condensed :
  ?device_trust_provider_type:device_trust_provider_type ->
  ?user_trust_provider_type:user_trust_provider_type ->
  ?trust_provider_type:trust_provider_type ->
  ?description:string_ ->
  ?verified_access_trust_provider_id:string_ ->
  unit ->
  verified_access_trust_provider_condensed

val make_verified_access_sse_specification_request :
  ?kms_key_arn:kms_key_arn ->
  ?customer_managed_key_enabled:boolean_ ->
  unit ->
  verified_access_sse_specification_request

val make_verified_access_log_delivery_status :
  ?message:string_ ->
  ?code:verified_access_log_delivery_status_code ->
  unit ->
  verified_access_log_delivery_status

val make_verified_access_log_s3_destination :
  ?bucket_owner:string_ ->
  ?prefix:string_ ->
  ?bucket_name:string_ ->
  ?delivery_status:verified_access_log_delivery_status ->
  ?enabled:boolean_ ->
  unit ->
  verified_access_log_s3_destination

val make_verified_access_log_cloud_watch_logs_destination :
  ?log_group:string_ ->
  ?delivery_status:verified_access_log_delivery_status ->
  ?enabled:boolean_ ->
  unit ->
  verified_access_log_cloud_watch_logs_destination

val make_verified_access_log_kinesis_data_firehose_destination :
  ?delivery_stream:string_ ->
  ?delivery_status:verified_access_log_delivery_status ->
  ?enabled:boolean_ ->
  unit ->
  verified_access_log_kinesis_data_firehose_destination

val make_verified_access_logs :
  ?include_trust_context:boolean_ ->
  ?log_version:string_ ->
  ?kinesis_data_firehose:verified_access_log_kinesis_data_firehose_destination ->
  ?cloud_watch_logs:verified_access_log_cloud_watch_logs_destination ->
  ?s3:verified_access_log_s3_destination ->
  unit ->
  verified_access_logs

val make_verified_access_log_s3_destination_options :
  ?bucket_owner:string_ ->
  ?prefix:string_ ->
  ?bucket_name:string_ ->
  enabled:boolean_ ->
  unit ->
  verified_access_log_s3_destination_options

val make_verified_access_log_cloud_watch_logs_destination_options :
  ?log_group:string_ ->
  enabled:boolean_ ->
  unit ->
  verified_access_log_cloud_watch_logs_destination_options

val make_verified_access_log_kinesis_data_firehose_destination_options :
  ?delivery_stream:string_ ->
  enabled:boolean_ ->
  unit ->
  verified_access_log_kinesis_data_firehose_destination_options

val make_verified_access_log_options :
  ?include_trust_context:boolean_ ->
  ?log_version:string_ ->
  ?kinesis_data_firehose:verified_access_log_kinesis_data_firehose_destination_options ->
  ?cloud_watch_logs:verified_access_log_cloud_watch_logs_destination_options ->
  ?s3:verified_access_log_s3_destination_options ->
  unit ->
  verified_access_log_options

val make_verified_access_instance_user_trust_provider_client_configuration :
  ?pkce_enabled:boolean_ ->
  ?client_secret:client_secret_type ->
  ?client_id:string_ ->
  ?user_info_endpoint:string_ ->
  ?token_endpoint:string_ ->
  ?public_signing_key_endpoint:string_ ->
  ?authorization_endpoint:string_ ->
  ?issuer:string_ ->
  ?scopes:string_ ->
  ?type_:user_trust_provider_type ->
  unit ->
  verified_access_instance_user_trust_provider_client_configuration

val make_verified_access_instance_open_vpn_client_configuration_route :
  ?cidr:string_ -> unit -> verified_access_instance_open_vpn_client_configuration_route

val make_verified_access_instance_open_vpn_client_configuration :
  ?routes:verified_access_instance_open_vpn_client_configuration_route_list ->
  ?config:string_ ->
  unit ->
  verified_access_instance_open_vpn_client_configuration

val make_verified_access_instance_logging_configuration :
  ?access_logs:verified_access_logs ->
  ?verified_access_instance_id:string_ ->
  unit ->
  verified_access_instance_logging_configuration

val make_verified_access_instance_custom_sub_domain :
  ?nameservers:value_string_list ->
  ?sub_domain:string_ ->
  unit ->
  verified_access_instance_custom_sub_domain

val make_verified_access_instance :
  ?cidr_endpoints_custom_sub_domain:verified_access_instance_custom_sub_domain ->
  ?fips_enabled:boolean_ ->
  ?tags:tag_list ->
  ?last_updated_time:string_ ->
  ?creation_time:string_ ->
  ?verified_access_trust_providers:verified_access_trust_provider_condensed_list ->
  ?description:string_ ->
  ?verified_access_instance_id:string_ ->
  unit ->
  verified_access_instance

val make_verified_access_group :
  ?sse_specification:verified_access_sse_specification_response ->
  ?tags:tag_list ->
  ?deletion_time:string_ ->
  ?last_updated_time:string_ ->
  ?creation_time:string_ ->
  ?verified_access_group_arn:string_ ->
  ?owner:string_ ->
  ?description:string_ ->
  ?verified_access_instance_id:string_ ->
  ?verified_access_group_id:string_ ->
  unit ->
  verified_access_group

val make_verified_access_endpoint_target :
  ?verified_access_endpoint_target_dns:string_ ->
  ?verified_access_endpoint_target_ip_address:string_ ->
  ?verified_access_endpoint_id:verified_access_endpoint_id ->
  unit ->
  verified_access_endpoint_target

val make_verified_access_endpoint_status :
  ?message:string_ ->
  ?code:verified_access_endpoint_status_code ->
  unit ->
  verified_access_endpoint_status

val make_verified_access_endpoint_rds_options :
  ?subnet_ids:verified_access_endpoint_subnet_id_list ->
  ?rds_endpoint:string_ ->
  ?rds_db_proxy_arn:string_ ->
  ?rds_db_cluster_arn:string_ ->
  ?rds_db_instance_arn:string_ ->
  ?port:verified_access_endpoint_port_number ->
  ?protocol:verified_access_endpoint_protocol ->
  unit ->
  verified_access_endpoint_rds_options

val make_verified_access_endpoint_port_range :
  ?to_port:verified_access_endpoint_port_number ->
  ?from_port:verified_access_endpoint_port_number ->
  unit ->
  verified_access_endpoint_port_range

val make_verified_access_endpoint_load_balancer_options :
  ?port_ranges:verified_access_endpoint_port_range_list ->
  ?subnet_ids:verified_access_endpoint_subnet_id_list ->
  ?load_balancer_arn:string_ ->
  ?port:verified_access_endpoint_port_number ->
  ?protocol:verified_access_endpoint_protocol ->
  unit ->
  verified_access_endpoint_load_balancer_options

val make_verified_access_endpoint_eni_options :
  ?port_ranges:verified_access_endpoint_port_range_list ->
  ?port:verified_access_endpoint_port_number ->
  ?protocol:verified_access_endpoint_protocol ->
  ?network_interface_id:network_interface_id ->
  unit ->
  verified_access_endpoint_eni_options

val make_verified_access_endpoint_cidr_options :
  ?subnet_ids:verified_access_endpoint_subnet_id_list ->
  ?protocol:verified_access_endpoint_protocol ->
  ?port_ranges:verified_access_endpoint_port_range_list ->
  ?cidr:string_ ->
  unit ->
  verified_access_endpoint_cidr_options

val make_verified_access_endpoint :
  ?cidr_options:verified_access_endpoint_cidr_options ->
  ?rds_options:verified_access_endpoint_rds_options ->
  ?sse_specification:verified_access_sse_specification_response ->
  ?tags:tag_list ->
  ?deletion_time:string_ ->
  ?last_updated_time:string_ ->
  ?creation_time:string_ ->
  ?description:string_ ->
  ?status:verified_access_endpoint_status ->
  ?network_interface_options:verified_access_endpoint_eni_options ->
  ?load_balancer_options:verified_access_endpoint_load_balancer_options ->
  ?security_group_ids:security_group_id_list ->
  ?device_validation_domain:string_ ->
  ?endpoint_domain:string_ ->
  ?domain_certificate_arn:string_ ->
  ?attachment_type:verified_access_endpoint_attachment_type ->
  ?endpoint_type:verified_access_endpoint_type ->
  ?application_domain:string_ ->
  ?verified_access_endpoint_id:string_ ->
  ?verified_access_group_id:string_ ->
  ?verified_access_instance_id:string_ ->
  unit ->
  verified_access_endpoint

val make_validation_error : ?message:string_ -> ?code:string_ -> unit -> validation_error
val make_validation_warning : ?errors:error_set -> unit -> validation_warning

val make_v_cpu_info :
  ?valid_threads_per_core:threads_per_core_list ->
  ?valid_cores:core_count_list ->
  ?default_threads_per_core:threads_per_core ->
  ?default_cores:core_count ->
  ?default_v_cpus:v_cpu_count ->
  unit ->
  v_cpu_info

val make_v_cpu_count_range_request :
  ?max:integer -> min:integer -> unit -> v_cpu_count_range_request

val make_v_cpu_count_range : ?max:integer -> ?min:integer -> unit -> v_cpu_count_range

val make_user_id_group_pair :
  ?peering_status:string_ ->
  ?vpc_peering_connection_id:string_ ->
  ?vpc_id:string_ ->
  ?group_id:string_ ->
  ?group_name:string_ ->
  ?user_id:string_ ->
  ?description:string_ ->
  unit ->
  user_id_group_pair

val make_user_data : ?data:string_ -> unit -> user_data
val make_user_bucket_details : ?s3_key:string_ -> ?s3_bucket:string_ -> unit -> user_bucket_details
val make_user_bucket : ?s3_key:string_ -> ?s3_bucket:string_ -> unit -> user_bucket
val make_ip_range : ?cidr_ip:string_ -> ?description:string_ -> unit -> ip_range
val make_ipv6_range : ?cidr_ipv6:string_ -> ?description:string_ -> unit -> ipv6_range
val make_prefix_list_id : ?prefix_list_id:string_ -> ?description:string_ -> unit -> prefix_list_id

val make_ip_permission :
  ?prefix_list_ids:prefix_list_id_list ->
  ?ipv6_ranges:ipv6_range_list ->
  ?ip_ranges:ip_range_list ->
  ?user_id_group_pairs:user_id_group_pair_list ->
  ?to_port:integer ->
  ?from_port:integer ->
  ?ip_protocol:string_ ->
  unit ->
  ip_permission

val make_security_group_rule_description :
  ?description:string_ -> ?security_group_rule_id:string_ -> unit -> security_group_rule_description

val make_update_security_group_rule_descriptions_ingress_request :
  ?security_group_rule_descriptions:security_group_rule_description_list ->
  ?ip_permissions:ip_permission_list ->
  ?group_name:security_group_name ->
  ?group_id:security_group_id ->
  ?dry_run:boolean_ ->
  unit ->
  update_security_group_rule_descriptions_ingress_request

val make_update_security_group_rule_descriptions_egress_request :
  ?security_group_rule_descriptions:security_group_rule_description_list ->
  ?ip_permissions:ip_permission_list ->
  ?group_name:security_group_name ->
  ?group_id:security_group_id ->
  ?dry_run:boolean_ ->
  unit ->
  update_security_group_rule_descriptions_egress_request

val make_update_interruptible_capacity_reservation_allocation_request :
  ?dry_run:boolean_ ->
  target_instance_count:integer ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  update_interruptible_capacity_reservation_allocation_request

val make_update_capacity_manager_organizations_access_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  organizations_access:boxed_boolean ->
  unit ->
  update_capacity_manager_organizations_access_request

val make_capacity_manager_monitored_tag_key :
  ?earliest_datapoint_timestamp:millisecond_date_time ->
  ?capacity_manager_provided:boolean_ ->
  ?status_message:string_ ->
  ?status:capacity_manager_monitored_tag_key_status ->
  ?tag_key:string_ ->
  unit ->
  capacity_manager_monitored_tag_key

val make_update_capacity_manager_monitored_tag_keys_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  ?deactivate_tag_keys:value_string_list ->
  ?activate_tag_keys:value_string_list ->
  unit ->
  update_capacity_manager_monitored_tag_keys_request

val make_unsuccessful_item_error :
  ?message:string_ -> ?code:string_ -> unit -> unsuccessful_item_error

val make_unsuccessful_item :
  ?resource_id:string_ -> ?error:unsuccessful_item_error -> unit -> unsuccessful_item

val make_unsuccessful_instance_credit_specification_item_error :
  ?message:string_ ->
  ?code:unsuccessful_instance_credit_specification_error_code ->
  unit ->
  unsuccessful_instance_credit_specification_item_error

val make_unsuccessful_instance_credit_specification_item :
  ?error:unsuccessful_instance_credit_specification_item_error ->
  ?instance_id:string_ ->
  unit ->
  unsuccessful_instance_credit_specification_item

val make_monitoring : ?state:monitoring_state -> unit -> monitoring

val make_instance_monitoring :
  ?monitoring:monitoring -> ?instance_id:string_ -> unit -> instance_monitoring

val make_unmonitor_instances_request :
  ?dry_run:boolean_ -> instance_ids:instance_id_string_list -> unit -> unmonitor_instances_request

val make_unlock_snapshot_request :
  ?dry_run:boolean_ -> snapshot_id:snapshot_id -> unit -> unlock_snapshot_request

val make_nat_gateway_address :
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:availability_zone_name ->
  ?status:nat_gateway_address_status ->
  ?failure_message:string_ ->
  ?is_primary:boolean_ ->
  ?association_id:string_ ->
  ?public_ip:string_ ->
  ?private_ip:string_ ->
  ?network_interface_id:string_ ->
  ?allocation_id:string_ ->
  unit ->
  nat_gateway_address

val make_unassign_private_nat_gateway_address_request :
  ?dry_run:boolean_ ->
  ?max_drain_duration_seconds:drain_seconds ->
  private_ip_addresses:ip_list ->
  nat_gateway_id:nat_gateway_id ->
  unit ->
  unassign_private_nat_gateway_address_request

val make_unassign_private_ip_addresses_request :
  ?private_ip_addresses:private_ip_address_string_list ->
  ?ipv4_prefixes:ip_prefix_list ->
  network_interface_id:network_interface_id ->
  unit ->
  unassign_private_ip_addresses_request

val make_unassign_ipv6_addresses_request :
  ?ipv6_addresses:ipv6_address_list ->
  ?ipv6_prefixes:ip_prefix_list ->
  network_interface_id:network_interface_id ->
  unit ->
  unassign_ipv6_addresses_request

val make_trunk_interface_association :
  ?tags:tag_list ->
  ?gre_key:integer ->
  ?vlan_id:integer ->
  ?interface_protocol:interface_protocol_type ->
  ?trunk_interface_id:string_ ->
  ?branch_interface_id:string_ ->
  ?association_id:trunk_interface_association_id ->
  unit ->
  trunk_interface_association

val make_transit_gateway_vpc_attachment_options :
  ?appliance_mode_support:appliance_mode_support_value ->
  ?ipv6_support:ipv6_support_value ->
  ?security_group_referencing_support:security_group_referencing_support_value ->
  ?dns_support:dns_support_value ->
  unit ->
  transit_gateway_vpc_attachment_options

val make_transit_gateway_vpc_attachment :
  ?tags:tag_list ->
  ?options:transit_gateway_vpc_attachment_options ->
  ?creation_time:date_time ->
  ?subnet_ids:value_string_list ->
  ?state:transit_gateway_attachment_state ->
  ?vpc_owner_id:string_ ->
  ?vpc_id:string_ ->
  ?transit_gateway_id:string_ ->
  ?transit_gateway_attachment_id:string_ ->
  unit ->
  transit_gateway_vpc_attachment

val make_transit_gateway_route_table_route :
  ?resource_type:string_ ->
  ?resource_id:string_ ->
  ?attachment_id:string_ ->
  ?prefix_list_id:string_ ->
  ?route_origin:string_ ->
  ?state:string_ ->
  ?destination_cidr:string_ ->
  unit ->
  transit_gateway_route_table_route

val make_transit_gateway_route_table_propagation :
  ?transit_gateway_route_table_announcement_id:transit_gateway_route_table_announcement_id ->
  ?state:transit_gateway_propagation_state ->
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?resource_id:string_ ->
  ?transit_gateway_attachment_id:string_ ->
  unit ->
  transit_gateway_route_table_propagation

val make_transit_gateway_route_table :
  ?tags:tag_list ->
  ?creation_time:date_time ->
  ?default_propagation_route_table:boolean_ ->
  ?default_association_route_table:boolean_ ->
  ?state:transit_gateway_route_table_state ->
  ?transit_gateway_id:string_ ->
  ?transit_gateway_route_table_id:string_ ->
  unit ->
  transit_gateway_route_table

val make_transit_gateway_route_table_association :
  ?state:transit_gateway_association_state ->
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?resource_id:string_ ->
  ?transit_gateway_attachment_id:string_ ->
  unit ->
  transit_gateway_route_table_association

val make_transit_gateway_route_table_announcement :
  ?tags:tag_list ->
  ?creation_time:date_time ->
  ?state:transit_gateway_route_table_announcement_state ->
  ?transit_gateway_route_table_id:transit_gateway_route_table_id ->
  ?announcement_direction:transit_gateway_route_table_announcement_direction ->
  ?peering_attachment_id:transit_gateway_attachment_id ->
  ?peer_core_network_id:string_ ->
  ?peer_transit_gateway_id:transit_gateway_id ->
  ?core_network_id:string_ ->
  ?transit_gateway_id:transit_gateway_id ->
  ?transit_gateway_route_table_announcement_id:transit_gateway_route_table_announcement_id ->
  unit ->
  transit_gateway_route_table_announcement

val make_transit_gateway_route_attachment :
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?transit_gateway_attachment_id:string_ ->
  ?resource_id:string_ ->
  unit ->
  transit_gateway_route_attachment

val make_transit_gateway_route :
  ?state:transit_gateway_route_state ->
  ?type_:transit_gateway_route_type ->
  ?transit_gateway_attachments:transit_gateway_route_attachment_list ->
  ?transit_gateway_route_table_announcement_id:transit_gateway_route_table_announcement_id ->
  ?prefix_list_id:prefix_list_resource_id ->
  ?destination_cidr_block:string_ ->
  unit ->
  transit_gateway_route

val make_transit_gateway_request_options :
  ?transit_gateway_cidr_blocks:transit_gateway_cidr_block_string_list ->
  ?multicast_support:multicast_support_value ->
  ?security_group_referencing_support:security_group_referencing_support_value ->
  ?dns_support:dns_support_value ->
  ?vpn_ecmp_support:vpn_ecmp_support_value ->
  ?default_route_table_propagation:default_route_table_propagation_value ->
  ?default_route_table_association:default_route_table_association_value ->
  ?auto_accept_shared_attachments:auto_accept_shared_attachments_value ->
  ?amazon_side_asn:long ->
  unit ->
  transit_gateway_request_options

val make_transit_gateway_propagation :
  ?transit_gateway_route_table_announcement_id:transit_gateway_route_table_announcement_id ->
  ?state:transit_gateway_propagation_state ->
  ?transit_gateway_route_table_id:string_ ->
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?resource_id:string_ ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  transit_gateway_propagation

val make_transit_gateway_prefix_list_attachment :
  ?resource_id:string_ ->
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  transit_gateway_prefix_list_attachment

val make_transit_gateway_prefix_list_reference :
  ?transit_gateway_attachment:transit_gateway_prefix_list_attachment ->
  ?blackhole:boolean_ ->
  ?state:transit_gateway_prefix_list_reference_state ->
  ?prefix_list_owner_id:string_ ->
  ?prefix_list_id:prefix_list_resource_id ->
  ?transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  transit_gateway_prefix_list_reference

val make_transit_gateway_policy_table :
  ?tags:tag_list ->
  ?creation_time:date_time ->
  ?state:transit_gateway_policy_table_state ->
  ?transit_gateway_id:transit_gateway_id ->
  ?transit_gateway_policy_table_id:transit_gateway_policy_table_id ->
  unit ->
  transit_gateway_policy_table

val make_transit_gateway_policy_rule_meta_data :
  ?meta_data_value:string_ ->
  ?meta_data_key:string_ ->
  unit ->
  transit_gateway_policy_rule_meta_data

val make_transit_gateway_policy_rule :
  ?meta_data:transit_gateway_policy_rule_meta_data ->
  ?protocol:string_ ->
  ?destination_port_range:string_ ->
  ?destination_cidr_block:string_ ->
  ?source_port_range:string_ ->
  ?source_cidr_block:string_ ->
  unit ->
  transit_gateway_policy_rule

val make_transit_gateway_policy_table_entry :
  ?target_route_table_id:transit_gateway_route_table_id ->
  ?policy_rule:transit_gateway_policy_rule ->
  ?policy_rule_number:string_ ->
  unit ->
  transit_gateway_policy_table_entry

val make_transit_gateway_policy_table_association :
  ?state:transit_gateway_association_state ->
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?resource_id:string_ ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  ?transit_gateway_policy_table_id:transit_gateway_policy_table_id ->
  unit ->
  transit_gateway_policy_table_association

val make_transit_gateway_peering_attachment_options :
  ?dynamic_routing:dynamic_routing_value -> unit -> transit_gateway_peering_attachment_options

val make_peering_tgw_info :
  ?region:string_ ->
  ?owner_id:string_ ->
  ?core_network_id:string_ ->
  ?transit_gateway_id:string_ ->
  unit ->
  peering_tgw_info

val make_peering_attachment_status :
  ?message:string_ -> ?code:string_ -> unit -> peering_attachment_status

val make_transit_gateway_peering_attachment :
  ?tags:tag_list ->
  ?creation_time:date_time ->
  ?state:transit_gateway_attachment_state ->
  ?status:peering_attachment_status ->
  ?options:transit_gateway_peering_attachment_options ->
  ?accepter_tgw_info:peering_tgw_info ->
  ?requester_tgw_info:peering_tgw_info ->
  ?accepter_transit_gateway_attachment_id:string_ ->
  ?transit_gateway_attachment_id:string_ ->
  unit ->
  transit_gateway_peering_attachment

val make_encryption_support :
  ?state_message:string_ -> ?encryption_state:encryption_state_value -> unit -> encryption_support

val make_transit_gateway_options :
  ?encryption_support:encryption_support ->
  ?multicast_support:multicast_support_value ->
  ?security_group_referencing_support:security_group_referencing_support_value ->
  ?dns_support:dns_support_value ->
  ?vpn_ecmp_support:vpn_ecmp_support_value ->
  ?propagation_default_route_table_id:string_ ->
  ?default_route_table_propagation:default_route_table_propagation_value ->
  ?association_default_route_table_id:string_ ->
  ?default_route_table_association:default_route_table_association_value ->
  ?auto_accept_shared_attachments:auto_accept_shared_attachments_value ->
  ?transit_gateway_cidr_blocks:value_string_list ->
  ?amazon_side_asn:long ->
  unit ->
  transit_gateway_options

val make_transit_gateway_multicast_registered_group_sources :
  ?group_ip_address:string_ ->
  ?registered_network_interface_ids:value_string_list ->
  ?transit_gateway_multicast_domain_id:string_ ->
  unit ->
  transit_gateway_multicast_registered_group_sources

val make_transit_gateway_multicast_registered_group_members :
  ?group_ip_address:string_ ->
  ?registered_network_interface_ids:value_string_list ->
  ?transit_gateway_multicast_domain_id:string_ ->
  unit ->
  transit_gateway_multicast_registered_group_members

val make_transit_gateway_multicast_group :
  ?source_type:membership_type ->
  ?member_type:membership_type ->
  ?group_source:boolean_ ->
  ?group_member:boolean_ ->
  ?network_interface_id:string_ ->
  ?resource_owner_id:string_ ->
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?resource_id:string_ ->
  ?subnet_id:string_ ->
  ?transit_gateway_attachment_id:string_ ->
  ?group_ip_address:string_ ->
  unit ->
  transit_gateway_multicast_group

val make_transit_gateway_multicast_domain_options :
  ?auto_accept_shared_associations:auto_accept_shared_associations_value ->
  ?static_sources_support:static_sources_support_value ->
  ?igmpv2_support:igmpv2_support_value ->
  unit ->
  transit_gateway_multicast_domain_options

val make_transit_gateway_multicast_domain :
  ?tags:tag_list ->
  ?creation_time:date_time ->
  ?state:transit_gateway_multicast_domain_state ->
  ?options:transit_gateway_multicast_domain_options ->
  ?owner_id:string_ ->
  ?transit_gateway_multicast_domain_arn:string_ ->
  ?transit_gateway_id:string_ ->
  ?transit_gateway_multicast_domain_id:string_ ->
  unit ->
  transit_gateway_multicast_domain

val make_subnet_association :
  ?state:transit_gateway_mulitcast_domain_association_state ->
  ?subnet_id:string_ ->
  unit ->
  subnet_association

val make_transit_gateway_multicast_domain_associations :
  ?subnets:subnet_association_list ->
  ?resource_owner_id:string_ ->
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?resource_id:string_ ->
  ?transit_gateway_attachment_id:string_ ->
  ?transit_gateway_multicast_domain_id:string_ ->
  unit ->
  transit_gateway_multicast_domain_associations

val make_transit_gateway_multicast_domain_association :
  ?subnet:subnet_association ->
  ?resource_owner_id:string_ ->
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?resource_id:string_ ->
  ?transit_gateway_attachment_id:string_ ->
  unit ->
  transit_gateway_multicast_domain_association

val make_transit_gateway_multicast_deregistered_group_sources :
  ?group_ip_address:string_ ->
  ?deregistered_network_interface_ids:value_string_list ->
  ?transit_gateway_multicast_domain_id:string_ ->
  unit ->
  transit_gateway_multicast_deregistered_group_sources

val make_transit_gateway_multicast_deregistered_group_members :
  ?group_ip_address:string_ ->
  ?deregistered_network_interface_ids:value_string_list ->
  ?transit_gateway_multicast_domain_id:string_ ->
  unit ->
  transit_gateway_multicast_deregistered_group_members

val make_transit_gateway_metering_policy_rule :
  ?protocol:string_ ->
  ?destination_port_range:string_ ->
  ?destination_cidr_block:string_ ->
  ?destination_transit_gateway_attachment_type:transit_gateway_attachment_resource_type ->
  ?destination_transit_gateway_attachment_id:transit_gateway_attachment_id ->
  ?source_port_range:string_ ->
  ?source_cidr_block:string_ ->
  ?source_transit_gateway_attachment_type:transit_gateway_attachment_resource_type ->
  ?source_transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  transit_gateway_metering_policy_rule

val make_transit_gateway_metering_policy :
  ?tags:tag_list ->
  ?update_effective_at:millisecond_date_time ->
  ?state:transit_gateway_metering_policy_state ->
  ?middlebox_attachment_ids:value_string_list ->
  ?transit_gateway_id:transit_gateway_id ->
  ?transit_gateway_metering_policy_id:transit_gateway_metering_policy_id ->
  unit ->
  transit_gateway_metering_policy

val make_transit_gateway_metering_policy_entry :
  ?metering_policy_rule:transit_gateway_metering_policy_rule ->
  ?update_effective_at:millisecond_date_time ->
  ?updated_at:millisecond_date_time ->
  ?state:transit_gateway_metering_policy_entry_state ->
  ?metered_account:transit_gateway_metering_payer_type ->
  ?policy_rule_number:string_ ->
  unit ->
  transit_gateway_metering_policy_entry

val make_transit_gateway :
  ?tags:tag_list ->
  ?options:transit_gateway_options ->
  ?creation_time:date_time ->
  ?description:string_ ->
  ?owner_id:string_ ->
  ?state:transit_gateway_state ->
  ?transit_gateway_arn:string_ ->
  ?transit_gateway_id:string_ ->
  unit ->
  transit_gateway

val make_transit_gateway_connect_request_bgp_options :
  ?peer_asn:long -> unit -> transit_gateway_connect_request_bgp_options

val make_transit_gateway_attachment_bgp_configuration :
  ?bgp_status:bgp_status ->
  ?peer_address:string_ ->
  ?transit_gateway_address:string_ ->
  ?peer_asn:long ->
  ?transit_gateway_asn:long ->
  unit ->
  transit_gateway_attachment_bgp_configuration

val make_transit_gateway_connect_peer_configuration :
  ?bgp_configurations:transit_gateway_attachment_bgp_configuration_list ->
  ?protocol:protocol_value ->
  ?inside_cidr_blocks:inside_cidr_blocks_string_list ->
  ?peer_address:string_ ->
  ?transit_gateway_address:string_ ->
  unit ->
  transit_gateway_connect_peer_configuration

val make_transit_gateway_connect_peer :
  ?tags:tag_list ->
  ?connect_peer_configuration:transit_gateway_connect_peer_configuration ->
  ?creation_time:date_time ->
  ?state:transit_gateway_connect_peer_state ->
  ?transit_gateway_connect_peer_id:transit_gateway_connect_peer_id ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  transit_gateway_connect_peer

val make_transit_gateway_connect_options :
  ?protocol:protocol_value -> unit -> transit_gateway_connect_options

val make_transit_gateway_connect :
  ?tags:tag_list ->
  ?options:transit_gateway_connect_options ->
  ?creation_time:date_time ->
  ?state:transit_gateway_attachment_state ->
  ?transit_gateway_id:transit_gateway_id ->
  ?transport_transit_gateway_attachment_id:transit_gateway_attachment_id ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  transit_gateway_connect

val make_transit_gateway_configuration_input_structure :
  ?availability_zone_ids:client_vpn_availability_zone_id_set ->
  ?availability_zones:client_vpn_availability_zone_set ->
  ?transit_gateway_id:transit_gateway_id ->
  unit ->
  transit_gateway_configuration_input_structure

val make_transit_gateway_configuration_describe_endpoint_structure :
  ?availability_zone_ids:client_vpn_availability_zone_id_set ->
  ?availability_zones:client_vpn_availability_zone_set ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  ?transit_gateway_id:transit_gateway_id ->
  unit ->
  transit_gateway_configuration_describe_endpoint_structure

val make_transit_gateway_client_vpn_attachment :
  ?creation_time:string_ ->
  ?state:transit_gateway_attachment_status_type ->
  ?client_vpn_owner_id:string_ ->
  ?client_vpn_endpoint_id:client_vpn_endpoint_id ->
  ?transit_gateway_id:transit_gateway_id ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  transit_gateway_client_vpn_attachment

val make_transit_gateway_attachment_propagation :
  ?state:transit_gateway_propagation_state ->
  ?transit_gateway_route_table_id:string_ ->
  unit ->
  transit_gateway_attachment_propagation

val make_transit_gateway_attachment_association :
  ?state:transit_gateway_association_state ->
  ?transit_gateway_route_table_id:string_ ->
  unit ->
  transit_gateway_attachment_association

val make_transit_gateway_attachment :
  ?tags:tag_list ->
  ?creation_time:date_time ->
  ?association:transit_gateway_attachment_association ->
  ?state:transit_gateway_attachment_state ->
  ?resource_id:string_ ->
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?resource_owner_id:string_ ->
  ?transit_gateway_owner_id:string_ ->
  ?transit_gateway_id:string_ ->
  ?transit_gateway_attachment_id:string_ ->
  unit ->
  transit_gateway_attachment

val make_transit_gateway_association :
  ?state:transit_gateway_association_state ->
  ?resource_type:transit_gateway_attachment_resource_type ->
  ?resource_id:string_ ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  ?transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  transit_gateway_association

val make_traffic_mirror_target :
  ?gateway_load_balancer_endpoint_id:string_ ->
  ?tags:tag_list ->
  ?owner_id:string_ ->
  ?description:string_ ->
  ?type_:traffic_mirror_target_type ->
  ?network_load_balancer_arn:string_ ->
  ?network_interface_id:string_ ->
  ?traffic_mirror_target_id:string_ ->
  unit ->
  traffic_mirror_target

val make_traffic_mirror_session :
  ?tags:tag_list ->
  ?description:string_ ->
  ?virtual_network_id:integer ->
  ?session_number:integer ->
  ?packet_length:integer ->
  ?owner_id:string_ ->
  ?network_interface_id:string_ ->
  ?traffic_mirror_filter_id:string_ ->
  ?traffic_mirror_target_id:string_ ->
  ?traffic_mirror_session_id:string_ ->
  unit ->
  traffic_mirror_session

val make_traffic_mirror_port_range_request :
  ?to_port:integer -> ?from_port:integer -> unit -> traffic_mirror_port_range_request

val make_traffic_mirror_port_range :
  ?to_port:integer -> ?from_port:integer -> unit -> traffic_mirror_port_range

val make_traffic_mirror_filter_rule :
  ?tags:tag_list ->
  ?description:string_ ->
  ?source_cidr_block:string_ ->
  ?destination_cidr_block:string_ ->
  ?source_port_range:traffic_mirror_port_range ->
  ?destination_port_range:traffic_mirror_port_range ->
  ?protocol:integer ->
  ?rule_action:traffic_mirror_rule_action ->
  ?rule_number:integer ->
  ?traffic_direction:traffic_direction ->
  ?traffic_mirror_filter_id:string_ ->
  ?traffic_mirror_filter_rule_id:string_ ->
  unit ->
  traffic_mirror_filter_rule

val make_traffic_mirror_filter :
  ?tags:tag_list ->
  ?description:string_ ->
  ?network_services:traffic_mirror_network_service_list ->
  ?egress_filter_rules:traffic_mirror_filter_rule_list ->
  ?ingress_filter_rules:traffic_mirror_filter_rule_list ->
  ?traffic_mirror_filter_id:string_ ->
  unit ->
  traffic_mirror_filter

val make_total_local_storage_gb_request :
  ?max:double -> ?min:double -> unit -> total_local_storage_gb_request

val make_total_local_storage_g_b : ?max:double -> ?min:double -> unit -> total_local_storage_g_b

val make_resource_statement_request :
  ?resource_types:value_string_list ->
  ?resources:value_string_list ->
  unit ->
  resource_statement_request

val make_through_resources_statement_request :
  ?resource_statement:resource_statement_request -> unit -> through_resources_statement_request

val make_resource_statement :
  ?resource_types:value_string_list -> ?resources:value_string_list -> unit -> resource_statement

val make_through_resources_statement :
  ?resource_statement:resource_statement -> unit -> through_resources_statement

val make_instance_state : ?name:instance_state_name -> ?code:integer -> unit -> instance_state

val make_instance_state_change :
  ?previous_state:instance_state ->
  ?current_state:instance_state ->
  ?instance_id:string_ ->
  unit ->
  instance_state_change

val make_terminate_instances_request :
  ?dry_run:boolean_ ->
  ?skip_os_shutdown:boolean_ ->
  ?force:boolean_ ->
  instance_ids:instance_id_string_list ->
  unit ->
  terminate_instances_request

val make_client_vpn_connection_status :
  ?message:string_ ->
  ?code:client_vpn_connection_status_code ->
  unit ->
  client_vpn_connection_status

val make_terminate_connection_status :
  ?current_status:client_vpn_connection_status ->
  ?previous_status:client_vpn_connection_status ->
  ?connection_id:string_ ->
  unit ->
  terminate_connection_status

val make_terminate_client_vpn_connections_request :
  ?dry_run:boolean_ ->
  ?username:string_ ->
  ?connection_id:string_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  terminate_client_vpn_connections_request

val make_reservation_value :
  ?remaining_upfront_value:string_ ->
  ?remaining_total_value:string_ ->
  ?hourly_price:string_ ->
  unit ->
  reservation_value

val make_target_configuration :
  ?offering_id:string_ -> ?instance_count:integer -> unit -> target_configuration

val make_target_reservation_value :
  ?target_configuration:target_configuration ->
  ?reservation_value:reservation_value ->
  unit ->
  target_reservation_value

val make_association_status :
  ?message:string_ -> ?code:association_status_code -> unit -> association_status

val make_target_network :
  ?availability_zone_ids:client_vpn_availability_zone_id_set ->
  ?availability_zones:client_vpn_availability_zone_set ->
  ?security_groups:value_string_list ->
  ?status:association_status ->
  ?client_vpn_endpoint_id:string_ ->
  ?target_network_id:string_ ->
  ?vpc_id:string_ ->
  ?association_id:string_ ->
  unit ->
  target_network

val make_target_group : ?arn:string_ -> unit -> target_group
val make_target_groups_config : ?target_groups:target_groups -> unit -> target_groups_config

val make_target_configuration_request :
  ?instance_count:integer ->
  offering_id:reserved_instances_offering_id ->
  unit ->
  target_configuration_request

val make_target_capacity_specification_request :
  ?target_capacity_unit_type:target_capacity_unit_type ->
  ?default_target_capacity_type:default_target_capacity_type ->
  ?spot_target_capacity:integer ->
  ?on_demand_target_capacity:integer ->
  total_target_capacity:integer ->
  unit ->
  target_capacity_specification_request

val make_target_capacity_specification :
  ?target_capacity_unit_type:target_capacity_unit_type ->
  ?default_target_capacity_type:default_target_capacity_type ->
  ?spot_target_capacity:integer ->
  ?on_demand_target_capacity:integer ->
  ?total_target_capacity:integer ->
  unit ->
  target_capacity_specification

val make_tag_specification :
  ?tags:tag_list -> ?resource_type:resource_type -> unit -> tag_specification

val make_tag_field_specification_response :
  ?tag_keys:tag_key_list ->
  ?resource_type:taggable_resource_type ->
  unit ->
  tag_field_specification_response

val make_tag_field_specification_request :
  ?tag_keys:tag_key_list ->
  ?resource_type:taggable_resource_type ->
  unit ->
  tag_field_specification_request

val make_tag_description :
  ?value:string_ ->
  ?resource_type:resource_type ->
  ?resource_id:string_ ->
  ?key:string_ ->
  unit ->
  tag_description

val make_supported_region_detail :
  ?service_state:string_ -> ?region:string_ -> unit -> supported_region_detail

val make_successful_queued_purchase_deletion :
  ?reserved_instances_id:string_ -> unit -> successful_queued_purchase_deletion

val make_successful_instance_credit_specification_item :
  ?instance_id:string_ -> unit -> successful_instance_credit_specification_item

val make_subscription :
  ?period:period_type ->
  ?statistic:statistic_type ->
  ?metric:metric_type ->
  ?destination:string_ ->
  ?source:string_ ->
  unit ->
  subscription

val make_subnet_cidr_block_state :
  ?status_message:string_ -> ?state:subnet_cidr_block_state_code -> unit -> subnet_cidr_block_state

val make_subnet_ipv6_cidr_block_association :
  ?ip_source:ip_source ->
  ?ipv6_address_attribute:ipv6_address_attribute ->
  ?ipv6_cidr_block_state:subnet_cidr_block_state ->
  ?ipv6_cidr_block:string_ ->
  ?association_id:subnet_cidr_association_id ->
  unit ->
  subnet_ipv6_cidr_block_association

val make_private_dns_name_options_on_launch :
  ?enable_resource_name_dns_aaaa_record:boolean_ ->
  ?enable_resource_name_dns_a_record:boolean_ ->
  ?hostname_type:hostname_type ->
  unit ->
  private_dns_name_options_on_launch

val make_subnet :
  ?map_public_ip_on_launch:boolean_ ->
  ?default_for_az:boolean_ ->
  ?availability_zone:string_ ->
  ?available_ip_address_count:integer ->
  ?cidr_block:string_ ->
  ?vpc_id:string_ ->
  ?state:subnet_state ->
  ?subnet_id:string_ ->
  ?type_:string_ ->
  ?block_public_access_states:block_public_access_states ->
  ?private_dns_name_options_on_launch:private_dns_name_options_on_launch ->
  ?ipv6_native:boolean_ ->
  ?enable_dns64:boolean_ ->
  ?outpost_arn:string_ ->
  ?subnet_arn:string_ ->
  ?tags:tag_list ->
  ?ipv6_cidr_block_association_set:subnet_ipv6_cidr_block_association_set ->
  ?assign_ipv6_address_on_creation:boolean_ ->
  ?owner_id:string_ ->
  ?customer_owned_ipv4_pool:coip_pool_id ->
  ?map_customer_owned_ip_on_launch:boolean_ ->
  ?enable_lni_at_device_index:integer ->
  ?availability_zone_id:string_ ->
  unit ->
  subnet

val make_subnet_configuration :
  ?ipv6:string_ -> ?ipv4:string_ -> ?subnet_id:subnet_id -> unit -> subnet_configuration

val make_subnet_cidr_reservation :
  ?tags:tag_list ->
  ?description:string_ ->
  ?owner_id:string_ ->
  ?reservation_type:subnet_cidr_reservation_type ->
  ?cidr:string_ ->
  ?subnet_id:subnet_id ->
  ?subnet_cidr_reservation_id:subnet_cidr_reservation_id ->
  unit ->
  subnet_cidr_reservation

val make_storage_location : ?key:string_ -> ?bucket:string_ -> unit -> storage_location

val make_s3_storage :
  ?upload_policy_signature:s3_storage_upload_policy_signature ->
  ?upload_policy:blob ->
  ?prefix:string_ ->
  ?bucket:string_ ->
  ?aws_access_key_id:string_ ->
  unit ->
  s3_storage

val make_storage : ?s3:s3_storage -> unit -> storage

val make_stop_instances_request :
  ?force:boolean_ ->
  ?dry_run:boolean_ ->
  ?skip_os_shutdown:boolean_ ->
  ?hibernate:boolean_ ->
  instance_ids:instance_id_string_list ->
  unit ->
  stop_instances_request

val make_state_reason : ?message:string_ -> ?code:string_ -> unit -> state_reason

val make_start_vpc_endpoint_service_private_dns_verification_request :
  ?dry_run:boolean_ ->
  service_id:vpc_endpoint_service_id ->
  unit ->
  start_vpc_endpoint_service_private_dns_verification_request

val make_port_range : ?to_:integer -> ?from_:integer -> unit -> port_range

val make_analysis_acl_rule :
  ?rule_number:integer ->
  ?rule_action:string_ ->
  ?protocol:string_ ->
  ?port_range:port_range ->
  ?egress:boolean_ ->
  ?cidr:string_ ->
  unit ->
  analysis_acl_rule

val make_analysis_component :
  ?name:string_ -> ?arn:string_ -> ?id:string_ -> unit -> analysis_component

val make_analysis_packet_header :
  ?source_port_ranges:port_range_list ->
  ?source_addresses:ip_address_list ->
  ?protocol:string_ ->
  ?destination_port_ranges:port_range_list ->
  ?destination_addresses:ip_address_list ->
  unit ->
  analysis_packet_header

val make_analysis_route_table_route :
  ?local_gateway_id:string_ ->
  ?core_network_arn:resource_arn ->
  ?carrier_gateway_id:string_ ->
  ?state:string_ ->
  ?vpc_peering_connection_id:string_ ->
  ?transit_gateway_id:string_ ->
  ?origin:string_ ->
  ?network_interface_id:string_ ->
  ?nat_gateway_id:string_ ->
  ?instance_id:string_ ->
  ?gateway_id:string_ ->
  ?egress_only_internet_gateway_id:string_ ->
  ?destination_prefix_list_id:string_ ->
  ?destination_cidr:string_ ->
  unit ->
  analysis_route_table_route

val make_analysis_security_group_rule :
  ?protocol:string_ ->
  ?prefix_list_id:string_ ->
  ?port_range:port_range ->
  ?security_group_id:string_ ->
  ?direction:string_ ->
  ?cidr:string_ ->
  unit ->
  analysis_security_group_rule

val make_rule_option : ?settings:string_list -> ?keyword:string_ -> unit -> rule_option

val make_rule_group_type_pair :
  ?rule_group_type:string_ -> ?rule_group_arn:resource_arn -> unit -> rule_group_type_pair

val make_rule_group_rule_options_pair :
  ?rule_options:rule_option_list ->
  ?rule_group_arn:resource_arn ->
  unit ->
  rule_group_rule_options_pair

val make_additional_detail :
  ?load_balancers:analysis_component_list ->
  ?service_name:string_ ->
  ?rule_group_rule_options_pairs:rule_group_rule_options_pair_list ->
  ?rule_group_type_pairs:rule_group_type_pair_list ->
  ?rule_options:rule_option_list ->
  ?vpc_endpoint_service:analysis_component ->
  ?component:analysis_component ->
  ?additional_detail_type:string_ ->
  unit ->
  additional_detail

val make_analysis_load_balancer_listener :
  ?instance_port:port -> ?load_balancer_port:port -> unit -> analysis_load_balancer_listener

val make_analysis_load_balancer_target :
  ?port:port ->
  ?instance:analysis_component ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  ?address:ip_address ->
  unit ->
  analysis_load_balancer_target

val make_firewall_stateless_rule :
  ?priority:priority ->
  ?rule_action:string_ ->
  ?protocols:protocol_int_list ->
  ?destination_ports:port_range_list ->
  ?source_ports:port_range_list ->
  ?destinations:value_string_list ->
  ?sources:value_string_list ->
  ?rule_group_arn:resource_arn ->
  unit ->
  firewall_stateless_rule

val make_firewall_stateful_rule :
  ?direction:string_ ->
  ?rule_action:string_ ->
  ?protocol:string_ ->
  ?destination_ports:port_range_list ->
  ?source_ports:port_range_list ->
  ?destinations:value_string_list ->
  ?sources:value_string_list ->
  ?rule_group_arn:resource_arn ->
  unit ->
  firewall_stateful_rule

val make_explanation :
  ?firewall_stateful_rule:firewall_stateful_rule ->
  ?firewall_stateless_rule:firewall_stateless_rule ->
  ?component_region:component_region ->
  ?component_account:component_account ->
  ?transit_gateway_attachment:analysis_component ->
  ?transit_gateway_route_table_route:transit_gateway_route_table_route ->
  ?transit_gateway_route_table:analysis_component ->
  ?transit_gateway:analysis_component ->
  ?vpn_gateway:analysis_component ->
  ?vpn_connection:analysis_component ->
  ?vpc_endpoint:analysis_component ->
  ?vpc:analysis_component ->
  ?subnet_route_table:analysis_component ->
  ?subnet:analysis_component ->
  ?state:string_ ->
  ?source_vpc:analysis_component ->
  ?security_groups:analysis_component_list ->
  ?security_group_rule:analysis_security_group_rule ->
  ?security_group:analysis_component ->
  ?route_table:analysis_component ->
  ?route_table_route:analysis_route_table_route ->
  ?protocols:string_list ->
  ?prefix_list:analysis_component ->
  ?port_ranges:port_range_list ->
  ?port:port ->
  ?vpc_peering_connection:analysis_component ->
  ?packet_field:string_ ->
  ?network_interface:analysis_component ->
  ?nat_gateway:analysis_component ->
  ?missing_component:string_ ->
  ?elastic_load_balancer_listener:analysis_component ->
  ?load_balancer_target_port:port ->
  ?load_balancer_target_groups:analysis_component_list ->
  ?load_balancer_target_group:analysis_component ->
  ?load_balancer_target:analysis_load_balancer_target ->
  ?load_balancer_listener_port:port ->
  ?classic_load_balancer_listener:analysis_load_balancer_listener ->
  ?load_balancer_arn:resource_arn ->
  ?internet_gateway:analysis_component ->
  ?ingress_route_table:analysis_component ->
  ?explanation_code:string_ ->
  ?direction:string_ ->
  ?destination_vpc:analysis_component ->
  ?destination:analysis_component ->
  ?customer_gateway:analysis_component ->
  ?component:analysis_component ->
  ?cidrs:value_string_list ->
  ?availability_zone_ids:value_string_list ->
  ?availability_zones:value_string_list ->
  ?attached_to:analysis_component ->
  ?addresses:ip_address_list ->
  ?address:ip_address ->
  ?acl_rule:analysis_acl_rule ->
  ?acl:analysis_component ->
  unit ->
  explanation

val make_path_component :
  ?service_name:string_ ->
  ?firewall_stateful_rule:firewall_stateful_rule ->
  ?firewall_stateless_rule:firewall_stateless_rule ->
  ?elastic_load_balancer_listener:analysis_component ->
  ?explanations:explanation_list ->
  ?transit_gateway_route_table_route:transit_gateway_route_table_route ->
  ?transit_gateway:analysis_component ->
  ?additional_details:additional_detail_list ->
  ?vpc:analysis_component ->
  ?subnet:analysis_component ->
  ?source_vpc:analysis_component ->
  ?security_group_rule:analysis_security_group_rule ->
  ?route_table_route:analysis_route_table_route ->
  ?inbound_header:analysis_packet_header ->
  ?outbound_header:analysis_packet_header ->
  ?destination_vpc:analysis_component ->
  ?component:analysis_component ->
  ?attached_to:analysis_component ->
  ?acl_rule:analysis_acl_rule ->
  ?sequence_number:integer ->
  unit ->
  path_component

val make_alternate_path_hint :
  ?component_arn:string_ -> ?component_id:string_ -> unit -> alternate_path_hint

val make_network_insights_analysis :
  ?tags:tag_list ->
  ?suggested_accounts:value_string_list ->
  ?alternate_path_hints:alternate_path_hint_list ->
  ?explanations:explanation_list ->
  ?return_path_components:path_component_list ->
  ?forward_path_components:path_component_list ->
  ?network_path_found:boolean_ ->
  ?warning_message:string_ ->
  ?status_message:string_ ->
  ?status:analysis_status ->
  ?start_date:millisecond_date_time ->
  ?filter_out_arns:arn_list ->
  ?filter_in_arns:arn_list ->
  ?additional_accounts:value_string_list ->
  ?network_insights_path_id:network_insights_path_id ->
  ?network_insights_analysis_arn:resource_arn ->
  ?network_insights_analysis_id:network_insights_analysis_id ->
  unit ->
  network_insights_analysis

val make_start_network_insights_analysis_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?filter_out_arns:arn_list ->
  ?filter_in_arns:arn_list ->
  ?additional_accounts:value_string_list ->
  client_token:string_ ->
  network_insights_path_id:network_insights_path_id ->
  unit ->
  start_network_insights_analysis_request

val make_network_insights_access_scope_analysis :
  ?tags:tag_list ->
  ?analyzed_eni_count:integer ->
  ?findings_found:findings_found ->
  ?end_date:millisecond_date_time ->
  ?start_date:millisecond_date_time ->
  ?warning_message:string_ ->
  ?status_message:string_ ->
  ?status:analysis_status ->
  ?network_insights_access_scope_id:network_insights_access_scope_id ->
  ?network_insights_access_scope_analysis_arn:resource_arn ->
  ?network_insights_access_scope_analysis_id:network_insights_access_scope_analysis_id ->
  unit ->
  network_insights_access_scope_analysis

val make_start_network_insights_access_scope_analysis_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  client_token:string_ ->
  network_insights_access_scope_id:network_insights_access_scope_id ->
  unit ->
  start_network_insights_access_scope_analysis_request

val make_start_instances_request :
  ?dry_run:boolean_ ->
  ?additional_info:string_ ->
  instance_ids:instance_id_string_list ->
  unit ->
  start_instances_request

val make_start_declarative_policies_report_request :
  ?tag_specifications:tag_specification_list ->
  ?s3_prefix:string_ ->
  ?dry_run:boolean_ ->
  target_id:string_ ->
  s3_bucket:string_ ->
  unit ->
  start_declarative_policies_report_request

val make_stale_ip_permission :
  ?user_id_group_pairs:user_id_group_pair_set ->
  ?to_port:integer ->
  ?prefix_list_ids:prefix_list_id_set ->
  ?ip_ranges:ip_ranges ->
  ?ip_protocol:string_ ->
  ?from_port:integer ->
  unit ->
  stale_ip_permission

val make_stale_security_group :
  ?vpc_id:string_ ->
  ?stale_ip_permissions_egress:stale_ip_permission_set ->
  ?stale_ip_permissions:stale_ip_permission_set ->
  ?group_name:string_ ->
  ?group_id:string_ ->
  ?description:string_ ->
  unit ->
  stale_security_group

val make_spot_price :
  ?timestamp:date_time ->
  ?spot_price:string_ ->
  ?product_description:ri_product_description ->
  ?instance_type:instance_type ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  unit ->
  spot_price

val make_spot_placement_score :
  ?score:integer -> ?availability_zone_id:string_ -> ?region:string_ -> unit -> spot_placement_score

val make_spot_placement :
  ?availability_zone_id:string_ ->
  ?tenancy:tenancy ->
  ?group_name:placement_group_name ->
  ?availability_zone:string_ ->
  unit ->
  spot_placement

val make_fleet_spot_capacity_rebalance_request :
  ?termination_delay:integer ->
  ?replacement_strategy:fleet_replacement_strategy ->
  unit ->
  fleet_spot_capacity_rebalance_request

val make_fleet_spot_maintenance_strategies_request :
  ?capacity_rebalance:fleet_spot_capacity_rebalance_request ->
  unit ->
  fleet_spot_maintenance_strategies_request

val make_spot_options_request :
  ?max_total_price:string_ ->
  ?min_target_capacity:integer ->
  ?single_availability_zone:boolean_ ->
  ?single_instance_type:boolean_ ->
  ?instance_pools_to_use_count:integer ->
  ?instance_interruption_behavior:spot_instance_interruption_behavior ->
  ?maintenance_strategies:fleet_spot_maintenance_strategies_request ->
  ?allocation_strategy:spot_allocation_strategy ->
  unit ->
  spot_options_request

val make_fleet_spot_capacity_rebalance :
  ?termination_delay:integer ->
  ?replacement_strategy:fleet_replacement_strategy ->
  unit ->
  fleet_spot_capacity_rebalance

val make_fleet_spot_maintenance_strategies :
  ?capacity_rebalance:fleet_spot_capacity_rebalance -> unit -> fleet_spot_maintenance_strategies

val make_spot_options :
  ?max_total_price:string_ ->
  ?min_target_capacity:integer ->
  ?single_availability_zone:boolean_ ->
  ?single_instance_type:boolean_ ->
  ?instance_pools_to_use_count:integer ->
  ?instance_interruption_behavior:spot_instance_interruption_behavior ->
  ?maintenance_strategies:fleet_spot_maintenance_strategies ->
  ?allocation_strategy:spot_allocation_strategy ->
  unit ->
  spot_options

val make_spot_market_options :
  ?instance_interruption_behavior:instance_interruption_behavior ->
  ?valid_until:date_time ->
  ?block_duration_minutes:integer ->
  ?spot_instance_type:spot_instance_type ->
  ?max_price:string_ ->
  unit ->
  spot_market_options

val make_spot_capacity_rebalance :
  ?termination_delay:integer ->
  ?replacement_strategy:replacement_strategy ->
  unit ->
  spot_capacity_rebalance

val make_spot_maintenance_strategies :
  ?capacity_rebalance:spot_capacity_rebalance -> unit -> spot_maintenance_strategies

val make_spot_instance_status :
  ?update_time:date_time -> ?message:string_ -> ?code:string_ -> unit -> spot_instance_status

val make_spot_instance_state_fault :
  ?message:string_ -> ?code:string_ -> unit -> spot_instance_state_fault

val make_ebs_block_device :
  ?ebs_card_index:integer ->
  ?availability_zone_id:string_ ->
  ?volume_initialization_rate:integer ->
  ?encrypted:boolean_ ->
  ?availability_zone:string_ ->
  ?outpost_arn:string_ ->
  ?throughput:integer ->
  ?kms_key_id:string_ ->
  ?volume_type:volume_type ->
  ?volume_size:integer ->
  ?snapshot_id:snapshot_id ->
  ?iops:integer ->
  ?delete_on_termination:boolean_ ->
  unit ->
  ebs_block_device

val make_block_device_mapping :
  ?virtual_name:string_ ->
  ?device_name:string_ ->
  ?no_device:string_ ->
  ?ebs:ebs_block_device ->
  unit ->
  block_device_mapping

val make_iam_instance_profile_specification :
  ?name:string_ -> ?arn:string_ -> unit -> iam_instance_profile_specification

val make_instance_ipv6_address :
  ?is_primary_ipv6:boolean_ -> ?ipv6_address:string_ -> unit -> instance_ipv6_address

val make_private_ip_address_specification :
  ?private_ip_address:string_ -> ?primary:boolean_ -> unit -> private_ip_address_specification

val make_ipv4_prefix_specification_request :
  ?ipv4_prefix:string_ -> unit -> ipv4_prefix_specification_request

val make_ipv6_prefix_specification_request :
  ?ipv6_prefix:string_ -> unit -> ipv6_prefix_specification_request

val make_ena_srd_udp_specification_request :
  ?ena_srd_udp_enabled:boolean_ -> unit -> ena_srd_udp_specification_request

val make_ena_srd_specification_request :
  ?ena_srd_udp_specification:ena_srd_udp_specification_request ->
  ?ena_srd_enabled:boolean_ ->
  unit ->
  ena_srd_specification_request

val make_connection_tracking_specification_request :
  ?udp_timeout:integer ->
  ?udp_stream_timeout:integer ->
  ?tcp_established_timeout:integer ->
  unit ->
  connection_tracking_specification_request

val make_instance_network_interface_specification :
  ?ena_queue_count:integer ->
  ?connection_tracking_specification:connection_tracking_specification_request ->
  ?ena_srd_specification:ena_srd_specification_request ->
  ?primary_ipv6:boolean_ ->
  ?ipv6_prefix_count:integer ->
  ?ipv6_prefixes:ipv6_prefix_list ->
  ?ipv4_prefix_count:integer ->
  ?ipv4_prefixes:ipv4_prefix_list ->
  ?network_card_index:integer ->
  ?interface_type:string_ ->
  ?associate_carrier_ip_address:boolean_ ->
  ?subnet_id:string_ ->
  ?secondary_private_ip_address_count:integer ->
  ?private_ip_addresses:private_ip_address_specification_list ->
  ?private_ip_address:string_ ->
  ?network_interface_id:network_interface_id ->
  ?ipv6_addresses:instance_ipv6_address_list ->
  ?ipv6_address_count:integer ->
  ?groups:security_group_id_string_list ->
  ?device_index:integer ->
  ?description:string_ ->
  ?delete_on_termination:boolean_ ->
  ?associate_public_ip_address:boolean_ ->
  unit ->
  instance_network_interface_specification

val make_group_identifier : ?group_name:string_ -> ?group_id:string_ -> unit -> group_identifier

val make_run_instances_monitoring_enabled :
  enabled:boolean_ -> unit -> run_instances_monitoring_enabled

val make_launch_specification :
  ?monitoring:run_instances_monitoring_enabled ->
  ?security_groups:group_identifier_list ->
  ?subnet_id:string_ ->
  ?ramdisk_id:string_ ->
  ?placement:spot_placement ->
  ?network_interfaces:instance_network_interface_specification_list ->
  ?key_name:string_ ->
  ?kernel_id:string_ ->
  ?instance_type:instance_type ->
  ?image_id:string_ ->
  ?iam_instance_profile:iam_instance_profile_specification ->
  ?ebs_optimized:boolean_ ->
  ?block_device_mappings:block_device_mapping_list ->
  ?addressing_type:string_ ->
  ?user_data:sensitive_user_data ->
  unit ->
  launch_specification

val make_spot_instance_request :
  ?instance_interruption_behavior:instance_interruption_behavior ->
  ?valid_until:date_time ->
  ?valid_from:date_time ->
  ?type_:spot_instance_type ->
  ?tags:tag_list ->
  ?status:spot_instance_status ->
  ?state:spot_instance_state ->
  ?spot_price:string_ ->
  ?spot_instance_request_id:string_ ->
  ?product_description:ri_product_description ->
  ?launched_availability_zone_id:string_ ->
  ?launched_availability_zone:string_ ->
  ?launch_specification:launch_specification ->
  ?launch_group:string_ ->
  ?instance_id:instance_id ->
  ?fault:spot_instance_state_fault ->
  ?create_time:date_time ->
  ?block_duration_minutes:integer ->
  ?availability_zone_group:string_ ->
  ?actual_block_hourly_price:string_ ->
  unit ->
  spot_instance_request

val make_spot_fleet_tag_specification :
  ?tags:tag_list -> ?resource_type:resource_type -> unit -> spot_fleet_tag_specification

val make_spot_fleet_monitoring : ?enabled:boolean_ -> unit -> spot_fleet_monitoring
val make_memory_mi_b : ?max:integer -> ?min:integer -> unit -> memory_mi_b
val make_memory_gi_b_per_v_cpu : ?max:double -> ?min:double -> unit -> memory_gi_b_per_v_cpu
val make_network_interface_count : ?max:integer -> ?min:integer -> unit -> network_interface_count

val make_baseline_ebs_bandwidth_mbps :
  ?max:integer -> ?min:integer -> unit -> baseline_ebs_bandwidth_mbps

val make_accelerator_count : ?max:integer -> ?min:integer -> unit -> accelerator_count

val make_accelerator_total_memory_mi_b :
  ?max:integer -> ?min:integer -> unit -> accelerator_total_memory_mi_b

val make_network_bandwidth_gbps : ?max:double -> ?min:double -> unit -> network_bandwidth_gbps

val make_performance_factor_reference :
  ?instance_family:string_ -> unit -> performance_factor_reference

val make_cpu_performance_factor :
  ?references:performance_factor_reference_set -> unit -> cpu_performance_factor

val make_baseline_performance_factors :
  ?cpu:cpu_performance_factor -> unit -> baseline_performance_factors

val make_instance_requirements :
  ?require_encryption_in_transit:boolean_ ->
  ?baseline_performance_factors:baseline_performance_factors ->
  ?max_spot_price_as_percentage_of_optimal_on_demand_price:integer ->
  ?allowed_instance_types:allowed_instance_type_set ->
  ?network_bandwidth_gbps:network_bandwidth_gbps ->
  ?accelerator_total_memory_mi_b:accelerator_total_memory_mi_b ->
  ?accelerator_names:accelerator_name_set ->
  ?accelerator_manufacturers:accelerator_manufacturer_set ->
  ?accelerator_count:accelerator_count ->
  ?accelerator_types:accelerator_type_set ->
  ?baseline_ebs_bandwidth_mbps:baseline_ebs_bandwidth_mbps ->
  ?total_local_storage_g_b:total_local_storage_g_b ->
  ?local_storage_types:local_storage_type_set ->
  ?local_storage:local_storage ->
  ?network_interface_count:network_interface_count ->
  ?require_hibernate_support:boolean_ ->
  ?burstable_performance:burstable_performance ->
  ?bare_metal:bare_metal ->
  ?on_demand_max_price_percentage_over_lowest_price:integer ->
  ?spot_max_price_percentage_over_lowest_price:integer ->
  ?instance_generations:instance_generation_set ->
  ?excluded_instance_types:excluded_instance_type_set ->
  ?memory_gi_b_per_v_cpu:memory_gi_b_per_v_cpu ->
  ?cpu_manufacturers:cpu_manufacturer_set ->
  ?memory_mi_b:memory_mi_b ->
  ?v_cpu_count:v_cpu_count_range ->
  unit ->
  instance_requirements

val make_spot_fleet_launch_specification :
  ?security_groups:group_identifier_list ->
  ?instance_requirements:instance_requirements ->
  ?tag_specifications:spot_fleet_tag_specification_list ->
  ?weighted_capacity:double ->
  ?user_data:sensitive_user_data ->
  ?subnet_id:subnet_id ->
  ?spot_price:string_ ->
  ?ramdisk_id:string_ ->
  ?placement:spot_placement ->
  ?network_interfaces:instance_network_interface_specification_list ->
  ?monitoring:spot_fleet_monitoring ->
  ?key_name:key_pair_name ->
  ?kernel_id:string_ ->
  ?instance_type:instance_type ->
  ?image_id:image_id ->
  ?iam_instance_profile:iam_instance_profile_specification ->
  ?ebs_optimized:boolean_ ->
  ?block_device_mappings:block_device_mapping_list ->
  ?addressing_type:string_ ->
  unit ->
  spot_fleet_launch_specification

val make_fleet_launch_template_specification :
  ?version:string_ ->
  ?launch_template_name:launch_template_name ->
  ?launch_template_id:string_ ->
  unit ->
  fleet_launch_template_specification

val make_launch_template_overrides :
  ?availability_zone_id:availability_zone_id ->
  ?instance_requirements:instance_requirements ->
  ?priority:double ->
  ?weighted_capacity:double ->
  ?availability_zone:string_ ->
  ?subnet_id:subnet_id ->
  ?spot_price:string_ ->
  ?instance_type:instance_type ->
  unit ->
  launch_template_overrides

val make_launch_template_config :
  ?overrides:launch_template_overrides_list ->
  ?launch_template_specification:fleet_launch_template_specification ->
  unit ->
  launch_template_config

val make_classic_load_balancer : ?name:string_ -> unit -> classic_load_balancer

val make_classic_load_balancers_config :
  ?classic_load_balancers:classic_load_balancers -> unit -> classic_load_balancers_config

val make_load_balancers_config :
  ?target_groups_config:target_groups_config ->
  ?classic_load_balancers_config:classic_load_balancers_config ->
  unit ->
  load_balancers_config

val make_spot_fleet_request_config_data :
  ?tag_specifications:tag_specification_list ->
  ?target_capacity_unit_type:target_capacity_unit_type ->
  ?context:string_ ->
  ?instance_pools_to_use_count:integer ->
  ?load_balancers_config:load_balancers_config ->
  ?instance_interruption_behavior:instance_interruption_behavior ->
  ?replace_unhealthy_instances:boolean_ ->
  ?valid_until:date_time ->
  ?valid_from:date_time ->
  ?type_:fleet_type ->
  ?terminate_instances_with_expiration:boolean_ ->
  ?spot_max_total_price:string_ ->
  ?on_demand_max_total_price:string_ ->
  ?on_demand_target_capacity:integer ->
  ?spot_price:string_ ->
  ?launch_template_configs:launch_template_config_list ->
  ?launch_specifications:launch_specs_list ->
  ?on_demand_fulfilled_capacity:double ->
  ?fulfilled_capacity:double ->
  ?excess_capacity_termination_policy:excess_capacity_termination_policy ->
  ?client_token:string_ ->
  ?spot_maintenance_strategies:spot_maintenance_strategies ->
  ?on_demand_allocation_strategy:on_demand_allocation_strategy ->
  ?allocation_strategy:allocation_strategy ->
  target_capacity:integer ->
  iam_fleet_role:string_ ->
  unit ->
  spot_fleet_request_config_data

val make_spot_fleet_request_config :
  ?tags:tag_list ->
  ?spot_fleet_request_state:batch_state ->
  ?spot_fleet_request_id:string_ ->
  ?spot_fleet_request_config:spot_fleet_request_config_data ->
  ?create_time:millisecond_date_time ->
  ?activity_status:activity_status ->
  unit ->
  spot_fleet_request_config

val make_spot_datafeed_subscription :
  ?state:datafeed_subscription_state ->
  ?prefix:string_ ->
  ?owner_id:string_ ->
  ?fault:spot_instance_state_fault ->
  ?bucket:string_ ->
  unit ->
  spot_datafeed_subscription

val make_snapshot_task_detail :
  ?user_bucket:user_bucket_details ->
  ?url:sensitive_url ->
  ?status_message:string_ ->
  ?status:string_ ->
  ?snapshot_id:string_ ->
  ?progress:string_ ->
  ?kms_key_id:string_ ->
  ?format:string_ ->
  ?encrypted:boolean_ ->
  ?disk_image_size:double ->
  ?description:string_ ->
  unit ->
  snapshot_task_detail

val make_snapshot_info :
  ?availability_zone:string_ ->
  ?sse_type:sse_type ->
  ?outpost_arn:string_ ->
  ?snapshot_id:string_ ->
  ?owner_id:string_ ->
  ?progress:string_ ->
  ?start_time:millisecond_date_time ->
  ?volume_size:integer ->
  ?state:snapshot_state ->
  ?volume_id:string_ ->
  ?encrypted:boolean_ ->
  ?tags:tag_list ->
  ?description:string_ ->
  unit ->
  snapshot_info

val make_snapshot_recycle_bin_info :
  ?volume_id:string_ ->
  ?description:string_ ->
  ?recycle_bin_exit_time:millisecond_date_time ->
  ?recycle_bin_enter_time:millisecond_date_time ->
  ?snapshot_id:string_ ->
  unit ->
  snapshot_recycle_bin_info

val make_snapshot :
  ?data_encryption_key_id:string_ ->
  ?kms_key_id:string_ ->
  ?encrypted:boolean_ ->
  ?volume_size:integer ->
  ?description:string_ ->
  ?owner_id:string_ ->
  ?progress:string_ ->
  ?start_time:date_time ->
  ?state_message:string_ ->
  ?state:snapshot_state ->
  ?volume_id:string_ ->
  ?snapshot_id:string_ ->
  ?full_snapshot_size_in_bytes:long ->
  ?completion_time:millisecond_date_time ->
  ?completion_duration_minutes:snapshot_completion_duration_minutes_response ->
  ?transfer_type:transfer_type ->
  ?availability_zone:string_ ->
  ?sse_type:sse_type ->
  ?restore_expiry_time:millisecond_date_time ->
  ?storage_tier:storage_tier ->
  ?tags:tag_list ->
  ?outpost_arn:string_ ->
  ?owner_alias:string_ ->
  unit ->
  snapshot

val make_snapshot_disk_container :
  ?user_bucket:user_bucket ->
  ?url:sensitive_url ->
  ?format:string_ ->
  ?description:string_ ->
  unit ->
  snapshot_disk_container

val make_snapshot_detail :
  ?user_bucket:user_bucket_details ->
  ?url:sensitive_url ->
  ?status_message:string_ ->
  ?status:string_ ->
  ?snapshot_id:string_ ->
  ?progress:string_ ->
  ?format:string_ ->
  ?disk_image_size:double ->
  ?device_name:string_ ->
  ?description:string_ ->
  unit ->
  snapshot_detail

val make_slot_start_time_range_request :
  ?latest_time:date_time -> ?earliest_time:date_time -> unit -> slot_start_time_range_request

val make_slot_date_time_range_request :
  latest_time:date_time -> earliest_time:date_time -> unit -> slot_date_time_range_request

val make_service_type_detail : ?service_type:service_type -> unit -> service_type_detail

val make_service_link_virtual_interface :
  ?configuration_state:service_link_virtual_interface_configuration_state ->
  ?tags:tag_list ->
  ?outpost_lag_id:outpost_lag_id ->
  ?vlan:integer ->
  ?peer_bgp_asn:long ->
  ?peer_address:string_ ->
  ?local_address:string_ ->
  ?owner_id:string_ ->
  ?outpost_arn:string_ ->
  ?outpost_id:string_ ->
  ?service_link_virtual_interface_arn:resource_arn ->
  ?service_link_virtual_interface_id:service_link_virtual_interface_id ->
  unit ->
  service_link_virtual_interface

val make_private_dns_details : ?private_dns_name:string_ -> unit -> private_dns_details

val make_service_detail :
  ?supported_ip_address_types:supported_ip_address_types ->
  ?private_dns_name_verification_state:dns_name_state ->
  ?tags:tag_list ->
  ?payer_responsibility:payer_responsibility ->
  ?manages_vpc_endpoints:boolean_ ->
  ?acceptance_required:boolean_ ->
  ?vpc_endpoint_policy_supported:boolean_ ->
  ?private_dns_names:private_dns_details_set ->
  ?private_dns_name:string_ ->
  ?base_endpoint_dns_names:value_string_list ->
  ?owner:string_ ->
  ?availability_zones:value_string_list ->
  ?availability_zone_ids:value_string_list ->
  ?service_region:string_ ->
  ?service_type:service_type_detail_set ->
  ?service_id:string_ ->
  ?service_name:string_ ->
  unit ->
  service_detail

val make_private_dns_name_configuration :
  ?name:string_ ->
  ?value:string_ ->
  ?type_:string_ ->
  ?state:dns_name_state ->
  unit ->
  private_dns_name_configuration

val make_service_configuration :
  ?remote_access_enabled:boolean_ ->
  ?supported_regions:supported_region_set ->
  ?tags:tag_list ->
  ?payer_responsibility:payer_responsibility ->
  ?private_dns_name_configuration:private_dns_name_configuration ->
  ?private_dns_name:string_ ->
  ?base_endpoint_dns_names:value_string_list ->
  ?supported_ip_address_types:supported_ip_address_types ->
  ?gateway_load_balancer_arns:value_string_list ->
  ?network_load_balancer_arns:value_string_list ->
  ?manages_vpc_endpoints:boolean_ ->
  ?acceptance_required:boolean_ ->
  ?availability_zones:value_string_list ->
  ?availability_zone_ids:value_string_list ->
  ?service_state:service_state ->
  ?service_name:string_ ->
  ?service_id:string_ ->
  ?service_type:service_type_detail_set ->
  unit ->
  service_configuration

val make_send_diagnostic_interrupt_request :
  ?dry_run:boolean_ -> instance_id:instance_id -> unit -> send_diagnostic_interrupt_request

val make_security_group_vpc_association :
  ?group_owner_id:string_ ->
  ?state_reason:string_ ->
  ?state:security_group_vpc_association_state ->
  ?vpc_owner_id:string_ ->
  ?vpc_id:vpc_id ->
  ?group_id:security_group_id ->
  unit ->
  security_group_vpc_association

val make_security_group_rule_request :
  ?description:string_ ->
  ?referenced_group_id:security_group_id ->
  ?prefix_list_id:prefix_list_resource_id ->
  ?cidr_ipv6:string_ ->
  ?cidr_ipv4:string_ ->
  ?to_port:integer ->
  ?from_port:integer ->
  ?ip_protocol:string_ ->
  unit ->
  security_group_rule_request

val make_security_group_rule_update :
  ?security_group_rule:security_group_rule_request ->
  security_group_rule_id:security_group_rule_id ->
  unit ->
  security_group_rule_update

val make_referenced_security_group :
  ?vpc_peering_connection_id:string_ ->
  ?vpc_id:string_ ->
  ?user_id:string_ ->
  ?peering_status:string_ ->
  ?group_id:string_ ->
  unit ->
  referenced_security_group

val make_security_group_rule :
  ?security_group_rule_arn:string_ ->
  ?tags:tag_list ->
  ?description:string_ ->
  ?referenced_group_info:referenced_security_group ->
  ?prefix_list_id:prefix_list_resource_id ->
  ?cidr_ipv6:string_ ->
  ?cidr_ipv4:string_ ->
  ?to_port:integer ->
  ?from_port:integer ->
  ?ip_protocol:string_ ->
  ?is_egress:boolean_ ->
  ?group_owner_id:string_ ->
  ?group_id:security_group_id ->
  ?security_group_rule_id:security_group_rule_id ->
  unit ->
  security_group_rule

val make_security_group_reference :
  ?transit_gateway_id:string_ ->
  ?vpc_peering_connection_id:string_ ->
  ?referencing_vpc_id:string_ ->
  ?group_id:string_ ->
  unit ->
  security_group_reference

val make_security_group :
  ?ip_permissions:ip_permission_list ->
  ?description:string_ ->
  ?group_name:string_ ->
  ?owner_id:string_ ->
  ?security_group_arn:string_ ->
  ?vpc_id:string_ ->
  ?tags:tag_list ->
  ?ip_permissions_egress:ip_permission_list ->
  ?group_id:string_ ->
  unit ->
  security_group

val make_security_group_for_vpc :
  ?primary_vpc_id:string_ ->
  ?tags:tag_list ->
  ?group_id:string_ ->
  ?owner_id:string_ ->
  ?group_name:string_ ->
  ?description:string_ ->
  unit ->
  security_group_for_vpc

val make_secondary_subnet_ipv4_cidr_block_association :
  ?state_reason:string_ ->
  ?state:secondary_subnet_cidr_block_association_state ->
  ?cidr_block:string_ ->
  ?association_id:secondary_subnet_cidr_association_id ->
  unit ->
  secondary_subnet_ipv4_cidr_block_association

val make_secondary_subnet :
  ?tags:tag_list ->
  ?state_reason:string_ ->
  ?state:secondary_subnet_state ->
  ?ipv4_cidr_block_associations:secondary_subnet_ipv4_cidr_block_association_list ->
  ?availability_zone:availability_zone_name ->
  ?availability_zone_id:availability_zone_id ->
  ?owner_id:string_ ->
  ?secondary_network_type:secondary_network_type ->
  ?secondary_network_id:secondary_network_id ->
  ?secondary_subnet_arn:string_ ->
  ?secondary_subnet_id:secondary_subnet_id ->
  unit ->
  secondary_subnet

val make_secondary_network_ipv4_cidr_block_association :
  ?state_reason:string_ ->
  ?state:secondary_network_cidr_block_association_state ->
  ?cidr_block:string_ ->
  ?association_id:secondary_network_cidr_association_id ->
  unit ->
  secondary_network_ipv4_cidr_block_association

val make_secondary_network :
  ?tags:tag_list ->
  ?ipv4_cidr_block_associations:secondary_network_ipv4_cidr_block_association_list ->
  ?state_reason:string_ ->
  ?state:secondary_network_state ->
  ?type_:secondary_network_type ->
  ?owner_id:string_ ->
  ?secondary_network_arn:string_ ->
  ?secondary_network_id:secondary_network_id ->
  unit ->
  secondary_network

val make_secondary_interface_private_ip_address_specification_request :
  ?private_ip_address:string_ ->
  unit ->
  secondary_interface_private_ip_address_specification_request

val make_secondary_interface_private_ip_address_specification :
  ?private_ip_address:string_ -> unit -> secondary_interface_private_ip_address_specification

val make_secondary_interface_attachment :
  ?status:attachment_status ->
  ?network_card_index:integer ->
  ?instance_owner_id:string_ ->
  ?instance_id:string_ ->
  ?device_index:integer ->
  ?delete_on_termination:boolean_ ->
  ?attach_time:millisecond_date_time ->
  ?attachment_id:string_ ->
  unit ->
  secondary_interface_attachment

val make_secondary_interface_ipv4_address :
  ?private_ip_address:string_ -> unit -> secondary_interface_ipv4_address

val make_secondary_interface :
  ?tags:tag_list ->
  ?status:secondary_interface_status ->
  ?source_dest_check:boolean_ ->
  ?secondary_network_type:secondary_network_type ->
  ?secondary_network_id:secondary_network_id ->
  ?secondary_subnet_id:secondary_subnet_id ->
  ?secondary_interface_type:secondary_interface_type ->
  ?secondary_interface_arn:string_ ->
  ?secondary_interface_id:secondary_interface_id ->
  ?private_ipv4_addresses:secondary_interface_ipv4_address_list ->
  ?owner_id:string_ ->
  ?mac_address:string_ ->
  ?attachment:secondary_interface_attachment ->
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:availability_zone_name ->
  unit ->
  secondary_interface

val make_filter : ?values:value_string_list -> ?name:string_ -> unit -> filter

val make_search_transit_gateway_routes_request :
  ?next_token:string_ ->
  ?dry_run:boolean_ ->
  ?max_results:transit_gateway_max_results ->
  filters:filter_list ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  search_transit_gateway_routes_request

val make_search_transit_gateway_multicast_groups_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  search_transit_gateway_multicast_groups_request

val make_local_gateway_route :
  ?destination_prefix_list_id:prefix_list_resource_id ->
  ?network_interface_id:network_interface_id ->
  ?coip_pool_id:coip_pool_id ->
  ?subnet_id:subnet_id ->
  ?owner_id:string_ ->
  ?local_gateway_route_table_arn:resource_arn ->
  ?local_gateway_route_table_id:local_gateway_routetable_id ->
  ?state:local_gateway_route_state ->
  ?type_:local_gateway_route_type ->
  ?local_gateway_virtual_interface_group_id:local_gateway_virtual_interface_group_id ->
  ?destination_cidr_block:string_ ->
  unit ->
  local_gateway_route

val make_search_local_gateway_routes_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:max_results ->
  ?filters:filter_list ->
  local_gateway_route_table_id:local_gateway_routetable_id ->
  unit ->
  search_local_gateway_routes_request

val make_scheduled_instances_private_ip_address_config :
  ?private_ip_address:string_ ->
  ?primary:boolean_ ->
  unit ->
  scheduled_instances_private_ip_address_config

val make_scheduled_instances_placement :
  ?group_name:placement_group_name ->
  ?availability_zone:string_ ->
  unit ->
  scheduled_instances_placement

val make_scheduled_instances_ipv6_address :
  ?ipv6_address:ipv6_address -> unit -> scheduled_instances_ipv6_address

val make_scheduled_instances_network_interface :
  ?subnet_id:subnet_id ->
  ?secondary_private_ip_address_count:integer ->
  ?private_ip_address_configs:private_ip_address_config_set ->
  ?private_ip_address:string_ ->
  ?network_interface_id:network_interface_id ->
  ?ipv6_addresses:scheduled_instances_ipv6_address_list ->
  ?ipv6_address_count:integer ->
  ?groups:scheduled_instances_security_group_id_set ->
  ?device_index:integer ->
  ?description:string_ ->
  ?delete_on_termination:boolean_ ->
  ?associate_public_ip_address:boolean_ ->
  unit ->
  scheduled_instances_network_interface

val make_scheduled_instances_monitoring :
  ?enabled:boolean_ -> unit -> scheduled_instances_monitoring

val make_scheduled_instances_ebs :
  ?volume_type:string_ ->
  ?volume_size:integer ->
  ?snapshot_id:snapshot_id ->
  ?iops:integer ->
  ?encrypted:boolean_ ->
  ?delete_on_termination:boolean_ ->
  unit ->
  scheduled_instances_ebs

val make_scheduled_instances_block_device_mapping :
  ?virtual_name:string_ ->
  ?no_device:string_ ->
  ?ebs:scheduled_instances_ebs ->
  ?device_name:string_ ->
  unit ->
  scheduled_instances_block_device_mapping

val make_scheduled_instances_iam_instance_profile :
  ?name:string_ -> ?arn:string_ -> unit -> scheduled_instances_iam_instance_profile

val make_scheduled_instances_launch_specification :
  ?user_data:string_ ->
  ?subnet_id:subnet_id ->
  ?security_group_ids:scheduled_instances_security_group_id_set ->
  ?ramdisk_id:ramdisk_id ->
  ?placement:scheduled_instances_placement ->
  ?network_interfaces:scheduled_instances_network_interface_set ->
  ?monitoring:scheduled_instances_monitoring ->
  ?key_name:key_pair_name ->
  ?kernel_id:kernel_id ->
  ?instance_type:string_ ->
  ?iam_instance_profile:scheduled_instances_iam_instance_profile ->
  ?ebs_optimized:boolean_ ->
  ?block_device_mappings:scheduled_instances_block_device_mapping_set ->
  image_id:image_id ->
  unit ->
  scheduled_instances_launch_specification

val make_scheduled_instance_recurrence :
  ?occurrence_unit:string_ ->
  ?occurrence_relative_to_end:boolean_ ->
  ?occurrence_day_set:occurrence_day_set ->
  ?interval:integer ->
  ?frequency:string_ ->
  unit ->
  scheduled_instance_recurrence

val make_scheduled_instance :
  ?total_scheduled_instance_hours:integer ->
  ?term_start_date:date_time ->
  ?term_end_date:date_time ->
  ?slot_duration_in_hours:integer ->
  ?scheduled_instance_id:string_ ->
  ?recurrence:scheduled_instance_recurrence ->
  ?previous_slot_end_time:date_time ->
  ?platform:string_ ->
  ?next_slot_start_time:date_time ->
  ?network_platform:string_ ->
  ?instance_type:string_ ->
  ?instance_count:integer ->
  ?hourly_price:string_ ->
  ?create_date:date_time ->
  ?availability_zone:string_ ->
  unit ->
  scheduled_instance

val make_scheduled_instance_recurrence_request :
  ?occurrence_unit:string_ ->
  ?occurrence_relative_to_end:boolean_ ->
  ?occurrence_days:occurrence_day_request_set ->
  ?interval:integer ->
  ?frequency:string_ ->
  unit ->
  scheduled_instance_recurrence_request

val make_scheduled_instance_availability :
  ?total_scheduled_instance_hours:integer ->
  ?slot_duration_in_hours:integer ->
  ?recurrence:scheduled_instance_recurrence ->
  ?purchase_token:string_ ->
  ?platform:string_ ->
  ?network_platform:string_ ->
  ?min_term_duration_in_days:integer ->
  ?max_term_duration_in_days:integer ->
  ?instance_type:string_ ->
  ?hourly_price:string_ ->
  ?first_slot_start_time:date_time ->
  ?available_instance_count:integer ->
  ?availability_zone:string_ ->
  unit ->
  scheduled_instance_availability

val make_s3_object_tag : ?value:string_ -> ?key:string_ -> unit -> s3_object_tag

val make_run_scheduled_instances_request :
  ?instance_count:integer ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  scheduled_instance_id:scheduled_instance_id ->
  launch_specification:scheduled_instances_launch_specification ->
  unit ->
  run_scheduled_instances_request

val make_placement :
  ?availability_zone:string_ ->
  ?group_id:placement_group_id ->
  ?host_resource_group_arn:string_ ->
  ?spread_domain:string_ ->
  ?tenancy:tenancy ->
  ?host_id:string_ ->
  ?partition_number:integer ->
  ?group_name:placement_group_name ->
  ?affinity:string_ ->
  ?availability_zone_id:availability_zone_id ->
  unit ->
  placement

val make_elastic_gpu_specification : type_:string_ -> unit -> elastic_gpu_specification

val make_elastic_inference_accelerator :
  ?count:elastic_inference_accelerator_count ->
  type_:string_ ->
  unit ->
  elastic_inference_accelerator

val make_launch_template_specification :
  ?version:string_ ->
  ?launch_template_name:string_ ->
  ?launch_template_id:launch_template_id ->
  unit ->
  launch_template_specification

val make_instance_market_options_request :
  ?spot_options:spot_market_options ->
  ?market_type:market_type ->
  unit ->
  instance_market_options_request

val make_credit_specification_request : cpu_credits:string_ -> unit -> credit_specification_request

val make_cpu_options_request :
  ?nested_virtualization:nested_virtualization_specification ->
  ?amd_sev_snp:amd_sev_snp_specification ->
  ?threads_per_core:integer ->
  ?core_count:integer ->
  unit ->
  cpu_options_request

val make_capacity_reservation_target :
  ?capacity_reservation_resource_group_arn:string_ ->
  ?capacity_reservation_id:capacity_reservation_id ->
  unit ->
  capacity_reservation_target

val make_capacity_reservation_specification :
  ?capacity_reservation_target:capacity_reservation_target ->
  ?capacity_reservation_preference:capacity_reservation_preference ->
  unit ->
  capacity_reservation_specification

val make_hibernation_options_request : ?configured:boolean_ -> unit -> hibernation_options_request

val make_license_configuration_request :
  ?license_configuration_arn:string_ -> unit -> license_configuration_request

val make_instance_metadata_options_request :
  ?instance_metadata_tags:instance_metadata_tags_state ->
  ?http_protocol_ipv6:instance_metadata_protocol_state ->
  ?http_endpoint:instance_metadata_endpoint_state ->
  ?http_put_response_hop_limit:integer ->
  ?http_tokens:http_tokens_state ->
  unit ->
  instance_metadata_options_request

val make_enclave_options_request : ?enabled:boolean_ -> unit -> enclave_options_request

val make_private_dns_name_options_request :
  ?enable_resource_name_dns_aaaa_record:boolean_ ->
  ?enable_resource_name_dns_a_record:boolean_ ->
  ?hostname_type:hostname_type ->
  unit ->
  private_dns_name_options_request

val make_instance_maintenance_options_request :
  ?auto_recovery:instance_auto_recovery_state -> unit -> instance_maintenance_options_request

val make_instance_network_performance_options_request :
  ?bandwidth_weighting:instance_bandwidth_weighting ->
  unit ->
  instance_network_performance_options_request

val make_operator_request : ?principal:string_ -> unit -> operator_request

val make_instance_secondary_interface_private_ip_address_request :
  private_ip_address:string_ -> unit -> instance_secondary_interface_private_ip_address_request

val make_instance_secondary_interface_specification_request :
  ?network_card_index:integer ->
  ?interface_type:secondary_interface_type ->
  ?secondary_subnet_id:secondary_subnet_id ->
  ?private_ip_address_count:integer ->
  ?private_ip_addresses:instance_secondary_interface_private_ip_address_list_request ->
  ?device_index:integer ->
  ?delete_on_termination:boolean_ ->
  unit ->
  instance_secondary_interface_specification_request

val make_run_instances_request :
  ?ebs_optimized:boolean_ ->
  ?iam_instance_profile:iam_instance_profile_specification ->
  ?network_interfaces:instance_network_interface_specification_list ->
  ?additional_info:string_ ->
  ?client_token:string_ ->
  ?private_ip_address:string_ ->
  ?instance_initiated_shutdown_behavior:shutdown_behavior ->
  ?disable_api_termination:boolean_ ->
  ?dry_run:boolean_ ->
  ?secondary_interfaces:instance_secondary_interface_specification_list_request ->
  ?operator:operator_request ->
  ?network_performance_options:instance_network_performance_options_request ->
  ?enable_primary_ipv6:boolean_ ->
  ?disable_api_stop:boolean_ ->
  ?maintenance_options:instance_maintenance_options_request ->
  ?private_dns_name_options:private_dns_name_options_request ->
  ?enclave_options:enclave_options_request ->
  ?metadata_options:instance_metadata_options_request ->
  ?license_specifications:license_specification_list_request ->
  ?hibernation_options:hibernation_options_request ->
  ?capacity_reservation_specification:capacity_reservation_specification ->
  ?cpu_options:cpu_options_request ->
  ?credit_specification:credit_specification_request ->
  ?instance_market_options:instance_market_options_request ->
  ?launch_template:launch_template_specification ->
  ?tag_specifications:tag_specification_list ->
  ?elastic_inference_accelerators:elastic_inference_accelerators ->
  ?elastic_gpu_specification:elastic_gpu_specifications ->
  ?user_data:run_instances_user_data ->
  ?subnet_id:subnet_id ->
  ?security_groups:security_group_string_list ->
  ?security_group_ids:security_group_id_string_list ->
  ?ramdisk_id:ramdisk_id ->
  ?placement:placement ->
  ?monitoring:run_instances_monitoring_enabled ->
  ?key_name:key_pair_name ->
  ?kernel_id:kernel_id ->
  ?ipv6_addresses:instance_ipv6_address_list ->
  ?ipv6_address_count:integer ->
  ?instance_type:instance_type ->
  ?image_id:image_id ->
  ?block_device_mappings:block_device_mapping_request_list ->
  min_count:integer ->
  max_count:integer ->
  unit ->
  run_instances_request

val make_ebs_instance_block_device :
  ?ebs_card_index:integer ->
  ?operator:operator_response ->
  ?volume_owner_id:string_ ->
  ?associated_resource:string_ ->
  ?volume_id:string_ ->
  ?status:attachment_status ->
  ?delete_on_termination:boolean_ ->
  ?attach_time:date_time ->
  unit ->
  ebs_instance_block_device

val make_instance_block_device_mapping :
  ?ebs:ebs_instance_block_device -> ?device_name:string_ -> unit -> instance_block_device_mapping

val make_iam_instance_profile : ?id:string_ -> ?arn:string_ -> unit -> iam_instance_profile

val make_elastic_gpu_association :
  ?elastic_gpu_association_time:string_ ->
  ?elastic_gpu_association_state:string_ ->
  ?elastic_gpu_association_id:string_ ->
  ?elastic_gpu_id:elastic_gpu_id ->
  unit ->
  elastic_gpu_association

val make_elastic_inference_accelerator_association :
  ?elastic_inference_accelerator_association_time:date_time ->
  ?elastic_inference_accelerator_association_state:string_ ->
  ?elastic_inference_accelerator_association_id:string_ ->
  ?elastic_inference_accelerator_arn:string_ ->
  unit ->
  elastic_inference_accelerator_association

val make_instance_network_interface_association :
  ?public_ip:string_ ->
  ?public_dns_name:string_ ->
  ?ip_owner_id:string_ ->
  ?customer_owned_ip:string_ ->
  ?carrier_ip:string_ ->
  unit ->
  instance_network_interface_association

val make_instance_attachment_ena_srd_udp_specification :
  ?ena_srd_udp_enabled:boolean_ -> unit -> instance_attachment_ena_srd_udp_specification

val make_instance_attachment_ena_srd_specification :
  ?ena_srd_udp_specification:instance_attachment_ena_srd_udp_specification ->
  ?ena_srd_enabled:boolean_ ->
  unit ->
  instance_attachment_ena_srd_specification

val make_instance_network_interface_attachment :
  ?ena_queue_count:integer ->
  ?ena_srd_specification:instance_attachment_ena_srd_specification ->
  ?network_card_index:integer ->
  ?status:attachment_status ->
  ?device_index:integer ->
  ?delete_on_termination:boolean_ ->
  ?attachment_id:string_ ->
  ?attach_time:date_time ->
  unit ->
  instance_network_interface_attachment

val make_instance_private_ip_address :
  ?private_ip_address:string_ ->
  ?private_dns_name:string_ ->
  ?primary:boolean_ ->
  ?association:instance_network_interface_association ->
  unit ->
  instance_private_ip_address

val make_instance_ipv4_prefix : ?ipv4_prefix:string_ -> unit -> instance_ipv4_prefix
val make_instance_ipv6_prefix : ?ipv6_prefix:string_ -> unit -> instance_ipv6_prefix

val make_connection_tracking_specification_response :
  ?udp_timeout:integer ->
  ?udp_stream_timeout:integer ->
  ?tcp_established_timeout:integer ->
  unit ->
  connection_tracking_specification_response

val make_instance_network_interface :
  ?operator:operator_response ->
  ?connection_tracking_configuration:connection_tracking_specification_response ->
  ?ipv6_prefixes:instance_ipv6_prefix_list ->
  ?ipv4_prefixes:instance_ipv4_prefix_list ->
  ?interface_type:string_ ->
  ?vpc_id:string_ ->
  ?subnet_id:string_ ->
  ?status:network_interface_status ->
  ?source_dest_check:boolean_ ->
  ?private_ip_addresses:instance_private_ip_address_list ->
  ?private_ip_address:string_ ->
  ?private_dns_name:string_ ->
  ?owner_id:string_ ->
  ?network_interface_id:string_ ->
  ?mac_address:string_ ->
  ?ipv6_addresses:instance_ipv6_address_list ->
  ?groups:group_identifier_list ->
  ?description:string_ ->
  ?attachment:instance_network_interface_attachment ->
  ?association:instance_network_interface_association ->
  unit ->
  instance_network_interface

val make_cpu_options :
  ?nested_virtualization:nested_virtualization_specification ->
  ?amd_sev_snp:amd_sev_snp_specification ->
  ?threads_per_core:integer ->
  ?core_count:integer ->
  unit ->
  cpu_options

val make_capacity_reservation_target_response :
  ?capacity_reservation_resource_group_arn:string_ ->
  ?capacity_reservation_id:string_ ->
  unit ->
  capacity_reservation_target_response

val make_capacity_reservation_specification_response :
  ?capacity_reservation_target:capacity_reservation_target_response ->
  ?capacity_reservation_preference:capacity_reservation_preference ->
  unit ->
  capacity_reservation_specification_response

val make_hibernation_options : ?configured:boolean_ -> unit -> hibernation_options
val make_license_configuration : ?license_configuration_arn:string_ -> unit -> license_configuration

val make_instance_metadata_options_response :
  ?instance_metadata_tags:instance_metadata_tags_state ->
  ?http_protocol_ipv6:instance_metadata_protocol_state ->
  ?http_endpoint:instance_metadata_endpoint_state ->
  ?http_put_response_hop_limit:integer ->
  ?http_tokens:http_tokens_state ->
  ?state:instance_metadata_options_state ->
  unit ->
  instance_metadata_options_response

val make_enclave_options : ?enabled:boolean_ -> unit -> enclave_options

val make_private_dns_name_options_response :
  ?enable_resource_name_dns_aaaa_record:boolean_ ->
  ?enable_resource_name_dns_a_record:boolean_ ->
  ?hostname_type:hostname_type ->
  unit ->
  private_dns_name_options_response

val make_instance_maintenance_options :
  ?reboot_migration:instance_reboot_migration_state ->
  ?auto_recovery:instance_auto_recovery_state ->
  unit ->
  instance_maintenance_options

val make_instance_network_performance_options :
  ?bandwidth_weighting:instance_bandwidth_weighting -> unit -> instance_network_performance_options

val make_instance_secondary_interface_attachment :
  ?network_card_index:integer ->
  ?status:attachment_status ->
  ?device_index:integer ->
  ?delete_on_termination:boolean_ ->
  ?attachment_id:string_ ->
  ?attach_time:millisecond_date_time ->
  unit ->
  instance_secondary_interface_attachment

val make_instance_secondary_interface_private_ip_address :
  ?private_ip_address:string_ -> unit -> instance_secondary_interface_private_ip_address

val make_instance_secondary_interface :
  ?interface_type:secondary_interface_type ->
  ?secondary_network_id:secondary_network_id ->
  ?secondary_subnet_id:secondary_subnet_id ->
  ?status:secondary_interface_status ->
  ?source_dest_check:boolean_ ->
  ?private_ip_addresses:instance_secondary_interface_private_ip_address_list ->
  ?owner_id:string_ ->
  ?secondary_interface_id:secondary_interface_id ->
  ?mac_address:string_ ->
  ?attachment:instance_secondary_interface_attachment ->
  unit ->
  instance_secondary_interface

val make_product_code :
  ?product_code_type:product_code_values -> ?product_code_id:string_ -> unit -> product_code

val make_instance :
  ?public_ip_address:string_ ->
  ?private_ip_address:string_ ->
  ?vpc_id:string_ ->
  ?subnet_id:string_ ->
  ?monitoring:monitoring ->
  ?platform:platform_values ->
  ?ramdisk_id:string_ ->
  ?kernel_id:string_ ->
  ?placement:placement ->
  ?launch_time:date_time ->
  ?instance_type:instance_type ->
  ?product_codes:product_code_list ->
  ?ami_launch_index:integer ->
  ?key_name:string_ ->
  ?state_transition_reason:string_ ->
  ?public_dns_name:string_ ->
  ?private_dns_name:string_ ->
  ?state:instance_state ->
  ?image_id:string_ ->
  ?instance_id:string_ ->
  ?secondary_interfaces:instance_secondary_interface_list ->
  ?operator:operator_response ->
  ?network_performance_options:instance_network_performance_options ->
  ?current_instance_boot_mode:instance_boot_mode_values ->
  ?maintenance_options:instance_maintenance_options ->
  ?tpm_support:string_ ->
  ?ipv6_address:string_ ->
  ?private_dns_name_options:private_dns_name_options_response ->
  ?usage_operation_update_time:millisecond_date_time ->
  ?usage_operation:string_ ->
  ?platform_details:string_ ->
  ?boot_mode:boot_mode_values ->
  ?enclave_options:enclave_options ->
  ?metadata_options:instance_metadata_options_response ->
  ?licenses:license_list ->
  ?hibernation_options:hibernation_options ->
  ?capacity_reservation_specification:capacity_reservation_specification_response ->
  ?capacity_reservation_id:string_ ->
  ?capacity_block_id:string_ ->
  ?cpu_options:cpu_options ->
  ?virtualization_type:virtualization_type ->
  ?tags:tag_list ->
  ?state_reason:state_reason ->
  ?sriov_net_support:string_ ->
  ?spot_instance_request_id:string_ ->
  ?source_dest_check:boolean_ ->
  ?security_groups:group_identifier_list ->
  ?root_device_type:device_type ->
  ?root_device_name:string_ ->
  ?outpost_arn:string_ ->
  ?network_interfaces:instance_network_interface_list ->
  ?elastic_inference_accelerator_associations:elastic_inference_accelerator_association_list ->
  ?elastic_gpu_associations:elastic_gpu_association_list ->
  ?instance_lifecycle:instance_lifecycle_type ->
  ?iam_instance_profile:iam_instance_profile ->
  ?hypervisor:hypervisor_type ->
  ?ena_support:boolean_ ->
  ?ebs_optimized:boolean_ ->
  ?client_token:string_ ->
  ?block_device_mappings:instance_block_device_mapping_list ->
  ?architecture:architecture_values ->
  unit ->
  instance

val make_reservation :
  ?instances:instance_list ->
  ?groups:group_identifier_list ->
  ?requester_id:string_ ->
  ?owner_id:string_ ->
  ?reservation_id:string_ ->
  unit ->
  reservation

val make_route_table_association_state :
  ?status_message:string_ ->
  ?state:route_table_association_state_code ->
  unit ->
  route_table_association_state

val make_route_table_association :
  ?association_state:route_table_association_state ->
  ?public_ipv4_pool:string_ ->
  ?gateway_id:string_ ->
  ?subnet_id:string_ ->
  ?route_table_id:string_ ->
  ?route_table_association_id:string_ ->
  ?main:boolean_ ->
  unit ->
  route_table_association

val make_propagating_vgw : ?gateway_id:string_ -> unit -> propagating_vgw

val make_route :
  ?ip_address:string_ ->
  ?odb_network_arn:odb_network_arn ->
  ?core_network_arn:core_network_arn ->
  ?vpc_peering_connection_id:string_ ->
  ?state:route_state ->
  ?origin:route_origin ->
  ?network_interface_id:string_ ->
  ?carrier_gateway_id:carrier_gateway_id ->
  ?local_gateway_id:string_ ->
  ?transit_gateway_id:string_ ->
  ?nat_gateway_id:string_ ->
  ?instance_owner_id:string_ ->
  ?instance_id:string_ ->
  ?gateway_id:string_ ->
  ?egress_only_internet_gateway_id:string_ ->
  ?destination_prefix_list_id:string_ ->
  ?destination_ipv6_cidr_block:string_ ->
  ?destination_cidr_block:string_ ->
  unit ->
  route

val make_route_table :
  ?owner_id:string_ ->
  ?vpc_id:string_ ->
  ?tags:tag_list ->
  ?routes:route_list ->
  ?route_table_id:string_ ->
  ?propagating_vgws:propagating_vgw_list ->
  ?associations:route_table_association_list ->
  unit ->
  route_table

val make_route_server :
  ?sns_topic_arn:string_ ->
  ?sns_notifications_enabled:boolean_ ->
  ?persist_routes_duration:boxed_long ->
  ?persist_routes_state:route_server_persist_routes_state ->
  ?tags:tag_list ->
  ?state:route_server_state ->
  ?amazon_side_asn:long ->
  ?route_server_id:route_server_id ->
  unit ->
  route_server

val make_route_server_route_installation_detail :
  ?route_installation_status_reason:string_ ->
  ?route_installation_status:route_server_route_installation_status ->
  ?route_table_id:route_table_id ->
  unit ->
  route_server_route_installation_detail

val make_route_server_route :
  ?next_hop_ip:string_ ->
  ?med:integer ->
  ?as_paths:as_path ->
  ?prefix:string_ ->
  ?route_status:route_server_route_status ->
  ?route_installation_details:route_server_route_installation_details ->
  ?route_server_peer_id:route_server_peer_id ->
  ?route_server_endpoint_id:route_server_endpoint_id ->
  unit ->
  route_server_route

val make_route_server_propagation :
  ?state:route_server_propagation_state ->
  ?route_table_id:route_table_id ->
  ?route_server_id:route_server_id ->
  unit ->
  route_server_propagation

val make_route_server_bgp_options :
  ?peer_liveness_detection:route_server_peer_liveness_mode ->
  ?peer_asn:long ->
  unit ->
  route_server_bgp_options

val make_route_server_bgp_status : ?status:route_server_bgp_state -> unit -> route_server_bgp_status
val make_route_server_bfd_status : ?status:route_server_bfd_state -> unit -> route_server_bfd_status

val make_route_server_peer :
  ?tags:tag_list ->
  ?bfd_status:route_server_bfd_status ->
  ?bgp_status:route_server_bgp_status ->
  ?bgp_options:route_server_bgp_options ->
  ?peer_address:string_ ->
  ?endpoint_eni_address:string_ ->
  ?endpoint_eni_id:network_interface_id ->
  ?failure_reason:string_ ->
  ?state:route_server_peer_state ->
  ?subnet_id:subnet_id ->
  ?vpc_id:vpc_id ->
  ?route_server_id:route_server_id ->
  ?route_server_endpoint_id:route_server_endpoint_id ->
  ?route_server_peer_id:route_server_peer_id ->
  unit ->
  route_server_peer

val make_route_server_endpoint :
  ?tags:tag_list ->
  ?failure_reason:string_ ->
  ?state:route_server_endpoint_state ->
  ?eni_address:string_ ->
  ?eni_id:network_interface_id ->
  ?subnet_id:subnet_id ->
  ?vpc_id:vpc_id ->
  ?route_server_endpoint_id:route_server_endpoint_id ->
  ?route_server_id:route_server_id ->
  unit ->
  route_server_endpoint

val make_route_server_bgp_options_request :
  ?peer_liveness_detection:route_server_peer_liveness_mode ->
  peer_asn:long ->
  unit ->
  route_server_bgp_options_request

val make_route_server_association :
  ?state:route_server_association_state ->
  ?vpc_id:vpc_id ->
  ?route_server_id:route_server_id ->
  unit ->
  route_server_association

val make_revoked_security_group_rule :
  ?description:string_ ->
  ?referenced_group_id:security_group_id ->
  ?prefix_list_id:prefix_list_resource_id ->
  ?cidr_ipv6:string_ ->
  ?cidr_ipv4:string_ ->
  ?to_port:integer ->
  ?from_port:integer ->
  ?ip_protocol:string_ ->
  ?is_egress:boolean_ ->
  ?group_id:security_group_id ->
  ?security_group_rule_id:security_group_rule_id ->
  unit ->
  revoked_security_group_rule

val make_revoke_security_group_ingress_request :
  ?dry_run:boolean_ ->
  ?security_group_rule_ids:security_group_rule_id_list ->
  ?to_port:integer ->
  ?source_security_group_owner_id:string_ ->
  ?source_security_group_name:string_ ->
  ?ip_protocol:string_ ->
  ?ip_permissions:ip_permission_list ->
  ?group_name:security_group_name ->
  ?group_id:security_group_id ->
  ?from_port:integer ->
  ?cidr_ip:string_ ->
  unit ->
  revoke_security_group_ingress_request

val make_revoke_security_group_egress_request :
  ?ip_permissions:ip_permission_list ->
  ?cidr_ip:string_ ->
  ?to_port:integer ->
  ?from_port:integer ->
  ?ip_protocol:string_ ->
  ?source_security_group_owner_id:string_ ->
  ?source_security_group_name:string_ ->
  ?dry_run:boolean_ ->
  ?security_group_rule_ids:security_group_rule_id_list ->
  group_id:security_group_id ->
  unit ->
  revoke_security_group_egress_request

val make_client_vpn_authorization_rule_status :
  ?message:string_ ->
  ?code:client_vpn_authorization_rule_status_code ->
  unit ->
  client_vpn_authorization_rule_status

val make_revoke_client_vpn_ingress_request :
  ?dry_run:boolean_ ->
  ?revoke_all_groups:boolean_ ->
  ?access_group_id:string_ ->
  target_network_cidr:string_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  revoke_client_vpn_ingress_request

val make_restore_volume_from_recycle_bin_request :
  ?dry_run:boolean_ -> volume_id:volume_id -> unit -> restore_volume_from_recycle_bin_request

val make_restore_snapshot_tier_request :
  ?dry_run:boolean_ ->
  ?permanent_restore:boolean_ ->
  ?temporary_restore_days:restore_snapshot_tier_request_temporary_restore_days ->
  snapshot_id:snapshot_id ->
  unit ->
  restore_snapshot_tier_request

val make_restore_snapshot_from_recycle_bin_request :
  ?dry_run:boolean_ -> snapshot_id:snapshot_id -> unit -> restore_snapshot_from_recycle_bin_request

val make_managed_prefix_list :
  ?ipam_prefix_list_resolver_sync_enabled:boolean_ ->
  ?ipam_prefix_list_resolver_target_id:string_ ->
  ?owner_id:string_ ->
  ?tags:tag_list ->
  ?version:long ->
  ?max_entries:integer ->
  ?prefix_list_name:string_ ->
  ?prefix_list_arn:resource_arn ->
  ?state_message:string_ ->
  ?state:prefix_list_state ->
  ?address_family:string_ ->
  ?prefix_list_id:prefix_list_resource_id ->
  unit ->
  managed_prefix_list

val make_restore_managed_prefix_list_version_request :
  ?dry_run:boolean_ ->
  current_version:long ->
  previous_version:long ->
  prefix_list_id:prefix_list_resource_id ->
  unit ->
  restore_managed_prefix_list_version_request

val make_restore_image_from_recycle_bin_request :
  ?dry_run:boolean_ -> image_id:image_id -> unit -> restore_image_from_recycle_bin_request

val make_restore_address_to_classic_request :
  ?dry_run:boolean_ -> public_ip:string_ -> unit -> restore_address_to_classic_request

val make_launch_template_iam_instance_profile_specification :
  ?name:string_ -> ?arn:string_ -> unit -> launch_template_iam_instance_profile_specification

val make_launch_template_ebs_block_device :
  ?ebs_card_index:integer ->
  ?volume_initialization_rate:integer ->
  ?throughput:integer ->
  ?volume_type:volume_type ->
  ?volume_size:integer ->
  ?snapshot_id:snapshot_id ->
  ?kms_key_id:kms_key_id ->
  ?iops:integer ->
  ?delete_on_termination:boolean_ ->
  ?encrypted:boolean_ ->
  unit ->
  launch_template_ebs_block_device

val make_launch_template_block_device_mapping :
  ?no_device:string_ ->
  ?ebs:launch_template_ebs_block_device ->
  ?virtual_name:string_ ->
  ?device_name:string_ ->
  unit ->
  launch_template_block_device_mapping

val make_ipv4_prefix_specification_response :
  ?ipv4_prefix:string_ -> unit -> ipv4_prefix_specification_response

val make_ipv6_prefix_specification_response :
  ?ipv6_prefix:string_ -> unit -> ipv6_prefix_specification_response

val make_launch_template_ena_srd_udp_specification :
  ?ena_srd_udp_enabled:boolean_ -> unit -> launch_template_ena_srd_udp_specification

val make_launch_template_ena_srd_specification :
  ?ena_srd_udp_specification:launch_template_ena_srd_udp_specification ->
  ?ena_srd_enabled:boolean_ ->
  unit ->
  launch_template_ena_srd_specification

val make_connection_tracking_specification :
  ?udp_stream_timeout:integer ->
  ?udp_timeout:integer ->
  ?tcp_established_timeout:integer ->
  unit ->
  connection_tracking_specification

val make_launch_template_instance_network_interface_specification :
  ?ena_queue_count:integer ->
  ?connection_tracking_specification:connection_tracking_specification ->
  ?ena_srd_specification:launch_template_ena_srd_specification ->
  ?primary_ipv6:boolean_ ->
  ?ipv6_prefix_count:integer ->
  ?ipv6_prefixes:ipv6_prefix_list_response ->
  ?ipv4_prefix_count:integer ->
  ?ipv4_prefixes:ipv4_prefix_list_response ->
  ?network_card_index:integer ->
  ?subnet_id:subnet_id ->
  ?secondary_private_ip_address_count:integer ->
  ?private_ip_addresses:private_ip_address_specification_list ->
  ?private_ip_address:string_ ->
  ?network_interface_id:network_interface_id ->
  ?ipv6_addresses:instance_ipv6_address_list ->
  ?ipv6_address_count:integer ->
  ?interface_type:string_ ->
  ?groups:group_id_string_list ->
  ?device_index:integer ->
  ?description:string_ ->
  ?delete_on_termination:boolean_ ->
  ?associate_public_ip_address:boolean_ ->
  ?associate_carrier_ip_address:boolean_ ->
  unit ->
  launch_template_instance_network_interface_specification

val make_launch_templates_monitoring : ?enabled:boolean_ -> unit -> launch_templates_monitoring

val make_launch_template_placement :
  ?group_id:placement_group_id ->
  ?partition_number:integer ->
  ?host_resource_group_arn:string_ ->
  ?spread_domain:string_ ->
  ?tenancy:tenancy ->
  ?host_id:string_ ->
  ?group_name:string_ ->
  ?affinity:string_ ->
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:string_ ->
  unit ->
  launch_template_placement

val make_launch_template_tag_specification :
  ?tags:tag_list -> ?resource_type:resource_type -> unit -> launch_template_tag_specification

val make_elastic_gpu_specification_response :
  ?type_:string_ -> unit -> elastic_gpu_specification_response

val make_launch_template_elastic_inference_accelerator_response :
  ?count:integer -> ?type_:string_ -> unit -> launch_template_elastic_inference_accelerator_response

val make_launch_template_spot_market_options :
  ?instance_interruption_behavior:instance_interruption_behavior ->
  ?valid_until:date_time ->
  ?block_duration_minutes:integer ->
  ?spot_instance_type:spot_instance_type ->
  ?max_price:string_ ->
  unit ->
  launch_template_spot_market_options

val make_launch_template_instance_market_options :
  ?spot_options:launch_template_spot_market_options ->
  ?market_type:market_type ->
  unit ->
  launch_template_instance_market_options

val make_credit_specification : ?cpu_credits:string_ -> unit -> credit_specification

val make_launch_template_cpu_options :
  ?nested_virtualization:nested_virtualization_specification ->
  ?amd_sev_snp:amd_sev_snp_specification ->
  ?threads_per_core:integer ->
  ?core_count:integer ->
  unit ->
  launch_template_cpu_options

val make_launch_template_capacity_reservation_specification_response :
  ?capacity_reservation_target:capacity_reservation_target_response ->
  ?capacity_reservation_preference:capacity_reservation_preference ->
  unit ->
  launch_template_capacity_reservation_specification_response

val make_launch_template_license_configuration :
  ?license_configuration_arn:string_ -> unit -> launch_template_license_configuration

val make_launch_template_hibernation_options :
  ?configured:boolean_ -> unit -> launch_template_hibernation_options

val make_launch_template_instance_metadata_options :
  ?instance_metadata_tags:launch_template_instance_metadata_tags_state ->
  ?http_protocol_ipv6:launch_template_instance_metadata_protocol_ipv6 ->
  ?http_endpoint:launch_template_instance_metadata_endpoint_state ->
  ?http_put_response_hop_limit:integer ->
  ?http_tokens:launch_template_http_tokens_state ->
  ?state:launch_template_instance_metadata_options_state ->
  unit ->
  launch_template_instance_metadata_options

val make_launch_template_enclave_options :
  ?enabled:boolean_ -> unit -> launch_template_enclave_options

val make_launch_template_private_dns_name_options :
  ?enable_resource_name_dns_aaaa_record:boolean_ ->
  ?enable_resource_name_dns_a_record:boolean_ ->
  ?hostname_type:hostname_type ->
  unit ->
  launch_template_private_dns_name_options

val make_launch_template_instance_maintenance_options :
  ?auto_recovery:launch_template_auto_recovery_state ->
  unit ->
  launch_template_instance_maintenance_options

val make_launch_template_network_performance_options :
  ?bandwidth_weighting:instance_bandwidth_weighting ->
  unit ->
  launch_template_network_performance_options

val make_launch_template_instance_secondary_interface_specification :
  ?network_card_index:integer ->
  ?interface_type:secondary_interface_type ->
  ?secondary_subnet_id:secondary_subnet_id ->
  ?private_ip_address_count:integer ->
  ?private_ip_addresses:secondary_interface_private_ip_address_specification_list ->
  ?device_index:integer ->
  ?delete_on_termination:boolean_ ->
  unit ->
  launch_template_instance_secondary_interface_specification

val make_response_launch_template_data :
  ?secondary_interfaces:launch_template_instance_secondary_interface_specification_list ->
  ?network_performance_options:launch_template_network_performance_options ->
  ?operator:operator_response ->
  ?disable_api_stop:boolean_ ->
  ?maintenance_options:launch_template_instance_maintenance_options ->
  ?private_dns_name_options:launch_template_private_dns_name_options ->
  ?instance_requirements:instance_requirements ->
  ?enclave_options:launch_template_enclave_options ->
  ?metadata_options:launch_template_instance_metadata_options ->
  ?hibernation_options:launch_template_hibernation_options ->
  ?license_specifications:launch_template_license_list ->
  ?capacity_reservation_specification:launch_template_capacity_reservation_specification_response ->
  ?cpu_options:launch_template_cpu_options ->
  ?credit_specification:credit_specification ->
  ?instance_market_options:launch_template_instance_market_options ->
  ?security_groups:value_string_list ->
  ?security_group_ids:value_string_list ->
  ?elastic_inference_accelerators:launch_template_elastic_inference_accelerator_response_list ->
  ?elastic_gpu_specifications:elastic_gpu_specification_response_list ->
  ?tag_specifications:launch_template_tag_specification_list ->
  ?user_data:sensitive_user_data ->
  ?instance_initiated_shutdown_behavior:shutdown_behavior ->
  ?disable_api_termination:boolean_ ->
  ?ram_disk_id:string_ ->
  ?placement:launch_template_placement ->
  ?monitoring:launch_templates_monitoring ->
  ?key_name:string_ ->
  ?instance_type:instance_type ->
  ?image_id:string_ ->
  ?network_interfaces:launch_template_instance_network_interface_specification_list ->
  ?block_device_mappings:launch_template_block_device_mapping_list ->
  ?iam_instance_profile:launch_template_iam_instance_profile_specification ->
  ?ebs_optimized:boolean_ ->
  ?kernel_id:string_ ->
  unit ->
  response_launch_template_data

val make_response_error :
  ?message:string_ -> ?code:launch_template_error_code -> unit -> response_error

val make_resource_type_option :
  ?option_values:resource_type_option_values_list ->
  ?option_name:image_reference_option_name ->
  unit ->
  resource_type_option

val make_resource_type_request :
  ?resource_type_options:resource_type_option_list ->
  ?resource_type:image_reference_resource_type ->
  unit ->
  resource_type_request

val make_reset_snapshot_attribute_request :
  ?dry_run:boolean_ ->
  snapshot_id:snapshot_id ->
  attribute:snapshot_attribute_name ->
  unit ->
  reset_snapshot_attribute_request

val make_reset_network_interface_attribute_request :
  ?source_dest_check:string_ ->
  ?dry_run:boolean_ ->
  network_interface_id:network_interface_id ->
  unit ->
  reset_network_interface_attribute_request

val make_reset_instance_attribute_request :
  ?dry_run:boolean_ ->
  attribute:instance_attribute_name ->
  instance_id:instance_id ->
  unit ->
  reset_instance_attribute_request

val make_reset_image_attribute_request :
  ?dry_run:boolean_ ->
  image_id:image_id ->
  attribute:reset_image_attribute_name ->
  unit ->
  reset_image_attribute_request

val make_reset_fpga_image_attribute_request :
  ?attribute:reset_fpga_image_attribute_name ->
  ?dry_run:boolean_ ->
  fpga_image_id:fpga_image_id ->
  unit ->
  reset_fpga_image_attribute_request

val make_reset_ebs_default_kms_key_id_request :
  ?dry_run:boolean_ -> unit -> reset_ebs_default_kms_key_id_request

val make_ptr_update_status :
  ?reason:string_ -> ?status:string_ -> ?value:string_ -> unit -> ptr_update_status

val make_address_attribute :
  ?ptr_record_update:ptr_update_status ->
  ?ptr_record:string_ ->
  ?allocation_id:allocation_id ->
  ?public_ip:public_ip_address ->
  unit ->
  address_attribute

val make_reset_address_attribute_request :
  ?dry_run:boolean_ ->
  attribute:address_attribute_name ->
  allocation_id:allocation_id ->
  unit ->
  reset_address_attribute_request

val make_reserved_instances_id : ?reserved_instances_id:string_ -> unit -> reserved_instances_id
val make_pricing_detail : ?price:double -> ?count:integer -> unit -> pricing_detail

val make_recurring_charge :
  ?frequency:recurring_charge_frequency -> ?amount:double -> unit -> recurring_charge

val make_reserved_instances_offering :
  ?product_description:ri_product_description ->
  ?fixed_price:float_ ->
  ?usage_price:float_ ->
  ?duration:long ->
  ?availability_zone:string_ ->
  ?instance_type:instance_type ->
  ?reserved_instances_offering_id:string_ ->
  ?availability_zone_id:availability_zone_id ->
  ?scope:scope ->
  ?recurring_charges:recurring_charges_list ->
  ?pricing_details:pricing_details_list ->
  ?offering_type:offering_type_values ->
  ?offering_class:offering_class_type ->
  ?marketplace:boolean_ ->
  ?instance_tenancy:tenancy ->
  ?currency_code:currency_code_values ->
  unit ->
  reserved_instances_offering

val make_reserved_instances_configuration :
  ?availability_zone_id:string_ ->
  ?scope:scope ->
  ?platform:string_ ->
  ?instance_type:instance_type ->
  ?instance_count:integer ->
  ?availability_zone:string_ ->
  unit ->
  reserved_instances_configuration

val make_reserved_instances_modification :
  ?update_date:date_time ->
  ?status_message:string_ ->
  ?status:string_ ->
  ?reserved_instances_modification_id:string_ ->
  ?reserved_instances_ids:reserved_intances_ids ->
  ?modification_results:reserved_instances_modification_result_list ->
  ?effective_date:date_time ->
  ?create_date:date_time ->
  ?client_token:string_ ->
  unit ->
  reserved_instances_modification

val make_instance_count : ?state:listing_state -> ?instance_count:integer -> unit -> instance_count

val make_price_schedule :
  ?term:long ->
  ?price:double ->
  ?currency_code:currency_code_values ->
  ?active:boolean_ ->
  unit ->
  price_schedule

val make_reserved_instances_listing :
  ?update_date:date_time ->
  ?tags:tag_list ->
  ?status_message:string_ ->
  ?status:listing_status ->
  ?reserved_instances_listing_id:string_ ->
  ?reserved_instances_id:string_ ->
  ?price_schedules:price_schedule_list ->
  ?instance_counts:instance_count_list ->
  ?create_date:date_time ->
  ?client_token:string_ ->
  unit ->
  reserved_instances_listing

val make_reserved_instances :
  ?state:reserved_instance_state ->
  ?product_description:ri_product_description ->
  ?instance_count:integer ->
  ?fixed_price:float_ ->
  ?usage_price:float_ ->
  ?duration:long ->
  ?end_:date_time ->
  ?start:date_time ->
  ?availability_zone:string_ ->
  ?instance_type:instance_type ->
  ?reserved_instances_id:string_ ->
  ?availability_zone_id:string_ ->
  ?tags:tag_list ->
  ?scope:scope ->
  ?recurring_charges:recurring_charges_list ->
  ?offering_type:offering_type_values ->
  ?offering_class:offering_class_type ->
  ?instance_tenancy:tenancy ->
  ?currency_code:currency_code_values ->
  unit ->
  reserved_instances

val make_reserved_instance_reservation_value :
  ?reserved_instance_id:string_ ->
  ?reservation_value:reservation_value ->
  unit ->
  reserved_instance_reservation_value

val make_reserved_instance_limit_price :
  ?currency_code:currency_code_values -> ?amount:double -> unit -> reserved_instance_limit_price

val make_reserved_capacity_options_request :
  ?reservation_types:reservation_type_list_request -> unit -> reserved_capacity_options_request

val make_reserved_capacity_options :
  ?reservation_types:reservation_type_list -> unit -> reserved_capacity_options

val make_reservation_fleet_instance_specification :
  ?priority:integer_with_constraints ->
  ?ebs_optimized:boolean_ ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  ?weight:double_with_constraints ->
  ?instance_platform:capacity_reservation_instance_platform ->
  ?instance_type:instance_type ->
  unit ->
  reservation_fleet_instance_specification

val make_request_spot_launch_specification :
  ?user_data:sensitive_user_data ->
  ?subnet_id:subnet_id ->
  ?ramdisk_id:ramdisk_id ->
  ?placement:spot_placement ->
  ?network_interfaces:instance_network_interface_specification_list ->
  ?monitoring:run_instances_monitoring_enabled ->
  ?key_name:key_pair_name_with_resolver ->
  ?kernel_id:kernel_id ->
  ?instance_type:instance_type ->
  ?image_id:image_id ->
  ?iam_instance_profile:iam_instance_profile_specification ->
  ?ebs_optimized:boolean_ ->
  ?block_device_mappings:block_device_mapping_list ->
  ?addressing_type:string_ ->
  ?security_groups:request_spot_launch_specification_security_group_list ->
  ?security_group_ids:request_spot_launch_specification_security_group_id_list ->
  unit ->
  request_spot_launch_specification

val make_request_spot_instances_request :
  ?block_duration_minutes:integer ->
  ?availability_zone_group:string_ ->
  ?launch_group:string_ ->
  ?valid_until:date_time ->
  ?valid_from:date_time ->
  ?type_:spot_instance_type ->
  ?instance_count:integer ->
  ?client_token:string_ ->
  ?spot_price:string_ ->
  ?dry_run:boolean_ ->
  ?instance_interruption_behavior:instance_interruption_behavior ->
  ?tag_specifications:tag_specification_list ->
  ?launch_specification:request_spot_launch_specification ->
  unit ->
  request_spot_instances_request

val make_request_spot_fleet_response :
  ?spot_fleet_request_id:string_ -> unit -> request_spot_fleet_response

val make_request_spot_fleet_request :
  ?dry_run:boolean_ ->
  spot_fleet_request_config:spot_fleet_request_config_data ->
  unit ->
  request_spot_fleet_request

val make_launch_template_iam_instance_profile_specification_request :
  ?name:string_ ->
  ?arn:string_ ->
  unit ->
  launch_template_iam_instance_profile_specification_request

val make_launch_template_ebs_block_device_request :
  ?ebs_card_index:integer ->
  ?volume_initialization_rate:integer ->
  ?throughput:integer ->
  ?volume_type:volume_type ->
  ?volume_size:integer ->
  ?snapshot_id:snapshot_id ->
  ?kms_key_id:kms_key_id ->
  ?iops:integer ->
  ?delete_on_termination:boolean_ ->
  ?encrypted:boolean_ ->
  unit ->
  launch_template_ebs_block_device_request

val make_launch_template_block_device_mapping_request :
  ?no_device:string_ ->
  ?ebs:launch_template_ebs_block_device_request ->
  ?virtual_name:string_ ->
  ?device_name:string_ ->
  unit ->
  launch_template_block_device_mapping_request

val make_instance_ipv6_address_request :
  ?ipv6_address:string_ -> unit -> instance_ipv6_address_request

val make_launch_template_instance_network_interface_specification_request :
  ?ena_queue_count:integer ->
  ?connection_tracking_specification:connection_tracking_specification_request ->
  ?ena_srd_specification:ena_srd_specification_request ->
  ?primary_ipv6:boolean_ ->
  ?ipv6_prefix_count:integer ->
  ?ipv6_prefixes:ipv6_prefix_list ->
  ?ipv4_prefix_count:integer ->
  ?ipv4_prefixes:ipv4_prefix_list ->
  ?network_card_index:integer ->
  ?subnet_id:subnet_id ->
  ?secondary_private_ip_address_count:integer ->
  ?private_ip_addresses:private_ip_address_specification_list ->
  ?private_ip_address:string_ ->
  ?network_interface_id:network_interface_id ->
  ?ipv6_addresses:instance_ipv6_address_list_request ->
  ?ipv6_address_count:integer ->
  ?interface_type:string_ ->
  ?groups:security_group_id_string_list ->
  ?device_index:integer ->
  ?description:string_ ->
  ?delete_on_termination:boolean_ ->
  ?associate_public_ip_address:boolean_ ->
  ?associate_carrier_ip_address:boolean_ ->
  unit ->
  launch_template_instance_network_interface_specification_request

val make_launch_templates_monitoring_request :
  ?enabled:boolean_ -> unit -> launch_templates_monitoring_request

val make_launch_template_placement_request :
  ?group_id:placement_group_id ->
  ?partition_number:integer ->
  ?host_resource_group_arn:string_ ->
  ?spread_domain:string_ ->
  ?tenancy:tenancy ->
  ?host_id:dedicated_host_id ->
  ?group_name:placement_group_name ->
  ?affinity:string_ ->
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:string_ ->
  unit ->
  launch_template_placement_request

val make_launch_template_tag_specification_request :
  ?tags:tag_list ->
  ?resource_type:resource_type ->
  unit ->
  launch_template_tag_specification_request

val make_launch_template_elastic_inference_accelerator :
  ?count:launch_template_elastic_inference_accelerator_count ->
  type_:string_ ->
  unit ->
  launch_template_elastic_inference_accelerator

val make_launch_template_spot_market_options_request :
  ?instance_interruption_behavior:instance_interruption_behavior ->
  ?valid_until:date_time ->
  ?block_duration_minutes:integer ->
  ?spot_instance_type:spot_instance_type ->
  ?max_price:string_ ->
  unit ->
  launch_template_spot_market_options_request

val make_launch_template_instance_market_options_request :
  ?spot_options:launch_template_spot_market_options_request ->
  ?market_type:market_type ->
  unit ->
  launch_template_instance_market_options_request

val make_launch_template_cpu_options_request :
  ?nested_virtualization:nested_virtualization_specification ->
  ?amd_sev_snp:amd_sev_snp_specification ->
  ?threads_per_core:integer ->
  ?core_count:integer ->
  unit ->
  launch_template_cpu_options_request

val make_launch_template_capacity_reservation_specification_request :
  ?capacity_reservation_target:capacity_reservation_target ->
  ?capacity_reservation_preference:capacity_reservation_preference ->
  unit ->
  launch_template_capacity_reservation_specification_request

val make_launch_template_license_configuration_request :
  ?license_configuration_arn:string_ -> unit -> launch_template_license_configuration_request

val make_launch_template_hibernation_options_request :
  ?configured:boolean_ -> unit -> launch_template_hibernation_options_request

val make_launch_template_instance_metadata_options_request :
  ?instance_metadata_tags:launch_template_instance_metadata_tags_state ->
  ?http_protocol_ipv6:launch_template_instance_metadata_protocol_ipv6 ->
  ?http_endpoint:launch_template_instance_metadata_endpoint_state ->
  ?http_put_response_hop_limit:integer ->
  ?http_tokens:launch_template_http_tokens_state ->
  unit ->
  launch_template_instance_metadata_options_request

val make_launch_template_enclave_options_request :
  ?enabled:boolean_ -> unit -> launch_template_enclave_options_request

val make_memory_mi_b_request : ?max:integer -> min:integer -> unit -> memory_mi_b_request

val make_memory_gi_b_per_v_cpu_request :
  ?max:double -> ?min:double -> unit -> memory_gi_b_per_v_cpu_request

val make_network_interface_count_request :
  ?max:integer -> ?min:integer -> unit -> network_interface_count_request

val make_baseline_ebs_bandwidth_mbps_request :
  ?max:integer -> ?min:integer -> unit -> baseline_ebs_bandwidth_mbps_request

val make_accelerator_count_request :
  ?max:integer -> ?min:integer -> unit -> accelerator_count_request

val make_accelerator_total_memory_mi_b_request :
  ?max:integer -> ?min:integer -> unit -> accelerator_total_memory_mi_b_request

val make_network_bandwidth_gbps_request :
  ?max:double -> ?min:double -> unit -> network_bandwidth_gbps_request

val make_performance_factor_reference_request :
  ?instance_family:string_ -> unit -> performance_factor_reference_request

val make_cpu_performance_factor_request :
  ?references:performance_factor_reference_set_request -> unit -> cpu_performance_factor_request

val make_baseline_performance_factors_request :
  ?cpu:cpu_performance_factor_request -> unit -> baseline_performance_factors_request

val make_instance_requirements_request :
  ?require_encryption_in_transit:boolean_ ->
  ?baseline_performance_factors:baseline_performance_factors_request ->
  ?max_spot_price_as_percentage_of_optimal_on_demand_price:integer ->
  ?allowed_instance_types:allowed_instance_type_set ->
  ?network_bandwidth_gbps:network_bandwidth_gbps_request ->
  ?accelerator_total_memory_mi_b:accelerator_total_memory_mi_b_request ->
  ?accelerator_names:accelerator_name_set ->
  ?accelerator_manufacturers:accelerator_manufacturer_set ->
  ?accelerator_count:accelerator_count_request ->
  ?accelerator_types:accelerator_type_set ->
  ?baseline_ebs_bandwidth_mbps:baseline_ebs_bandwidth_mbps_request ->
  ?total_local_storage_g_b:total_local_storage_gb_request ->
  ?local_storage_types:local_storage_type_set ->
  ?local_storage:local_storage ->
  ?network_interface_count:network_interface_count_request ->
  ?require_hibernate_support:boolean_ ->
  ?burstable_performance:burstable_performance ->
  ?bare_metal:bare_metal ->
  ?on_demand_max_price_percentage_over_lowest_price:integer ->
  ?spot_max_price_percentage_over_lowest_price:integer ->
  ?instance_generations:instance_generation_set ->
  ?excluded_instance_types:excluded_instance_type_set ->
  ?memory_gi_b_per_v_cpu:memory_gi_b_per_v_cpu_request ->
  ?cpu_manufacturers:cpu_manufacturer_set ->
  memory_mi_b:memory_mi_b_request ->
  v_cpu_count:v_cpu_count_range_request ->
  unit ->
  instance_requirements_request

val make_launch_template_private_dns_name_options_request :
  ?enable_resource_name_dns_aaaa_record:boolean_ ->
  ?enable_resource_name_dns_a_record:boolean_ ->
  ?hostname_type:hostname_type ->
  unit ->
  launch_template_private_dns_name_options_request

val make_launch_template_instance_maintenance_options_request :
  ?auto_recovery:launch_template_auto_recovery_state ->
  unit ->
  launch_template_instance_maintenance_options_request

val make_launch_template_network_performance_options_request :
  ?bandwidth_weighting:instance_bandwidth_weighting ->
  unit ->
  launch_template_network_performance_options_request

val make_launch_template_instance_secondary_interface_specification_request :
  ?network_card_index:integer ->
  ?interface_type:secondary_interface_type ->
  ?secondary_subnet_id:secondary_subnet_id ->
  ?private_ip_address_count:integer ->
  ?private_ip_addresses:secondary_interface_private_ip_address_specification_list_request ->
  ?device_index:integer ->
  ?delete_on_termination:boolean_ ->
  unit ->
  launch_template_instance_secondary_interface_specification_request

val make_request_launch_template_data :
  ?secondary_interfaces:launch_template_instance_secondary_interface_specification_request_list ->
  ?network_performance_options:launch_template_network_performance_options_request ->
  ?operator:operator_request ->
  ?disable_api_stop:boolean_ ->
  ?maintenance_options:launch_template_instance_maintenance_options_request ->
  ?private_dns_name_options:launch_template_private_dns_name_options_request ->
  ?instance_requirements:instance_requirements_request ->
  ?enclave_options:launch_template_enclave_options_request ->
  ?metadata_options:launch_template_instance_metadata_options_request ->
  ?hibernation_options:launch_template_hibernation_options_request ->
  ?license_specifications:launch_template_license_specification_list_request ->
  ?capacity_reservation_specification:launch_template_capacity_reservation_specification_request ->
  ?cpu_options:launch_template_cpu_options_request ->
  ?credit_specification:credit_specification_request ->
  ?instance_market_options:launch_template_instance_market_options_request ->
  ?security_groups:security_group_string_list ->
  ?security_group_ids:security_group_id_string_list ->
  ?elastic_inference_accelerators:launch_template_elastic_inference_accelerator_list ->
  ?elastic_gpu_specifications:elastic_gpu_specification_list ->
  ?tag_specifications:launch_template_tag_specification_request_list ->
  ?user_data:sensitive_user_data ->
  ?instance_initiated_shutdown_behavior:shutdown_behavior ->
  ?disable_api_termination:boolean_ ->
  ?ram_disk_id:ramdisk_id ->
  ?placement:launch_template_placement_request ->
  ?monitoring:launch_templates_monitoring_request ->
  ?key_name:key_pair_name ->
  ?instance_type:instance_type ->
  ?image_id:image_id ->
  ?network_interfaces:launch_template_instance_network_interface_specification_request_list ->
  ?block_device_mappings:launch_template_block_device_mapping_request_list ->
  ?iam_instance_profile:launch_template_iam_instance_profile_specification_request ->
  ?ebs_optimized:boolean_ ->
  ?kernel_id:kernel_id ->
  unit ->
  request_launch_template_data

val make_request_ipam_resource_tag :
  ?value:string_ -> ?key:string_ -> unit -> request_ipam_resource_tag

val make_request_filter_port_range :
  ?to_port:port -> ?from_port:port -> unit -> request_filter_port_range

val make_report_instance_status_request :
  ?description:report_instance_status_request_description ->
  ?end_time:date_time ->
  ?start_time:date_time ->
  ?dry_run:boolean_ ->
  reason_codes:reason_codes_list ->
  status:report_status_type ->
  instances:instance_id_string_list ->
  unit ->
  report_instance_status_request

val make_replace_vpn_tunnel_request :
  ?dry_run:boolean_ ->
  ?apply_pending_maintenance:boolean_ ->
  vpn_tunnel_outside_ip_address:string_ ->
  vpn_connection_id:vpn_connection_id ->
  unit ->
  replace_vpn_tunnel_request

val make_replace_transit_gateway_route_request :
  ?dry_run:boolean_ ->
  ?blackhole:boolean_ ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  destination_cidr_block:string_ ->
  unit ->
  replace_transit_gateway_route_request

val make_replace_route_table_association_request :
  ?dry_run:boolean_ ->
  route_table_id:route_table_id ->
  association_id:route_table_association_id ->
  unit ->
  replace_route_table_association_request

val make_replace_route_request :
  ?nat_gateway_id:nat_gateway_id ->
  ?vpc_peering_connection_id:vpc_peering_connection_id ->
  ?network_interface_id:network_interface_id ->
  ?instance_id:instance_id ->
  ?egress_only_internet_gateway_id:egress_only_internet_gateway_id ->
  ?destination_ipv6_cidr_block:string_ ->
  ?gateway_id:route_gateway_id ->
  ?destination_cidr_block:string_ ->
  ?dry_run:boolean_ ->
  ?odb_network_arn:odb_network_arn ->
  ?core_network_arn:core_network_arn ->
  ?carrier_gateway_id:carrier_gateway_id ->
  ?local_gateway_id:local_gateway_id ->
  ?transit_gateway_id:transit_gateway_id ->
  ?local_target:boolean_ ->
  ?vpc_endpoint_id:vpc_endpoint_id ->
  ?destination_prefix_list_id:prefix_list_resource_id ->
  route_table_id:route_table_id ->
  unit ->
  replace_route_request

val make_replace_root_volume_task :
  ?delete_replaced_root_volume:boolean_ ->
  ?snapshot_id:snapshot_id ->
  ?image_id:image_id ->
  ?tags:tag_list ->
  ?complete_time:string_ ->
  ?start_time:string_ ->
  ?task_state:replace_root_volume_task_state ->
  ?instance_id:string_ ->
  ?replace_root_volume_task_id:replace_root_volume_task_id ->
  unit ->
  replace_root_volume_task

val make_icmp_type_code : ?type_:integer -> ?code:integer -> unit -> icmp_type_code

val make_replace_network_acl_entry_request :
  ?port_range:port_range ->
  ?icmp_type_code:icmp_type_code ->
  ?ipv6_cidr_block:string_ ->
  ?cidr_block:string_ ->
  ?dry_run:boolean_ ->
  egress:boolean_ ->
  rule_action:rule_action ->
  protocol:string_ ->
  rule_number:integer ->
  network_acl_id:network_acl_id ->
  unit ->
  replace_network_acl_entry_request

val make_replace_network_acl_association_request :
  ?dry_run:boolean_ ->
  network_acl_id:network_acl_id ->
  association_id:network_acl_association_id ->
  unit ->
  replace_network_acl_association_request

val make_deprecation_time_condition_request :
  ?maximum_days_since_deprecated:maximum_days_since_deprecated_value ->
  unit ->
  deprecation_time_condition_request

val make_creation_date_condition_request :
  ?maximum_days_since_created:maximum_days_since_created_value ->
  unit ->
  creation_date_condition_request

val make_image_watermark_filter_request :
  ?maximum_days_since_watermark_created:integer ->
  ?maximum_days_since_source_image_created:integer ->
  ?source_image_region:string_ ->
  ?watermark_key:string_ ->
  unit ->
  image_watermark_filter_request

val make_image_criterion_request :
  ?image_watermarks:image_watermark_filter_request_list ->
  ?creation_date_condition:creation_date_condition_request ->
  ?deprecation_time_condition:deprecation_time_condition_request ->
  ?image_names:image_name_criteria_request_list ->
  ?marketplace_product_codes:marketplace_product_code_request_list ->
  ?image_providers:image_provider_request_list ->
  unit ->
  image_criterion_request

val make_replace_image_criteria_in_allowed_images_settings_request :
  ?dry_run:boolean_ ->
  ?image_criteria:image_criterion_request_list ->
  unit ->
  replace_image_criteria_in_allowed_images_settings_request

val make_iam_instance_profile_association :
  ?timestamp:date_time ->
  ?state:iam_instance_profile_association_state ->
  ?iam_instance_profile:iam_instance_profile ->
  ?instance_id:string_ ->
  ?association_id:string_ ->
  unit ->
  iam_instance_profile_association

val make_replace_iam_instance_profile_association_request :
  association_id:iam_instance_profile_association_id ->
  iam_instance_profile:iam_instance_profile_specification ->
  unit ->
  replace_iam_instance_profile_association_request

val make_remove_prefix_list_entry : cidr:string_ -> unit -> remove_prefix_list_entry

val make_remove_ipam_organizational_unit_exclusion :
  ?organizations_entity_path:string_ -> unit -> remove_ipam_organizational_unit_exclusion

val make_remove_ipam_operating_region : ?region_name:string_ -> unit -> remove_ipam_operating_region

val make_release_ipam_pool_allocation_request :
  ?dry_run:boolean_ ->
  ipam_pool_allocation_id:ipam_pool_allocation_id ->
  cidr:string_ ->
  ipam_pool_id:ipam_pool_id ->
  unit ->
  release_ipam_pool_allocation_request

val make_release_hosts_request : host_ids:request_host_id_list -> unit -> release_hosts_request

val make_release_address_request :
  ?dry_run:boolean_ ->
  ?network_border_group:string_ ->
  ?public_ip:string_ ->
  ?allocation_id:allocation_id ->
  unit ->
  release_address_request

val make_reject_vpc_peering_connection_request :
  ?dry_run:boolean_ ->
  vpc_peering_connection_id:vpc_peering_connection_id ->
  unit ->
  reject_vpc_peering_connection_request

val make_reject_vpc_endpoint_connections_request :
  ?dry_run:boolean_ ->
  vpc_endpoint_ids:vpc_endpoint_id_list ->
  service_id:vpc_endpoint_service_id ->
  unit ->
  reject_vpc_endpoint_connections_request

val make_reject_transit_gateway_vpc_attachment_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  reject_transit_gateway_vpc_attachment_request

val make_reject_transit_gateway_peering_attachment_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  reject_transit_gateway_peering_attachment_request

val make_reject_transit_gateway_multicast_domain_associations_request :
  ?dry_run:boolean_ ->
  ?subnet_ids:value_string_list ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  ?transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  reject_transit_gateway_multicast_domain_associations_request

val make_reject_transit_gateway_client_vpn_attachment_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  reject_transit_gateway_client_vpn_attachment_request

val make_reject_capacity_reservation_billing_ownership_request :
  ?dry_run:boolean_ ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  reject_capacity_reservation_billing_ownership_request

val make_registered_instance :
  ?tags:tag_list ->
  ?sql_server_credentials:string_ ->
  ?last_updated_time:millisecond_date_time ->
  ?processing_status:string_ ->
  ?ha_status:ha_status ->
  ?sql_server_license_usage:sql_server_license_usage ->
  ?instance_id:instance_id ->
  unit ->
  registered_instance

val make_register_transit_gateway_multicast_group_sources_request :
  ?dry_run:boolean_ ->
  ?group_ip_address:string_ ->
  network_interface_ids:transit_gateway_network_interface_id_list ->
  transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  register_transit_gateway_multicast_group_sources_request

val make_register_transit_gateway_multicast_group_members_request :
  ?dry_run:boolean_ ->
  ?group_ip_address:string_ ->
  network_interface_ids:transit_gateway_network_interface_id_list ->
  transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  register_transit_gateway_multicast_group_members_request

val make_register_instance_tag_attribute_request :
  ?instance_tag_keys:instance_tag_key_set ->
  ?include_all_tags_of_instance:boolean_ ->
  unit ->
  register_instance_tag_attribute_request

val make_instance_tag_notification_attribute :
  ?include_all_tags_of_instance:boolean_ ->
  ?instance_tag_keys:instance_tag_key_set ->
  unit ->
  instance_tag_notification_attribute

val make_register_instance_event_notification_attributes_request :
  ?dry_run:boolean_ ->
  instance_tag_attribute:register_instance_tag_attribute_request ->
  unit ->
  register_instance_event_notification_attributes_request

val make_register_image_request :
  ?ena_support:boolean_ ->
  ?sriov_net_support:string_ ->
  ?virtualization_type:string_ ->
  ?block_device_mappings:block_device_mapping_request_list ->
  ?root_device_name:string_ ->
  ?ramdisk_id:ramdisk_id ->
  ?kernel_id:kernel_id ->
  ?architecture:architecture_values ->
  ?description:image_description_request ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?imds_support:imds_support_values ->
  ?uefi_data:image_uefi_data_request ->
  ?tpm_support:tpm_support_values ->
  ?boot_mode:boot_mode_values ->
  ?billing_products:billing_product_list ->
  ?image_location:string_ ->
  name:image_name_request ->
  unit ->
  register_image_request

val make_regional_summary :
  ?number_of_unmatched_accounts:integer ->
  ?number_of_matched_accounts:integer ->
  ?region_name:string_ ->
  unit ->
  regional_summary

val make_region_geography : ?name:string_ -> unit -> region_geography

val make_region :
  ?endpoint:string_ ->
  ?region_name:string_ ->
  ?geography:region_geography_list ->
  ?opt_in_status:string_ ->
  unit ->
  region

val make_reboot_instances_request :
  ?dry_run:boolean_ -> instance_ids:instance_id_string_list -> unit -> reboot_instances_request

val make_purchase :
  ?upfront_price:string_ ->
  ?payment_option:payment_option ->
  ?instance_family:string_ ->
  ?hourly_price:string_ ->
  ?host_reservation_id:host_reservation_id ->
  ?host_id_set:response_host_id_set ->
  ?duration:integer ->
  ?currency_code:currency_code_values ->
  unit ->
  purchase

val make_purchase_request :
  purchase_token:string_ -> instance_count:integer -> unit -> purchase_request

val make_purchase_scheduled_instances_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  purchase_requests:purchase_request_set ->
  unit ->
  purchase_scheduled_instances_request

val make_purchase_reserved_instances_offering_request :
  ?limit_price:reserved_instance_limit_price ->
  ?dry_run:boolean_ ->
  ?purchase_time:date_time ->
  reserved_instances_offering_id:reserved_instances_offering_id ->
  instance_count:integer ->
  unit ->
  purchase_reserved_instances_offering_request

val make_purchase_host_reservation_request :
  ?tag_specifications:tag_specification_list ->
  ?limit_price:string_ ->
  ?currency_code:currency_code_values ->
  ?client_token:string_ ->
  offering_id:offering_id ->
  host_id_set:request_host_id_set ->
  unit ->
  purchase_host_reservation_request

val make_capacity_allocation_metadata_entry :
  ?value:string_ -> ?key:string_ -> unit -> capacity_allocation_metadata_entry

val make_capacity_allocation :
  ?allocation_metadata:capacity_allocation_metadata_list ->
  ?count:integer ->
  ?allocation_type:allocation_type ->
  unit ->
  capacity_allocation

val make_capacity_reservation_commitment_info :
  ?commitment_end_date:millisecond_date_time ->
  ?committed_instance_count:integer ->
  unit ->
  capacity_reservation_commitment_info

val make_interruptible_capacity_allocation :
  ?interruption_type:interruption_type ->
  ?interruptible_capacity_reservation_id:string_ ->
  ?status:interruptible_capacity_reservation_allocation_status ->
  ?target_instance_count:integer ->
  ?instance_count:integer ->
  unit ->
  interruptible_capacity_allocation

val make_interruption_info :
  ?interruption_type:interruption_type ->
  ?source_capacity_reservation_id:string_ ->
  unit ->
  interruption_info

val make_capacity_reservation :
  ?interruption_info:interruption_info ->
  ?interruptible_capacity_allocation:interruptible_capacity_allocation ->
  ?interruptible:boxed_boolean ->
  ?capacity_block_id:capacity_block_id ->
  ?delivery_preference:capacity_reservation_delivery_preference ->
  ?commitment_info:capacity_reservation_commitment_info ->
  ?unused_reservation_billing_owner_id:account_i_d ->
  ?reservation_type:capacity_reservation_type ->
  ?capacity_allocations:capacity_allocations ->
  ?placement_group_arn:placement_group_arn ->
  ?capacity_reservation_fleet_id:string_ ->
  ?outpost_arn:outpost_arn ->
  ?tags:tag_list ->
  ?create_date:date_time ->
  ?instance_match_criteria:instance_match_criteria ->
  ?end_date_type:end_date_type ->
  ?end_date:date_time ->
  ?start_date:millisecond_date_time ->
  ?state:capacity_reservation_state ->
  ?ephemeral_storage:boolean_ ->
  ?ebs_optimized:boolean_ ->
  ?available_instance_count:integer ->
  ?total_instance_count:integer ->
  ?tenancy:capacity_reservation_tenancy ->
  ?availability_zone:string_ ->
  ?instance_platform:capacity_reservation_instance_platform ->
  ?instance_type:string_ ->
  ?availability_zone_id:string_ ->
  ?capacity_reservation_arn:string_ ->
  ?owner_id:string_ ->
  ?capacity_reservation_id:string_ ->
  unit ->
  capacity_reservation

val make_capacity_block :
  ?tags:tag_list ->
  ?state:capacity_block_resource_state ->
  ?create_date:millisecond_date_time ->
  ?end_date:millisecond_date_time ->
  ?start_date:millisecond_date_time ->
  ?capacity_reservation_ids:capacity_reservation_id_set ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  ?ultraserver_type:string_ ->
  ?capacity_block_id:capacity_block_id ->
  unit ->
  capacity_block

val make_purchase_capacity_block_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  instance_platform:capacity_reservation_instance_platform ->
  capacity_block_offering_id:offering_id ->
  unit ->
  purchase_capacity_block_request

val make_capacity_block_extension :
  ?zone_type:string_ ->
  ?currency_code:string_ ->
  ?upfront_fee:string_ ->
  ?capacity_block_extension_end_date:millisecond_date_time ->
  ?capacity_block_extension_start_date:millisecond_date_time ->
  ?capacity_block_extension_purchase_date:millisecond_date_time ->
  ?capacity_block_extension_status:capacity_block_extension_status ->
  ?capacity_block_extension_duration_hours:integer ->
  ?capacity_block_extension_offering_id:offering_id ->
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:availability_zone_name ->
  ?instance_count:integer ->
  ?instance_type:string_ ->
  ?capacity_reservation_id:capacity_reservation_id ->
  unit ->
  capacity_block_extension

val make_purchase_capacity_block_extension_request :
  ?dry_run:boolean_ ->
  capacity_reservation_id:capacity_reservation_id ->
  capacity_block_extension_offering_id:offering_id ->
  unit ->
  purchase_capacity_block_extension_request

val make_public_ipv4_pool_range :
  ?available_address_count:integer ->
  ?address_count:integer ->
  ?last_address:string_ ->
  ?first_address:string_ ->
  unit ->
  public_ipv4_pool_range

val make_public_ipv4_pool :
  ?tags:tag_list ->
  ?network_border_group:string_ ->
  ?total_available_address_count:integer ->
  ?total_address_count:integer ->
  ?pool_address_ranges:public_ipv4_pool_range_set ->
  ?description:string_ ->
  ?pool_id:string_ ->
  unit ->
  public_ipv4_pool

val make_public_ip_dns_name_options :
  ?public_dual_stack_dns_name:string_ ->
  ?public_ipv6_dns_name:string_ ->
  ?public_ipv4_dns_name:string_ ->
  ?dns_hostname_type:string_ ->
  unit ->
  public_ip_dns_name_options

val make_provisioned_bandwidth :
  ?status:string_ ->
  ?requested:string_ ->
  ?request_time:date_time ->
  ?provisioned:string_ ->
  ?provision_time:date_time ->
  unit ->
  provisioned_bandwidth

val make_provision_public_ipv4_pool_cidr_request :
  ?network_border_group:string_ ->
  ?dry_run:boolean_ ->
  netmask_length:integer ->
  pool_id:ipv4_pool_ec2_id ->
  ipam_pool_id:ipam_pool_id ->
  unit ->
  provision_public_ipv4_pool_cidr_request

val make_ipam_pool_cidr_failure_reason :
  ?message:string_ -> ?code:ipam_pool_cidr_failure_code -> unit -> ipam_pool_cidr_failure_reason

val make_ipam_pool_cidr :
  ?netmask_length:integer ->
  ?ipam_pool_cidr_id:ipam_pool_cidr_id ->
  ?failure_reason:ipam_pool_cidr_failure_reason ->
  ?state:ipam_pool_cidr_state ->
  ?cidr:string_ ->
  unit ->
  ipam_pool_cidr

val make_ipam_cidr_authorization_context :
  ?signature:string_ -> ?message:string_ -> unit -> ipam_cidr_authorization_context

val make_provision_ipam_pool_cidr_request :
  ?ipam_external_resource_verification_token_id:ipam_external_resource_verification_token_id ->
  ?verification_method:verification_method ->
  ?client_token:string_ ->
  ?netmask_length:integer ->
  ?cidr_authorization_context:ipam_cidr_authorization_context ->
  ?cidr:string_ ->
  ?dry_run:boolean_ ->
  ipam_pool_id:ipam_pool_id ->
  unit ->
  provision_ipam_pool_cidr_request

val make_byoasn :
  ?state:asn_state -> ?status_message:string_ -> ?ipam_id:ipam_id -> ?asn:string_ -> unit -> byoasn

val make_asn_authorization_context :
  signature:string_ -> message:string_ -> unit -> asn_authorization_context

val make_provision_ipam_byoasn_request :
  ?dry_run:boolean_ ->
  asn_authorization_context:asn_authorization_context ->
  asn:string_ ->
  ipam_id:ipam_id ->
  unit ->
  provision_ipam_byoasn_request

val make_cidr_authorization_context :
  signature:string_ -> message:string_ -> unit -> cidr_authorization_context

val make_provision_byoip_cidr_request :
  ?network_border_group:string_ ->
  ?multi_region:boolean_ ->
  ?pool_tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?description:string_ ->
  ?publicly_advertisable:boolean_ ->
  ?cidr_authorization_context:cidr_authorization_context ->
  cidr:string_ ->
  unit ->
  provision_byoip_cidr_request

val make_processor_info :
  ?manufacturer:cpu_manufacturer_name ->
  ?supported_features:supported_additional_processor_feature_list ->
  ?sustained_clock_speed_in_ghz:processor_sustained_clock_speed ->
  ?supported_architectures:architecture_type_list ->
  unit ->
  processor_info

val make_id_format :
  ?use_long_ids:boolean_ -> ?resource:string_ -> ?deadline:date_time -> unit -> id_format

val make_principal_id_format :
  ?statuses:id_format_list -> ?arn:string_ -> unit -> principal_id_format

val make_price_schedule_specification :
  ?currency_code:currency_code_values ->
  ?price:double ->
  ?term:long ->
  unit ->
  price_schedule_specification

val make_prefix_list :
  ?prefix_list_name:string_ ->
  ?prefix_list_id:string_ ->
  ?cidrs:value_string_list ->
  unit ->
  prefix_list

val make_prefix_list_entry : ?description:string_ -> ?cidr:string_ -> unit -> prefix_list_entry

val make_prefix_list_association :
  ?resource_owner:string_ -> ?resource_id:string_ -> unit -> prefix_list_association

val make_pool_cidr_block : ?cidr:string_ -> unit -> pool_cidr_block
val make_placement_response : ?group_name:placement_group_name -> unit -> placement_response

val make_placement_group :
  ?parent_group_id:placement_group_id ->
  ?operator:operator_response ->
  ?linked_group_id:placement_group_id ->
  ?spread_level:spread_level ->
  ?group_arn:string_ ->
  ?tags:tag_list ->
  ?group_id:string_ ->
  ?partition_count:integer ->
  ?strategy:placement_strategy ->
  ?state:placement_group_state ->
  ?group_name:string_ ->
  unit ->
  placement_group

val make_placement_group_info :
  ?supported_strategies:placement_group_strategy_list -> unit -> placement_group_info

val make_peering_connection_options_request :
  ?allow_egress_from_local_vpc_to_remote_classic_link:boolean_ ->
  ?allow_egress_from_local_classic_link_to_remote_vpc:boolean_ ->
  ?allow_dns_resolution_from_remote_vpc:boolean_ ->
  unit ->
  peering_connection_options_request

val make_peering_connection_options :
  ?allow_egress_from_local_vpc_to_remote_classic_link:boolean_ ->
  ?allow_egress_from_local_classic_link_to_remote_vpc:boolean_ ->
  ?allow_dns_resolution_from_remote_vpc:boolean_ ->
  unit ->
  peering_connection_options

val make_pci_id :
  ?subsystem_vendor_id:string_ ->
  ?subsystem_id:string_ ->
  ?vendor_id:string_ ->
  ?device_id:string_ ->
  unit ->
  pci_id

val make_packet_header_statement_request :
  ?protocols:protocol_list ->
  ?destination_prefix_lists:value_string_list ->
  ?source_prefix_lists:value_string_list ->
  ?destination_ports:value_string_list ->
  ?source_ports:value_string_list ->
  ?destination_addresses:value_string_list ->
  ?source_addresses:value_string_list ->
  unit ->
  packet_header_statement_request

val make_path_statement_request :
  ?resource_statement:resource_statement_request ->
  ?packet_header_statement:packet_header_statement_request ->
  unit ->
  path_statement_request

val make_packet_header_statement :
  ?protocols:protocol_list ->
  ?destination_prefix_lists:value_string_list ->
  ?source_prefix_lists:value_string_list ->
  ?destination_ports:value_string_list ->
  ?source_ports:value_string_list ->
  ?destination_addresses:value_string_list ->
  ?source_addresses:value_string_list ->
  unit ->
  packet_header_statement

val make_path_statement :
  ?resource_statement:resource_statement ->
  ?packet_header_statement:packet_header_statement ->
  unit ->
  path_statement

val make_path_request_filter :
  ?destination_port_range:request_filter_port_range ->
  ?destination_address:ip_address ->
  ?source_port_range:request_filter_port_range ->
  ?source_address:ip_address ->
  unit ->
  path_request_filter

val make_filter_port_range : ?to_port:port -> ?from_port:port -> unit -> filter_port_range

val make_path_filter :
  ?destination_port_range:filter_port_range ->
  ?destination_address:ip_address ->
  ?source_port_range:filter_port_range ->
  ?source_address:ip_address ->
  unit ->
  path_filter

val make_outpost_lag :
  ?tags:tag_list ->
  ?service_link_virtual_interface_ids:service_link_virtual_interface_id_set ->
  ?local_gateway_virtual_interface_ids:local_gateway_virtual_interface_id_set ->
  ?outpost_lag_id:outpost_lag_id ->
  ?state:string_ ->
  ?owner_id:string_ ->
  ?outpost_arn:string_ ->
  unit ->
  outpost_lag

val make_capacity_reservation_options_request :
  ?usage_strategy:fleet_capacity_reservation_usage_strategy ->
  unit ->
  capacity_reservation_options_request

val make_on_demand_options_request :
  ?max_total_price:string_ ->
  ?min_target_capacity:integer ->
  ?single_availability_zone:boolean_ ->
  ?single_instance_type:boolean_ ->
  ?capacity_reservation_options:capacity_reservation_options_request ->
  ?allocation_strategy:fleet_on_demand_allocation_strategy ->
  unit ->
  on_demand_options_request

val make_capacity_reservation_options :
  ?usage_strategy:fleet_capacity_reservation_usage_strategy -> unit -> capacity_reservation_options

val make_on_demand_options :
  ?max_total_price:string_ ->
  ?min_target_capacity:integer ->
  ?single_availability_zone:boolean_ ->
  ?single_instance_type:boolean_ ->
  ?capacity_reservation_options:capacity_reservation_options ->
  ?allocation_strategy:fleet_on_demand_allocation_strategy ->
  unit ->
  on_demand_options

val make_nitro_tpm_info :
  ?supported_versions:nitro_tpm_supported_versions_list -> unit -> nitro_tpm_info

val make_new_dhcp_configuration :
  ?values:value_string_list -> ?key:string_ -> unit -> new_dhcp_configuration

val make_neuron_device_core_info :
  ?version:neuron_device_core_version ->
  ?count:neuron_device_core_count ->
  unit ->
  neuron_device_core_info

val make_neuron_device_memory_info :
  ?size_in_mi_b:neuron_device_memory_size -> unit -> neuron_device_memory_info

val make_neuron_device_info :
  ?memory_info:neuron_device_memory_info ->
  ?core_info:neuron_device_core_info ->
  ?name:neuron_device_name ->
  ?count:neuron_device_count ->
  unit ->
  neuron_device_info

val make_neuron_info :
  ?total_neuron_device_memory_in_mi_b:total_neuron_memory ->
  ?neuron_devices:neuron_device_info_list ->
  unit ->
  neuron_info

val make_network_interface_association :
  ?carrier_ip:string_ ->
  ?customer_owned_ip:string_ ->
  ?public_ip:string_ ->
  ?public_dns_name:string_ ->
  ?ip_owner_id:string_ ->
  ?association_id:string_ ->
  ?allocation_id:string_ ->
  unit ->
  network_interface_association

val make_network_interface_private_ip_address :
  ?private_ip_address:string_ ->
  ?private_dns_name:string_ ->
  ?primary:boolean_ ->
  ?association:network_interface_association ->
  unit ->
  network_interface_private_ip_address

val make_network_interface_permission_state :
  ?status_message:string_ ->
  ?state:network_interface_permission_state_code ->
  unit ->
  network_interface_permission_state

val make_network_interface_permission :
  ?permission_state:network_interface_permission_state ->
  ?permission:interface_permission_type ->
  ?aws_service:string_ ->
  ?aws_account_id:string_ ->
  ?network_interface_id:string_ ->
  ?network_interface_permission_id:string_ ->
  unit ->
  network_interface_permission

val make_attachment_ena_srd_udp_specification :
  ?ena_srd_udp_enabled:boolean_ -> unit -> attachment_ena_srd_udp_specification

val make_attachment_ena_srd_specification :
  ?ena_srd_udp_specification:attachment_ena_srd_udp_specification ->
  ?ena_srd_enabled:boolean_ ->
  unit ->
  attachment_ena_srd_specification

val make_network_interface_attachment :
  ?ena_queue_count:integer ->
  ?ena_srd_specification:attachment_ena_srd_specification ->
  ?status:attachment_status ->
  ?instance_owner_id:string_ ->
  ?instance_id:string_ ->
  ?network_card_index:integer ->
  ?device_index:integer ->
  ?delete_on_termination:boolean_ ->
  ?attachment_id:string_ ->
  ?attach_time:date_time ->
  unit ->
  network_interface_attachment

val make_connection_tracking_configuration :
  ?udp_timeout:integer ->
  ?udp_stream_timeout:integer ->
  ?tcp_established_timeout:integer ->
  unit ->
  connection_tracking_configuration

val make_network_interface_ipv6_address :
  ?is_primary_ipv6:boolean_ ->
  ?public_ipv6_dns_name:string_ ->
  ?ipv6_address:string_ ->
  unit ->
  network_interface_ipv6_address

val make_ipv4_prefix_specification : ?ipv4_prefix:string_ -> unit -> ipv4_prefix_specification
val make_ipv6_prefix_specification : ?ipv6_prefix:string_ -> unit -> ipv6_prefix_specification

val make_network_interface :
  ?availability_zone_id:string_ ->
  ?associated_subnets:associated_subnet_list ->
  ?operator:operator_response ->
  ?ipv6_address:string_ ->
  ?ipv6_native:boolean_ ->
  ?deny_all_igw_traffic:boolean_ ->
  ?vpc_id:string_ ->
  ?tag_set:tag_list ->
  ?subnet_id:string_ ->
  ?status:network_interface_status ->
  ?source_dest_check:boolean_ ->
  ?requester_managed:boolean_ ->
  ?requester_id:string_ ->
  ?ipv6_prefixes:ipv6_prefixes_list ->
  ?ipv4_prefixes:ipv4_prefixes_list ->
  ?private_ip_addresses:network_interface_private_ip_address_list ->
  ?private_ip_address:string_ ->
  ?public_ip_dns_name_options:public_ip_dns_name_options ->
  ?public_dns_name:string_ ->
  ?private_dns_name:string_ ->
  ?owner_id:string_ ->
  ?outpost_arn:string_ ->
  ?network_interface_id:string_ ->
  ?mac_address:string_ ->
  ?ipv6_addresses:network_interface_ipv6_addresses_list ->
  ?interface_type:network_interface_type ->
  ?groups:group_identifier_list ->
  ?description:string_ ->
  ?connection_tracking_configuration:connection_tracking_configuration ->
  ?availability_zone:string_ ->
  ?attachment:network_interface_attachment ->
  ?association:network_interface_association ->
  unit ->
  network_interface

val make_network_interface_attachment_changes :
  ?delete_on_termination:boolean_ ->
  ?attachment_id:network_interface_attachment_id ->
  ?ena_queue_count:integer ->
  ?default_ena_queue_count:boolean_ ->
  unit ->
  network_interface_attachment_changes

val make_network_insights_path :
  ?filter_at_destination:path_filter ->
  ?filter_at_source:path_filter ->
  ?tags:tag_list ->
  ?destination_port:integer ->
  ?protocol:protocol ->
  ?destination_ip:ip_address ->
  ?source_ip:ip_address ->
  ?destination_arn:resource_arn ->
  ?source_arn:resource_arn ->
  ?destination:string_ ->
  ?source:string_ ->
  ?created_date:millisecond_date_time ->
  ?network_insights_path_arn:resource_arn ->
  ?network_insights_path_id:network_insights_path_id ->
  unit ->
  network_insights_path

val make_network_insights_access_scope :
  ?tags:tag_list ->
  ?updated_date:millisecond_date_time ->
  ?created_date:millisecond_date_time ->
  ?network_insights_access_scope_arn:resource_arn ->
  ?network_insights_access_scope_id:network_insights_access_scope_id ->
  unit ->
  network_insights_access_scope

val make_access_scope_path :
  ?through_resources:through_resources_statement_list ->
  ?destination:path_statement ->
  ?source:path_statement ->
  unit ->
  access_scope_path

val make_network_insights_access_scope_content :
  ?exclude_paths:access_scope_path_list ->
  ?match_paths:access_scope_path_list ->
  ?network_insights_access_scope_id:network_insights_access_scope_id ->
  unit ->
  network_insights_access_scope_content

val make_network_card_info :
  ?maximum_ena_queue_count_per_interface:maximum_ena_queue_count_per_interface ->
  ?maximum_ena_queue_count:maximum_ena_queue_count ->
  ?default_ena_queue_count_per_interface:default_ena_queue_count_per_interface ->
  ?peak_bandwidth_in_gbps:peak_bandwidth_in_gbps ->
  ?baseline_bandwidth_in_gbps:baseline_bandwidth_in_gbps ->
  ?additional_flexible_network_interfaces:additional_flexible_network_interfaces ->
  ?maximum_network_interfaces:max_network_interfaces ->
  ?network_performance:network_performance ->
  ?network_card_index:network_card_index ->
  unit ->
  network_card_info

val make_efa_info : ?maximum_efa_interfaces:maximum_efa_interfaces -> unit -> efa_info

val make_default_connection_tracking_configuration :
  ?default_udp_stream_timeout:default_udp_stream_timeout ->
  ?default_udp_timeout:default_udp_timeout ->
  ?default_tcp_established_timeout:default_tcp_established_timeout ->
  unit ->
  default_connection_tracking_configuration

val make_network_info :
  ?ipv4_addresses_per_secondary_interface:ipv4_addresses_per_secondary_interface ->
  ?maximum_secondary_network_interfaces:maximum_secondary_network_interfaces ->
  ?secondary_network_supported:secondary_network_supported_flag ->
  ?connection_tracking_configuration:default_connection_tracking_configuration ->
  ?flexible_ena_queues_support:flexible_ena_queues_support ->
  ?bandwidth_weightings:bandwidth_weighting_type_list ->
  ?ena_srd_supported:ena_srd_supported ->
  ?encryption_in_transit_supported:encryption_in_transit_supported ->
  ?efa_info:efa_info ->
  ?efa_supported:efa_supported_flag ->
  ?ena_support:ena_support ->
  ?ipv6_supported:ipv6_flag ->
  ?ipv6_addresses_per_interface:max_ipv6_addr_per_interface ->
  ?ipv4_addresses_per_interface:max_ipv4_addr_per_interface ->
  ?network_cards:network_card_info_list ->
  ?default_network_card_index:default_network_card_index ->
  ?maximum_network_cards:maximum_network_cards ->
  ?maximum_network_interfaces:max_network_interfaces ->
  ?network_performance:network_performance ->
  unit ->
  network_info

val make_network_acl_association :
  ?subnet_id:string_ ->
  ?network_acl_id:string_ ->
  ?network_acl_association_id:string_ ->
  unit ->
  network_acl_association

val make_network_acl_entry :
  ?rule_number:integer ->
  ?rule_action:rule_action ->
  ?protocol:string_ ->
  ?port_range:port_range ->
  ?ipv6_cidr_block:string_ ->
  ?icmp_type_code:icmp_type_code ->
  ?egress:boolean_ ->
  ?cidr_block:string_ ->
  unit ->
  network_acl_entry

val make_network_acl :
  ?owner_id:string_ ->
  ?vpc_id:string_ ->
  ?tags:tag_list ->
  ?network_acl_id:string_ ->
  ?is_default:boolean_ ->
  ?entries:network_acl_entry_list ->
  ?associations:network_acl_association_list ->
  unit ->
  network_acl

val make_nat_gateway_attached_appliance :
  ?failure_message:string_ ->
  ?failure_code:string_ ->
  ?modification_state:nat_gateway_appliance_modify_state ->
  ?attachment_state:nat_gateway_appliance_state ->
  ?vpc_endpoint_id:string_ ->
  ?appliance_arn:string_ ->
  ?type_:nat_gateway_appliance_type ->
  unit ->
  nat_gateway_attached_appliance

val make_nat_gateway :
  ?route_table_id:string_ ->
  ?attached_appliances:nat_gateway_attached_appliance_list ->
  ?auto_provision_zones:auto_provision_zones_state ->
  ?auto_scaling_ips:auto_scaling_ips_state ->
  ?availability_mode:availability_mode ->
  ?connectivity_type:connectivity_type ->
  ?tags:tag_list ->
  ?vpc_id:string_ ->
  ?subnet_id:string_ ->
  ?state:nat_gateway_state ->
  ?provisioned_bandwidth:provisioned_bandwidth ->
  ?nat_gateway_id:string_ ->
  ?nat_gateway_addresses:nat_gateway_address_list ->
  ?failure_message:string_ ->
  ?failure_code:string_ ->
  ?delete_time:date_time ->
  ?create_time:date_time ->
  unit ->
  nat_gateway

val make_moving_address_status :
  ?public_ip:string_ -> ?move_status:move_status -> unit -> moving_address_status

val make_move_capacity_reservation_instances_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  instance_count:integer ->
  destination_capacity_reservation_id:capacity_reservation_id ->
  source_capacity_reservation_id:capacity_reservation_id ->
  unit ->
  move_capacity_reservation_instances_request

val make_move_byoip_cidr_to_ipam_request :
  ?dry_run:boolean_ ->
  ipam_pool_owner:string_ ->
  ipam_pool_id:ipam_pool_id ->
  cidr:string_ ->
  unit ->
  move_byoip_cidr_to_ipam_request

val make_move_address_to_vpc_request :
  ?dry_run:boolean_ -> public_ip:string_ -> unit -> move_address_to_vpc_request

val make_monitor_instances_request :
  ?dry_run:boolean_ -> instance_ids:instance_id_string_list -> unit -> monitor_instances_request

val make_modify_vpn_tunnel_options_specification :
  ?enable_tunnel_lifecycle_control:boolean_ ->
  ?log_options:vpn_tunnel_log_options_specification ->
  ?startup_action:string_ ->
  ?ike_versions:ike_versions_request_list ->
  ?phase2_dh_group_numbers:phase2_dh_group_numbers_request_list ->
  ?phase1_dh_group_numbers:phase1_dh_group_numbers_request_list ->
  ?phase2_integrity_algorithms:phase2_integrity_algorithms_request_list ->
  ?phase1_integrity_algorithms:phase1_integrity_algorithms_request_list ->
  ?phase2_encryption_algorithms:phase2_encryption_algorithms_request_list ->
  ?phase1_encryption_algorithms:phase1_encryption_algorithms_request_list ->
  ?dpd_timeout_action:string_ ->
  ?dpd_timeout_seconds:integer ->
  ?replay_window_size:integer ->
  ?rekey_fuzz_percentage:integer ->
  ?rekey_margin_time_seconds:integer ->
  ?phase2_lifetime_seconds:integer ->
  ?phase1_lifetime_seconds:integer ->
  ?pre_shared_key:pre_shared_key ->
  ?tunnel_inside_ipv6_cidr:string_ ->
  ?tunnel_inside_cidr:string_ ->
  unit ->
  modify_vpn_tunnel_options_specification

val make_modify_vpn_tunnel_options_request :
  ?pre_shared_key_storage:string_ ->
  ?skip_tunnel_replacement:boolean_ ->
  ?dry_run:boolean_ ->
  tunnel_options:modify_vpn_tunnel_options_specification ->
  vpn_tunnel_outside_ip_address:string_ ->
  vpn_connection_id:vpn_connection_id ->
  unit ->
  modify_vpn_tunnel_options_request

val make_modify_vpn_tunnel_certificate_request :
  ?dry_run:boolean_ ->
  vpn_tunnel_outside_ip_address:string_ ->
  vpn_connection_id:vpn_connection_id ->
  unit ->
  modify_vpn_tunnel_certificate_request

val make_modify_vpn_connection_request :
  ?dry_run:boolean_ ->
  ?vpn_gateway_id:vpn_gateway_id ->
  ?customer_gateway_id:customer_gateway_id ->
  ?transit_gateway_id:transit_gateway_id ->
  vpn_connection_id:vpn_connection_id ->
  unit ->
  modify_vpn_connection_request

val make_modify_vpn_connection_options_request :
  ?dry_run:boolean_ ->
  ?tunnel_bandwidth:vpn_tunnel_bandwidth ->
  ?remote_ipv6_network_cidr:string_ ->
  ?local_ipv6_network_cidr:string_ ->
  ?remote_ipv4_network_cidr:string_ ->
  ?local_ipv4_network_cidr:string_ ->
  vpn_connection_id:vpn_connection_id ->
  unit ->
  modify_vpn_connection_options_request

val make_modify_vpc_tenancy_request :
  ?dry_run:boolean_ ->
  instance_tenancy:vpc_tenancy ->
  vpc_id:vpc_id ->
  unit ->
  modify_vpc_tenancy_request

val make_modify_vpc_peering_connection_options_request :
  ?requester_peering_connection_options:peering_connection_options_request ->
  ?dry_run:boolean_ ->
  ?accepter_peering_connection_options:peering_connection_options_request ->
  vpc_peering_connection_id:vpc_peering_connection_id ->
  unit ->
  modify_vpc_peering_connection_options_request

val make_added_principal :
  ?service_id:string_ ->
  ?service_permission_id:string_ ->
  ?principal:string_ ->
  ?principal_type:principal_type ->
  unit ->
  added_principal

val make_modify_vpc_endpoint_service_permissions_request :
  ?remove_allowed_principals:value_string_list ->
  ?add_allowed_principals:value_string_list ->
  ?dry_run:boolean_ ->
  service_id:vpc_endpoint_service_id ->
  unit ->
  modify_vpc_endpoint_service_permissions_request

val make_modify_vpc_endpoint_service_payer_responsibility_request :
  ?dry_run:boolean_ ->
  payer_responsibility:payer_responsibility ->
  service_id:vpc_endpoint_service_id ->
  unit ->
  modify_vpc_endpoint_service_payer_responsibility_request

val make_modify_vpc_endpoint_service_configuration_request :
  ?remove_supported_regions:value_string_list ->
  ?add_supported_regions:value_string_list ->
  ?remove_supported_ip_address_types:value_string_list ->
  ?add_supported_ip_address_types:value_string_list ->
  ?remove_gateway_load_balancer_arns:value_string_list ->
  ?add_gateway_load_balancer_arns:value_string_list ->
  ?remove_network_load_balancer_arns:value_string_list ->
  ?add_network_load_balancer_arns:value_string_list ->
  ?acceptance_required:boolean_ ->
  ?remove_private_dns_name:boolean_ ->
  ?private_dns_name:string_ ->
  ?dry_run:boolean_ ->
  service_id:vpc_endpoint_service_id ->
  unit ->
  modify_vpc_endpoint_service_configuration_request

val make_dns_options_specification :
  ?private_dns_specified_domains:private_dns_specified_domain_set ->
  ?private_dns_preference:string_ ->
  ?private_dns_only_for_inbound_resolver_endpoint:boolean_ ->
  ?dns_record_ip_type:dns_record_ip_type ->
  unit ->
  dns_options_specification

val make_modify_vpc_endpoint_request :
  ?subnet_configurations:subnet_configurations_list ->
  ?private_dns_enabled:boolean_ ->
  ?dns_options:dns_options_specification ->
  ?ip_address_type:ip_address_type ->
  ?remove_security_group_ids:vpc_endpoint_security_group_id_list ->
  ?add_security_group_ids:vpc_endpoint_security_group_id_list ->
  ?remove_subnet_ids:vpc_endpoint_subnet_id_list ->
  ?add_subnet_ids:vpc_endpoint_subnet_id_list ->
  ?remove_route_table_ids:vpc_endpoint_route_table_id_list ->
  ?add_route_table_ids:vpc_endpoint_route_table_id_list ->
  ?policy_document:string_ ->
  ?reset_policy:boolean_ ->
  ?dry_run:boolean_ ->
  vpc_endpoint_id:vpc_endpoint_id ->
  unit ->
  modify_vpc_endpoint_request

val make_modify_vpc_endpoint_payer_responsibility_request :
  ?service_id:vpc_endpoint_service_id ->
  ?dry_run:boolean_ ->
  scope:payer_responsibility_scope ->
  payer_responsibility:payer_responsibility_type ->
  vpc_endpoint_id:vpc_endpoint_id ->
  unit ->
  modify_vpc_endpoint_payer_responsibility_request

val make_modify_vpc_endpoint_connection_notification_request :
  ?connection_events:value_string_list ->
  ?connection_notification_arn:string_ ->
  ?dry_run:boolean_ ->
  connection_notification_id:connection_notification_id ->
  unit ->
  modify_vpc_endpoint_connection_notification_request

val make_modify_vpc_encryption_control_request :
  ?elastic_file_system_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?vpc_lattice_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?lambda_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?vpc_peering_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?virtual_private_gateway_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?nat_gateway_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?egress_only_internet_gateway_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?internet_gateway_exclusion:vpc_encryption_control_exclusion_state_input ->
  ?mode:vpc_encryption_control_mode ->
  ?dry_run:boolean_ ->
  vpc_encryption_control_id:vpc_encryption_control_id ->
  unit ->
  modify_vpc_encryption_control_request

val make_modify_vpc_block_public_access_options_request :
  ?dry_run:boolean_ ->
  internet_gateway_block_mode:internet_gateway_block_mode ->
  unit ->
  modify_vpc_block_public_access_options_request

val make_modify_vpc_block_public_access_exclusion_request :
  ?dry_run:boolean_ ->
  internet_gateway_exclusion_mode:internet_gateway_exclusion_mode ->
  exclusion_id:vpc_block_public_access_exclusion_id ->
  unit ->
  modify_vpc_block_public_access_exclusion_request

val make_attribute_boolean_value : ?value:boolean_ -> unit -> attribute_boolean_value

val make_modify_vpc_attribute_request :
  ?enable_network_address_usage_metrics:attribute_boolean_value ->
  ?enable_dns_support:attribute_boolean_value ->
  ?enable_dns_hostnames:attribute_boolean_value ->
  vpc_id:vpc_id ->
  unit ->
  modify_vpc_attribute_request

val make_modify_volume_request :
  ?multi_attach_enabled:boolean_ ->
  ?throughput:integer ->
  ?iops:integer ->
  ?volume_type:volume_type ->
  ?size:integer ->
  ?dry_run:boolean_ ->
  volume_id:volume_id ->
  unit ->
  modify_volume_request

val make_modify_volume_attribute_request :
  ?dry_run:boolean_ ->
  ?auto_enable_i_o:attribute_boolean_value ->
  volume_id:volume_id ->
  unit ->
  modify_volume_attribute_request

val make_modify_verified_access_trust_provider_oidc_options :
  ?scope:string_ ->
  ?client_secret:client_secret_type ->
  ?client_id:string_ ->
  ?user_info_endpoint:string_ ->
  ?token_endpoint:string_ ->
  ?authorization_endpoint:string_ ->
  ?issuer:string_ ->
  unit ->
  modify_verified_access_trust_provider_oidc_options

val make_modify_verified_access_trust_provider_device_options :
  ?public_signing_key_url:string_ -> unit -> modify_verified_access_trust_provider_device_options

val make_modify_verified_access_native_application_oidc_options :
  ?scope:string_ ->
  ?client_secret:client_secret_type ->
  ?client_id:string_ ->
  ?user_info_endpoint:string_ ->
  ?token_endpoint:string_ ->
  ?authorization_endpoint:string_ ->
  ?issuer:string_ ->
  ?public_signing_key_endpoint:string_ ->
  unit ->
  modify_verified_access_native_application_oidc_options

val make_modify_verified_access_trust_provider_request :
  ?native_application_oidc_options:modify_verified_access_native_application_oidc_options ->
  ?sse_specification:verified_access_sse_specification_request ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  ?description:string_ ->
  ?device_options:modify_verified_access_trust_provider_device_options ->
  ?oidc_options:modify_verified_access_trust_provider_oidc_options ->
  verified_access_trust_provider_id:verified_access_trust_provider_id ->
  unit ->
  modify_verified_access_trust_provider_request

val make_modify_verified_access_instance_request :
  ?cidr_endpoints_custom_sub_domain:string_ ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  ?description:string_ ->
  verified_access_instance_id:verified_access_instance_id ->
  unit ->
  modify_verified_access_instance_request

val make_modify_verified_access_instance_logging_configuration_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  access_logs:verified_access_log_options ->
  verified_access_instance_id:verified_access_instance_id ->
  unit ->
  modify_verified_access_instance_logging_configuration_request

val make_modify_verified_access_group_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?description:string_ ->
  ?verified_access_instance_id:verified_access_instance_id ->
  verified_access_group_id:verified_access_group_id ->
  unit ->
  modify_verified_access_group_request

val make_modify_verified_access_group_policy_request :
  ?sse_specification:verified_access_sse_specification_request ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?policy_document:string_ ->
  ?policy_enabled:boolean_ ->
  verified_access_group_id:verified_access_group_id ->
  unit ->
  modify_verified_access_group_policy_request

val make_modify_verified_access_endpoint_port_range :
  ?to_port:verified_access_endpoint_port_number ->
  ?from_port:verified_access_endpoint_port_number ->
  unit ->
  modify_verified_access_endpoint_port_range

val make_modify_verified_access_endpoint_load_balancer_options :
  ?port_ranges:modify_verified_access_endpoint_port_range_list ->
  ?port:verified_access_endpoint_port_number ->
  ?protocol:verified_access_endpoint_protocol ->
  ?subnet_ids:modify_verified_access_endpoint_subnet_id_list ->
  unit ->
  modify_verified_access_endpoint_load_balancer_options

val make_modify_verified_access_endpoint_eni_options :
  ?port_ranges:modify_verified_access_endpoint_port_range_list ->
  ?port:verified_access_endpoint_port_number ->
  ?protocol:verified_access_endpoint_protocol ->
  unit ->
  modify_verified_access_endpoint_eni_options

val make_modify_verified_access_endpoint_rds_options :
  ?rds_endpoint:string_ ->
  ?port:verified_access_endpoint_port_number ->
  ?subnet_ids:modify_verified_access_endpoint_subnet_id_list ->
  unit ->
  modify_verified_access_endpoint_rds_options

val make_modify_verified_access_endpoint_cidr_options :
  ?port_ranges:modify_verified_access_endpoint_port_range_list ->
  unit ->
  modify_verified_access_endpoint_cidr_options

val make_modify_verified_access_endpoint_request :
  ?cidr_options:modify_verified_access_endpoint_cidr_options ->
  ?rds_options:modify_verified_access_endpoint_rds_options ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?description:string_ ->
  ?network_interface_options:modify_verified_access_endpoint_eni_options ->
  ?load_balancer_options:modify_verified_access_endpoint_load_balancer_options ->
  ?verified_access_group_id:verified_access_group_id ->
  verified_access_endpoint_id:verified_access_endpoint_id ->
  unit ->
  modify_verified_access_endpoint_request

val make_modify_verified_access_endpoint_policy_request :
  ?sse_specification:verified_access_sse_specification_request ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?policy_document:string_ ->
  ?policy_enabled:boolean_ ->
  verified_access_endpoint_id:verified_access_endpoint_id ->
  unit ->
  modify_verified_access_endpoint_policy_request

val make_modify_transit_gateway_vpc_attachment_request_options :
  ?appliance_mode_support:appliance_mode_support_value ->
  ?ipv6_support:ipv6_support_value ->
  ?security_group_referencing_support:security_group_referencing_support_value ->
  ?dns_support:dns_support_value ->
  unit ->
  modify_transit_gateway_vpc_attachment_request_options

val make_modify_transit_gateway_vpc_attachment_request :
  ?dry_run:boolean_ ->
  ?options:modify_transit_gateway_vpc_attachment_request_options ->
  ?remove_subnet_ids:transit_gateway_subnet_id_list ->
  ?add_subnet_ids:transit_gateway_subnet_id_list ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  modify_transit_gateway_vpc_attachment_request

val make_modify_transit_gateway_options :
  ?encryption_support:encryption_support_option_value ->
  ?amazon_side_asn:long ->
  ?propagation_default_route_table_id:transit_gateway_route_table_id ->
  ?default_route_table_propagation:default_route_table_propagation_value ->
  ?association_default_route_table_id:transit_gateway_route_table_id ->
  ?default_route_table_association:default_route_table_association_value ->
  ?auto_accept_shared_attachments:auto_accept_shared_attachments_value ->
  ?security_group_referencing_support:security_group_referencing_support_value ->
  ?dns_support:dns_support_value ->
  ?vpn_ecmp_support:vpn_ecmp_support_value ->
  ?remove_transit_gateway_cidr_blocks:transit_gateway_cidr_block_string_list ->
  ?add_transit_gateway_cidr_blocks:transit_gateway_cidr_block_string_list ->
  unit ->
  modify_transit_gateway_options

val make_modify_transit_gateway_request :
  ?dry_run:boolean_ ->
  ?options:modify_transit_gateway_options ->
  ?description:string_ ->
  transit_gateway_id:transit_gateway_id ->
  unit ->
  modify_transit_gateway_request

val make_modify_transit_gateway_prefix_list_reference_request :
  ?dry_run:boolean_ ->
  ?blackhole:boolean_ ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  prefix_list_id:prefix_list_resource_id ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  modify_transit_gateway_prefix_list_reference_request

val make_modify_transit_gateway_metering_policy_request :
  ?dry_run:boolean_ ->
  ?remove_middlebox_attachment_ids:transit_gateway_attachment_id_string_list ->
  ?add_middlebox_attachment_ids:transit_gateway_attachment_id_string_list ->
  transit_gateway_metering_policy_id:transit_gateway_metering_policy_id ->
  unit ->
  modify_transit_gateway_metering_policy_request

val make_modify_traffic_mirror_session_request :
  ?dry_run:boolean_ ->
  ?remove_fields:traffic_mirror_session_field_list ->
  ?description:string_ ->
  ?virtual_network_id:integer ->
  ?session_number:integer ->
  ?packet_length:integer ->
  ?traffic_mirror_filter_id:traffic_mirror_filter_id ->
  ?traffic_mirror_target_id:traffic_mirror_target_id ->
  traffic_mirror_session_id:traffic_mirror_session_id ->
  unit ->
  modify_traffic_mirror_session_request

val make_modify_traffic_mirror_filter_rule_request :
  ?dry_run:boolean_ ->
  ?remove_fields:traffic_mirror_filter_rule_field_list ->
  ?description:string_ ->
  ?source_cidr_block:string_ ->
  ?destination_cidr_block:string_ ->
  ?protocol:integer ->
  ?source_port_range:traffic_mirror_port_range_request ->
  ?destination_port_range:traffic_mirror_port_range_request ->
  ?rule_action:traffic_mirror_rule_action ->
  ?rule_number:integer ->
  ?traffic_direction:traffic_direction ->
  traffic_mirror_filter_rule_id:traffic_mirror_filter_rule_id_with_resolver ->
  unit ->
  modify_traffic_mirror_filter_rule_request

val make_modify_traffic_mirror_filter_network_services_request :
  ?dry_run:boolean_ ->
  ?remove_network_services:traffic_mirror_network_service_list ->
  ?add_network_services:traffic_mirror_network_service_list ->
  traffic_mirror_filter_id:traffic_mirror_filter_id ->
  unit ->
  modify_traffic_mirror_filter_network_services_request

val make_modify_subnet_attribute_request :
  ?disable_lni_at_device_index:attribute_boolean_value ->
  ?enable_lni_at_device_index:integer ->
  ?enable_resource_name_dns_aaaa_record_on_launch:attribute_boolean_value ->
  ?enable_resource_name_dns_a_record_on_launch:attribute_boolean_value ->
  ?private_dns_hostname_type_on_launch:hostname_type ->
  ?enable_dns64:attribute_boolean_value ->
  ?customer_owned_ipv4_pool:coip_pool_id ->
  ?map_customer_owned_ip_on_launch:attribute_boolean_value ->
  ?map_public_ip_on_launch:attribute_boolean_value ->
  ?assign_ipv6_address_on_creation:attribute_boolean_value ->
  subnet_id:subnet_id ->
  unit ->
  modify_subnet_attribute_request

val make_modify_spot_fleet_request_response :
  ?return:boolean_ -> unit -> modify_spot_fleet_request_response

val make_modify_spot_fleet_request_request :
  ?excess_capacity_termination_policy:excess_capacity_termination_policy ->
  ?target_capacity:integer ->
  ?context:string_ ->
  ?on_demand_target_capacity:integer ->
  ?launch_template_configs:launch_template_config_list ->
  spot_fleet_request_id:spot_fleet_request_id ->
  unit ->
  modify_spot_fleet_request_request

val make_modify_snapshot_tier_request :
  ?dry_run:boolean_ ->
  ?storage_tier:target_storage_tier ->
  snapshot_id:snapshot_id ->
  unit ->
  modify_snapshot_tier_request

val make_create_volume_permission :
  ?group:permission_group -> ?user_id:string_ -> unit -> create_volume_permission

val make_create_volume_permission_modifications :
  ?remove:create_volume_permission_list ->
  ?add:create_volume_permission_list ->
  unit ->
  create_volume_permission_modifications

val make_modify_snapshot_attribute_request :
  ?dry_run:boolean_ ->
  ?user_ids:user_id_string_list ->
  ?operation_type:operation_type ->
  ?group_names:group_name_string_list ->
  ?create_volume_permission:create_volume_permission_modifications ->
  ?attribute:snapshot_attribute_name ->
  snapshot_id:snapshot_id ->
  unit ->
  modify_snapshot_attribute_request

val make_modify_security_group_rules_request :
  ?dry_run:boolean_ ->
  security_group_rules:security_group_rule_update_list ->
  group_id:security_group_id ->
  unit ->
  modify_security_group_rules_request

val make_modify_route_server_request :
  ?dry_run:boolean_ ->
  ?sns_notifications_enabled:boolean_ ->
  ?persist_routes_duration:boxed_long ->
  ?persist_routes:route_server_persist_routes_action ->
  route_server_id:route_server_id ->
  unit ->
  modify_route_server_request

val make_modify_reserved_instances_request :
  ?client_token:string_ ->
  target_configurations:reserved_instances_configuration_list ->
  reserved_instances_ids:reserved_instances_id_string_list ->
  unit ->
  modify_reserved_instances_request

val make_modify_public_ip_dns_name_options_request :
  ?dry_run:boolean_ ->
  hostname_type:public_ip_dns_option ->
  network_interface_id:network_interface_id ->
  unit ->
  modify_public_ip_dns_name_options_request

val make_modify_private_dns_name_options_request :
  ?enable_resource_name_dns_aaaa_record:boolean_ ->
  ?enable_resource_name_dns_a_record:boolean_ ->
  ?private_dns_hostname_type:hostname_type ->
  ?dry_run:boolean_ ->
  instance_id:instance_id ->
  unit ->
  modify_private_dns_name_options_request

val make_ena_srd_udp_specification :
  ?ena_srd_udp_enabled:boolean_ -> unit -> ena_srd_udp_specification

val make_ena_srd_specification :
  ?ena_srd_udp_specification:ena_srd_udp_specification ->
  ?ena_srd_enabled:boolean_ ->
  unit ->
  ena_srd_specification

val make_attribute_value : ?value:string_ -> unit -> attribute_value

val make_modify_network_interface_attribute_request :
  ?attachment:network_interface_attachment_changes ->
  ?groups:security_group_id_string_list ->
  ?source_dest_check:attribute_boolean_value ->
  ?description:attribute_value ->
  ?dry_run:boolean_ ->
  ?associated_subnet_ids:subnet_id_list ->
  ?associate_public_ip_address:boolean_ ->
  ?connection_tracking_specification:connection_tracking_specification_request ->
  ?enable_primary_ipv6:boolean_ ->
  ?ena_srd_specification:ena_srd_specification ->
  network_interface_id:network_interface_id ->
  unit ->
  modify_network_interface_attribute_request

val make_managed_resource_visibility_settings :
  ?default_visibility:managed_resource_default_visibility ->
  unit ->
  managed_resource_visibility_settings

val make_modify_managed_resource_visibility_request :
  ?dry_run:boolean_ ->
  default_visibility:managed_resource_default_visibility ->
  unit ->
  modify_managed_resource_visibility_request

val make_add_prefix_list_entry :
  ?description:string_ -> cidr:string_ -> unit -> add_prefix_list_entry

val make_modify_managed_prefix_list_request :
  ?ipam_prefix_list_resolver_sync_enabled:boxed_boolean ->
  ?max_entries:integer ->
  ?remove_entries:remove_prefix_list_entries ->
  ?add_entries:add_prefix_list_entries ->
  ?prefix_list_name:string_ ->
  ?current_version:long ->
  ?dry_run:boolean_ ->
  prefix_list_id:prefix_list_resource_id ->
  unit ->
  modify_managed_prefix_list_request

val make_modify_local_gateway_route_request :
  ?destination_prefix_list_id:prefix_list_resource_id ->
  ?dry_run:boolean_ ->
  ?network_interface_id:network_interface_id ->
  ?local_gateway_virtual_interface_group_id:local_gateway_virtual_interface_group_id ->
  ?destination_cidr_block:string_ ->
  local_gateway_route_table_id:local_gateway_routetable_id ->
  unit ->
  modify_local_gateway_route_request

val make_launch_template :
  ?operator:operator_response ->
  ?tags:tag_list ->
  ?latest_version_number:long ->
  ?default_version_number:long ->
  ?created_by:string_ ->
  ?create_time:date_time ->
  ?launch_template_name:launch_template_name ->
  ?launch_template_id:string_ ->
  unit ->
  launch_template

val make_modify_launch_template_request :
  ?default_version:string_ ->
  ?launch_template_name:launch_template_name ->
  ?launch_template_id:launch_template_id ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  unit ->
  modify_launch_template_request

val make_ipam_scope_external_authority_configuration :
  ?external_resource_identifier:string_ ->
  ?type_:ipam_scope_external_authority_type ->
  unit ->
  ipam_scope_external_authority_configuration

val make_ipam_scope :
  ?external_authority_configuration:ipam_scope_external_authority_configuration ->
  ?tags:tag_list ->
  ?state:ipam_scope_state ->
  ?pool_count:integer ->
  ?description:string_ ->
  ?is_default:boolean_ ->
  ?ipam_scope_type:ipam_scope_type ->
  ?ipam_region:string_ ->
  ?ipam_arn:resource_arn ->
  ?ipam_scope_arn:resource_arn ->
  ?ipam_scope_id:ipam_scope_id ->
  ?owner_id:string_ ->
  unit ->
  ipam_scope

val make_external_authority_configuration :
  ?external_resource_identifier:string_ ->
  ?type_:ipam_scope_external_authority_type ->
  unit ->
  external_authority_configuration

val make_modify_ipam_scope_request :
  ?remove_external_authority_configuration:boolean_ ->
  ?external_authority_configuration:external_authority_configuration ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  ipam_scope_id:ipam_scope_id ->
  unit ->
  modify_ipam_scope_request

val make_ipam_operating_region : ?region_name:string_ -> unit -> ipam_operating_region

val make_ipam :
  ?metered_account:ipam_metered_account ->
  ?enable_private_gua:boolean_ ->
  ?tier:ipam_tier ->
  ?state_message:string_ ->
  ?resource_discovery_association_count:integer ->
  ?default_resource_discovery_association_id:ipam_resource_discovery_association_id ->
  ?default_resource_discovery_id:ipam_resource_discovery_id ->
  ?tags:tag_list ->
  ?state:ipam_state ->
  ?operating_regions:ipam_operating_region_set ->
  ?description:string_ ->
  ?scope_count:integer ->
  ?private_default_scope_id:ipam_scope_id ->
  ?public_default_scope_id:ipam_scope_id ->
  ?ipam_region:string_ ->
  ?ipam_arn:resource_arn ->
  ?ipam_id:ipam_id ->
  ?owner_id:string_ ->
  unit ->
  ipam

val make_ipam_organizational_unit_exclusion :
  ?organizations_entity_path:string_ -> unit -> ipam_organizational_unit_exclusion

val make_ipam_resource_discovery :
  ?organizational_unit_exclusions:ipam_organizational_unit_exclusion_set ->
  ?tags:tag_list ->
  ?state:ipam_resource_discovery_state ->
  ?is_default:boolean_ ->
  ?operating_regions:ipam_operating_region_set ->
  ?description:string_ ->
  ?ipam_resource_discovery_region:string_ ->
  ?ipam_resource_discovery_arn:string_ ->
  ?ipam_resource_discovery_id:ipam_resource_discovery_id ->
  ?owner_id:string_ ->
  unit ->
  ipam_resource_discovery

val make_add_ipam_operating_region : ?region_name:string_ -> unit -> add_ipam_operating_region

val make_add_ipam_organizational_unit_exclusion :
  ?organizations_entity_path:string_ -> unit -> add_ipam_organizational_unit_exclusion

val make_modify_ipam_resource_discovery_request :
  ?remove_organizational_unit_exclusions:remove_ipam_organizational_unit_exclusion_set ->
  ?add_organizational_unit_exclusions:add_ipam_organizational_unit_exclusion_set ->
  ?remove_operating_regions:remove_ipam_operating_region_set ->
  ?add_operating_regions:add_ipam_operating_region_set ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  ipam_resource_discovery_id:ipam_resource_discovery_id ->
  unit ->
  modify_ipam_resource_discovery_request

val make_ipam_resource_tag : ?value:string_ -> ?key:string_ -> unit -> ipam_resource_tag

val make_ipam_resource_cidr :
  ?availability_zone_id:string_ ->
  ?vpc_id:string_ ->
  ?overlap_status:ipam_overlap_status ->
  ?management_state:ipam_management_state ->
  ?compliance_status:ipam_compliance_status ->
  ?ip_usage:boxed_double ->
  ?resource_tags:ipam_resource_tag_list ->
  ?resource_type:ipam_resource_type ->
  ?resource_cidr:string_ ->
  ?resource_name:string_ ->
  ?resource_id:string_ ->
  ?resource_owner_id:string_ ->
  ?resource_region:string_ ->
  ?ipam_pool_id:ipam_pool_id ->
  ?ipam_scope_id:ipam_scope_id ->
  ?ipam_id:ipam_id ->
  unit ->
  ipam_resource_cidr

val make_modify_ipam_resource_cidr_request :
  ?destination_ipam_scope_id:ipam_scope_id ->
  ?dry_run:boolean_ ->
  monitored:boolean_ ->
  current_ipam_scope_id:ipam_scope_id ->
  resource_region:string_ ->
  resource_cidr:string_ ->
  resource_id:string_ ->
  unit ->
  modify_ipam_resource_cidr_request

val make_modify_ipam_request :
  ?metered_account:ipam_metered_account ->
  ?enable_private_gua:boolean_ ->
  ?tier:ipam_tier ->
  ?remove_operating_regions:remove_ipam_operating_region_set ->
  ?add_operating_regions:add_ipam_operating_region_set ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  ipam_id:ipam_id ->
  unit ->
  modify_ipam_request

val make_ipam_prefix_list_resolver_target :
  ?tags:tag_list ->
  ?state:ipam_prefix_list_resolver_target_state ->
  ?state_message:string_ ->
  ?track_latest_version:boolean_ ->
  ?last_synced_version:boxed_long ->
  ?desired_version:boxed_long ->
  ?prefix_list_region:string_ ->
  ?prefix_list_id:prefix_list_resource_id ->
  ?owner_id:string_ ->
  ?ipam_prefix_list_resolver_id:ipam_prefix_list_resolver_id ->
  ?ipam_prefix_list_resolver_target_arn:resource_arn ->
  ?ipam_prefix_list_resolver_target_id:ipam_prefix_list_resolver_target_id ->
  unit ->
  ipam_prefix_list_resolver_target

val make_modify_ipam_prefix_list_resolver_target_request :
  ?client_token:string_ ->
  ?track_latest_version:boxed_boolean ->
  ?desired_version:boxed_long ->
  ?dry_run:boolean_ ->
  ipam_prefix_list_resolver_target_id:ipam_prefix_list_resolver_target_id ->
  unit ->
  modify_ipam_prefix_list_resolver_target_request

val make_ipam_prefix_list_resolver :
  ?last_version_creation_status_message:string_ ->
  ?last_version_creation_status:ipam_prefix_list_resolver_version_creation_status ->
  ?tags:tag_list ->
  ?state:ipam_prefix_list_resolver_state ->
  ?address_family:address_family ->
  ?description:string_ ->
  ?ipam_region:string_ ->
  ?ipam_arn:resource_arn ->
  ?ipam_prefix_list_resolver_arn:resource_arn ->
  ?ipam_prefix_list_resolver_id:ipam_prefix_list_resolver_id ->
  ?owner_id:string_ ->
  unit ->
  ipam_prefix_list_resolver

val make_ipam_prefix_list_resolver_rule_condition_request :
  ?cidr:string_ ->
  ?resource_tag:request_ipam_resource_tag ->
  ?resource_region:string_ ->
  ?resource_owner:string_ ->
  ?resource_id:string_ ->
  ?ipam_pool_id:string_ ->
  operation:ipam_prefix_list_resolver_rule_condition_operation ->
  unit ->
  ipam_prefix_list_resolver_rule_condition_request

val make_ipam_prefix_list_resolver_rule_request :
  ?conditions:ipam_prefix_list_resolver_rule_condition_request_set ->
  ?resource_type:ipam_resource_type ->
  ?ipam_scope_id:ipam_scope_id ->
  ?static_cidr:string_ ->
  rule_type:ipam_prefix_list_resolver_rule_type ->
  unit ->
  ipam_prefix_list_resolver_rule_request

val make_modify_ipam_prefix_list_resolver_request :
  ?rules:ipam_prefix_list_resolver_rule_request_set ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  ipam_prefix_list_resolver_id:ipam_prefix_list_resolver_id ->
  unit ->
  modify_ipam_prefix_list_resolver_request

val make_ipam_pool_source_resource :
  ?resource_owner:string_ ->
  ?resource_region:string_ ->
  ?resource_type:ipam_pool_source_resource_type ->
  ?resource_id:string_ ->
  unit ->
  ipam_pool_source_resource

val make_ipam_pool :
  ?source_resource:ipam_pool_source_resource ->
  ?public_ip_source:ipam_pool_public_ip_source ->
  ?aws_service:ipam_pool_aws_service ->
  ?tags:tag_list ->
  ?allocation_resource_tags:ipam_resource_tag_list ->
  ?allocation_default_netmask_length:ipam_netmask_length ->
  ?allocation_max_netmask_length:ipam_netmask_length ->
  ?allocation_min_netmask_length:ipam_netmask_length ->
  ?address_family:address_family ->
  ?publicly_advertisable:boolean_ ->
  ?auto_import:boolean_ ->
  ?description:string_ ->
  ?state_message:string_ ->
  ?state:ipam_pool_state ->
  ?pool_depth:integer ->
  ?locale:string_ ->
  ?ipam_region:string_ ->
  ?ipam_arn:resource_arn ->
  ?ipam_scope_type:ipam_scope_type ->
  ?ipam_scope_arn:resource_arn ->
  ?ipam_pool_arn:resource_arn ->
  ?source_ipam_pool_id:ipam_pool_id ->
  ?ipam_pool_id:ipam_pool_id ->
  ?owner_id:string_ ->
  unit ->
  ipam_pool

val make_modify_ipam_pool_request :
  ?remove_allocation_resource_tags:request_ipam_resource_tag_list ->
  ?add_allocation_resource_tags:request_ipam_resource_tag_list ->
  ?clear_allocation_default_netmask_length:boolean_ ->
  ?allocation_default_netmask_length:ipam_netmask_length ->
  ?allocation_max_netmask_length:ipam_netmask_length ->
  ?allocation_min_netmask_length:ipam_netmask_length ->
  ?auto_import:boolean_ ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  ipam_pool_id:ipam_pool_id ->
  unit ->
  modify_ipam_pool_request

val make_ipam_pool_allocation :
  ?tags:tag_list ->
  ?resource_owner:string_ ->
  ?resource_region:string_ ->
  ?resource_type:ipam_pool_allocation_resource_type ->
  ?resource_id:string_ ->
  ?description:string_ ->
  ?ipam_pool_allocation_id:ipam_pool_allocation_id ->
  ?cidr:string_ ->
  unit ->
  ipam_pool_allocation

val make_modify_ipam_pool_allocation_request :
  ?description:string_ ->
  ?dry_run:boolean_ ->
  ipam_pool_allocation_id:ipam_pool_allocation_id ->
  unit ->
  modify_ipam_pool_allocation_request

val make_ipam_policy_allocation_rule :
  ?source_ipam_pool_id:ipam_pool_id -> unit -> ipam_policy_allocation_rule

val make_ipam_policy_document :
  ?allocation_rules:ipam_policy_allocation_rule_list ->
  ?resource_type:ipam_policy_resource_type ->
  ?locale:string_ ->
  ?ipam_policy_id:ipam_policy_id ->
  unit ->
  ipam_policy_document

val make_ipam_policy_allocation_rule_request :
  ?source_ipam_pool_id:ipam_pool_id -> unit -> ipam_policy_allocation_rule_request

val make_modify_ipam_policy_allocation_rules_request :
  ?allocation_rules:ipam_policy_allocation_rule_list_request ->
  ?dry_run:boolean_ ->
  resource_type:ipam_policy_resource_type ->
  locale:string_ ->
  ipam_policy_id:ipam_policy_id ->
  unit ->
  modify_ipam_policy_allocation_rules_request

val make_modify_instance_placement_request :
  ?host_id:dedicated_host_id ->
  ?affinity:affinity ->
  ?tenancy:host_tenancy ->
  ?group_id:placement_group_id ->
  ?host_resource_group_arn:string_ ->
  ?partition_number:integer ->
  ?group_name:placement_group_name ->
  instance_id:instance_id ->
  unit ->
  modify_instance_placement_request

val make_modify_instance_network_performance_request :
  ?dry_run:boolean_ ->
  bandwidth_weighting:instance_bandwidth_weighting ->
  instance_id:instance_id ->
  unit ->
  modify_instance_network_performance_request

val make_modify_instance_metadata_options_request :
  ?instance_metadata_tags:instance_metadata_tags_state ->
  ?http_protocol_ipv6:instance_metadata_protocol_state ->
  ?dry_run:boolean_ ->
  ?http_endpoint:instance_metadata_endpoint_state ->
  ?http_put_response_hop_limit:integer ->
  ?http_tokens:http_tokens_state ->
  instance_id:instance_id ->
  unit ->
  modify_instance_metadata_options_request

val make_modify_instance_metadata_defaults_request :
  ?http_tokens_enforced:default_http_tokens_enforced_state ->
  ?dry_run:boolean_ ->
  ?instance_metadata_tags:default_instance_metadata_tags_state ->
  ?http_endpoint:default_instance_metadata_endpoint_state ->
  ?http_put_response_hop_limit:boxed_integer ->
  ?http_tokens:metadata_default_http_tokens_state ->
  unit ->
  modify_instance_metadata_defaults_request

val make_modify_instance_maintenance_options_request :
  ?dry_run:boolean_ ->
  ?reboot_migration:instance_reboot_migration_state ->
  ?auto_recovery:instance_auto_recovery_state ->
  instance_id:instance_id ->
  unit ->
  modify_instance_maintenance_options_request

val make_instance_event_window_time_range :
  ?end_hour:hour ->
  ?end_week_day:week_day ->
  ?start_hour:hour ->
  ?start_week_day:week_day ->
  unit ->
  instance_event_window_time_range

val make_instance_event_window_association_target :
  ?dedicated_host_ids:dedicated_host_id_list ->
  ?tags:tag_list ->
  ?instance_ids:instance_id_list ->
  unit ->
  instance_event_window_association_target

val make_instance_event_window :
  ?tags:tag_list ->
  ?state:instance_event_window_state ->
  ?association_target:instance_event_window_association_target ->
  ?cron_expression:instance_event_window_cron_expression ->
  ?name:string_ ->
  ?time_ranges:instance_event_window_time_range_list ->
  ?instance_event_window_id:instance_event_window_id ->
  unit ->
  instance_event_window

val make_instance_event_window_time_range_request :
  ?end_hour:hour ->
  ?end_week_day:week_day ->
  ?start_hour:hour ->
  ?start_week_day:week_day ->
  unit ->
  instance_event_window_time_range_request

val make_modify_instance_event_window_request :
  ?cron_expression:instance_event_window_cron_expression ->
  ?time_ranges:instance_event_window_time_range_request_set ->
  ?name:string_ ->
  ?dry_run:boolean_ ->
  instance_event_window_id:instance_event_window_id ->
  unit ->
  modify_instance_event_window_request

val make_instance_status_event :
  ?not_before_deadline:date_time ->
  ?not_before:date_time ->
  ?not_after:date_time ->
  ?description:string_ ->
  ?code:event_code ->
  ?instance_event_id:instance_event_id ->
  unit ->
  instance_status_event

val make_modify_instance_event_start_time_request :
  ?dry_run:boolean_ ->
  not_before:date_time ->
  instance_event_id:string_ ->
  instance_id:instance_id ->
  unit ->
  modify_instance_event_start_time_request

val make_instance_credit_specification_request :
  ?cpu_credits:string_ -> instance_id:instance_id -> unit -> instance_credit_specification_request

val make_modify_instance_credit_specification_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  instance_credit_specifications:instance_credit_specification_list_request ->
  unit ->
  modify_instance_credit_specification_request

val make_modify_instance_cpu_options_request :
  ?dry_run:boolean_ ->
  ?nested_virtualization:nested_virtualization_specification ->
  ?threads_per_core:integer ->
  ?core_count:integer ->
  instance_id:instance_id ->
  unit ->
  modify_instance_cpu_options_request

val make_modify_instance_connect_endpoint_request :
  ?preserve_client_ip:boolean_ ->
  ?security_group_ids:security_group_id_string_list_request ->
  ?ip_address_type:ip_address_type ->
  ?dry_run:boolean_ ->
  instance_connect_endpoint_id:instance_connect_endpoint_id ->
  unit ->
  modify_instance_connect_endpoint_request

val make_modify_instance_capacity_reservation_attributes_request :
  ?dry_run:boolean_ ->
  capacity_reservation_specification:capacity_reservation_specification ->
  instance_id:instance_id ->
  unit ->
  modify_instance_capacity_reservation_attributes_request

val make_ebs_instance_block_device_specification :
  ?delete_on_termination:boolean_ ->
  ?volume_id:volume_id ->
  unit ->
  ebs_instance_block_device_specification

val make_instance_block_device_mapping_specification :
  ?no_device:string_ ->
  ?virtual_name:string_ ->
  ?ebs:ebs_instance_block_device_specification ->
  ?device_name:string_ ->
  unit ->
  instance_block_device_mapping_specification

val make_blob_attribute_value : ?value:blob -> unit -> blob_attribute_value

val make_modify_instance_attribute_request :
  ?ena_support:attribute_boolean_value ->
  ?sriov_net_support:attribute_value ->
  ?ebs_optimized:attribute_boolean_value ->
  ?groups:group_id_string_list ->
  ?instance_initiated_shutdown_behavior:attribute_value ->
  ?user_data:blob_attribute_value ->
  ?ramdisk:attribute_value ->
  ?kernel:attribute_value ->
  ?instance_type:attribute_value ->
  ?disable_api_termination:attribute_boolean_value ->
  ?block_device_mappings:instance_block_device_mapping_specification_list ->
  ?value:modify_instance_attribute_value ->
  ?attribute:instance_attribute_name ->
  ?dry_run:boolean_ ->
  ?disable_api_stop:attribute_boolean_value ->
  ?enclave_options:enclave_options_request ->
  ?source_dest_check:attribute_boolean_value ->
  instance_id:instance_id ->
  unit ->
  modify_instance_attribute_request

val make_launch_permission :
  ?group:permission_group ->
  ?user_id:string_ ->
  ?organizational_unit_arn:string_ ->
  ?organization_arn:string_ ->
  unit ->
  launch_permission

val make_launch_permission_modifications :
  ?remove:launch_permission_list ->
  ?add:launch_permission_list ->
  unit ->
  launch_permission_modifications

val make_modify_image_attribute_request :
  ?dry_run:boolean_ ->
  ?imds_support:attribute_value ->
  ?organizational_unit_arns:organizational_unit_arn_string_list ->
  ?organization_arns:organization_arn_string_list ->
  ?value:string_ ->
  ?user_ids:user_id_string_list ->
  ?user_groups:user_group_string_list ->
  ?product_codes:product_code_string_list ->
  ?operation_type:operation_type ->
  ?launch_permission:launch_permission_modifications ->
  ?description:attribute_value ->
  ?attribute:string_ ->
  image_id:image_id ->
  unit ->
  modify_image_attribute_request

val make_modify_identity_id_format_request :
  principal_arn:string_ ->
  use_long_ids:boolean_ ->
  resource:string_ ->
  unit ->
  modify_identity_id_format_request

val make_modify_id_format_request :
  use_long_ids:boolean_ -> resource:string_ -> unit -> modify_id_format_request

val make_modify_hosts_request :
  ?auto_placement:auto_placement ->
  ?host_maintenance:host_maintenance ->
  ?instance_family:string_ ->
  ?instance_type:string_ ->
  ?host_recovery:host_recovery ->
  host_ids:request_host_id_list ->
  unit ->
  modify_hosts_request

val make_load_permission : ?group:permission_group -> ?user_id:string_ -> unit -> load_permission

val make_fpga_image_attribute :
  ?product_codes:product_code_list ->
  ?load_permissions:load_permission_list ->
  ?description:string_ ->
  ?name:string_ ->
  ?fpga_image_id:string_ ->
  unit ->
  fpga_image_attribute

val make_load_permission_request :
  ?user_id:string_ -> ?group:permission_group -> unit -> load_permission_request

val make_load_permission_modifications :
  ?remove:load_permission_list_request ->
  ?add:load_permission_list_request ->
  unit ->
  load_permission_modifications

val make_modify_fpga_image_attribute_request :
  ?name:string_ ->
  ?description:string_ ->
  ?load_permission:load_permission_modifications ->
  ?product_codes:product_code_string_list ->
  ?user_groups:user_group_string_list ->
  ?user_ids:user_id_string_list ->
  ?operation_type:operation_type ->
  ?attribute:fpga_image_attribute_name ->
  ?dry_run:boolean_ ->
  fpga_image_id:fpga_image_id ->
  unit ->
  modify_fpga_image_attribute_request

val make_fleet_launch_template_specification_request :
  ?version:string_ ->
  ?launch_template_name:launch_template_name ->
  ?launch_template_id:launch_template_id ->
  unit ->
  fleet_launch_template_specification_request

val make_fleet_ebs_block_device_request :
  ?volume_type:volume_type ->
  ?volume_size:integer ->
  ?snapshot_id:snapshot_id ->
  ?kms_key_id:kms_key_id ->
  ?throughput:integer ->
  ?iops:integer ->
  ?delete_on_termination:boolean_ ->
  ?encrypted:boolean_ ->
  unit ->
  fleet_ebs_block_device_request

val make_fleet_block_device_mapping_request :
  ?no_device:string_ ->
  ?ebs:fleet_ebs_block_device_request ->
  ?virtual_name:string_ ->
  ?device_name:string_ ->
  unit ->
  fleet_block_device_mapping_request

val make_fleet_launch_template_overrides_request :
  ?availability_zone_id:availability_zone_id ->
  ?image_id:string_ ->
  ?instance_requirements:instance_requirements_request ->
  ?block_device_mappings:fleet_block_device_mapping_request_list ->
  ?placement:placement ->
  ?priority:double ->
  ?weighted_capacity:double ->
  ?availability_zone:availability_zone_name ->
  ?subnet_id:subnet_id ->
  ?max_price:string_ ->
  ?instance_type:instance_type ->
  unit ->
  fleet_launch_template_overrides_request

val make_fleet_launch_template_config_request :
  ?overrides:fleet_launch_template_overrides_list_request ->
  ?launch_template_specification:fleet_launch_template_specification_request ->
  unit ->
  fleet_launch_template_config_request

val make_modify_fleet_request :
  ?context:string_ ->
  ?target_capacity_specification:target_capacity_specification_request ->
  ?launch_template_configs:fleet_launch_template_config_list_request ->
  ?excess_capacity_termination_policy:fleet_excess_capacity_termination_policy ->
  ?dry_run:boolean_ ->
  fleet_id:fleet_id ->
  unit ->
  modify_fleet_request

val make_modify_ebs_default_kms_key_id_request :
  ?dry_run:boolean_ -> kms_key_id:kms_key_id -> unit -> modify_ebs_default_kms_key_id_request

val make_instance_family_credit_specification :
  ?cpu_credits:string_ ->
  ?instance_family:unlimited_supported_instance_family ->
  unit ->
  instance_family_credit_specification

val make_modify_default_credit_specification_request :
  ?dry_run:boolean_ ->
  cpu_credits:string_ ->
  instance_family:unlimited_supported_instance_family ->
  unit ->
  modify_default_credit_specification_request

val make_connection_log_options :
  ?cloudwatch_log_stream:string_ ->
  ?cloudwatch_log_group:string_ ->
  ?enabled:boolean_ ->
  unit ->
  connection_log_options

val make_dns_servers_options_modify_structure :
  ?enabled:boolean_ ->
  ?custom_dns_servers:value_string_list ->
  unit ->
  dns_servers_options_modify_structure

val make_client_connect_options :
  ?lambda_function_arn:string_ -> ?enabled:boolean_ -> unit -> client_connect_options

val make_client_login_banner_options :
  ?banner_text:string_ -> ?enabled:boolean_ -> unit -> client_login_banner_options

val make_client_route_enforcement_options :
  ?enforced:boolean_ -> unit -> client_route_enforcement_options

val make_modify_client_vpn_endpoint_request :
  ?transit_gateway_configuration:transit_gateway_configuration_input_structure ->
  ?disconnect_on_session_timeout:boolean_ ->
  ?client_route_enforcement_options:client_route_enforcement_options ->
  ?client_login_banner_options:client_login_banner_options ->
  ?session_timeout_hours:integer ->
  ?client_connect_options:client_connect_options ->
  ?self_service_portal:self_service_portal ->
  ?vpc_id:vpc_id ->
  ?security_group_ids:client_vpn_security_group_id_set ->
  ?dry_run:boolean_ ->
  ?split_tunnel:boolean_ ->
  ?description:string_ ->
  ?vpn_port:integer ->
  ?dns_servers:dns_servers_options_modify_structure ->
  ?connection_log_options:connection_log_options ->
  ?server_certificate_arn:string_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  modify_client_vpn_endpoint_request

val make_modify_capacity_reservation_request :
  ?instance_match_criteria:instance_match_criteria ->
  ?additional_info:string_ ->
  ?dry_run:boolean_ ->
  ?accept:boolean_ ->
  ?end_date_type:end_date_type ->
  ?end_date:date_time ->
  ?instance_count:integer ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  modify_capacity_reservation_request

val make_modify_capacity_reservation_fleet_request :
  ?remove_end_date:boolean_ ->
  ?dry_run:boolean_ ->
  ?end_date:millisecond_date_time ->
  ?total_target_capacity:integer ->
  capacity_reservation_fleet_id:capacity_reservation_fleet_id ->
  unit ->
  modify_capacity_reservation_fleet_request

val make_modify_availability_zone_group_request :
  ?dry_run:boolean_ ->
  opt_in_status:modify_availability_zone_opt_in_status ->
  group_name:string_ ->
  unit ->
  modify_availability_zone_group_request

val make_modify_address_attribute_request :
  ?dry_run:boolean_ ->
  ?domain_name:string_ ->
  allocation_id:allocation_id ->
  unit ->
  modify_address_attribute_request

val make_account_vpc_encryption_control_exclusions :
  ?elastic_file_system:vpc_encryption_control_exclusion_state ->
  ?vpc_lattice:vpc_encryption_control_exclusion_state ->
  ?lambda:vpc_encryption_control_exclusion_state ->
  ?vpc_peering:vpc_encryption_control_exclusion_state ->
  ?virtual_private_gateway:vpc_encryption_control_exclusion_state ->
  ?nat_gateway:vpc_encryption_control_exclusion_state ->
  ?egress_only_internet_gateway:vpc_encryption_control_exclusion_state ->
  ?internet_gateway:vpc_encryption_control_exclusion_state ->
  unit ->
  account_vpc_encryption_control_exclusions

val make_account_vpc_encryption_control :
  ?last_update_timestamp:millisecond_date_time ->
  ?managed_by:managed_by ->
  ?exclusions:account_vpc_encryption_control_exclusions ->
  ?mode:account_vpc_encryption_control_mode ->
  ?state:account_vpc_encryption_control_state ->
  unit ->
  account_vpc_encryption_control

val make_modify_account_vpc_encryption_control_request :
  ?elastic_file_system:vpc_encryption_control_exclusion_state_input ->
  ?vpc_lattice:vpc_encryption_control_exclusion_state_input ->
  ?lambda:vpc_encryption_control_exclusion_state_input ->
  ?vpc_peering:vpc_encryption_control_exclusion_state_input ->
  ?virtual_private_gateway:vpc_encryption_control_exclusion_state_input ->
  ?nat_gateway:vpc_encryption_control_exclusion_state_input ->
  ?egress_only_internet_gateway:vpc_encryption_control_exclusion_state_input ->
  ?internet_gateway:vpc_encryption_control_exclusion_state_input ->
  ?mode:account_vpc_encryption_control_mode ->
  ?dry_run:boolean_ ->
  unit ->
  modify_account_vpc_encryption_control_request

val make_metric_value : ?value:double -> ?metric:metric -> unit -> metric_value

val make_metric_point :
  ?status:string_ ->
  ?value:float_ ->
  ?end_date:millisecond_date_time ->
  ?start_date:millisecond_date_time ->
  unit ->
  metric_point

val make_capacity_manager_tag_dimension :
  ?value:string_ -> ?key:string_ -> unit -> capacity_manager_tag_dimension

val make_capacity_manager_dimension :
  ?tags:capacity_manager_tag_dimension_set ->
  ?reservation_unused_financial_owner:string_ ->
  ?reservation_instance_match_criteria:string_ ->
  ?reservation_state:reservation_state ->
  ?tenancy:capacity_tenancy ->
  ?reservation_end_date_type:reservation_end_date_type ->
  ?reservation_end_timestamp:millisecond_date_time ->
  ?reservation_start_timestamp:millisecond_date_time ->
  ?reservation_create_timestamp:millisecond_date_time ->
  ?reservation_type:reservation_type ->
  ?reservation_id:string_ ->
  ?reservation_arn:string_ ->
  ?instance_platform:string_ ->
  ?instance_type:string_ ->
  ?instance_family:string_ ->
  ?account_name:string_ ->
  ?account_id:string_ ->
  ?availability_zone_id:string_ ->
  ?resource_region:string_ ->
  unit ->
  capacity_manager_dimension

val make_memory_info : ?size_in_mi_b:memory_size -> unit -> memory_info

val make_media_device_memory_info :
  ?size_in_mi_b:media_device_memory_size -> unit -> media_device_memory_info

val make_media_device_info :
  ?memory_info:media_device_memory_info ->
  ?manufacturer:media_device_manufacturer_name ->
  ?name:media_device_name ->
  ?count:media_device_count ->
  unit ->
  media_device_info

val make_media_accelerator_info :
  ?total_media_memory_in_mi_b:total_media_memory ->
  ?accelerators:media_device_info_list ->
  unit ->
  media_accelerator_info

val make_maintenance_details :
  ?last_maintenance_applied:millisecond_date_time ->
  ?maintenance_auto_applied_after:millisecond_date_time ->
  ?pending_maintenance:string_ ->
  unit ->
  maintenance_details

val make_mac_system_integrity_protection_configuration_request :
  ?nvram_protections:mac_system_integrity_protection_setting_status ->
  ?kext_signing:mac_system_integrity_protection_setting_status ->
  ?filesystem_protections:mac_system_integrity_protection_setting_status ->
  ?d_trace_restrictions:mac_system_integrity_protection_setting_status ->
  ?debugging_restrictions:mac_system_integrity_protection_setting_status ->
  ?base_system:mac_system_integrity_protection_setting_status ->
  ?apple_internal:mac_system_integrity_protection_setting_status ->
  unit ->
  mac_system_integrity_protection_configuration_request

val make_mac_system_integrity_protection_configuration :
  ?status:mac_system_integrity_protection_setting_status ->
  ?nvram_protections:mac_system_integrity_protection_setting_status ->
  ?kext_signing:mac_system_integrity_protection_setting_status ->
  ?filesystem_protections:mac_system_integrity_protection_setting_status ->
  ?d_trace_restrictions:mac_system_integrity_protection_setting_status ->
  ?debugging_restrictions:mac_system_integrity_protection_setting_status ->
  ?base_system:mac_system_integrity_protection_setting_status ->
  ?apple_internal:mac_system_integrity_protection_setting_status ->
  unit ->
  mac_system_integrity_protection_configuration

val make_mac_modification_task :
  ?task_type:mac_modification_task_type ->
  ?task_state:mac_modification_task_state ->
  ?tags:tag_list ->
  ?start_time:millisecond_date_time ->
  ?mac_system_integrity_protection_config:mac_system_integrity_protection_configuration ->
  ?mac_modification_task_id:mac_modification_task_id ->
  ?instance_id:instance_id ->
  unit ->
  mac_modification_task

val make_mac_host :
  ?mac_os_latest_supported_versions:mac_os_version_string_list ->
  ?host_id:dedicated_host_id ->
  unit ->
  mac_host

val make_locked_snapshots_info :
  ?lock_expires_on:millisecond_date_time ->
  ?lock_duration_start_time:millisecond_date_time ->
  ?lock_created_on:millisecond_date_time ->
  ?cool_off_period_expires_on:millisecond_date_time ->
  ?cool_off_period:cool_off_period_response_hours ->
  ?lock_duration:retention_period_response_days ->
  ?lock_state:lock_state ->
  ?snapshot_id:string_ ->
  ?owner_id:string_ ->
  unit ->
  locked_snapshots_info

val make_lock_snapshot_request :
  ?expiration_date:millisecond_date_time ->
  ?lock_duration:retention_period_request_days ->
  ?cool_off_period:cool_off_period_request_hours ->
  ?dry_run:boolean_ ->
  lock_mode:lock_mode ->
  snapshot_id:snapshot_id ->
  unit ->
  lock_snapshot_request

val make_local_gateway_virtual_interface :
  ?configuration_state:local_gateway_virtual_interface_configuration_state ->
  ?tags:tag_list ->
  ?owner_id:string_ ->
  ?peer_bgp_asn_extended:long ->
  ?peer_bgp_asn:integer ->
  ?local_bgp_asn:integer ->
  ?peer_address:string_ ->
  ?local_address:string_ ->
  ?vlan:integer ->
  ?outpost_lag_id:string_ ->
  ?local_gateway_virtual_interface_arn:resource_arn ->
  ?local_gateway_virtual_interface_group_id:local_gateway_virtual_interface_group_id ->
  ?local_gateway_id:string_ ->
  ?local_gateway_virtual_interface_id:local_gateway_virtual_interface_id ->
  unit ->
  local_gateway_virtual_interface

val make_local_gateway_virtual_interface_group :
  ?configuration_state:local_gateway_virtual_interface_group_configuration_state ->
  ?tags:tag_list ->
  ?local_gateway_virtual_interface_group_arn:resource_arn ->
  ?local_bgp_asn_extended:long ->
  ?local_bgp_asn:integer ->
  ?owner_id:string_ ->
  ?local_gateway_id:string_ ->
  ?local_gateway_virtual_interface_ids:local_gateway_virtual_interface_id_set ->
  ?local_gateway_virtual_interface_group_id:local_gateway_virtual_interface_group_id ->
  unit ->
  local_gateway_virtual_interface_group

val make_local_gateway :
  ?tags:tag_list ->
  ?state:string_ ->
  ?owner_id:string_ ->
  ?outpost_arn:string_ ->
  ?local_gateway_id:local_gateway_id ->
  unit ->
  local_gateway

val make_local_gateway_route_table_vpc_association :
  ?tags:tag_list ->
  ?state:string_ ->
  ?owner_id:string_ ->
  ?vpc_id:string_ ->
  ?local_gateway_id:string_ ->
  ?local_gateway_route_table_arn:resource_arn ->
  ?local_gateway_route_table_id:string_ ->
  ?local_gateway_route_table_vpc_association_id:local_gateway_route_table_vpc_association_id ->
  unit ->
  local_gateway_route_table_vpc_association

val make_local_gateway_route_table_virtual_interface_group_association :
  ?tags:tag_list ->
  ?state:string_ ->
  ?owner_id:string_ ->
  ?local_gateway_route_table_arn:resource_arn ->
  ?local_gateway_route_table_id:local_gateway_id ->
  ?local_gateway_id:string_ ->
  ?local_gateway_virtual_interface_group_id:local_gateway_virtual_interface_group_id ->
  ?local_gateway_route_table_virtual_interface_group_association_id:
    local_gateway_route_table_virtual_interface_group_association_id ->
  unit ->
  local_gateway_route_table_virtual_interface_group_association

val make_local_gateway_route_table :
  ?state_reason:state_reason ->
  ?mode:local_gateway_route_table_mode ->
  ?tags:tag_list ->
  ?state:string_ ->
  ?owner_id:string_ ->
  ?outpost_arn:string_ ->
  ?local_gateway_id:local_gateway_id ->
  ?local_gateway_route_table_arn:resource_arn ->
  ?local_gateway_route_table_id:string_ ->
  unit ->
  local_gateway_route_table

val make_list_volumes_in_recycle_bin_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?dry_run:boolean_ ->
  ?volume_ids:volume_id_string_list ->
  unit ->
  list_volumes_in_recycle_bin_request

val make_list_snapshots_in_recycle_bin_request :
  ?dry_run:boolean_ ->
  ?snapshot_ids:snapshot_id_string_list ->
  ?next_token:string_ ->
  ?max_results:list_snapshots_in_recycle_bin_max_results ->
  unit ->
  list_snapshots_in_recycle_bin_request

val make_image_recycle_bin_info :
  ?recycle_bin_exit_time:millisecond_date_time ->
  ?recycle_bin_enter_time:millisecond_date_time ->
  ?description:string_ ->
  ?name:string_ ->
  ?image_id:string_ ->
  unit ->
  image_recycle_bin_info

val make_list_images_in_recycle_bin_request :
  ?dry_run:boolean_ ->
  ?max_results:list_images_in_recycle_bin_max_results ->
  ?next_token:string_ ->
  ?image_ids:image_id_string_list ->
  unit ->
  list_images_in_recycle_bin_request

val make_launch_template_version :
  ?operator:operator_response ->
  ?launch_template_data:response_launch_template_data ->
  ?default_version:boolean_ ->
  ?created_by:string_ ->
  ?create_time:date_time ->
  ?version_description:version_description ->
  ?version_number:long ->
  ?launch_template_name:launch_template_name ->
  ?launch_template_id:string_ ->
  unit ->
  launch_template_version

val make_ebs_block_device_response :
  ?volume_type:volume_type ->
  ?volume_size:integer ->
  ?snapshot_id:snapshot_id ->
  ?kms_key_id:kms_key_id ->
  ?throughput:integer ->
  ?iops:integer ->
  ?delete_on_termination:boolean_ ->
  ?encrypted:boolean_ ->
  unit ->
  ebs_block_device_response

val make_block_device_mapping_response :
  ?no_device:string_ ->
  ?ebs:ebs_block_device_response ->
  ?virtual_name:string_ ->
  ?device_name:string_ ->
  unit ->
  block_device_mapping_response

val make_fleet_launch_template_overrides :
  ?availability_zone_id:availability_zone_id ->
  ?block_device_mappings:block_device_mapping_response_list ->
  ?image_id:image_id ->
  ?instance_requirements:instance_requirements ->
  ?placement:placement_response ->
  ?priority:double ->
  ?weighted_capacity:double ->
  ?availability_zone:availability_zone_name ->
  ?subnet_id:string_ ->
  ?max_price:string_ ->
  ?instance_type:instance_type ->
  unit ->
  fleet_launch_template_overrides

val make_launch_template_and_overrides_response :
  ?overrides:fleet_launch_template_overrides ->
  ?launch_template_specification:fleet_launch_template_specification ->
  unit ->
  launch_template_and_overrides_response

val make_key_pair_info :
  ?key_fingerprint:string_ ->
  ?key_name:string_ ->
  ?create_time:millisecond_date_time ->
  ?public_key:string_ ->
  ?tags:tag_list ->
  ?key_type:key_type ->
  ?key_pair_id:string_ ->
  unit ->
  key_pair_info

val make_key_pair :
  ?key_material:sensitive_user_data ->
  ?key_fingerprint:string_ ->
  ?key_name:string_ ->
  ?tags:tag_list ->
  ?key_pair_id:string_ ->
  unit ->
  key_pair

val make_ipv6_pool :
  ?tags:tag_list ->
  ?pool_cidr_blocks:pool_cidr_blocks_set ->
  ?description:string_ ->
  ?pool_id:string_ ->
  unit ->
  ipv6_pool

val make_ipv6_cidr_association :
  ?associated_resource:string_ -> ?ipv6_cidr:string_ -> unit -> ipv6_cidr_association

val make_ipam_resource_discovery_association :
  ?tags:tag_list ->
  ?state:ipam_resource_discovery_association_state ->
  ?resource_discovery_status:ipam_associated_resource_discovery_status ->
  ?is_default:boolean_ ->
  ?ipam_region:string_ ->
  ?ipam_arn:resource_arn ->
  ?ipam_id:ipam_id ->
  ?ipam_resource_discovery_id:ipam_resource_discovery_id ->
  ?ipam_resource_discovery_association_arn:string_ ->
  ?ipam_resource_discovery_association_id:ipam_resource_discovery_association_id ->
  ?owner_id:string_ ->
  unit ->
  ipam_resource_discovery_association

val make_ipam_public_address_tag : ?value:string_ -> ?key:string_ -> unit -> ipam_public_address_tag

val make_ipam_public_address_tags :
  ?eip_tags:ipam_public_address_tag_list -> unit -> ipam_public_address_tags

val make_ipam_public_address_security_group :
  ?group_id:string_ -> ?group_name:string_ -> unit -> ipam_public_address_security_group

val make_ipam_prefix_list_resolver_version :
  ?version:long -> unit -> ipam_prefix_list_resolver_version

val make_ipam_prefix_list_resolver_version_entry :
  ?cidr:string_ -> unit -> ipam_prefix_list_resolver_version_entry

val make_ipam_prefix_list_resolver_rule_condition :
  ?cidr:string_ ->
  ?resource_tag:ipam_resource_tag ->
  ?resource_region:string_ ->
  ?resource_owner:string_ ->
  ?resource_id:string_ ->
  ?ipam_pool_id:string_ ->
  ?operation:ipam_prefix_list_resolver_rule_condition_operation ->
  unit ->
  ipam_prefix_list_resolver_rule_condition

val make_ipam_prefix_list_resolver_rule :
  ?conditions:ipam_prefix_list_resolver_rule_condition_set ->
  ?resource_type:ipam_resource_type ->
  ?ipam_scope_id:ipam_scope_id ->
  ?static_cidr:string_ ->
  ?rule_type:ipam_prefix_list_resolver_rule_type ->
  unit ->
  ipam_prefix_list_resolver_rule

val make_ipam_pool_source_resource_request :
  ?resource_owner:string_ ->
  ?resource_region:string_ ->
  ?resource_type:ipam_pool_source_resource_type ->
  ?resource_id:string_ ->
  unit ->
  ipam_pool_source_resource_request

val make_ipam_policy :
  ?ipam_id:ipam_id ->
  ?tags:tag_list ->
  ?state_message:string_ ->
  ?state:ipam_policy_state ->
  ?ipam_policy_region:string_ ->
  ?ipam_policy_arn:resource_arn ->
  ?ipam_policy_id:ipam_policy_id ->
  ?owner_id:string_ ->
  unit ->
  ipam_policy

val make_ipam_policy_organization_target :
  ?organization_target_id:string_ -> unit -> ipam_policy_organization_target

val make_ipam_external_resource_verification_token :
  ?state:ipam_external_resource_verification_token_state ->
  ?tags:tag_list ->
  ?status:token_state ->
  ?not_after:millisecond_date_time ->
  ?token_name:string_ ->
  ?token_value:string_ ->
  ?ipam_region:string_ ->
  ?ipam_arn:resource_arn ->
  ?ipam_id:ipam_id ->
  ?ipam_external_resource_verification_token_arn:resource_arn ->
  ?ipam_external_resource_verification_token_id:ipam_external_resource_verification_token_id ->
  unit ->
  ipam_external_resource_verification_token

val make_ipam_discovery_failure_reason :
  ?message:string_ -> ?code:ipam_discovery_failure_code -> unit -> ipam_discovery_failure_reason

val make_ipam_discovered_resource_cidr :
  ?availability_zone_id:string_ ->
  ?sample_time:millisecond_date_time ->
  ?network_interface_attachment_status:ipam_network_interface_attachment_status ->
  ?subnet_id:string_ ->
  ?vpc_id:string_ ->
  ?ip_usage:boxed_double ->
  ?resource_tags:ipam_resource_tag_list ->
  ?resource_type:ipam_resource_type ->
  ?ip_source:ipam_resource_cidr_ip_source ->
  ?resource_cidr:string_ ->
  ?resource_owner_id:string_ ->
  ?resource_id:string_ ->
  ?resource_region:string_ ->
  ?ipam_resource_discovery_id:ipam_resource_discovery_id ->
  unit ->
  ipam_discovered_resource_cidr

val make_ipam_discovered_public_address :
  ?sample_time:millisecond_date_time ->
  ?security_groups:ipam_public_address_security_group_list ->
  ?network_border_group:string_ ->
  ?tags:ipam_public_address_tags ->
  ?instance_id:string_ ->
  ?network_interface_description:string_ ->
  ?network_interface_id:string_ ->
  ?public_ipv4_pool_id:string_ ->
  ?subnet_id:string_ ->
  ?vpc_id:string_ ->
  ?service_resource:string_ ->
  ?service:ipam_public_address_aws_service ->
  ?address_type:ipam_public_address_type ->
  ?association_status:ipam_public_address_association_status ->
  ?address_allocation_id:string_ ->
  ?address_owner_id:string_ ->
  ?address:string_ ->
  ?address_region:string_ ->
  ?ipam_resource_discovery_id:ipam_resource_discovery_id ->
  unit ->
  ipam_discovered_public_address

val make_ipam_discovered_account :
  ?organizational_unit_id:string_ ->
  ?last_successful_discovery_time:millisecond_date_time ->
  ?last_attempted_discovery_time:millisecond_date_time ->
  ?failure_reason:ipam_discovery_failure_reason ->
  ?discovery_region:string_ ->
  ?account_id:string_ ->
  unit ->
  ipam_discovered_account

val make_ipam_address_history_record :
  ?sampled_end_time:millisecond_date_time ->
  ?sampled_start_time:millisecond_date_time ->
  ?vpc_id:string_ ->
  ?resource_overlap_status:ipam_overlap_status ->
  ?resource_compliance_status:ipam_compliance_status ->
  ?resource_name:string_ ->
  ?resource_cidr:string_ ->
  ?resource_id:string_ ->
  ?resource_type:ipam_address_history_resource_type ->
  ?resource_region:string_ ->
  ?resource_owner_id:string_ ->
  unit ->
  ipam_address_history_record

val make_internet_gateway_attachment :
  ?vpc_id:string_ -> ?state:attachment_status -> unit -> internet_gateway_attachment

val make_internet_gateway :
  ?tags:tag_list ->
  ?owner_id:string_ ->
  ?internet_gateway_id:string_ ->
  ?attachments:internet_gateway_attachment_list ->
  unit ->
  internet_gateway

val make_athena_integration :
  ?partition_end_date:millisecond_date_time ->
  ?partition_start_date:millisecond_date_time ->
  partition_load_frequency:partition_load_frequency ->
  integration_result_s3_destination_arn:string_ ->
  unit ->
  athena_integration

val make_integrate_services :
  ?athena_integrations:athena_integrations_set -> unit -> integrate_services

val make_instance_usage :
  ?used_instance_count:integer -> ?account_id:string_ -> unit -> instance_usage

val make_instance_type_offering :
  ?location:location ->
  ?location_type:location_type ->
  ?instance_type:instance_type ->
  unit ->
  instance_type_offering

val make_disk_info :
  ?type_:disk_type -> ?count:disk_count -> ?size_in_g_b:disk_size -> unit -> disk_info

val make_instance_storage_info :
  ?encryption_support:instance_storage_encryption_support ->
  ?nvme_support:ephemeral_nvme_support ->
  ?disks:disk_info_list ->
  ?total_size_in_g_b:disk_size ->
  unit ->
  instance_storage_info

val make_ebs_optimized_info :
  ?maximum_iops:maximum_iops ->
  ?maximum_throughput_in_m_bps:maximum_throughput_in_m_bps ->
  ?maximum_bandwidth_in_mbps:maximum_bandwidth_in_mbps ->
  ?baseline_iops:baseline_iops ->
  ?baseline_throughput_in_m_bps:baseline_throughput_in_m_bps ->
  ?baseline_bandwidth_in_mbps:baseline_bandwidth_in_mbps ->
  unit ->
  ebs_optimized_info

val make_ebs_card_info :
  ?maximum_iops:maximum_iops ->
  ?maximum_throughput_in_m_bps:maximum_throughput_in_m_bps ->
  ?maximum_bandwidth_in_mbps:maximum_bandwidth_in_mbps ->
  ?baseline_iops:baseline_iops ->
  ?baseline_throughput_in_m_bps:baseline_throughput_in_m_bps ->
  ?baseline_bandwidth_in_mbps:baseline_bandwidth_in_mbps ->
  ?ebs_card_index:ebs_card_index ->
  unit ->
  ebs_card_info

val make_ebs_info :
  ?ebs_cards:ebs_card_info_list ->
  ?maximum_ebs_cards:maximum_ebs_cards ->
  ?attachment_limit_type:attachment_limit_type ->
  ?maximum_ebs_attachments:maximum_ebs_attachments ->
  ?nvme_support:ebs_nvme_support ->
  ?ebs_optimized_info:ebs_optimized_info ->
  ?encryption_support:ebs_encryption_support ->
  ?ebs_optimized_support:ebs_optimized_support ->
  unit ->
  ebs_info

val make_gpu_device_memory_info :
  ?size_in_mi_b:gpu_device_memory_size -> unit -> gpu_device_memory_info

val make_gpu_device_info :
  ?memory_info:gpu_device_memory_info ->
  ?workloads:workloads_list ->
  ?gpu_partition_size:gpu_partition_size ->
  ?logical_gpu_count:logical_gpu_count ->
  ?count:gpu_device_count ->
  ?manufacturer:gpu_device_manufacturer_name ->
  ?name:gpu_device_name ->
  unit ->
  gpu_device_info

val make_gpu_info :
  ?total_gpu_memory_in_mi_b:total_gpu_memory -> ?gpus:gpu_device_info_list -> unit -> gpu_info

val make_fpga_device_memory_info :
  ?size_in_mi_b:fpga_device_memory_size -> unit -> fpga_device_memory_info

val make_fpga_device_info :
  ?memory_info:fpga_device_memory_info ->
  ?count:fpga_device_count ->
  ?manufacturer:fpga_device_manufacturer_name ->
  ?name:fpga_device_name ->
  unit ->
  fpga_device_info

val make_fpga_info :
  ?total_fpga_memory_in_mi_b:total_fpga_memory -> ?fpgas:fpga_device_info_list -> unit -> fpga_info

val make_inference_device_memory_info :
  ?size_in_mi_b:inference_device_memory_size -> unit -> inference_device_memory_info

val make_inference_device_info :
  ?memory_info:inference_device_memory_info ->
  ?manufacturer:inference_device_manufacturer_name ->
  ?name:inference_device_name ->
  ?count:inference_device_count ->
  unit ->
  inference_device_info

val make_inference_accelerator_info :
  ?total_inference_memory_in_mi_b:total_inference_memory ->
  ?accelerators:inference_device_info_list ->
  unit ->
  inference_accelerator_info

val make_instance_type_info :
  ?supported_in_region:supported_in_region ->
  ?reboot_migration_support:reboot_migration_support ->
  ?phc_support:phc_support ->
  ?neuron_info:neuron_info ->
  ?media_accelerator_info:media_accelerator_info ->
  ?nitro_tpm_info:nitro_tpm_info ->
  ?nitro_tpm_support:nitro_tpm_support ->
  ?nitro_enclaves_support:nitro_enclaves_support ->
  ?supported_boot_modes:boot_mode_type_list ->
  ?auto_recovery_supported:auto_recovery_flag ->
  ?dedicated_hosts_supported:dedicated_host_flag ->
  ?burstable_performance_supported:burstable_performance_flag ->
  ?hibernation_supported:hibernation_flag ->
  ?inference_accelerator_info:inference_accelerator_info ->
  ?placement_group_info:placement_group_info ->
  ?fpga_info:fpga_info ->
  ?gpu_info:gpu_info ->
  ?network_info:network_info ->
  ?ebs_info:ebs_info ->
  ?instance_storage_info:instance_storage_info ->
  ?instance_storage_supported:instance_storage_flag ->
  ?memory_info:memory_info ->
  ?v_cpu_info:v_cpu_info ->
  ?processor_info:processor_info ->
  ?hypervisor:instance_type_hypervisor ->
  ?bare_metal:bare_metal_flag ->
  ?supported_virtualization_types:virtualization_type_list ->
  ?supported_root_device_types:root_device_type_list ->
  ?supported_usage_classes:usage_class_type_list ->
  ?free_tier_eligible:free_tier_eligible_flag ->
  ?current_generation:current_generation_flag ->
  ?instance_type:instance_type ->
  unit ->
  instance_type_info

val make_instance_type_info_from_instance_requirements :
  ?instance_type:string_ -> unit -> instance_type_info_from_instance_requirements

val make_instance_topology :
  ?capacity_block_id:string_ ->
  ?zone_id:string_ ->
  ?availability_zone:string_ ->
  ?network_nodes:network_nodes_list ->
  ?group_name:string_ ->
  ?instance_type:string_ ->
  ?instance_id:string_ ->
  unit ->
  instance_topology

val make_instance_status_details :
  ?status:status_type ->
  ?name:status_name ->
  ?impaired_since:date_time ->
  unit ->
  instance_status_details

val make_instance_status_summary :
  ?status:summary_status -> ?details:instance_status_details_list -> unit -> instance_status_summary

val make_ebs_status_details :
  ?status:status_type ->
  ?name:status_name ->
  ?impaired_since:millisecond_date_time ->
  unit ->
  ebs_status_details

val make_ebs_status_summary :
  ?status:summary_status -> ?details:ebs_status_details_list -> unit -> ebs_status_summary

val make_instance_status :
  ?attached_ebs_status:ebs_status_summary ->
  ?system_status:instance_status_summary ->
  ?instance_status:instance_status_summary ->
  ?instance_state:instance_state ->
  ?instance_id:string_ ->
  ?events:instance_status_event_list ->
  ?operator:operator_response ->
  ?outpost_arn:string_ ->
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:string_ ->
  unit ->
  instance_status

val make_instance_specification :
  ?exclude_data_volume_ids:volume_id_string_list ->
  ?exclude_boot_volume:boolean_ ->
  instance_id:instance_id_with_volume_resolver ->
  unit ->
  instance_specification

val make_instance_requirements_with_metadata_request :
  ?instance_requirements:instance_requirements_request ->
  ?virtualization_types:virtualization_type_set ->
  ?architecture_types:architecture_type_set ->
  unit ->
  instance_requirements_with_metadata_request

val make_instance_metadata_defaults_response :
  ?http_tokens_enforced:http_tokens_enforced_state ->
  ?managed_exception_message:string_ ->
  ?managed_by:managed_by ->
  ?instance_metadata_tags:instance_metadata_tags_state ->
  ?http_endpoint:instance_metadata_endpoint_state ->
  ?http_put_response_hop_limit:boxed_integer ->
  ?http_tokens:http_tokens_state ->
  unit ->
  instance_metadata_defaults_response

val make_image_watermark :
  ?watermark_creation_time:millisecond_date_time ->
  ?source_image_creation_time:millisecond_date_time ->
  ?source_image_id:string_ ->
  ?source_image_region:string_ ->
  ?watermark_key:string_ ->
  unit ->
  image_watermark

val make_image_metadata :
  ?image_watermarks:image_watermark_list ->
  ?is_public:boolean_ ->
  ?image_allowed:boolean_ ->
  ?deprecation_time:string_ ->
  ?creation_date:string_ ->
  ?image_owner_alias:string_ ->
  ?state:image_state ->
  ?owner_id:string_ ->
  ?name:string_ ->
  ?image_id:image_id ->
  unit ->
  image_metadata

val make_instance_image_metadata :
  ?operator:operator_response ->
  ?image_metadata:image_metadata ->
  ?tags:tag_list ->
  ?owner_id:string_ ->
  ?state:instance_state ->
  ?zone_id:string_ ->
  ?availability_zone:string_ ->
  ?launch_time:millisecond_date_time ->
  ?instance_type:instance_type ->
  ?instance_id:instance_id ->
  unit ->
  instance_image_metadata

val make_instance_export_details :
  ?target_environment:export_environment -> ?instance_id:string_ -> unit -> instance_export_details

val make_instance_event_window_state_change :
  ?state:instance_event_window_state ->
  ?instance_event_window_id:instance_event_window_id ->
  unit ->
  instance_event_window_state_change

val make_instance_event_window_disassociation_request :
  ?dedicated_host_ids:dedicated_host_id_list ->
  ?instance_tags:tag_list ->
  ?instance_ids:instance_id_list ->
  unit ->
  instance_event_window_disassociation_request

val make_instance_event_window_association_request :
  ?dedicated_host_ids:dedicated_host_id_list ->
  ?instance_tags:tag_list ->
  ?instance_ids:instance_id_list ->
  unit ->
  instance_event_window_association_request

val make_instance_credit_specification :
  ?cpu_credits:string_ -> ?instance_id:string_ -> unit -> instance_credit_specification

val make_instance_connect_endpoint_dns_names :
  ?fips_dns_name:string_ -> ?dns_name:string_ -> unit -> instance_connect_endpoint_dns_names

val make_instance_connect_endpoint_public_dns_names :
  ?dualstack:instance_connect_endpoint_dns_names ->
  ?ipv4:instance_connect_endpoint_dns_names ->
  unit ->
  instance_connect_endpoint_public_dns_names

val make_ec2_instance_connect_endpoint :
  ?availability_zone_id:availability_zone_id ->
  ?public_dns_names:instance_connect_endpoint_public_dns_names ->
  ?ip_address_type:ip_address_type ->
  ?tags:tag_list ->
  ?security_group_ids:security_group_id_set ->
  ?preserve_client_ip:boolean_ ->
  ?subnet_id:subnet_id ->
  ?created_at:millisecond_date_time ->
  ?availability_zone:string_ ->
  ?vpc_id:vpc_id ->
  ?network_interface_ids:network_interface_id_set ->
  ?fips_dns_name:string_ ->
  ?dns_name:string_ ->
  ?state_message:string_ ->
  ?state:ec2_instance_connect_endpoint_state ->
  ?instance_connect_endpoint_arn:resource_arn ->
  ?instance_connect_endpoint_id:instance_connect_endpoint_id ->
  ?owner_id:string_ ->
  unit ->
  ec2_instance_connect_endpoint

val make_instance_capacity :
  ?total_capacity:integer ->
  ?instance_type:string_ ->
  ?available_capacity:integer ->
  unit ->
  instance_capacity

val make_instance_attribute :
  ?groups:group_identifier_list ->
  ?disable_api_stop:attribute_boolean_value ->
  ?user_data:attribute_value ->
  ?sriov_net_support:attribute_value ->
  ?source_dest_check:attribute_boolean_value ->
  ?root_device_name:attribute_value ->
  ?ramdisk_id:attribute_value ->
  ?product_codes:product_code_list ->
  ?kernel_id:attribute_value ->
  ?instance_type:attribute_value ->
  ?instance_initiated_shutdown_behavior:attribute_value ->
  ?instance_id:string_ ->
  ?ebs_optimized:attribute_boolean_value ->
  ?enclave_options:enclave_options ->
  ?ena_support:attribute_boolean_value ->
  ?disable_api_termination:attribute_boolean_value ->
  ?block_device_mappings:instance_block_device_mapping_list ->
  unit ->
  instance_attribute

val make_disk_image_description :
  ?size:long ->
  ?import_manifest_url:import_manifest_url ->
  ?format:disk_image_format ->
  ?checksum:string_ ->
  unit ->
  disk_image_description

val make_disk_image_volume_description :
  ?size:long -> ?id:string_ -> unit -> disk_image_volume_description

val make_import_volume_task_details :
  ?volume:disk_image_volume_description ->
  ?image:disk_image_description ->
  ?description:string_ ->
  ?bytes_converted:long ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  unit ->
  import_volume_task_details

val make_import_instance_volume_detail_item :
  ?volume:disk_image_volume_description ->
  ?status_message:string_ ->
  ?status:string_ ->
  ?image:disk_image_description ->
  ?description:string_ ->
  ?bytes_converted:long ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  unit ->
  import_instance_volume_detail_item

val make_import_instance_task_details :
  ?volumes:import_instance_volume_detail_set ->
  ?platform:platform_values ->
  ?instance_id:string_ ->
  ?description:string_ ->
  unit ->
  import_instance_task_details

val make_conversion_task :
  ?tags:tag_list ->
  ?status_message:string_ ->
  ?state:conversion_task_state ->
  ?import_volume:import_volume_task_details ->
  ?import_instance:import_instance_task_details ->
  ?expiration_time:string_ ->
  ?conversion_task_id:string_ ->
  unit ->
  conversion_task

val make_disk_image_detail :
  import_manifest_url:import_manifest_url ->
  bytes:long ->
  format:disk_image_format ->
  unit ->
  disk_image_detail

val make_import_volume_request :
  ?description:string_ ->
  ?availability_zone:string_ ->
  ?dry_run:boolean_ ->
  ?availability_zone_id:availability_zone_id ->
  volume:volume_detail ->
  image:disk_image_detail ->
  unit ->
  import_volume_request

val make_import_snapshot_task :
  ?tags:tag_list ->
  ?snapshot_task_detail:snapshot_task_detail ->
  ?import_task_id:string_ ->
  ?description:string_ ->
  unit ->
  import_snapshot_task

val make_client_data :
  ?upload_start:date_time ->
  ?upload_size:double ->
  ?upload_end:date_time ->
  ?comment:string_ ->
  unit ->
  client_data

val make_import_snapshot_request :
  ?tag_specifications:tag_specification_list ->
  ?role_name:string_ ->
  ?kms_key_id:kms_key_id ->
  ?encrypted:boolean_ ->
  ?dry_run:boolean_ ->
  ?disk_container:snapshot_disk_container ->
  ?description:string_ ->
  ?client_token:string_ ->
  ?client_data:client_data ->
  unit ->
  import_snapshot_request

val make_import_key_pair_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  public_key_material:blob ->
  key_name:string_ ->
  unit ->
  import_key_pair_request

val make_import_instance_launch_specification :
  ?private_ip_address:string_ ->
  ?instance_initiated_shutdown_behavior:shutdown_behavior ->
  ?subnet_id:subnet_id ->
  ?monitoring:boolean_ ->
  ?placement:placement ->
  ?instance_type:instance_type ->
  ?user_data:user_data ->
  ?additional_info:string_ ->
  ?group_ids:security_group_id_string_list ->
  ?group_names:security_group_string_list ->
  ?architecture:architecture_values ->
  unit ->
  import_instance_launch_specification

val make_disk_image :
  ?volume:volume_detail -> ?image:disk_image_detail -> ?description:string_ -> unit -> disk_image

val make_import_instance_request :
  ?disk_images:disk_image_list ->
  ?launch_specification:import_instance_launch_specification ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  platform:platform_values ->
  unit ->
  import_instance_request

val make_import_image_license_configuration_response :
  ?license_configuration_arn:string_ -> unit -> import_image_license_configuration_response

val make_import_image_task :
  ?boot_mode:boot_mode_values ->
  ?usage_operation:string_ ->
  ?license_specifications:import_image_license_specification_list_response ->
  ?tags:tag_list ->
  ?status_message:string_ ->
  ?status:string_ ->
  ?snapshot_details:snapshot_detail_list ->
  ?progress:string_ ->
  ?platform:string_ ->
  ?license_type:string_ ->
  ?kms_key_id:string_ ->
  ?import_task_id:string_ ->
  ?image_id:string_ ->
  ?hypervisor:string_ ->
  ?encrypted:boolean_ ->
  ?description:string_ ->
  ?architecture:string_ ->
  unit ->
  import_image_task

val make_image_disk_container :
  ?user_bucket:user_bucket ->
  ?url:sensitive_url ->
  ?snapshot_id:snapshot_id ->
  ?format:string_ ->
  ?device_name:string_ ->
  ?description:string_ ->
  unit ->
  image_disk_container

val make_import_image_license_configuration_request :
  ?license_configuration_arn:string_ -> unit -> import_image_license_configuration_request

val make_import_image_request :
  ?boot_mode:boot_mode_values ->
  ?usage_operation:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?license_specifications:import_image_license_specification_list_request ->
  ?role_name:string_ ->
  ?platform:string_ ->
  ?license_type:string_ ->
  ?kms_key_id:kms_key_id ->
  ?hypervisor:string_ ->
  ?encrypted:boolean_ ->
  ?dry_run:boolean_ ->
  ?disk_containers:image_disk_container_list ->
  ?description:string_ ->
  ?client_token:string_ ->
  ?client_data:client_data ->
  ?architecture:string_ ->
  unit ->
  import_image_request

val make_import_client_vpn_client_certificate_revocation_list_request :
  ?dry_run:boolean_ ->
  certificate_revocation_list:string_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  import_client_vpn_client_certificate_revocation_list_request

val make_image_watermark_filter_response :
  ?maximum_days_since_watermark_created:integer ->
  ?maximum_days_since_source_image_created:integer ->
  ?source_image_region:string_ ->
  ?watermark_key:string_ ->
  unit ->
  image_watermark_filter_response

val make_image_usage_resource_type_option_request :
  ?option_values:image_usage_resource_type_option_values_list ->
  ?option_name:string_ ->
  unit ->
  image_usage_resource_type_option_request

val make_image_usage_resource_type_request :
  ?resource_type_options:image_usage_resource_type_option_request_list ->
  ?resource_type:image_usage_resource_type_name ->
  unit ->
  image_usage_resource_type_request

val make_image_usage_resource_type_option :
  ?option_values:image_usage_resource_type_option_values_list ->
  ?option_name:string_ ->
  unit ->
  image_usage_resource_type_option

val make_image_usage_resource_type :
  ?resource_type_options:image_usage_resource_type_option_list ->
  ?resource_type:image_usage_resource_type_name ->
  unit ->
  image_usage_resource_type

val make_image_usage_report :
  ?tags:tag_list ->
  ?expiration_time:millisecond_date_time ->
  ?creation_time:millisecond_date_time ->
  ?state_reason:image_usage_report_state_reason ->
  ?state:image_usage_report_state ->
  ?account_ids:user_id_list ->
  ?resource_types:image_usage_resource_type_list ->
  ?report_id:image_usage_report_id ->
  ?image_id:image_id ->
  unit ->
  image_usage_report

val make_image_usage_report_entry :
  ?report_creation_time:millisecond_date_time ->
  ?image_id:image_id ->
  ?account_id:string_ ->
  ?usage_count:long ->
  ?report_id:image_usage_report_id ->
  ?resource_type:image_usage_resource_type_name ->
  unit ->
  image_usage_report_entry

val make_image_reference :
  ?arn:string_ ->
  ?resource_type:image_reference_resource_type ->
  ?image_id:image_id ->
  unit ->
  image_reference

val make_image :
  ?platform:platform_values ->
  ?ramdisk_id:string_ ->
  ?kernel_id:string_ ->
  ?image_type:image_type_values ->
  ?architecture:architecture_values ->
  ?product_codes:product_code_list ->
  ?public_:boolean_ ->
  ?creation_date:string_ ->
  ?owner_id:string_ ->
  ?state:image_state ->
  ?image_location:string_ ->
  ?image_id:string_ ->
  ?image_watermarks:image_watermark_list ->
  ?free_tier_eligible:boolean_ ->
  ?source_image_region:string_ ->
  ?source_image_id:string_ ->
  ?image_allowed:boolean_ ->
  ?last_launched_time:string_ ->
  ?deregistration_protection:string_ ->
  ?source_instance_id:string_ ->
  ?imds_support:imds_support_values ->
  ?deprecation_time:string_ ->
  ?tpm_support:tpm_support_values ->
  ?boot_mode:boot_mode_values ->
  ?virtualization_type:virtualization_type ->
  ?tags:tag_list ->
  ?state_reason:state_reason ->
  ?sriov_net_support:string_ ->
  ?root_device_type:device_type ->
  ?root_device_name:string_ ->
  ?name:string_ ->
  ?image_owner_alias:string_ ->
  ?hypervisor:hypervisor_type ->
  ?ena_support:boolean_ ->
  ?description:string_ ->
  ?block_device_mappings:block_device_mapping_list ->
  ?usage_operation:string_ ->
  ?platform_details:string_ ->
  unit ->
  image

val make_deprecation_time_condition :
  ?maximum_days_since_deprecated:maximum_days_since_deprecated_value ->
  unit ->
  deprecation_time_condition

val make_creation_date_condition :
  ?maximum_days_since_created:maximum_days_since_created_value -> unit -> creation_date_condition

val make_image_criterion :
  ?image_watermarks:image_watermark_filter_response_list ->
  ?creation_date_condition:creation_date_condition ->
  ?deprecation_time_condition:deprecation_time_condition ->
  ?image_names:image_name_list ->
  ?marketplace_product_codes:marketplace_product_code_list ->
  ?image_providers:image_provider_list ->
  unit ->
  image_criterion

val make_image_attribute :
  ?block_device_mappings:block_device_mapping_list ->
  ?product_codes:product_code_list ->
  ?launch_permissions:launch_permission_list ->
  ?image_id:string_ ->
  ?deregistration_protection:attribute_value ->
  ?imds_support:attribute_value ->
  ?last_launched_time:attribute_value ->
  ?uefi_data:attribute_value ->
  ?tpm_support:attribute_value ->
  ?boot_mode:attribute_value ->
  ?sriov_net_support:attribute_value ->
  ?ramdisk_id:attribute_value ->
  ?kernel_id:attribute_value ->
  ?description:attribute_value ->
  unit ->
  image_attribute

val make_image_ancestry_entry :
  ?source_image_region:string_ ->
  ?source_image_id:image_id ->
  ?image_owner_alias:string_ ->
  ?image_id:image_id ->
  ?creation_date:millisecond_date_time ->
  unit ->
  image_ancestry_entry

val make_host_reservation :
  ?tags:tag_list ->
  ?upfront_price:string_ ->
  ?state:reservation_state ->
  ?start:date_time ->
  ?payment_option:payment_option ->
  ?offering_id:offering_id ->
  ?instance_family:string_ ->
  ?hourly_price:string_ ->
  ?host_reservation_id:host_reservation_id ->
  ?host_id_set:response_host_id_set ->
  ?end_:date_time ->
  ?duration:integer ->
  ?currency_code:currency_code_values ->
  ?count:integer ->
  unit ->
  host_reservation

val make_host_properties :
  ?total_v_cpus:integer ->
  ?sockets:integer ->
  ?instance_family:string_ ->
  ?instance_type:string_ ->
  ?cores:integer ->
  unit ->
  host_properties

val make_host_offering :
  ?upfront_price:string_ ->
  ?payment_option:payment_option ->
  ?offering_id:offering_id ->
  ?instance_family:string_ ->
  ?hourly_price:string_ ->
  ?duration:integer ->
  ?currency_code:currency_code_values ->
  unit ->
  host_offering

val make_available_capacity :
  ?available_v_cpus:integer ->
  ?available_instance_capacity:available_instance_capacity_list ->
  unit ->
  available_capacity

val make_host_instance :
  ?owner_id:string_ -> ?instance_type:string_ -> ?instance_id:string_ -> unit -> host_instance

val make_host_cpu_options : ?amd_sev_snp:amd_sev_snp -> unit -> host_cpu_options

val make_host :
  ?cpu_options:host_cpu_options ->
  ?asset_id:asset_id ->
  ?host_maintenance:host_maintenance ->
  ?outpost_arn:string_ ->
  ?member_of_service_linked_resource_group:boolean_ ->
  ?availability_zone_id:string_ ->
  ?owner_id:string_ ->
  ?allows_multiple_instance_types:allows_multiple_instance_types ->
  ?host_recovery:host_recovery ->
  ?tags:tag_list ->
  ?release_time:date_time ->
  ?allocation_time:date_time ->
  ?state:allocation_state ->
  ?instances:host_instance_list ->
  ?host_reservation_id:string_ ->
  ?host_properties:host_properties ->
  ?host_id:string_ ->
  ?client_token:string_ ->
  ?available_capacity:available_capacity ->
  ?availability_zone:string_ ->
  ?auto_placement:auto_placement ->
  unit ->
  host

val make_host_cpu_options_request : ?amd_sev_snp:amd_sev_snp -> unit -> host_cpu_options_request

val make_event_information :
  ?instance_id:string_ ->
  ?event_sub_type:string_ ->
  ?event_description:string_ ->
  unit ->
  event_information

val make_history_record :
  ?timestamp:date_time ->
  ?event_type:event_type ->
  ?event_information:event_information ->
  unit ->
  history_record

val make_history_record_entry :
  ?timestamp:date_time ->
  ?event_type:fleet_event_type ->
  ?event_information:event_information ->
  unit ->
  history_record_entry

val make_get_vpn_tunnel_replacement_status_request :
  ?dry_run:boolean_ ->
  vpn_tunnel_outside_ip_address:string_ ->
  vpn_connection_id:vpn_connection_id ->
  unit ->
  get_vpn_tunnel_replacement_status_request

val make_get_vpn_connection_device_types_request :
  ?dry_run:boolean_ ->
  ?next_token:next_token ->
  ?max_results:gvcd_max_results ->
  unit ->
  get_vpn_connection_device_types_request

val make_get_vpn_connection_device_sample_configuration_request :
  ?dry_run:boolean_ ->
  ?sample_type:string_ ->
  ?internet_key_exchange_version:string_ ->
  vpn_connection_device_type_id:vpn_connection_device_type_id ->
  vpn_connection_id:vpn_connection_id ->
  unit ->
  get_vpn_connection_device_sample_configuration_request

val make_get_vpc_resources_blocking_encryption_enforcement_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:get_vpc_resources_blocking_encryption_enforcement_max_results ->
  vpc_id:vpc_id ->
  unit ->
  get_vpc_resources_blocking_encryption_enforcement_request

val make_get_verified_access_group_policy_request :
  ?dry_run:boolean_ ->
  verified_access_group_id:verified_access_group_id ->
  unit ->
  get_verified_access_group_policy_request

val make_get_verified_access_endpoint_targets_request :
  ?dry_run:boolean_ ->
  ?next_token:next_token ->
  ?max_results:get_verified_access_endpoint_targets_max_results ->
  verified_access_endpoint_id:verified_access_endpoint_id ->
  unit ->
  get_verified_access_endpoint_targets_request

val make_get_verified_access_endpoint_policy_request :
  ?dry_run:boolean_ ->
  verified_access_endpoint_id:verified_access_endpoint_id ->
  unit ->
  get_verified_access_endpoint_policy_request

val make_get_transit_gateway_route_table_propagations_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  get_transit_gateway_route_table_propagations_request

val make_get_transit_gateway_route_table_associations_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  get_transit_gateway_route_table_associations_request

val make_get_transit_gateway_prefix_list_references_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  get_transit_gateway_prefix_list_references_request

val make_get_transit_gateway_policy_table_entries_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  transit_gateway_policy_table_id:transit_gateway_policy_table_id ->
  unit ->
  get_transit_gateway_policy_table_entries_request

val make_get_transit_gateway_policy_table_associations_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  transit_gateway_policy_table_id:transit_gateway_policy_table_id ->
  unit ->
  get_transit_gateway_policy_table_associations_request

val make_get_transit_gateway_multicast_domain_associations_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  get_transit_gateway_multicast_domain_associations_request

val make_get_transit_gateway_metering_policy_entries_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  transit_gateway_metering_policy_id:transit_gateway_metering_policy_id ->
  unit ->
  get_transit_gateway_metering_policy_entries_request

val make_get_transit_gateway_attachment_propagations_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  get_transit_gateway_attachment_propagations_request

val make_get_subnet_cidr_reservations_request :
  ?max_results:get_subnet_cidr_reservations_max_results ->
  ?next_token:string_ ->
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  subnet_id:subnet_id ->
  unit ->
  get_subnet_cidr_reservations_request

val make_get_spot_placement_scores_request :
  ?next_token:string_ ->
  ?max_results:spot_placement_scores_max_results ->
  ?dry_run:boolean_ ->
  ?instance_requirements_with_metadata:instance_requirements_with_metadata_request ->
  ?region_names:region_names ->
  ?single_availability_zone:boolean_ ->
  ?target_capacity_unit_type:target_capacity_unit_type ->
  ?instance_types:instance_types ->
  target_capacity:spot_placement_scores_target_capacity ->
  unit ->
  get_spot_placement_scores_request

val make_get_snapshot_block_public_access_state_request :
  ?dry_run:boolean_ -> unit -> get_snapshot_block_public_access_state_request

val make_get_serial_console_access_status_request :
  ?dry_run:boolean_ -> unit -> get_serial_console_access_status_request

val make_get_security_groups_for_vpc_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:get_security_groups_for_vpc_request_max_results ->
  ?next_token:string_ ->
  vpc_id:vpc_id ->
  unit ->
  get_security_groups_for_vpc_request

val make_get_route_server_routing_database_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?max_results:route_server_max_results ->
  ?next_token:string_ ->
  route_server_id:route_server_id ->
  unit ->
  get_route_server_routing_database_request

val make_get_route_server_propagations_request :
  ?dry_run:boolean_ ->
  ?route_table_id:route_table_id ->
  route_server_id:route_server_id ->
  unit ->
  get_route_server_propagations_request

val make_get_route_server_associations_request :
  ?dry_run:boolean_ ->
  route_server_id:route_server_id ->
  unit ->
  get_route_server_associations_request

val make_get_reserved_instances_exchange_quote_request :
  ?target_configurations:target_configuration_request_set ->
  ?dry_run:boolean_ ->
  reserved_instance_ids:reserved_instance_id_set ->
  unit ->
  get_reserved_instances_exchange_quote_request

val make_get_password_data_request :
  ?dry_run:boolean_ -> instance_id:instance_id -> unit -> get_password_data_request

val make_get_network_insights_access_scope_content_request :
  ?dry_run:boolean_ ->
  network_insights_access_scope_id:network_insights_access_scope_id ->
  unit ->
  get_network_insights_access_scope_content_request

val make_access_scope_analysis_finding :
  ?finding_components:path_component_list ->
  ?finding_id:string_ ->
  ?network_insights_access_scope_id:network_insights_access_scope_id ->
  ?network_insights_access_scope_analysis_id:network_insights_access_scope_analysis_id ->
  unit ->
  access_scope_analysis_finding

val make_get_network_insights_access_scope_analysis_findings_request :
  ?dry_run:boolean_ ->
  ?next_token:next_token ->
  ?max_results:get_network_insights_access_scope_analysis_findings_max_results ->
  network_insights_access_scope_analysis_id:network_insights_access_scope_analysis_id ->
  unit ->
  get_network_insights_access_scope_analysis_findings_request

val make_get_managed_resource_visibility_request :
  ?dry_run:boolean_ -> unit -> get_managed_resource_visibility_request

val make_get_managed_prefix_list_entries_request :
  ?next_token:next_token ->
  ?max_results:prefix_list_max_results ->
  ?target_version:long ->
  ?dry_run:boolean_ ->
  prefix_list_id:prefix_list_resource_id ->
  unit ->
  get_managed_prefix_list_entries_request

val make_get_managed_prefix_list_associations_request :
  ?next_token:next_token ->
  ?max_results:get_managed_prefix_list_associations_max_results ->
  ?dry_run:boolean_ ->
  prefix_list_id:prefix_list_resource_id ->
  unit ->
  get_managed_prefix_list_associations_request

val make_get_launch_template_data_request :
  ?dry_run:boolean_ -> instance_id:instance_id -> unit -> get_launch_template_data_request

val make_get_ipam_resource_cidrs_request :
  ?resource_owner:string_ ->
  ?resource_tag:request_ipam_resource_tag ->
  ?resource_type:ipam_resource_type ->
  ?resource_id:string_ ->
  ?ipam_pool_id:ipam_pool_id ->
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ipam_scope_id:ipam_scope_id ->
  unit ->
  get_ipam_resource_cidrs_request

val make_get_ipam_prefix_list_resolver_versions_request :
  ?next_token:next_token ->
  ?filters:filter_list ->
  ?max_results:ipam_max_results ->
  ?ipam_prefix_list_resolver_versions:ipam_prefix_list_resolver_version_number_set ->
  ?dry_run:boolean_ ->
  ipam_prefix_list_resolver_id:ipam_prefix_list_resolver_id ->
  unit ->
  get_ipam_prefix_list_resolver_versions_request

val make_get_ipam_prefix_list_resolver_version_entries_request :
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?dry_run:boolean_ ->
  ipam_prefix_list_resolver_version:long ->
  ipam_prefix_list_resolver_id:ipam_prefix_list_resolver_id ->
  unit ->
  get_ipam_prefix_list_resolver_version_entries_request

val make_get_ipam_prefix_list_resolver_rules_request :
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ipam_prefix_list_resolver_id:ipam_prefix_list_resolver_id ->
  unit ->
  get_ipam_prefix_list_resolver_rules_request

val make_get_ipam_pool_cidrs_request :
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ipam_pool_id:ipam_pool_id ->
  unit ->
  get_ipam_pool_cidrs_request

val make_get_ipam_pool_allocations_request :
  ?next_token:next_token ->
  ?max_results:get_ipam_pool_allocations_max_results ->
  ?filters:filter_list ->
  ?ipam_pool_allocation_id:ipam_pool_allocation_id ->
  ?dry_run:boolean_ ->
  ipam_pool_id:ipam_pool_id ->
  unit ->
  get_ipam_pool_allocations_request

val make_get_ipam_policy_organization_targets_request :
  ?filters:filter_list ->
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?dry_run:boolean_ ->
  ipam_policy_id:ipam_policy_id ->
  unit ->
  get_ipam_policy_organization_targets_request

val make_get_ipam_policy_allocation_rules_request :
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?resource_type:ipam_policy_resource_type ->
  ?locale:string_ ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ipam_policy_id:ipam_policy_id ->
  unit ->
  get_ipam_policy_allocation_rules_request

val make_get_ipam_discovered_resource_cidrs_request :
  ?max_results:ipam_max_results ->
  ?next_token:next_token ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  resource_region:string_ ->
  ipam_resource_discovery_id:ipam_resource_discovery_id ->
  unit ->
  get_ipam_discovered_resource_cidrs_request

val make_get_ipam_discovered_public_addresses_request :
  ?max_results:ipam_max_results ->
  ?next_token:next_token ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  address_region:string_ ->
  ipam_resource_discovery_id:ipam_resource_discovery_id ->
  unit ->
  get_ipam_discovered_public_addresses_request

val make_get_ipam_discovered_accounts_request :
  ?max_results:ipam_max_results ->
  ?next_token:next_token ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  discovery_region:string_ ->
  ipam_resource_discovery_id:ipam_resource_discovery_id ->
  unit ->
  get_ipam_discovered_accounts_request

val make_get_ipam_address_history_request :
  ?next_token:next_token ->
  ?max_results:ipam_address_history_max_results ->
  ?end_time:millisecond_date_time ->
  ?start_time:millisecond_date_time ->
  ?vpc_id:string_ ->
  ?dry_run:boolean_ ->
  ipam_scope_id:ipam_scope_id ->
  cidr:string_ ->
  unit ->
  get_ipam_address_history_request

val make_get_instance_uefi_data_request :
  ?dry_run:boolean_ -> instance_id:instance_id -> unit -> get_instance_uefi_data_request

val make_get_instance_types_from_instance_requirements_request :
  ?context:string_ ->
  ?next_token:string_ ->
  ?max_results:integer ->
  ?dry_run:boolean_ ->
  instance_requirements:instance_requirements_request ->
  virtualization_types:virtualization_type_set ->
  architecture_types:architecture_type_set ->
  unit ->
  get_instance_types_from_instance_requirements_request

val make_get_instance_tpm_ek_pub_request :
  ?dry_run:boolean_ ->
  key_format:ek_pub_key_format ->
  key_type:ek_pub_key_type ->
  instance_id:instance_id ->
  unit ->
  get_instance_tpm_ek_pub_request

val make_get_instance_metadata_defaults_request :
  ?dry_run:boolean_ -> unit -> get_instance_metadata_defaults_request

val make_get_image_block_public_access_state_request :
  ?dry_run:boolean_ -> unit -> get_image_block_public_access_state_request

val make_get_image_ancestry_request :
  ?dry_run:boolean_ -> image_id:image_id -> unit -> get_image_ancestry_request

val make_get_host_reservation_purchase_preview_request :
  offering_id:offering_id ->
  host_id_set:request_host_id_set ->
  unit ->
  get_host_reservation_purchase_preview_request

val make_capacity_reservation_group :
  ?owner_id:string_ -> ?group_arn:string_ -> unit -> capacity_reservation_group

val make_get_groups_for_capacity_reservation_request :
  ?dry_run:boolean_ ->
  ?max_results:get_groups_for_capacity_reservation_request_max_results ->
  ?next_token:string_ ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  get_groups_for_capacity_reservation_request

val make_get_flow_logs_integration_template_request :
  ?dry_run:boolean_ ->
  integrate_services:integrate_services ->
  config_delivery_s3_destination_arn:string_ ->
  flow_log_id:vpc_flow_log_id ->
  unit ->
  get_flow_logs_integration_template_request

val make_get_enabled_ipam_policy_request :
  ?dry_run:boolean_ -> unit -> get_enabled_ipam_policy_request

val make_get_ebs_encryption_by_default_request :
  ?dry_run:boolean_ -> unit -> get_ebs_encryption_by_default_request

val make_get_ebs_default_kms_key_id_request :
  ?dry_run:boolean_ -> unit -> get_ebs_default_kms_key_id_request

val make_get_default_credit_specification_request :
  ?dry_run:boolean_ ->
  instance_family:unlimited_supported_instance_family ->
  unit ->
  get_default_credit_specification_request

val make_attribute_summary :
  ?regional_summaries:regional_summary_list ->
  ?number_of_unmatched_accounts:integer ->
  ?number_of_matched_accounts:integer ->
  ?most_frequent_value:string_ ->
  ?attribute_name:string_ ->
  unit ->
  attribute_summary

val make_get_declarative_policies_report_summary_request :
  ?dry_run:boolean_ ->
  report_id:declarative_policies_report_id ->
  unit ->
  get_declarative_policies_report_summary_request

val make_get_console_screenshot_request :
  ?wake_up:boolean_ ->
  ?dry_run:boolean_ ->
  instance_id:instance_id ->
  unit ->
  get_console_screenshot_request

val make_get_console_output_request :
  ?dry_run:boolean_ ->
  ?latest:boolean_ ->
  instance_id:instance_id ->
  unit ->
  get_console_output_request

val make_coip_address_usage :
  ?co_ip:string_ ->
  ?aws_service:string_ ->
  ?aws_account_id:string_ ->
  ?allocation_id:string_ ->
  unit ->
  coip_address_usage

val make_get_coip_pool_usage_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:coip_pool_max_results ->
  ?filters:filter_list ->
  pool_id:ipv4_pool_coip_id ->
  unit ->
  get_coip_pool_usage_request

val make_get_capacity_reservation_usage_request :
  ?dry_run:boolean_ ->
  ?max_results:get_capacity_reservation_usage_request_max_results ->
  ?next_token:string_ ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  get_capacity_reservation_usage_request

val make_get_capacity_manager_monitored_tag_keys_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:get_capacity_manager_monitored_tag_keys_request_max_results ->
  unit ->
  get_capacity_manager_monitored_tag_keys_request

val make_dimension_condition :
  ?values:condition_value_list ->
  ?comparison:comparison ->
  ?dimension:filter_by_dimension ->
  unit ->
  dimension_condition

val make_capacity_manager_condition :
  ?dimension_condition:dimension_condition -> unit -> capacity_manager_condition

val make_get_capacity_manager_metric_dimensions_request :
  ?dry_run:boolean_ ->
  ?next_token:next_token ->
  ?max_results:max_results ->
  ?filter_by:capacity_manager_condition_set ->
  metric_names:metric_set ->
  end_time:millisecond_date_time ->
  start_time:millisecond_date_time ->
  group_by:group_by_set ->
  unit ->
  get_capacity_manager_metric_dimensions_request

val make_get_capacity_manager_metric_data_request :
  ?dry_run:boolean_ ->
  ?next_token:next_token ->
  ?max_results:max_results ->
  ?filter_by:capacity_manager_condition_set ->
  ?group_by:group_by_set ->
  period:period ->
  end_time:millisecond_date_time ->
  start_time:millisecond_date_time ->
  metric_names:metric_set ->
  unit ->
  get_capacity_manager_metric_data_request

val make_get_capacity_manager_attributes_request :
  ?dry_run:boolean_ -> unit -> get_capacity_manager_attributes_request

val make_data_response :
  ?metric_points:metric_points ->
  ?period:period_type ->
  ?statistic:statistic_type ->
  ?metric:metric_type ->
  ?destination:string_ ->
  ?source:string_ ->
  ?id:string_ ->
  unit ->
  data_response

val make_data_query :
  ?period:period_type ->
  ?statistic:statistic_type ->
  ?metric:metric_type ->
  ?destination:string_ ->
  ?source:string_ ->
  ?id:string_ ->
  unit ->
  data_query

val make_get_aws_network_performance_data_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:integer ->
  ?end_time:millisecond_date_time ->
  ?start_time:millisecond_date_time ->
  ?data_queries:data_queries ->
  unit ->
  get_aws_network_performance_data_request

val make_get_associated_ipv6_pool_cidrs_request :
  ?dry_run:boolean_ ->
  ?max_results:ipv6_pool_max_results ->
  ?next_token:next_token ->
  pool_id:ipv6_pool_ec2_id ->
  unit ->
  get_associated_ipv6_pool_cidrs_request

val make_associated_role :
  ?encryption_kms_key_id:string_ ->
  ?certificate_s3_object_key:string_ ->
  ?certificate_s3_bucket_name:string_ ->
  ?associated_role_arn:resource_arn ->
  unit ->
  associated_role

val make_get_associated_enclave_certificate_iam_roles_request :
  ?dry_run:boolean_ ->
  certificate_arn:certificate_id ->
  unit ->
  get_associated_enclave_certificate_iam_roles_request

val make_get_allowed_images_settings_request :
  ?dry_run:boolean_ -> unit -> get_allowed_images_settings_request

val make_active_vpn_tunnel_status :
  ?provisioning_status_reason:string_ ->
  ?provisioning_status:vpn_tunnel_provisioning_status ->
  ?ike_version:string_ ->
  ?phase2_dh_group:integer ->
  ?phase1_dh_group:integer ->
  ?phase2_integrity_algorithm:string_ ->
  ?phase1_integrity_algorithm:string_ ->
  ?phase2_encryption_algorithm:string_ ->
  ?phase1_encryption_algorithm:string_ ->
  unit ->
  active_vpn_tunnel_status

val make_get_active_vpn_tunnel_status_request :
  ?dry_run:boolean_ ->
  vpn_tunnel_outside_ip_address:string_ ->
  vpn_connection_id:vpn_connection_id ->
  unit ->
  get_active_vpn_tunnel_status_request

val make_fpga_image_state :
  ?message:string_ -> ?code:fpga_image_state_code -> unit -> fpga_image_state

val make_fpga_image :
  ?instance_types:instance_types_list ->
  ?data_retention_support:boolean_ ->
  ?public_:boolean_ ->
  ?tags:tag_list ->
  ?product_codes:product_code_list ->
  ?owner_alias:string_ ->
  ?owner_id:string_ ->
  ?update_time:date_time ->
  ?create_time:date_time ->
  ?state:fpga_image_state ->
  ?pci_id:pci_id ->
  ?shell_version:string_ ->
  ?description:string_ ->
  ?name:string_ ->
  ?fpga_image_global_id:string_ ->
  ?fpga_image_id:string_ ->
  unit ->
  fpga_image

val make_destination_options_response :
  ?per_hour_partition:boolean_ ->
  ?hive_compatible_partitions:boolean_ ->
  ?file_format:destination_file_format ->
  unit ->
  destination_options_response

val make_flow_log :
  ?tag_field_specifications:tag_field_specification_list_response ->
  ?destination_options:destination_options_response ->
  ?max_aggregation_interval:integer ->
  ?tags:tag_list ->
  ?log_format:string_ ->
  ?log_destination:string_ ->
  ?log_destination_type:log_destination_type ->
  ?traffic_type:traffic_type ->
  ?resource_id:string_ ->
  ?log_group_name:string_ ->
  ?flow_log_status:string_ ->
  ?flow_log_id:string_ ->
  ?deliver_logs_status:string_ ->
  ?deliver_cross_account_role:string_ ->
  ?deliver_logs_permission_arn:string_ ->
  ?deliver_logs_error_message:string_ ->
  ?creation_time:millisecond_date_time ->
  unit ->
  flow_log

val make_fleet_launch_template_config :
  ?overrides:fleet_launch_template_overrides_list ->
  ?launch_template_specification:fleet_launch_template_specification ->
  unit ->
  fleet_launch_template_config

val make_describe_fleet_error :
  ?error_message:string_ ->
  ?error_code:string_ ->
  ?lifecycle:instance_lifecycle ->
  ?launch_template_and_overrides:launch_template_and_overrides_response ->
  unit ->
  describe_fleet_error

val make_describe_fleets_instances :
  ?platform:platform_values ->
  ?instance_type:instance_type ->
  ?instance_ids:instance_ids_set ->
  ?lifecycle:instance_lifecycle ->
  ?launch_template_and_overrides:launch_template_and_overrides_response ->
  unit ->
  describe_fleets_instances

val make_fleet_data :
  ?context:string_ ->
  ?instances:describe_fleets_instances_set ->
  ?errors:describe_fleets_error_set ->
  ?tags:tag_list ->
  ?reserved_capacity_options:reserved_capacity_options ->
  ?on_demand_options:on_demand_options ->
  ?spot_options:spot_options ->
  ?replace_unhealthy_instances:boolean_ ->
  ?valid_until:date_time ->
  ?valid_from:date_time ->
  ?type_:fleet_type ->
  ?terminate_instances_with_expiration:boolean_ ->
  ?target_capacity_specification:target_capacity_specification ->
  ?launch_template_configs:fleet_launch_template_config_list ->
  ?fulfilled_on_demand_capacity:double ->
  ?fulfilled_capacity:double ->
  ?excess_capacity_termination_policy:fleet_excess_capacity_termination_policy ->
  ?client_token:string_ ->
  ?fleet_state:fleet_state_code ->
  ?fleet_id:fleet_id ->
  ?create_time:date_time ->
  ?activity_status:fleet_activity_status ->
  unit ->
  fleet_data

val make_fleet_capacity_reservation :
  ?priority:integer_with_constraints ->
  ?weight:double_with_constraints ->
  ?create_date:millisecond_date_time ->
  ?ebs_optimized:boolean_ ->
  ?fulfilled_capacity:double ->
  ?total_instance_count:integer ->
  ?availability_zone:string_ ->
  ?instance_platform:capacity_reservation_instance_platform ->
  ?instance_type:instance_type ->
  ?availability_zone_id:string_ ->
  ?capacity_reservation_id:capacity_reservation_id ->
  unit ->
  fleet_capacity_reservation

val make_federated_authentication_request :
  ?self_service_saml_provider_arn:string_ ->
  ?saml_provider_arn:string_ ->
  unit ->
  federated_authentication_request

val make_federated_authentication :
  ?self_service_saml_provider_arn:string_ ->
  ?saml_provider_arn:string_ ->
  unit ->
  federated_authentication

val make_fast_launch_snapshot_configuration_response :
  ?target_resource_count:integer -> unit -> fast_launch_snapshot_configuration_response

val make_fast_launch_snapshot_configuration_request :
  ?target_resource_count:integer -> unit -> fast_launch_snapshot_configuration_request

val make_fast_launch_launch_template_specification_response :
  ?version:string_ ->
  ?launch_template_name:string_ ->
  ?launch_template_id:launch_template_id ->
  unit ->
  fast_launch_launch_template_specification_response

val make_fast_launch_launch_template_specification_request :
  ?launch_template_name:string_ ->
  ?launch_template_id:launch_template_id ->
  version:string_ ->
  unit ->
  fast_launch_launch_template_specification_request

val make_delete_queued_reserved_instances_error :
  ?message:string_ ->
  ?code:delete_queued_reserved_instances_error_code ->
  unit ->
  delete_queued_reserved_instances_error

val make_failed_queued_purchase_deletion :
  ?reserved_instances_id:string_ ->
  ?error:delete_queued_reserved_instances_error ->
  unit ->
  failed_queued_purchase_deletion

val make_cancel_capacity_reservation_fleet_error :
  ?message:cancel_capacity_reservation_fleet_error_message ->
  ?code:cancel_capacity_reservation_fleet_error_code ->
  unit ->
  cancel_capacity_reservation_fleet_error

val make_export_verified_access_instance_client_configuration_request :
  ?dry_run:boolean_ ->
  verified_access_instance_id:verified_access_instance_id ->
  unit ->
  export_verified_access_instance_client_configuration_request

val make_export_transit_gateway_routes_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  s3_bucket:string_ ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  export_transit_gateway_routes_request

val make_export_to_s3_task_specification :
  ?s3_prefix:string_ ->
  ?s3_bucket:string_ ->
  ?container_format:container_format ->
  ?disk_image_format:disk_image_format ->
  unit ->
  export_to_s3_task_specification

val make_export_to_s3_task :
  ?s3_key:string_ ->
  ?s3_bucket:string_ ->
  ?disk_image_format:disk_image_format ->
  ?container_format:container_format ->
  unit ->
  export_to_s3_task

val make_export_task_s3_location_request :
  ?s3_prefix:string_ -> s3_bucket:string_ -> unit -> export_task_s3_location_request

val make_export_task_s3_location :
  ?s3_prefix:string_ -> ?s3_bucket:string_ -> unit -> export_task_s3_location

val make_export_task :
  ?tags:tag_list ->
  ?status_message:string_ ->
  ?state:export_task_state ->
  ?instance_export_details:instance_export_details ->
  ?export_to_s3_task:export_to_s3_task ->
  ?export_task_id:string_ ->
  ?description:string_ ->
  unit ->
  export_task

val make_export_image_task :
  ?tags:tag_list ->
  ?status_message:string_ ->
  ?status:string_ ->
  ?s3_export_location:export_task_s3_location ->
  ?progress:string_ ->
  ?image_id:string_ ->
  ?export_image_task_id:string_ ->
  ?description:string_ ->
  unit ->
  export_image_task

val make_export_image_request :
  ?tag_specifications:tag_specification_list ->
  ?role_name:string_ ->
  ?dry_run:boolean_ ->
  ?description:string_ ->
  ?client_token:string_ ->
  s3_export_location:export_task_s3_location_request ->
  image_id:image_id ->
  disk_image_format:disk_image_format ->
  unit ->
  export_image_request

val make_export_client_vpn_client_configuration_request :
  ?dry_run:boolean_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  export_client_vpn_client_configuration_request

val make_client_certificate_revocation_list_status :
  ?message:string_ ->
  ?code:client_certificate_revocation_list_status_code ->
  unit ->
  client_certificate_revocation_list_status

val make_export_client_vpn_client_certificate_revocation_list_request :
  ?dry_run:boolean_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  export_client_vpn_client_certificate_revocation_list_request

val make_client_vpn_endpoint_status :
  ?message:string_ -> ?code:client_vpn_endpoint_status_code -> unit -> client_vpn_endpoint_status

val make_associated_target_network :
  ?network_type:associated_network_type -> ?network_id:string_ -> unit -> associated_target_network

val make_directory_service_authentication :
  ?directory_id:string_ -> unit -> directory_service_authentication

val make_certificate_authentication :
  ?client_root_certificate_chain:string_ -> unit -> certificate_authentication

val make_client_vpn_authentication :
  ?federated_authentication:federated_authentication ->
  ?mutual_authentication:certificate_authentication ->
  ?active_directory:directory_service_authentication ->
  ?type_:client_vpn_authentication_type ->
  unit ->
  client_vpn_authentication

val make_connection_log_response_options :
  ?cloudwatch_log_stream:string_ ->
  ?cloudwatch_log_group:string_ ->
  ?enabled:boolean_ ->
  unit ->
  connection_log_response_options

val make_client_vpn_endpoint_attribute_status :
  ?message:string_ ->
  ?code:client_vpn_endpoint_attribute_status_code ->
  unit ->
  client_vpn_endpoint_attribute_status

val make_client_connect_response_options :
  ?status:client_vpn_endpoint_attribute_status ->
  ?lambda_function_arn:string_ ->
  ?enabled:boolean_ ->
  unit ->
  client_connect_response_options

val make_client_login_banner_response_options :
  ?banner_text:string_ -> ?enabled:boolean_ -> unit -> client_login_banner_response_options

val make_client_route_enforcement_response_options :
  ?enforced:boolean_ -> unit -> client_route_enforcement_response_options

val make_client_vpn_endpoint :
  ?transit_gateway_configuration:transit_gateway_configuration_describe_endpoint_structure ->
  ?traffic_ip_address_type:traffic_ip_address_type ->
  ?endpoint_ip_address_type:endpoint_ip_address_type ->
  ?disconnect_on_session_timeout:boolean_ ->
  ?client_route_enforcement_options:client_route_enforcement_response_options ->
  ?client_login_banner_options:client_login_banner_response_options ->
  ?session_timeout_hours:integer ->
  ?client_connect_options:client_connect_response_options ->
  ?self_service_portal_url:string_ ->
  ?vpc_id:vpc_id ->
  ?security_group_ids:client_vpn_security_group_id_set ->
  ?tags:tag_list ->
  ?connection_log_options:connection_log_response_options ->
  ?authentication_options:client_vpn_authentication_list ->
  ?server_certificate_arn:string_ ->
  ?associated_target_networks:associated_target_network_set ->
  ?vpn_port:integer ->
  ?transport_protocol:transport_protocol ->
  ?vpn_protocol:vpn_protocol ->
  ?split_tunnel:boolean_ ->
  ?dns_servers:value_string_list ->
  ?client_cidr_block:string_ ->
  ?dns_name:string_ ->
  ?deletion_time:string_ ->
  ?creation_time:string_ ->
  ?status:client_vpn_endpoint_status ->
  ?description:string_ ->
  ?client_vpn_endpoint_id:string_ ->
  unit ->
  client_vpn_endpoint

val make_enable_vpc_classic_link_request :
  ?dry_run:boolean_ -> vpc_id:vpc_id -> unit -> enable_vpc_classic_link_request

val make_enable_vpc_classic_link_dns_support_request :
  ?vpc_id:vpc_id -> unit -> enable_vpc_classic_link_dns_support_request

val make_enable_volume_io_request :
  ?dry_run:boolean_ -> volume_id:volume_id -> unit -> enable_volume_io_request

val make_enable_vgw_route_propagation_request :
  ?dry_run:boolean_ ->
  route_table_id:route_table_id ->
  gateway_id:vpn_gateway_id ->
  unit ->
  enable_vgw_route_propagation_request

val make_enable_transit_gateway_route_table_propagation_request :
  ?transit_gateway_route_table_announcement_id:transit_gateway_route_table_announcement_id ->
  ?dry_run:boolean_ ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  enable_transit_gateway_route_table_propagation_request

val make_enable_snapshot_block_public_access_request :
  ?dry_run:boolean_ ->
  state:snapshot_block_public_access_state ->
  unit ->
  enable_snapshot_block_public_access_request

val make_enable_serial_console_access_request :
  ?dry_run:boolean_ -> unit -> enable_serial_console_access_request

val make_enable_route_server_propagation_request :
  ?dry_run:boolean_ ->
  route_table_id:route_table_id ->
  route_server_id:route_server_id ->
  unit ->
  enable_route_server_propagation_request

val make_enable_reachability_analyzer_organization_sharing_request :
  ?dry_run:boolean_ -> unit -> enable_reachability_analyzer_organization_sharing_request

val make_enable_ipam_policy_request :
  ?organization_target_id:string_ ->
  ?dry_run:boolean_ ->
  ipam_policy_id:ipam_policy_id ->
  unit ->
  enable_ipam_policy_request

val make_enable_ipam_organization_admin_account_request :
  ?dry_run:boolean_ ->
  delegated_admin_account_id:string_ ->
  unit ->
  enable_ipam_organization_admin_account_request

val make_enable_instance_sql_ha_standby_detections_request :
  ?dry_run:boolean_ ->
  ?sql_server_credentials:secret_arn ->
  instance_ids:instance_id_update_string_list ->
  unit ->
  enable_instance_sql_ha_standby_detections_request

val make_enable_image_request :
  ?dry_run:boolean_ -> image_id:image_id -> unit -> enable_image_request

val make_enable_image_deregistration_protection_request :
  ?dry_run:boolean_ ->
  ?with_cooldown:boolean_ ->
  image_id:image_id ->
  unit ->
  enable_image_deregistration_protection_request

val make_enable_image_deprecation_request :
  ?dry_run:boolean_ ->
  deprecate_at:millisecond_date_time ->
  image_id:image_id ->
  unit ->
  enable_image_deprecation_request

val make_enable_image_block_public_access_request :
  ?dry_run:boolean_ ->
  image_block_public_access_state:image_block_public_access_enabled_state ->
  unit ->
  enable_image_block_public_access_request

val make_enable_fast_snapshot_restore_success_item :
  ?disabled_time:millisecond_date_time ->
  ?disabling_time:millisecond_date_time ->
  ?enabled_time:millisecond_date_time ->
  ?optimizing_time:millisecond_date_time ->
  ?enabling_time:millisecond_date_time ->
  ?owner_alias:string_ ->
  ?owner_id:string_ ->
  ?state_transition_reason:string_ ->
  ?state:fast_snapshot_restore_state_code ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  ?snapshot_id:string_ ->
  unit ->
  enable_fast_snapshot_restore_success_item

val make_enable_fast_snapshot_restore_state_error :
  ?message:string_ -> ?code:string_ -> unit -> enable_fast_snapshot_restore_state_error

val make_enable_fast_snapshot_restore_state_error_item :
  ?error:enable_fast_snapshot_restore_state_error ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  unit ->
  enable_fast_snapshot_restore_state_error_item

val make_enable_fast_snapshot_restore_error_item :
  ?fast_snapshot_restore_state_errors:enable_fast_snapshot_restore_state_error_set ->
  ?snapshot_id:string_ ->
  unit ->
  enable_fast_snapshot_restore_error_item

val make_enable_fast_snapshot_restores_request :
  ?dry_run:boolean_ ->
  ?availability_zone_ids:availability_zone_id_string_list ->
  ?availability_zones:availability_zone_string_list ->
  source_snapshot_ids:snapshot_id_string_list ->
  unit ->
  enable_fast_snapshot_restores_request

val make_enable_fast_launch_request :
  ?dry_run:boolean_ ->
  ?max_parallel_launches:integer ->
  ?launch_template:fast_launch_launch_template_specification_request ->
  ?snapshot_configuration:fast_launch_snapshot_configuration_request ->
  ?resource_type:string_ ->
  image_id:image_id ->
  unit ->
  enable_fast_launch_request

val make_enable_ebs_encryption_by_default_request :
  ?dry_run:boolean_ -> unit -> enable_ebs_encryption_by_default_request

val make_enable_capacity_manager_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  ?organizations_access:boolean_ ->
  unit ->
  enable_capacity_manager_request

val make_enable_aws_network_performance_metric_subscription_request :
  ?dry_run:boolean_ ->
  ?statistic:statistic_type ->
  ?metric:metric_type ->
  ?destination:string_ ->
  ?source:string_ ->
  unit ->
  enable_aws_network_performance_metric_subscription_request

val make_enable_allowed_images_settings_request :
  ?dry_run:boolean_ ->
  allowed_images_settings_state:allowed_images_settings_enabled_state ->
  unit ->
  enable_allowed_images_settings_request

val make_address_transfer :
  ?address_transfer_status:address_transfer_status ->
  ?transfer_offer_accepted_timestamp:millisecond_date_time ->
  ?transfer_offer_expiration_timestamp:millisecond_date_time ->
  ?transfer_account_id:string_ ->
  ?allocation_id:string_ ->
  ?public_ip:string_ ->
  unit ->
  address_transfer

val make_enable_address_transfer_request :
  ?dry_run:boolean_ ->
  transfer_account_id:string_ ->
  allocation_id:allocation_id ->
  unit ->
  enable_address_transfer_request

val make_elastic_gpu_health : ?status:elastic_gpu_status -> unit -> elastic_gpu_health

val make_elastic_gpus :
  ?tags:tag_list ->
  ?instance_id:string_ ->
  ?elastic_gpu_state:elastic_gpu_state ->
  ?elastic_gpu_health:elastic_gpu_health ->
  ?elastic_gpu_type:string_ ->
  ?availability_zone:string_ ->
  ?elastic_gpu_id:string_ ->
  unit ->
  elastic_gpus

val make_egress_only_internet_gateway :
  ?tags:tag_list ->
  ?egress_only_internet_gateway_id:egress_only_internet_gateway_id ->
  ?attachments:internet_gateway_attachment_list ->
  unit ->
  egress_only_internet_gateway

val make_disassociate_vpc_cidr_block_request :
  association_id:vpc_cidr_association_id -> unit -> disassociate_vpc_cidr_block_request

val make_disassociate_trunk_interface_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  association_id:trunk_interface_association_id ->
  unit ->
  disassociate_trunk_interface_request

val make_disassociate_transit_gateway_route_table_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  disassociate_transit_gateway_route_table_request

val make_disassociate_transit_gateway_policy_table_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_policy_table_id:transit_gateway_policy_table_id ->
  unit ->
  disassociate_transit_gateway_policy_table_request

val make_disassociate_transit_gateway_multicast_domain_request :
  ?dry_run:boolean_ ->
  subnet_ids:transit_gateway_subnet_id_list ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  disassociate_transit_gateway_multicast_domain_request

val make_disassociate_subnet_cidr_block_request :
  association_id:subnet_cidr_association_id -> unit -> disassociate_subnet_cidr_block_request

val make_disassociate_security_group_vpc_request :
  ?dry_run:boolean_ ->
  vpc_id:string_ ->
  group_id:disassociate_security_group_vpc_security_group_id ->
  unit ->
  disassociate_security_group_vpc_request

val make_disassociate_route_table_request :
  ?dry_run:boolean_ ->
  association_id:route_table_association_id ->
  unit ->
  disassociate_route_table_request

val make_disassociate_route_server_request :
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  route_server_id:route_server_id ->
  unit ->
  disassociate_route_server_request

val make_disassociate_nat_gateway_address_request :
  ?dry_run:boolean_ ->
  ?max_drain_duration_seconds:drain_seconds ->
  association_ids:eip_association_id_list ->
  nat_gateway_id:nat_gateway_id ->
  unit ->
  disassociate_nat_gateway_address_request

val make_disassociate_ipam_resource_discovery_request :
  ?dry_run:boolean_ ->
  ipam_resource_discovery_association_id:ipam_resource_discovery_association_id ->
  unit ->
  disassociate_ipam_resource_discovery_request

val make_disassociate_ipam_byoasn_request :
  ?dry_run:boolean_ -> cidr:string_ -> asn:string_ -> unit -> disassociate_ipam_byoasn_request

val make_disassociate_instance_event_window_request :
  ?dry_run:boolean_ ->
  association_target:instance_event_window_disassociation_request ->
  instance_event_window_id:instance_event_window_id ->
  unit ->
  disassociate_instance_event_window_request

val make_disassociate_iam_instance_profile_request :
  association_id:iam_instance_profile_association_id ->
  unit ->
  disassociate_iam_instance_profile_request

val make_disassociate_enclave_certificate_iam_role_request :
  ?dry_run:boolean_ ->
  role_arn:role_id ->
  certificate_arn:certificate_id ->
  unit ->
  disassociate_enclave_certificate_iam_role_request

val make_disassociate_client_vpn_target_network_request :
  ?dry_run:boolean_ ->
  association_id:string_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  disassociate_client_vpn_target_network_request

val make_disassociate_capacity_reservation_billing_owner_request :
  ?dry_run:boolean_ ->
  unused_reservation_billing_owner_id:account_i_d ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  disassociate_capacity_reservation_billing_owner_request

val make_disassociate_address_request :
  ?dry_run:boolean_ ->
  ?public_ip:eip_allocation_public_ip ->
  ?association_id:elastic_ip_association_id ->
  unit ->
  disassociate_address_request

val make_disable_vpc_classic_link_request :
  ?dry_run:boolean_ -> vpc_id:vpc_id -> unit -> disable_vpc_classic_link_request

val make_disable_vpc_classic_link_dns_support_request :
  ?vpc_id:vpc_id -> unit -> disable_vpc_classic_link_dns_support_request

val make_disable_vgw_route_propagation_request :
  ?dry_run:boolean_ ->
  route_table_id:route_table_id ->
  gateway_id:vpn_gateway_id ->
  unit ->
  disable_vgw_route_propagation_request

val make_disable_transit_gateway_route_table_propagation_request :
  ?transit_gateway_route_table_announcement_id:transit_gateway_route_table_announcement_id ->
  ?dry_run:boolean_ ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  disable_transit_gateway_route_table_propagation_request

val make_disable_snapshot_block_public_access_request :
  ?dry_run:boolean_ -> unit -> disable_snapshot_block_public_access_request

val make_disable_serial_console_access_request :
  ?dry_run:boolean_ -> unit -> disable_serial_console_access_request

val make_disable_route_server_propagation_request :
  ?dry_run:boolean_ ->
  route_table_id:route_table_id ->
  route_server_id:route_server_id ->
  unit ->
  disable_route_server_propagation_request

val make_disable_ipam_policy_request :
  ?organization_target_id:string_ ->
  ?dry_run:boolean_ ->
  ipam_policy_id:ipam_policy_id ->
  unit ->
  disable_ipam_policy_request

val make_disable_ipam_organization_admin_account_request :
  ?dry_run:boolean_ ->
  delegated_admin_account_id:string_ ->
  unit ->
  disable_ipam_organization_admin_account_request

val make_disable_instance_sql_ha_standby_detections_request :
  ?dry_run:boolean_ ->
  instance_ids:instance_id_update_string_list ->
  unit ->
  disable_instance_sql_ha_standby_detections_request

val make_disable_image_request :
  ?dry_run:boolean_ -> image_id:image_id -> unit -> disable_image_request

val make_disable_image_deregistration_protection_request :
  ?dry_run:boolean_ -> image_id:image_id -> unit -> disable_image_deregistration_protection_request

val make_disable_image_deprecation_request :
  ?dry_run:boolean_ -> image_id:image_id -> unit -> disable_image_deprecation_request

val make_disable_image_block_public_access_request :
  ?dry_run:boolean_ -> unit -> disable_image_block_public_access_request

val make_disable_fast_snapshot_restore_success_item :
  ?disabled_time:millisecond_date_time ->
  ?disabling_time:millisecond_date_time ->
  ?enabled_time:millisecond_date_time ->
  ?optimizing_time:millisecond_date_time ->
  ?enabling_time:millisecond_date_time ->
  ?owner_alias:string_ ->
  ?owner_id:string_ ->
  ?state_transition_reason:string_ ->
  ?state:fast_snapshot_restore_state_code ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  ?snapshot_id:string_ ->
  unit ->
  disable_fast_snapshot_restore_success_item

val make_disable_fast_snapshot_restore_state_error :
  ?message:string_ -> ?code:string_ -> unit -> disable_fast_snapshot_restore_state_error

val make_disable_fast_snapshot_restore_state_error_item :
  ?error:disable_fast_snapshot_restore_state_error ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  unit ->
  disable_fast_snapshot_restore_state_error_item

val make_disable_fast_snapshot_restore_error_item :
  ?fast_snapshot_restore_state_errors:disable_fast_snapshot_restore_state_error_set ->
  ?snapshot_id:string_ ->
  unit ->
  disable_fast_snapshot_restore_error_item

val make_disable_fast_snapshot_restores_request :
  ?dry_run:boolean_ ->
  ?availability_zone_ids:availability_zone_id_string_list ->
  ?availability_zones:availability_zone_string_list ->
  source_snapshot_ids:snapshot_id_string_list ->
  unit ->
  disable_fast_snapshot_restores_request

val make_disable_fast_launch_request :
  ?dry_run:boolean_ -> ?force:boolean_ -> image_id:image_id -> unit -> disable_fast_launch_request

val make_disable_ebs_encryption_by_default_request :
  ?dry_run:boolean_ -> unit -> disable_ebs_encryption_by_default_request

val make_disable_capacity_manager_request :
  ?client_token:string_ -> ?dry_run:boolean_ -> unit -> disable_capacity_manager_request

val make_disable_aws_network_performance_metric_subscription_request :
  ?dry_run:boolean_ ->
  ?statistic:statistic_type ->
  ?metric:metric_type ->
  ?destination:string_ ->
  ?source:string_ ->
  unit ->
  disable_aws_network_performance_metric_subscription_request

val make_disable_allowed_images_settings_request :
  ?dry_run:boolean_ -> unit -> disable_allowed_images_settings_request

val make_disable_address_transfer_request :
  ?dry_run:boolean_ -> allocation_id:allocation_id -> unit -> disable_address_transfer_request

val make_directory_service_authentication_request :
  ?directory_id:string_ -> unit -> directory_service_authentication_request

val make_dhcp_configuration :
  ?values:dhcp_configuration_value_list -> ?key:string_ -> unit -> dhcp_configuration

val make_dhcp_options :
  ?dhcp_configurations:dhcp_configuration_list ->
  ?dhcp_options_id:string_ ->
  ?tags:tag_list ->
  ?owner_id:string_ ->
  unit ->
  dhcp_options

val make_detach_vpn_gateway_request :
  ?dry_run:boolean_ ->
  vpn_gateway_id:vpn_gateway_id ->
  vpc_id:vpc_id ->
  unit ->
  detach_vpn_gateway_request

val make_detach_volume_request :
  ?dry_run:boolean_ ->
  ?instance_id:instance_id_for_resolver ->
  ?force:boolean_ ->
  ?device:string_ ->
  volume_id:volume_id_with_resolver ->
  unit ->
  detach_volume_request

val make_detach_verified_access_trust_provider_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  verified_access_trust_provider_id:verified_access_trust_provider_id ->
  verified_access_instance_id:verified_access_instance_id ->
  unit ->
  detach_verified_access_trust_provider_request

val make_detach_network_interface_request :
  ?force:boolean_ ->
  ?dry_run:boolean_ ->
  attachment_id:network_interface_attachment_id ->
  unit ->
  detach_network_interface_request

val make_detach_internet_gateway_request :
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  internet_gateway_id:internet_gateway_id ->
  unit ->
  detach_internet_gateway_request

val make_detach_image_watermark_request :
  ?dry_run:boolean_ ->
  watermark_key:string_ ->
  image_id:image_id ->
  unit ->
  detach_image_watermark_request

val make_detach_classic_link_vpc_request :
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  instance_id:instance_id ->
  unit ->
  detach_classic_link_vpc_request

val make_destination_options_request :
  ?per_hour_partition:boolean_ ->
  ?hive_compatible_partitions:boolean_ ->
  ?file_format:destination_file_format ->
  unit ->
  destination_options_request

val make_describe_vpn_gateways_request :
  ?dry_run:boolean_ ->
  ?vpn_gateway_ids:vpn_gateway_id_string_list ->
  ?filters:filter_list ->
  unit ->
  describe_vpn_gateways_request

val make_describe_vpn_connections_request :
  ?dry_run:boolean_ ->
  ?vpn_connection_ids:vpn_connection_id_string_list ->
  ?filters:filter_list ->
  unit ->
  describe_vpn_connections_request

val make_describe_vpn_concentrators_request :
  ?dry_run:boolean_ ->
  ?next_token:next_token ->
  ?max_results:gvcd_max_results ->
  ?filters:filter_list ->
  ?vpn_concentrator_ids:vpn_concentrator_id_string_list ->
  unit ->
  describe_vpn_concentrators_request

val make_describe_vpcs_request :
  ?dry_run:boolean_ ->
  ?max_results:describe_vpcs_max_results ->
  ?next_token:string_ ->
  ?vpc_ids:vpc_id_string_list ->
  ?filters:filter_list ->
  unit ->
  describe_vpcs_request

val make_describe_vpc_peering_connections_request :
  ?filters:filter_list ->
  ?vpc_peering_connection_ids:vpc_peering_connection_id_list ->
  ?dry_run:boolean_ ->
  ?max_results:describe_vpc_peering_connections_max_results ->
  ?next_token:string_ ->
  unit ->
  describe_vpc_peering_connections_request

val make_describe_vpc_endpoints_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?filters:filter_list ->
  ?vpc_endpoint_ids:vpc_endpoint_id_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_vpc_endpoints_request

val make_describe_vpc_endpoint_services_request :
  ?service_regions:value_string_list ->
  ?next_token:string_ ->
  ?max_results:integer ->
  ?filters:filter_list ->
  ?service_names:value_string_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_vpc_endpoint_services_request

val make_allowed_principal :
  ?service_id:string_ ->
  ?tags:tag_list ->
  ?service_permission_id:string_ ->
  ?principal:string_ ->
  ?principal_type:principal_type ->
  unit ->
  allowed_principal

val make_describe_vpc_endpoint_service_permissions_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  service_id:vpc_endpoint_service_id ->
  unit ->
  describe_vpc_endpoint_service_permissions_request

val make_describe_vpc_endpoint_service_configurations_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?filters:filter_list ->
  ?service_ids:vpc_endpoint_service_id_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_vpc_endpoint_service_configurations_request

val make_describe_vpc_endpoint_connections_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_vpc_endpoint_connections_request

val make_connection_notification :
  ?service_region:string_ ->
  ?connection_notification_state:connection_notification_state ->
  ?connection_events:value_string_list ->
  ?connection_notification_arn:string_ ->
  ?connection_notification_type:connection_notification_type ->
  ?vpc_endpoint_id:string_ ->
  ?service_id:string_ ->
  ?connection_notification_id:string_ ->
  unit ->
  connection_notification

val make_describe_vpc_endpoint_connection_notifications_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?filters:filter_list ->
  ?connection_notification_id:connection_notification_id ->
  ?dry_run:boolean_ ->
  unit ->
  describe_vpc_endpoint_connection_notifications_request

val make_describe_vpc_endpoint_associations_request :
  ?next_token:string_ ->
  ?max_results:max_results2 ->
  ?filters:filter_list ->
  ?vpc_endpoint_ids:vpc_endpoint_id_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_vpc_endpoint_associations_request

val make_describe_vpc_encryption_controls_request :
  ?max_results:describe_vpc_encryption_controls_max_results ->
  ?next_token:string_ ->
  ?vpc_ids:vpc_id_string_list ->
  ?vpc_encryption_control_ids:vpc_encryption_control_id_list ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_vpc_encryption_controls_request

val make_describe_vpc_classic_link_request :
  ?filters:filter_list ->
  ?vpc_ids:vpc_classic_link_id_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_vpc_classic_link_request

val make_classic_link_dns_support :
  ?vpc_id:string_ -> ?classic_link_dns_supported:boolean_ -> unit -> classic_link_dns_support

val make_describe_vpc_classic_link_dns_support_request :
  ?next_token:describe_vpc_classic_link_dns_support_next_token ->
  ?max_results:describe_vpc_classic_link_dns_support_max_results ->
  ?vpc_ids:vpc_classic_link_id_list ->
  unit ->
  describe_vpc_classic_link_dns_support_request

val make_describe_vpc_block_public_access_options_request :
  ?dry_run:boolean_ -> unit -> describe_vpc_block_public_access_options_request

val make_describe_vpc_block_public_access_exclusions_request :
  ?max_results:describe_vpc_block_public_access_exclusions_max_results ->
  ?next_token:string_ ->
  ?exclusion_ids:vpc_block_public_access_exclusion_id_list ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_vpc_block_public_access_exclusions_request

val make_describe_vpc_attribute_request :
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  attribute:vpc_attribute_name ->
  unit ->
  describe_vpc_attribute_request

val make_describe_volumes_request :
  ?max_results:integer ->
  ?next_token:string_ ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?include_managed_resources:boolean_ ->
  ?volume_ids:volume_id_string_list ->
  unit ->
  describe_volumes_request

val make_describe_volumes_modifications_request :
  ?include_managed_resources:boolean_ ->
  ?max_results:integer ->
  ?next_token:string_ ->
  ?filters:filter_list ->
  ?volume_ids:volume_id_string_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_volumes_modifications_request

val make_describe_volume_status_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?include_managed_resources:boolean_ ->
  ?volume_ids:volume_id_string_list ->
  ?next_token:string_ ->
  ?max_results:integer ->
  unit ->
  describe_volume_status_request

val make_describe_volume_attribute_request :
  ?dry_run:boolean_ ->
  volume_id:volume_id ->
  attribute:volume_attribute_name ->
  unit ->
  describe_volume_attribute_request

val make_describe_verified_access_trust_providers_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?next_token:next_token ->
  ?max_results:describe_verified_access_trust_providers_max_results ->
  ?verified_access_trust_provider_ids:verified_access_trust_provider_id_list ->
  unit ->
  describe_verified_access_trust_providers_request

val make_describe_verified_access_instances_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?next_token:next_token ->
  ?max_results:describe_verified_access_instances_max_results ->
  ?verified_access_instance_ids:verified_access_instance_id_list ->
  unit ->
  describe_verified_access_instances_request

val make_describe_verified_access_instance_logging_configurations_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?next_token:next_token ->
  ?max_results:describe_verified_access_instance_logging_configurations_max_results ->
  ?verified_access_instance_ids:verified_access_instance_id_list ->
  unit ->
  describe_verified_access_instance_logging_configurations_request

val make_describe_verified_access_groups_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?next_token:next_token ->
  ?max_results:describe_verified_access_group_max_results ->
  ?verified_access_instance_id:verified_access_instance_id ->
  ?verified_access_group_ids:verified_access_group_id_list ->
  unit ->
  describe_verified_access_groups_request

val make_describe_verified_access_endpoints_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?next_token:next_token ->
  ?max_results:describe_verified_access_endpoints_max_results ->
  ?verified_access_group_id:verified_access_group_id ->
  ?verified_access_instance_id:verified_access_instance_id ->
  ?verified_access_endpoint_ids:verified_access_endpoint_id_list ->
  unit ->
  describe_verified_access_endpoints_request

val make_describe_trunk_interface_associations_request :
  ?max_results:describe_trunk_interface_associations_max_results ->
  ?next_token:string_ ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?association_ids:trunk_interface_association_id_list ->
  unit ->
  describe_trunk_interface_associations_request

val make_describe_transit_gateways_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_ids:transit_gateway_id_string_list ->
  unit ->
  describe_transit_gateways_request

val make_describe_transit_gateway_vpc_attachments_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_attachment_ids:transit_gateway_attachment_id_string_list ->
  unit ->
  describe_transit_gateway_vpc_attachments_request

val make_describe_transit_gateway_route_tables_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_route_table_ids:transit_gateway_route_table_id_string_list ->
  unit ->
  describe_transit_gateway_route_tables_request

val make_describe_transit_gateway_route_table_announcements_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_route_table_announcement_ids:
    transit_gateway_route_table_announcement_id_string_list ->
  unit ->
  describe_transit_gateway_route_table_announcements_request

val make_describe_transit_gateway_policy_tables_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_policy_table_ids:transit_gateway_policy_table_id_string_list ->
  unit ->
  describe_transit_gateway_policy_tables_request

val make_describe_transit_gateway_peering_attachments_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_attachment_ids:transit_gateway_attachment_id_string_list ->
  unit ->
  describe_transit_gateway_peering_attachments_request

val make_describe_transit_gateway_multicast_domains_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_multicast_domain_ids:transit_gateway_multicast_domain_id_string_list ->
  unit ->
  describe_transit_gateway_multicast_domains_request

val make_describe_transit_gateway_metering_policies_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_metering_policy_ids:transit_gateway_metering_policy_id_string_list ->
  unit ->
  describe_transit_gateway_metering_policies_request

val make_describe_transit_gateway_connects_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_attachment_ids:transit_gateway_attachment_id_string_list ->
  unit ->
  describe_transit_gateway_connects_request

val make_describe_transit_gateway_connect_peers_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_connect_peer_ids:transit_gateway_connect_peer_id_string_list ->
  unit ->
  describe_transit_gateway_connect_peers_request

val make_describe_transit_gateway_attachments_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:transit_gateway_max_results ->
  ?filters:filter_list ->
  ?transit_gateway_attachment_ids:transit_gateway_attachment_id_string_list ->
  unit ->
  describe_transit_gateway_attachments_request

val make_describe_traffic_mirror_targets_request :
  ?next_token:next_token ->
  ?max_results:traffic_mirroring_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?traffic_mirror_target_ids:traffic_mirror_target_id_list ->
  unit ->
  describe_traffic_mirror_targets_request

val make_describe_traffic_mirror_sessions_request :
  ?next_token:next_token ->
  ?max_results:traffic_mirroring_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?traffic_mirror_session_ids:traffic_mirror_session_id_list ->
  unit ->
  describe_traffic_mirror_sessions_request

val make_describe_traffic_mirror_filters_request :
  ?next_token:next_token ->
  ?max_results:traffic_mirroring_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?traffic_mirror_filter_ids:traffic_mirror_filter_id_list ->
  unit ->
  describe_traffic_mirror_filters_request

val make_describe_traffic_mirror_filter_rules_request :
  ?next_token:next_token ->
  ?max_results:traffic_mirroring_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?traffic_mirror_filter_id:traffic_mirror_filter_id ->
  ?traffic_mirror_filter_rule_ids:traffic_mirror_filter_rule_id_list ->
  unit ->
  describe_traffic_mirror_filter_rules_request

val make_describe_tags_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_tags_request

val make_describe_subnets_request :
  ?dry_run:boolean_ ->
  ?max_results:describe_subnets_max_results ->
  ?next_token:string_ ->
  ?subnet_ids:subnet_id_string_list ->
  ?filters:filter_list ->
  unit ->
  describe_subnets_request

val make_describe_store_image_tasks_request :
  ?max_results:describe_store_image_tasks_request_max_results ->
  ?next_token:string_ ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?image_ids:image_id_list ->
  unit ->
  describe_store_image_tasks_request

val make_describe_stale_security_groups_request :
  ?next_token:describe_stale_security_groups_next_token ->
  ?max_results:describe_stale_security_groups_max_results ->
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  unit ->
  describe_stale_security_groups_request

val make_describe_spot_price_history_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?availability_zone:string_ ->
  ?filters:filter_list ->
  ?product_descriptions:product_description_list ->
  ?instance_types:instance_type_list ->
  ?end_time:date_time ->
  ?start_time:date_time ->
  ?dry_run:boolean_ ->
  ?availability_zone_id:availability_zone_id ->
  unit ->
  describe_spot_price_history_request

val make_describe_spot_instance_requests_request :
  ?filters:filter_list ->
  ?spot_instance_request_ids:spot_instance_request_id_list ->
  ?dry_run:boolean_ ->
  ?max_results:integer ->
  ?next_token:string_ ->
  unit ->
  describe_spot_instance_requests_request

val make_describe_spot_fleet_requests_response :
  ?spot_fleet_request_configs:spot_fleet_request_config_set ->
  ?next_token:string_ ->
  unit ->
  describe_spot_fleet_requests_response

val make_describe_spot_fleet_requests_request :
  ?max_results:integer ->
  ?next_token:string_ ->
  ?spot_fleet_request_ids:spot_fleet_request_id_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_spot_fleet_requests_request

val make_describe_spot_fleet_request_history_response :
  ?start_time:date_time ->
  ?spot_fleet_request_id:string_ ->
  ?next_token:string_ ->
  ?last_evaluated_time:date_time ->
  ?history_records:history_records ->
  unit ->
  describe_spot_fleet_request_history_response

val make_describe_spot_fleet_request_history_request :
  ?max_results:describe_spot_fleet_request_history_max_results ->
  ?next_token:string_ ->
  ?event_type:event_type ->
  ?dry_run:boolean_ ->
  start_time:date_time ->
  spot_fleet_request_id:spot_fleet_request_id ->
  unit ->
  describe_spot_fleet_request_history_request

val make_active_instance :
  ?instance_health:instance_health_status ->
  ?spot_instance_request_id:string_ ->
  ?instance_type:string_ ->
  ?instance_id:string_ ->
  unit ->
  active_instance

val make_describe_spot_fleet_instances_response :
  ?spot_fleet_request_id:string_ ->
  ?next_token:string_ ->
  ?active_instances:active_instance_set ->
  unit ->
  describe_spot_fleet_instances_response

val make_describe_spot_fleet_instances_request :
  ?max_results:describe_spot_fleet_instances_max_results ->
  ?next_token:string_ ->
  ?dry_run:boolean_ ->
  spot_fleet_request_id:spot_fleet_request_id ->
  unit ->
  describe_spot_fleet_instances_request

val make_describe_spot_datafeed_subscription_request :
  ?dry_run:boolean_ -> unit -> describe_spot_datafeed_subscription_request

val make_describe_snapshots_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?snapshot_ids:snapshot_id_string_list ->
  ?restorable_by_user_ids:restorable_by_string_list ->
  ?owner_ids:owner_string_list ->
  ?next_token:string_ ->
  ?max_results:integer ->
  unit ->
  describe_snapshots_request

val make_describe_snapshot_tier_status_request :
  ?max_results:describe_snapshot_tier_status_max_results ->
  ?next_token:string_ ->
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  unit ->
  describe_snapshot_tier_status_request

val make_describe_snapshot_attribute_request :
  ?dry_run:boolean_ ->
  snapshot_id:snapshot_id ->
  attribute:snapshot_attribute_name ->
  unit ->
  describe_snapshot_attribute_request

val make_describe_service_link_virtual_interfaces_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:service_link_max_results ->
  ?filters:filter_list ->
  ?service_link_virtual_interface_ids:service_link_virtual_interface_id_set ->
  unit ->
  describe_service_link_virtual_interfaces_request

val make_describe_security_groups_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?max_results:describe_security_groups_max_results ->
  ?next_token:string_ ->
  ?group_names:group_name_string_list ->
  ?group_ids:group_id_string_list ->
  unit ->
  describe_security_groups_request

val make_describe_security_group_vpc_associations_request :
  ?dry_run:boolean_ ->
  ?max_results:describe_security_group_vpc_associations_max_results ->
  ?next_token:string_ ->
  ?filters:filter_list ->
  unit ->
  describe_security_group_vpc_associations_request

val make_describe_security_group_rules_request :
  ?max_results:describe_security_group_rules_max_results ->
  ?next_token:string_ ->
  ?dry_run:boolean_ ->
  ?security_group_rule_ids:security_group_rule_id_list ->
  ?filters:filter_list ->
  unit ->
  describe_security_group_rules_request

val make_describe_security_group_references_request :
  ?dry_run:boolean_ -> group_id:group_ids -> unit -> describe_security_group_references_request

val make_describe_secondary_subnets_request :
  ?secondary_subnet_ids:secondary_subnet_id_list ->
  ?next_token:string_ ->
  ?max_results:describe_secondary_subnets_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_secondary_subnets_request

val make_describe_secondary_networks_request :
  ?secondary_network_ids:secondary_network_id_list ->
  ?next_token:string_ ->
  ?max_results:describe_secondary_networks_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_secondary_networks_request

val make_describe_secondary_interfaces_request :
  ?secondary_interface_ids:secondary_interface_id_list ->
  ?next_token:string_ ->
  ?max_results:describe_secondary_interfaces_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_secondary_interfaces_request

val make_describe_scheduled_instances_request :
  ?slot_start_time_range:slot_start_time_range_request ->
  ?scheduled_instance_ids:scheduled_instance_id_request_set ->
  ?next_token:string_ ->
  ?max_results:integer ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_scheduled_instances_request

val make_describe_scheduled_instance_availability_request :
  ?next_token:string_ ->
  ?min_slot_duration_in_hours:integer ->
  ?max_slot_duration_in_hours:integer ->
  ?max_results:describe_scheduled_instance_availability_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  recurrence:scheduled_instance_recurrence_request ->
  first_slot_start_time_range:slot_date_time_range_request ->
  unit ->
  describe_scheduled_instance_availability_request

val make_describe_route_tables_request :
  ?filters:filter_list ->
  ?route_table_ids:route_table_id_string_list ->
  ?dry_run:boolean_ ->
  ?max_results:describe_route_tables_max_results ->
  ?next_token:string_ ->
  unit ->
  describe_route_tables_request

val make_describe_route_servers_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:route_server_max_results ->
  ?next_token:string_ ->
  ?route_server_ids:route_server_ids_list ->
  unit ->
  describe_route_servers_request

val make_describe_route_server_peers_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:route_server_max_results ->
  ?next_token:string_ ->
  ?route_server_peer_ids:route_server_peer_ids_list ->
  unit ->
  describe_route_server_peers_request

val make_describe_route_server_endpoints_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:route_server_max_results ->
  ?next_token:string_ ->
  ?route_server_endpoint_ids:route_server_endpoint_ids_list ->
  unit ->
  describe_route_server_endpoints_request

val make_describe_reserved_instances_request :
  ?offering_type:offering_type_values ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?reserved_instances_ids:reserved_instances_id_string_list ->
  ?offering_class:offering_class_type ->
  unit ->
  describe_reserved_instances_request

val make_describe_reserved_instances_offerings_request :
  ?max_results:integer ->
  ?next_token:string_ ->
  ?offering_type:offering_type_values ->
  ?instance_tenancy:tenancy ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?availability_zone_id:availability_zone_id ->
  ?reserved_instances_offering_ids:reserved_instances_offering_id_string_list ->
  ?product_description:ri_product_description ->
  ?offering_class:offering_class_type ->
  ?min_duration:long ->
  ?max_instance_count:integer ->
  ?max_duration:long ->
  ?instance_type:instance_type ->
  ?include_marketplace:boolean_ ->
  ?availability_zone:string_ ->
  unit ->
  describe_reserved_instances_offerings_request

val make_describe_reserved_instances_modifications_request :
  ?filters:filter_list ->
  ?next_token:string_ ->
  ?reserved_instances_modification_ids:reserved_instances_modification_id_string_list ->
  unit ->
  describe_reserved_instances_modifications_request

val make_describe_reserved_instances_listings_request :
  ?filters:filter_list ->
  ?reserved_instances_listing_id:reserved_instances_listing_id ->
  ?reserved_instances_id:reservation_id ->
  unit ->
  describe_reserved_instances_listings_request

val make_describe_replace_root_volume_tasks_request :
  ?dry_run:boolean_ ->
  ?next_token:next_token ->
  ?max_results:describe_replace_root_volume_tasks_max_results ->
  ?filters:filter_list ->
  ?replace_root_volume_task_ids:replace_root_volume_task_ids ->
  unit ->
  describe_replace_root_volume_tasks_request

val make_describe_regions_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?all_regions:boolean_ ->
  ?region_names:region_name_string_list ->
  unit ->
  describe_regions_request

val make_describe_public_ipv4_pools_request :
  ?filters:filter_list ->
  ?max_results:pool_max_results ->
  ?next_token:next_token ->
  ?pool_ids:public_ipv4_pool_id_string_list ->
  unit ->
  describe_public_ipv4_pools_request

val make_describe_principal_id_format_request :
  ?next_token:string_ ->
  ?max_results:describe_principal_id_format_max_results ->
  ?resources:resource_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_principal_id_format_request

val make_describe_prefix_lists_request :
  ?prefix_list_ids:prefix_list_resource_id_string_list ->
  ?next_token:string_ ->
  ?max_results:integer ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_prefix_lists_request

val make_describe_placement_groups_request :
  ?filters:filter_list ->
  ?group_names:placement_group_string_list ->
  ?dry_run:boolean_ ->
  ?group_ids:placement_group_id_string_list ->
  unit ->
  describe_placement_groups_request

val make_describe_outpost_lags_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:outpost_lag_max_results ->
  ?filters:filter_list ->
  ?outpost_lag_ids:outpost_lag_id_set ->
  unit ->
  describe_outpost_lags_request

val make_describe_network_interfaces_request :
  ?filters:filter_list ->
  ?network_interface_ids:network_interface_id_list ->
  ?dry_run:boolean_ ->
  ?include_managed_resources:boolean_ ->
  ?max_results:describe_network_interfaces_max_results ->
  ?next_token:string_ ->
  unit ->
  describe_network_interfaces_request

val make_describe_network_interface_permissions_request :
  ?max_results:describe_network_interface_permissions_max_results ->
  ?next_token:string_ ->
  ?filters:filter_list ->
  ?network_interface_permission_ids:network_interface_permission_id_list ->
  unit ->
  describe_network_interface_permissions_request

val make_describe_network_interface_attribute_request :
  ?attribute:network_interface_attribute ->
  ?dry_run:boolean_ ->
  network_interface_id:network_interface_id ->
  unit ->
  describe_network_interface_attribute_request

val make_describe_network_insights_paths_request :
  ?next_token:next_token ->
  ?dry_run:boolean_ ->
  ?max_results:network_insights_max_results ->
  ?filters:filter_list ->
  ?network_insights_path_ids:network_insights_path_id_list ->
  unit ->
  describe_network_insights_paths_request

val make_describe_network_insights_analyses_request :
  ?next_token:next_token ->
  ?dry_run:boolean_ ->
  ?max_results:network_insights_max_results ->
  ?filters:filter_list ->
  ?analysis_end_time:millisecond_date_time ->
  ?analysis_start_time:millisecond_date_time ->
  ?network_insights_path_id:network_insights_path_id ->
  ?network_insights_analysis_ids:network_insights_analysis_id_list ->
  unit ->
  describe_network_insights_analyses_request

val make_describe_network_insights_access_scopes_request :
  ?next_token:next_token ->
  ?dry_run:boolean_ ->
  ?max_results:network_insights_max_results ->
  ?filters:filter_list ->
  ?network_insights_access_scope_ids:network_insights_access_scope_id_list ->
  unit ->
  describe_network_insights_access_scopes_request

val make_describe_network_insights_access_scope_analyses_request :
  ?next_token:next_token ->
  ?dry_run:boolean_ ->
  ?max_results:network_insights_max_results ->
  ?filters:filter_list ->
  ?analysis_start_time_end:millisecond_date_time ->
  ?analysis_start_time_begin:millisecond_date_time ->
  ?network_insights_access_scope_id:network_insights_access_scope_id ->
  ?network_insights_access_scope_analysis_ids:network_insights_access_scope_analysis_id_list ->
  unit ->
  describe_network_insights_access_scope_analyses_request

val make_describe_network_acls_request :
  ?filters:filter_list ->
  ?network_acl_ids:network_acl_id_string_list ->
  ?dry_run:boolean_ ->
  ?max_results:describe_network_acls_max_results ->
  ?next_token:string_ ->
  unit ->
  describe_network_acls_request

val make_describe_nat_gateways_request :
  ?next_token:string_ ->
  ?nat_gateway_ids:nat_gateway_id_string_list ->
  ?max_results:describe_nat_gateways_max_results ->
  ?filter:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_nat_gateways_request

val make_describe_moving_addresses_request :
  ?max_results:describe_moving_addresses_max_results ->
  ?filters:filter_list ->
  ?next_token:string_ ->
  ?public_ips:value_string_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_moving_addresses_request

val make_describe_managed_prefix_lists_request :
  ?prefix_list_ids:value_string_list ->
  ?next_token:next_token ->
  ?max_results:prefix_list_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_managed_prefix_lists_request

val make_describe_mac_modification_tasks_request :
  ?next_token:string_ ->
  ?max_results:describe_mac_modification_tasks_max_results ->
  ?mac_modification_task_ids:mac_modification_task_id_list ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_mac_modification_tasks_request

val make_describe_mac_hosts_request :
  ?next_token:string_ ->
  ?max_results:describe_mac_hosts_request_max_results ->
  ?host_ids:request_host_id_list ->
  ?filters:filter_list ->
  unit ->
  describe_mac_hosts_request

val make_describe_locked_snapshots_request :
  ?dry_run:boolean_ ->
  ?snapshot_ids:snapshot_id_string_list ->
  ?next_token:string_ ->
  ?max_results:describe_locked_snapshots_max_results ->
  ?filters:filter_list ->
  unit ->
  describe_locked_snapshots_request

val make_describe_local_gateways_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:local_gateway_max_results ->
  ?filters:filter_list ->
  ?local_gateway_ids:local_gateway_id_set ->
  unit ->
  describe_local_gateways_request

val make_describe_local_gateway_virtual_interfaces_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:local_gateway_max_results ->
  ?filters:filter_list ->
  ?local_gateway_virtual_interface_ids:local_gateway_virtual_interface_id_set ->
  unit ->
  describe_local_gateway_virtual_interfaces_request

val make_describe_local_gateway_virtual_interface_groups_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:local_gateway_max_results ->
  ?filters:filter_list ->
  ?local_gateway_virtual_interface_group_ids:local_gateway_virtual_interface_group_id_set ->
  unit ->
  describe_local_gateway_virtual_interface_groups_request

val make_describe_local_gateway_route_tables_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:local_gateway_max_results ->
  ?filters:filter_list ->
  ?local_gateway_route_table_ids:local_gateway_route_table_id_set ->
  unit ->
  describe_local_gateway_route_tables_request

val make_describe_local_gateway_route_table_vpc_associations_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:local_gateway_max_results ->
  ?filters:filter_list ->
  ?local_gateway_route_table_vpc_association_ids:local_gateway_route_table_vpc_association_id_set ->
  unit ->
  describe_local_gateway_route_table_vpc_associations_request

val make_describe_local_gateway_route_table_virtual_interface_group_associations_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:local_gateway_max_results ->
  ?filters:filter_list ->
  ?local_gateway_route_table_virtual_interface_group_association_ids:
    local_gateway_route_table_virtual_interface_group_association_id_set ->
  unit ->
  describe_local_gateway_route_table_virtual_interface_group_associations_request

val make_describe_launch_templates_request :
  ?include_managed_resources:boolean_ ->
  ?max_results:describe_launch_templates_max_results ->
  ?next_token:string_ ->
  ?filters:filter_list ->
  ?launch_template_names:launch_template_name_string_list ->
  ?launch_template_ids:launch_template_id_string_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_launch_templates_request

val make_describe_launch_template_versions_request :
  ?include_managed_resources:boolean_ ->
  ?resolve_alias:boolean_ ->
  ?filters:filter_list ->
  ?max_results:integer ->
  ?next_token:string_ ->
  ?max_version:string_ ->
  ?min_version:string_ ->
  ?versions:version_string_list ->
  ?launch_template_name:launch_template_name ->
  ?launch_template_id:launch_template_id ->
  ?dry_run:boolean_ ->
  unit ->
  describe_launch_template_versions_request

val make_describe_key_pairs_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?include_public_key:boolean_ ->
  ?key_pair_ids:key_pair_id_string_list ->
  ?key_names:key_name_string_list ->
  unit ->
  describe_key_pairs_request

val make_describe_ipv6_pools_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?max_results:ipv6_pool_max_results ->
  ?next_token:next_token ->
  ?pool_ids:ipv6_pool_id_list ->
  unit ->
  describe_ipv6_pools_request

val make_describe_ipams_request :
  ?ipam_ids:value_string_list ->
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipams_request

val make_describe_ipam_scopes_request :
  ?ipam_scope_ids:value_string_list ->
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipam_scopes_request

val make_describe_ipam_resource_discovery_associations_request :
  ?filters:filter_list ->
  ?max_results:ipam_max_results ->
  ?next_token:next_token ->
  ?ipam_resource_discovery_association_ids:value_string_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipam_resource_discovery_associations_request

val make_describe_ipam_resource_discoveries_request :
  ?filters:filter_list ->
  ?max_results:ipam_max_results ->
  ?next_token:next_token ->
  ?ipam_resource_discovery_ids:value_string_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipam_resource_discoveries_request

val make_describe_ipam_prefix_list_resolvers_request :
  ?ipam_prefix_list_resolver_ids:value_string_list ->
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipam_prefix_list_resolvers_request

val make_describe_ipam_prefix_list_resolver_targets_request :
  ?ipam_prefix_list_resolver_id:ipam_prefix_list_resolver_id ->
  ?ipam_prefix_list_resolver_target_ids:value_string_list ->
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipam_prefix_list_resolver_targets_request

val make_describe_ipam_pools_request :
  ?ipam_pool_ids:value_string_list ->
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipam_pools_request

val make_describe_ipam_pool_allocations_request :
  ?next_token:next_token ->
  ?max_results:describe_ipam_pool_allocations_max_results ->
  ?filters:filter_list ->
  ?ipam_pool_allocation_ids:value_string_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipam_pool_allocations_request

val make_describe_ipam_policies_request :
  ?ipam_policy_ids:value_string_list ->
  ?next_token:next_token ->
  ?max_results:ipam_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipam_policies_request

val make_describe_ipam_external_resource_verification_tokens_request :
  ?ipam_external_resource_verification_token_ids:value_string_list ->
  ?max_results:ipam_max_results ->
  ?next_token:next_token ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipam_external_resource_verification_tokens_request

val make_describe_ipam_byoasn_request :
  ?next_token:next_token ->
  ?max_results:describe_ipam_byoasn_max_results ->
  ?dry_run:boolean_ ->
  unit ->
  describe_ipam_byoasn_request

val make_describe_internet_gateways_request :
  ?filters:filter_list ->
  ?internet_gateway_ids:internet_gateway_id_list ->
  ?dry_run:boolean_ ->
  ?max_results:describe_internet_gateways_max_results ->
  ?next_token:string_ ->
  unit ->
  describe_internet_gateways_request

val make_describe_instances_request :
  ?max_results:integer ->
  ?next_token:string_ ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?include_managed_resources:boolean_ ->
  ?instance_ids:instance_id_string_list ->
  unit ->
  describe_instances_request

val make_describe_instance_types_request :
  ?include_unsupported_in_region:include_unsupported_in_region ->
  ?next_token:next_token ->
  ?max_results:dit_max_results ->
  ?filters:filter_list ->
  ?instance_types:request_instance_type_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_instance_types_request

val make_describe_instance_type_offerings_request :
  ?next_token:next_token ->
  ?max_results:dito_max_results ->
  ?filters:filter_list ->
  ?location_type:location_type ->
  ?dry_run:boolean_ ->
  unit ->
  describe_instance_type_offerings_request

val make_describe_instance_topology_request :
  ?filters:filter_list ->
  ?group_names:describe_instance_topology_group_name_set ->
  ?instance_ids:describe_instance_topology_instance_id_set ->
  ?max_results:describe_instance_topology_max_results ->
  ?next_token:string_ ->
  ?dry_run:boolean_ ->
  unit ->
  describe_instance_topology_request

val make_describe_instance_status_request :
  ?include_all_instances:boolean_ ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?include_managed_resources:boolean_ ->
  ?next_token:string_ ->
  ?max_results:integer ->
  ?instance_ids:instance_id_string_list ->
  unit ->
  describe_instance_status_request

val make_describe_instance_sql_ha_states_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:describe_instance_sql_ha_states_request_max_results_integer ->
  ?next_token:next_token ->
  ?instance_ids:instance_id_string_list ->
  unit ->
  describe_instance_sql_ha_states_request

val make_describe_instance_sql_ha_history_states_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:describe_instance_sql_ha_states_request_max_results_integer ->
  ?next_token:next_token ->
  ?end_time:millisecond_date_time ->
  ?start_time:millisecond_date_time ->
  ?instance_ids:instance_id_string_list ->
  unit ->
  describe_instance_sql_ha_history_states_request

val make_describe_instance_image_metadata_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:describe_instance_image_metadata_max_results ->
  ?instance_ids:instance_id_string_list ->
  ?filters:filter_list ->
  unit ->
  describe_instance_image_metadata_request

val make_describe_instance_event_windows_request :
  ?next_token:string_ ->
  ?max_results:result_range ->
  ?filters:filter_list ->
  ?instance_event_window_ids:instance_event_window_id_set ->
  ?dry_run:boolean_ ->
  unit ->
  describe_instance_event_windows_request

val make_describe_instance_event_notification_attributes_request :
  ?dry_run:boolean_ -> unit -> describe_instance_event_notification_attributes_request

val make_describe_instance_credit_specifications_request :
  ?next_token:string_ ->
  ?max_results:describe_instance_credit_specifications_max_results ->
  ?instance_ids:instance_id_string_list ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_instance_credit_specifications_request

val make_describe_instance_connect_endpoints_request :
  ?instance_connect_endpoint_ids:value_string_list ->
  ?filters:filter_list ->
  ?next_token:next_token ->
  ?max_results:instance_connect_endpoint_max_results ->
  ?dry_run:boolean_ ->
  unit ->
  describe_instance_connect_endpoints_request

val make_describe_instance_attribute_request :
  ?dry_run:boolean_ ->
  attribute:instance_attribute_name ->
  instance_id:instance_id ->
  unit ->
  describe_instance_attribute_request

val make_describe_import_snapshot_tasks_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?import_task_ids:import_snapshot_task_id_list ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_import_snapshot_tasks_request

val make_describe_import_image_tasks_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?import_task_ids:import_task_id_list ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_import_image_tasks_request

val make_describe_images_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:integer ->
  ?include_disabled:boolean_ ->
  ?include_deprecated:boolean_ ->
  ?owners:owner_string_list ->
  ?image_ids:image_id_string_list ->
  ?executable_users:executable_by_string_list ->
  unit ->
  describe_images_request

val make_describe_image_usage_reports_request :
  ?max_results:describe_image_usage_reports_max_results ->
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?next_token:string_ ->
  ?report_ids:image_usage_report_id_string_list ->
  ?image_ids:describe_image_usage_reports_image_id_string_list ->
  unit ->
  describe_image_usage_reports_request

val make_describe_image_usage_report_entries_request :
  ?max_results:describe_image_usage_report_entries_max_results ->
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?next_token:string_ ->
  ?report_ids:image_usage_report_id_string_list ->
  ?image_ids:describe_image_usage_reports_image_id_string_list ->
  unit ->
  describe_image_usage_report_entries_request

val make_describe_image_references_request :
  ?max_results:describe_image_references_max_results ->
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?resource_types:resource_type_request_list ->
  ?include_all_resource_types:boolean_ ->
  image_ids:describe_image_references_image_id_string_list ->
  unit ->
  describe_image_references_request

val make_describe_image_attribute_request :
  ?dry_run:boolean_ ->
  image_id:image_id ->
  attribute:image_attribute_name ->
  unit ->
  describe_image_attribute_request

val make_describe_identity_id_format_request :
  ?resource:string_ -> principal_arn:string_ -> unit -> describe_identity_id_format_request

val make_describe_id_format_request : ?resource:string_ -> unit -> describe_id_format_request

val make_describe_iam_instance_profile_associations_request :
  ?next_token:next_token ->
  ?max_results:describe_iam_instance_profile_associations_max_results ->
  ?filters:filter_list ->
  ?association_ids:association_id_list ->
  unit ->
  describe_iam_instance_profile_associations_request

val make_describe_hosts_request :
  ?filter:filter_list ->
  ?max_results:integer ->
  ?next_token:string_ ->
  ?host_ids:request_host_id_list ->
  unit ->
  describe_hosts_request

val make_describe_host_reservations_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?host_reservation_id_set:host_reservation_id_set ->
  ?filter:filter_list ->
  unit ->
  describe_host_reservations_request

val make_describe_host_reservation_offerings_request :
  ?offering_id:offering_id ->
  ?next_token:string_ ->
  ?min_duration:integer ->
  ?max_results:describe_host_reservations_max_results ->
  ?max_duration:integer ->
  ?filter:filter_list ->
  unit ->
  describe_host_reservation_offerings_request

val make_describe_fpga_images_request :
  ?max_results:describe_fpga_images_max_results ->
  ?next_token:next_token ->
  ?filters:filter_list ->
  ?owners:owner_string_list ->
  ?fpga_image_ids:fpga_image_id_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_fpga_images_request

val make_describe_fpga_image_attribute_request :
  ?dry_run:boolean_ ->
  attribute:fpga_image_attribute_name ->
  fpga_image_id:fpga_image_id ->
  unit ->
  describe_fpga_image_attribute_request

val make_describe_flow_logs_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?flow_log_ids:flow_log_id_list ->
  ?filter:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_flow_logs_request

val make_describe_fleets_request :
  ?filters:filter_list ->
  ?fleet_ids:fleet_id_set ->
  ?next_token:string_ ->
  ?max_results:integer ->
  ?dry_run:boolean_ ->
  unit ->
  describe_fleets_request

val make_describe_fleet_instances_request :
  ?filters:filter_list ->
  ?next_token:string_ ->
  ?max_results:integer ->
  ?dry_run:boolean_ ->
  fleet_id:fleet_id ->
  unit ->
  describe_fleet_instances_request

val make_describe_fleet_history_request :
  ?next_token:string_ ->
  ?max_results:integer ->
  ?event_type:fleet_event_type ->
  ?dry_run:boolean_ ->
  start_time:date_time ->
  fleet_id:fleet_id ->
  unit ->
  describe_fleet_history_request

val make_describe_fast_snapshot_restore_success_item :
  ?disabled_time:millisecond_date_time ->
  ?disabling_time:millisecond_date_time ->
  ?enabled_time:millisecond_date_time ->
  ?optimizing_time:millisecond_date_time ->
  ?enabling_time:millisecond_date_time ->
  ?owner_alias:string_ ->
  ?owner_id:string_ ->
  ?state_transition_reason:string_ ->
  ?state:fast_snapshot_restore_state_code ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  ?snapshot_id:string_ ->
  unit ->
  describe_fast_snapshot_restore_success_item

val make_describe_fast_snapshot_restores_request :
  ?dry_run:boolean_ ->
  ?next_token:next_token ->
  ?max_results:describe_fast_snapshot_restores_max_results ->
  ?filters:filter_list ->
  unit ->
  describe_fast_snapshot_restores_request

val make_describe_fast_launch_images_success_item :
  ?state_transition_time:millisecond_date_time ->
  ?state_transition_reason:string_ ->
  ?state:fast_launch_state_code ->
  ?owner_id:string_ ->
  ?max_parallel_launches:integer ->
  ?launch_template:fast_launch_launch_template_specification_response ->
  ?snapshot_configuration:fast_launch_snapshot_configuration_response ->
  ?resource_type:fast_launch_resource_type ->
  ?image_id:image_id ->
  unit ->
  describe_fast_launch_images_success_item

val make_describe_fast_launch_images_request :
  ?dry_run:boolean_ ->
  ?next_token:next_token ->
  ?max_results:describe_fast_launch_images_request_max_results ->
  ?filters:filter_list ->
  ?image_ids:fast_launch_image_id_list ->
  unit ->
  describe_fast_launch_images_request

val make_describe_export_tasks_request :
  ?export_task_ids:export_task_id_string_list ->
  ?filters:filter_list ->
  unit ->
  describe_export_tasks_request

val make_describe_export_image_tasks_request :
  ?next_token:next_token ->
  ?max_results:describe_export_image_tasks_max_results ->
  ?export_image_task_ids:export_image_task_id_list ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_export_image_tasks_request

val make_describe_elastic_gpus_request :
  ?next_token:string_ ->
  ?max_results:describe_elastic_gpus_max_results ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?elastic_gpu_ids:elastic_gpu_id_set ->
  unit ->
  describe_elastic_gpus_request

val make_describe_egress_only_internet_gateways_request :
  ?filters:filter_list ->
  ?next_token:string_ ->
  ?max_results:describe_egress_only_internet_gateways_max_results ->
  ?egress_only_internet_gateway_ids:egress_only_internet_gateway_id_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_egress_only_internet_gateways_request

val make_describe_dhcp_options_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?max_results:describe_dhcp_options_max_results ->
  ?next_token:string_ ->
  ?dhcp_options_ids:dhcp_options_id_string_list ->
  unit ->
  describe_dhcp_options_request

val make_declarative_policies_report :
  ?tags:tag_list ->
  ?status:report_state ->
  ?end_time:millisecond_date_time ->
  ?start_time:millisecond_date_time ->
  ?target_id:string_ ->
  ?s3_prefix:string_ ->
  ?s3_bucket:string_ ->
  ?report_id:string_ ->
  unit ->
  declarative_policies_report

val make_describe_declarative_policies_reports_request :
  ?report_ids:value_string_list ->
  ?max_results:declarative_policies_max_results ->
  ?next_token:string_ ->
  ?dry_run:boolean_ ->
  unit ->
  describe_declarative_policies_reports_request

val make_customer_gateway :
  ?bgp_asn:string_ ->
  ?ip_address:string_ ->
  ?type_:string_ ->
  ?state:string_ ->
  ?customer_gateway_id:string_ ->
  ?bgp_asn_extended:string_ ->
  ?tags:tag_list ->
  ?device_name:string_ ->
  ?certificate_arn:string_ ->
  unit ->
  customer_gateway

val make_describe_customer_gateways_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?customer_gateway_ids:customer_gateway_id_string_list ->
  unit ->
  describe_customer_gateways_request

val make_describe_conversion_tasks_request :
  ?conversion_task_ids:conversion_id_string_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_conversion_tasks_request

val make_coip_pool :
  ?pool_arn:resource_arn ->
  ?tags:tag_list ->
  ?local_gateway_route_table_id:local_gateway_routetable_id ->
  ?pool_cidrs:value_string_list ->
  ?pool_id:ipv4_pool_coip_id ->
  unit ->
  coip_pool

val make_describe_coip_pools_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:coip_pool_max_results ->
  ?filters:filter_list ->
  ?pool_ids:coip_pool_id_set ->
  unit ->
  describe_coip_pools_request

val make_describe_client_vpn_target_networks_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?next_token:next_token ->
  ?max_results:describe_client_vpn_target_networks_max_results ->
  ?association_ids:value_string_list ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  describe_client_vpn_target_networks_request

val make_client_vpn_route_status :
  ?message:string_ -> ?code:client_vpn_route_status_code -> unit -> client_vpn_route_status

val make_client_vpn_route :
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  ?description:string_ ->
  ?status:client_vpn_route_status ->
  ?origin:string_ ->
  ?type_:string_ ->
  ?target_subnet:string_ ->
  ?destination_cidr:string_ ->
  ?client_vpn_endpoint_id:string_ ->
  unit ->
  client_vpn_route

val make_describe_client_vpn_routes_request :
  ?dry_run:boolean_ ->
  ?next_token:next_token ->
  ?max_results:describe_client_vpn_routes_max_results ->
  ?filters:filter_list ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  describe_client_vpn_routes_request

val make_describe_client_vpn_endpoints_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?next_token:next_token ->
  ?max_results:describe_client_vpn_endpoint_max_results ->
  ?client_vpn_endpoint_ids:client_vpn_endpoint_id_list ->
  unit ->
  describe_client_vpn_endpoints_request

val make_client_vpn_connection :
  ?posture_compliance_statuses:value_string_list ->
  ?connection_end_time:string_ ->
  ?status:client_vpn_connection_status ->
  ?common_name:string_ ->
  ?client_ipv6_address:string_ ->
  ?client_ip:string_ ->
  ?egress_packets:string_ ->
  ?ingress_packets:string_ ->
  ?egress_bytes:string_ ->
  ?ingress_bytes:string_ ->
  ?connection_established_time:string_ ->
  ?username:string_ ->
  ?connection_id:string_ ->
  ?timestamp:string_ ->
  ?client_vpn_endpoint_id:string_ ->
  unit ->
  client_vpn_connection

val make_describe_client_vpn_connections_request :
  ?dry_run:boolean_ ->
  ?max_results:describe_client_vpn_connections_max_results ->
  ?next_token:next_token ->
  ?filters:filter_list ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  describe_client_vpn_connections_request

val make_authorization_rule :
  ?status:client_vpn_authorization_rule_status ->
  ?destination_cidr:string_ ->
  ?access_all:boolean_ ->
  ?group_id:string_ ->
  ?description:string_ ->
  ?client_vpn_endpoint_id:string_ ->
  unit ->
  authorization_rule

val make_describe_client_vpn_authorization_rules_request :
  ?max_results:describe_client_vpn_authorization_rules_max_results ->
  ?filters:filter_list ->
  ?next_token:next_token ->
  ?dry_run:boolean_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  describe_client_vpn_authorization_rules_request

val make_classic_link_instance :
  ?vpc_id:string_ ->
  ?tags:tag_list ->
  ?instance_id:string_ ->
  ?groups:group_identifier_list ->
  unit ->
  classic_link_instance

val make_describe_classic_link_instances_request :
  ?max_results:describe_classic_link_instances_max_results ->
  ?next_token:string_ ->
  ?filters:filter_list ->
  ?instance_ids:instance_id_string_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_classic_link_instances_request

val make_carrier_gateway :
  ?tags:tag_list ->
  ?owner_id:string_ ->
  ?state:carrier_gateway_state ->
  ?vpc_id:vpc_id ->
  ?carrier_gateway_id:carrier_gateway_id ->
  unit ->
  carrier_gateway

val make_describe_carrier_gateways_request :
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:carrier_gateway_max_results ->
  ?filters:filter_list ->
  ?carrier_gateway_ids:carrier_gateway_id_set ->
  unit ->
  describe_carrier_gateways_request

val make_describe_capacity_reservations_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:describe_capacity_reservations_max_results ->
  ?next_token:string_ ->
  ?capacity_reservation_ids:capacity_reservation_id_set ->
  unit ->
  describe_capacity_reservations_request

val make_capacity_reservation_topology :
  ?availability_zone:string_ ->
  ?availability_zone_id:string_ ->
  ?network_nodes:network_node_set ->
  ?group_name:string_ ->
  ?instance_type:string_ ->
  ?state:string_ ->
  ?capacity_block_id:string_ ->
  ?capacity_reservation_id:string_ ->
  unit ->
  capacity_reservation_topology

val make_describe_capacity_reservation_topology_request :
  ?filters:filter_list ->
  ?capacity_reservation_ids:capacity_reservation_id_set ->
  ?max_results:describe_capacity_reservation_topology_max_results ->
  ?next_token:string_ ->
  ?dry_run:boolean_ ->
  unit ->
  describe_capacity_reservation_topology_request

val make_capacity_reservation_fleet :
  ?tags:tag_list ->
  ?instance_type_specifications:fleet_capacity_reservation_set ->
  ?allocation_strategy:string_ ->
  ?instance_match_criteria:fleet_instance_match_criteria ->
  ?create_time:millisecond_date_time ->
  ?end_date:millisecond_date_time ->
  ?tenancy:fleet_capacity_reservation_tenancy ->
  ?total_fulfilled_capacity:double ->
  ?total_target_capacity:integer ->
  ?state:capacity_reservation_fleet_state ->
  ?capacity_reservation_fleet_arn:string_ ->
  ?capacity_reservation_fleet_id:capacity_reservation_fleet_id ->
  unit ->
  capacity_reservation_fleet

val make_describe_capacity_reservation_fleets_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:describe_capacity_reservation_fleets_max_results ->
  ?next_token:string_ ->
  ?capacity_reservation_fleet_ids:capacity_reservation_fleet_id_set ->
  unit ->
  describe_capacity_reservation_fleets_request

val make_capacity_reservation_configuration :
  ?reservation_state:string_ ->
  ?instance_count:integer ->
  unit ->
  capacity_reservation_configuration

val make_cancellation_terms :
  ?charge_end_date:millisecond_date_time ->
  ?charge_commitment_duration_hours:boxed_long ->
  ?committed_instance_count:boxed_integer ->
  ?reservation_state:string_ ->
  ?cancellation_type:apply_cancellation_charges ->
  unit ->
  cancellation_terms

val make_capacity_reservation_cancellation_quote :
  ?tags:tag_list ->
  ?cancellation_terms:cancellation_terms_set ->
  ?current_configuration:capacity_reservation_configuration ->
  ?quote_state:capacity_reservation_cancellation_quote_state ->
  ?expiration_time:millisecond_date_time ->
  ?create_time:millisecond_date_time ->
  ?capacity_reservation_id:capacity_reservation_id ->
  ?capacity_reservation_cancellation_quote_id:capacity_reservation_cancellation_quote_id ->
  unit ->
  capacity_reservation_cancellation_quote

val make_describe_capacity_reservation_cancellation_quotes_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:describe_capacity_reservation_cancellation_quotes_request_max_results ->
  ?capacity_reservation_cancellation_quote_ids:capacity_reservation_cancellation_quote_id_set ->
  unit ->
  describe_capacity_reservation_cancellation_quotes_request

val make_capacity_reservation_info :
  ?availability_zone_id:availability_zone_id ->
  ?tenancy:capacity_reservation_tenancy ->
  ?availability_zone:availability_zone_name ->
  ?instance_type:string_ ->
  unit ->
  capacity_reservation_info

val make_capacity_reservation_billing_request :
  ?capacity_reservation_info:capacity_reservation_info ->
  ?status_message:string_ ->
  ?status:capacity_reservation_billing_request_status ->
  ?last_update_time:millisecond_date_time ->
  ?unused_reservation_billing_owner_id:account_i_d ->
  ?requested_by:string_ ->
  ?capacity_reservation_id:string_ ->
  unit ->
  capacity_reservation_billing_request

val make_describe_capacity_reservation_billing_requests_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:describe_capacity_reservation_billing_requests_request_max_results ->
  ?next_token:string_ ->
  ?capacity_reservation_ids:capacity_reservation_id_set ->
  role:caller_role ->
  unit ->
  describe_capacity_reservation_billing_requests_request

val make_capacity_manager_data_export_response :
  ?tags:tag_list ->
  ?latest_delivery_time:millisecond_date_time ->
  ?latest_delivery_s3_location_uri:string_ ->
  ?latest_delivery_status_message:string_ ->
  ?latest_delivery_status:capacity_manager_data_export_status ->
  ?create_time:millisecond_date_time ->
  ?output_format:output_format ->
  ?schedule:schedule ->
  ?s3_bucket_prefix:string_ ->
  ?s3_bucket_name:string_ ->
  ?capacity_manager_data_export_id:capacity_manager_data_export_id ->
  unit ->
  capacity_manager_data_export_response

val make_describe_capacity_manager_data_exports_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?next_token:string_ ->
  ?max_results:describe_capacity_manager_data_exports_request_max_results ->
  ?capacity_manager_data_export_ids:capacity_manager_data_export_id_set ->
  unit ->
  describe_capacity_manager_data_exports_request

val make_describe_capacity_blocks_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:describe_capacity_blocks_max_results ->
  ?next_token:string_ ->
  ?capacity_block_ids:capacity_block_ids ->
  unit ->
  describe_capacity_blocks_request

val make_capacity_reservation_status :
  ?total_unavailable_capacity:integer ->
  ?total_available_capacity:integer ->
  ?total_capacity:integer ->
  ?capacity_reservation_id:capacity_reservation_id ->
  unit ->
  capacity_reservation_status

val make_capacity_block_status :
  ?capacity_reservation_statuses:capacity_reservation_status_set ->
  ?total_unavailable_capacity:integer ->
  ?total_available_capacity:integer ->
  ?total_capacity:integer ->
  ?interconnect_status:capacity_block_interconnect_status ->
  ?capacity_block_id:capacity_block_id ->
  unit ->
  capacity_block_status

val make_describe_capacity_block_status_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:describe_capacity_block_status_max_results ->
  ?next_token:string_ ->
  ?capacity_block_ids:capacity_block_ids ->
  unit ->
  describe_capacity_block_status_request

val make_capacity_block_offering :
  ?zone_type:string_ ->
  ?capacity_block_duration_minutes:integer ->
  ?ultraserver_count:boxed_integer ->
  ?ultraserver_type:string_ ->
  ?tenancy:capacity_reservation_tenancy ->
  ?currency_code:string_ ->
  ?upfront_fee:string_ ->
  ?capacity_block_duration_hours:integer ->
  ?end_date:millisecond_date_time ->
  ?start_date:millisecond_date_time ->
  ?instance_count:integer ->
  ?availability_zone:string_ ->
  ?instance_type:string_ ->
  ?capacity_block_offering_id:offering_id ->
  unit ->
  capacity_block_offering

val make_describe_capacity_block_offerings_request :
  ?all_availability_zones:boolean_ ->
  ?ultraserver_count:integer ->
  ?ultraserver_type:string_ ->
  ?max_results:describe_capacity_block_offerings_max_results ->
  ?next_token:string_ ->
  ?end_date_range:millisecond_date_time ->
  ?start_date_range:millisecond_date_time ->
  ?instance_count:integer ->
  ?instance_type:string_ ->
  ?dry_run:boolean_ ->
  capacity_duration_hours:integer ->
  unit ->
  describe_capacity_block_offerings_request

val make_capacity_block_extension_offering :
  ?zone_type:string_ ->
  ?tenancy:capacity_reservation_tenancy ->
  ?currency_code:string_ ->
  ?upfront_fee:string_ ->
  ?capacity_block_extension_duration_hours:integer ->
  ?capacity_block_extension_end_date:millisecond_date_time ->
  ?capacity_block_extension_start_date:millisecond_date_time ->
  ?start_date:millisecond_date_time ->
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:availability_zone_name ->
  ?instance_count:integer ->
  ?instance_type:string_ ->
  ?capacity_block_extension_offering_id:offering_id ->
  unit ->
  capacity_block_extension_offering

val make_describe_capacity_block_extension_offerings_request :
  ?max_results:describe_capacity_block_extension_offerings_max_results ->
  ?next_token:string_ ->
  ?dry_run:boolean_ ->
  capacity_reservation_id:capacity_reservation_id ->
  capacity_block_extension_duration_hours:integer ->
  unit ->
  describe_capacity_block_extension_offerings_request

val make_describe_capacity_block_extension_history_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?max_results:describe_future_capacity_max_results ->
  ?next_token:string_ ->
  ?capacity_reservation_ids:capacity_reservation_id_set ->
  unit ->
  describe_capacity_block_extension_history_request

val make_describe_byoip_cidrs_request :
  ?next_token:next_token ->
  ?dry_run:boolean_ ->
  max_results:describe_byoip_cidrs_max_results ->
  unit ->
  describe_byoip_cidrs_request

val make_bundle_task_error : ?message:string_ -> ?code:string_ -> unit -> bundle_task_error

val make_bundle_task :
  ?bundle_task_error:bundle_task_error ->
  ?progress:string_ ->
  ?storage:storage ->
  ?update_time:date_time ->
  ?start_time:date_time ->
  ?state:bundle_task_state ->
  ?bundle_id:string_ ->
  ?instance_id:string_ ->
  unit ->
  bundle_task

val make_describe_bundle_tasks_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?bundle_ids:bundle_id_string_list ->
  unit ->
  describe_bundle_tasks_request

val make_describe_aws_network_performance_metric_subscriptions_request :
  ?dry_run:boolean_ ->
  ?filters:filter_list ->
  ?next_token:string_ ->
  ?max_results:max_results_param ->
  unit ->
  describe_aws_network_performance_metric_subscriptions_request

val make_availability_zone_message : ?message:string_ -> unit -> availability_zone_message
val make_availability_zone_geography : ?name:string_ -> unit -> availability_zone_geography
val make_availability_zone_sub_geography : ?name:string_ -> unit -> availability_zone_sub_geography

val make_availability_zone :
  ?state:availability_zone_state ->
  ?sub_geography:availability_zone_sub_geography_list ->
  ?geography:availability_zone_geography_list ->
  ?group_long_name:string_ ->
  ?parent_zone_id:string_ ->
  ?parent_zone_name:string_ ->
  ?zone_type:string_ ->
  ?network_border_group:string_ ->
  ?group_name:string_ ->
  ?zone_id:string_ ->
  ?zone_name:string_ ->
  ?region_name:string_ ->
  ?messages:availability_zone_message_list ->
  ?opt_in_status:availability_zone_opt_in_status ->
  unit ->
  availability_zone

val make_describe_availability_zones_request :
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?all_availability_zones:boolean_ ->
  ?zone_ids:zone_id_string_list ->
  ?zone_names:zone_name_string_list ->
  unit ->
  describe_availability_zones_request

val make_describe_aggregate_id_format_request :
  ?dry_run:boolean_ -> unit -> describe_aggregate_id_format_request

val make_address :
  ?public_ip:string_ ->
  ?instance_id:string_ ->
  ?service_managed:service_managed ->
  ?subnet_id:string_ ->
  ?carrier_ip:string_ ->
  ?customer_owned_ipv4_pool:string_ ->
  ?customer_owned_ip:string_ ->
  ?network_border_group:string_ ->
  ?public_ipv4_pool:string_ ->
  ?tags:tag_list ->
  ?private_ip_address:string_ ->
  ?network_interface_owner_id:string_ ->
  ?network_interface_id:string_ ->
  ?domain:domain_type ->
  ?association_id:string_ ->
  ?allocation_id:string_ ->
  unit ->
  address

val make_describe_addresses_request :
  ?allocation_ids:allocation_id_list ->
  ?filters:filter_list ->
  ?dry_run:boolean_ ->
  ?public_ips:public_ip_string_list ->
  unit ->
  describe_addresses_request

val make_describe_addresses_attribute_request :
  ?dry_run:boolean_ ->
  ?max_results:address_max_results ->
  ?next_token:next_token ->
  ?attribute:address_attribute_name ->
  ?allocation_ids:allocation_ids ->
  unit ->
  describe_addresses_attribute_request

val make_describe_address_transfers_request :
  ?dry_run:boolean_ ->
  ?max_results:describe_address_transfers_max_results ->
  ?next_token:string_ ->
  ?allocation_ids:allocation_id_list ->
  unit ->
  describe_address_transfers_request

val make_describe_account_vpc_encryption_control_request :
  ?dry_run:boolean_ -> unit -> describe_account_vpc_encryption_control_request

val make_account_attribute_value : ?attribute_value:string_ -> unit -> account_attribute_value

val make_account_attribute :
  ?attribute_values:account_attribute_value_list ->
  ?attribute_name:string_ ->
  unit ->
  account_attribute

val make_describe_account_attributes_request :
  ?attribute_names:account_attribute_name_string_list ->
  ?dry_run:boolean_ ->
  unit ->
  describe_account_attributes_request

val make_deregister_transit_gateway_multicast_group_sources_request :
  ?dry_run:boolean_ ->
  ?network_interface_ids:transit_gateway_network_interface_id_list ->
  ?group_ip_address:string_ ->
  ?transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  deregister_transit_gateway_multicast_group_sources_request

val make_deregister_transit_gateway_multicast_group_members_request :
  ?dry_run:boolean_ ->
  ?network_interface_ids:transit_gateway_network_interface_id_list ->
  ?group_ip_address:string_ ->
  ?transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  deregister_transit_gateway_multicast_group_members_request

val make_deregister_instance_tag_attribute_request :
  ?instance_tag_keys:instance_tag_key_set ->
  ?include_all_tags_of_instance:boolean_ ->
  unit ->
  deregister_instance_tag_attribute_request

val make_deregister_instance_event_notification_attributes_request :
  ?dry_run:boolean_ ->
  instance_tag_attribute:deregister_instance_tag_attribute_request ->
  unit ->
  deregister_instance_event_notification_attributes_request

val make_delete_snapshot_return_code :
  ?return_code:snapshot_return_codes ->
  ?snapshot_id:snapshot_id ->
  unit ->
  delete_snapshot_return_code

val make_deregister_image_request :
  ?dry_run:boolean_ ->
  ?delete_associated_snapshots:boolean_ ->
  image_id:image_id ->
  unit ->
  deregister_image_request

val make_deprovision_public_ipv4_pool_cidr_request :
  ?dry_run:boolean_ ->
  cidr:string_ ->
  pool_id:ipv4_pool_ec2_id ->
  unit ->
  deprovision_public_ipv4_pool_cidr_request

val make_deprovision_ipam_pool_cidr_request :
  ?cidr:string_ ->
  ?dry_run:boolean_ ->
  ipam_pool_id:ipam_pool_id ->
  unit ->
  deprovision_ipam_pool_cidr_request

val make_deprovision_ipam_byoasn_request :
  ?dry_run:boolean_ -> asn:string_ -> ipam_id:ipam_id -> unit -> deprovision_ipam_byoasn_request

val make_deprovision_byoip_cidr_request :
  ?dry_run:boolean_ -> cidr:string_ -> unit -> deprovision_byoip_cidr_request

val make_delete_vpn_gateway_request :
  ?dry_run:boolean_ -> vpn_gateway_id:vpn_gateway_id -> unit -> delete_vpn_gateway_request

val make_delete_vpn_connection_route_request :
  vpn_connection_id:vpn_connection_id ->
  destination_cidr_block:string_ ->
  unit ->
  delete_vpn_connection_route_request

val make_delete_vpn_connection_request :
  ?dry_run:boolean_ -> vpn_connection_id:vpn_connection_id -> unit -> delete_vpn_connection_request

val make_delete_vpn_concentrator_request :
  ?dry_run:boolean_ ->
  vpn_concentrator_id:vpn_concentrator_id ->
  unit ->
  delete_vpn_concentrator_request

val make_delete_vpc_request : ?dry_run:boolean_ -> vpc_id:vpc_id -> unit -> delete_vpc_request

val make_delete_vpc_peering_connection_request :
  ?dry_run:boolean_ ->
  vpc_peering_connection_id:vpc_peering_connection_id ->
  unit ->
  delete_vpc_peering_connection_request

val make_delete_vpc_endpoints_request :
  ?dry_run:boolean_ -> vpc_endpoint_ids:vpc_endpoint_id_list -> unit -> delete_vpc_endpoints_request

val make_delete_vpc_endpoint_service_configurations_request :
  ?dry_run:boolean_ ->
  service_ids:vpc_endpoint_service_id_list ->
  unit ->
  delete_vpc_endpoint_service_configurations_request

val make_delete_vpc_endpoint_connection_notifications_request :
  ?dry_run:boolean_ ->
  connection_notification_ids:connection_notification_ids_list ->
  unit ->
  delete_vpc_endpoint_connection_notifications_request

val make_delete_vpc_encryption_control_request :
  ?dry_run:boolean_ ->
  vpc_encryption_control_id:vpc_encryption_control_id ->
  unit ->
  delete_vpc_encryption_control_request

val make_delete_vpc_block_public_access_exclusion_request :
  ?dry_run:boolean_ ->
  exclusion_id:vpc_block_public_access_exclusion_id ->
  unit ->
  delete_vpc_block_public_access_exclusion_request

val make_delete_volume_request :
  ?dry_run:boolean_ -> volume_id:volume_id -> unit -> delete_volume_request

val make_delete_verified_access_trust_provider_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  verified_access_trust_provider_id:verified_access_trust_provider_id ->
  unit ->
  delete_verified_access_trust_provider_request

val make_delete_verified_access_instance_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  verified_access_instance_id:verified_access_instance_id ->
  unit ->
  delete_verified_access_instance_request

val make_delete_verified_access_group_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  verified_access_group_id:verified_access_group_id ->
  unit ->
  delete_verified_access_group_request

val make_delete_verified_access_endpoint_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  verified_access_endpoint_id:verified_access_endpoint_id ->
  unit ->
  delete_verified_access_endpoint_request

val make_delete_transit_gateway_vpc_attachment_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  delete_transit_gateway_vpc_attachment_request

val make_delete_transit_gateway_route_table_request :
  ?dry_run:boolean_ ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  delete_transit_gateway_route_table_request

val make_delete_transit_gateway_route_table_announcement_request :
  ?dry_run:boolean_ ->
  transit_gateway_route_table_announcement_id:transit_gateway_route_table_announcement_id ->
  unit ->
  delete_transit_gateway_route_table_announcement_request

val make_delete_transit_gateway_route_request :
  ?dry_run:boolean_ ->
  destination_cidr_block:string_ ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  delete_transit_gateway_route_request

val make_delete_transit_gateway_request :
  ?dry_run:boolean_ ->
  transit_gateway_id:transit_gateway_id ->
  unit ->
  delete_transit_gateway_request

val make_delete_transit_gateway_prefix_list_reference_request :
  ?dry_run:boolean_ ->
  prefix_list_id:prefix_list_resource_id ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  delete_transit_gateway_prefix_list_reference_request

val make_delete_transit_gateway_policy_table_request :
  ?dry_run:boolean_ ->
  transit_gateway_policy_table_id:transit_gateway_policy_table_id ->
  unit ->
  delete_transit_gateway_policy_table_request

val make_delete_transit_gateway_peering_attachment_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  delete_transit_gateway_peering_attachment_request

val make_delete_transit_gateway_multicast_domain_request :
  ?dry_run:boolean_ ->
  transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  delete_transit_gateway_multicast_domain_request

val make_delete_transit_gateway_metering_policy_request :
  ?dry_run:boolean_ ->
  transit_gateway_metering_policy_id:transit_gateway_metering_policy_id ->
  unit ->
  delete_transit_gateway_metering_policy_request

val make_delete_transit_gateway_metering_policy_entry_request :
  ?dry_run:boolean_ ->
  policy_rule_number:integer ->
  transit_gateway_metering_policy_id:transit_gateway_metering_policy_id ->
  unit ->
  delete_transit_gateway_metering_policy_entry_request

val make_delete_transit_gateway_connect_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  delete_transit_gateway_connect_request

val make_delete_transit_gateway_connect_peer_request :
  ?dry_run:boolean_ ->
  transit_gateway_connect_peer_id:transit_gateway_connect_peer_id ->
  unit ->
  delete_transit_gateway_connect_peer_request

val make_delete_transit_gateway_client_vpn_attachment_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  delete_transit_gateway_client_vpn_attachment_request

val make_delete_traffic_mirror_target_request :
  ?dry_run:boolean_ ->
  traffic_mirror_target_id:traffic_mirror_target_id ->
  unit ->
  delete_traffic_mirror_target_request

val make_delete_traffic_mirror_session_request :
  ?dry_run:boolean_ ->
  traffic_mirror_session_id:traffic_mirror_session_id ->
  unit ->
  delete_traffic_mirror_session_request

val make_delete_traffic_mirror_filter_rule_request :
  ?dry_run:boolean_ ->
  traffic_mirror_filter_rule_id:traffic_mirror_filter_rule_id_with_resolver ->
  unit ->
  delete_traffic_mirror_filter_rule_request

val make_delete_traffic_mirror_filter_request :
  ?dry_run:boolean_ ->
  traffic_mirror_filter_id:traffic_mirror_filter_id ->
  unit ->
  delete_traffic_mirror_filter_request

val make_delete_tags_request :
  ?tags:tag_list -> ?dry_run:boolean_ -> resources:resource_id_list -> unit -> delete_tags_request

val make_delete_subnet_request :
  ?dry_run:boolean_ -> subnet_id:subnet_id -> unit -> delete_subnet_request

val make_delete_subnet_cidr_reservation_request :
  ?dry_run:boolean_ ->
  subnet_cidr_reservation_id:subnet_cidr_reservation_id ->
  unit ->
  delete_subnet_cidr_reservation_request

val make_delete_spot_datafeed_subscription_request :
  ?dry_run:boolean_ -> unit -> delete_spot_datafeed_subscription_request

val make_delete_snapshot_request :
  ?dry_run:boolean_ -> snapshot_id:snapshot_id -> unit -> delete_snapshot_request

val make_delete_security_group_request :
  ?dry_run:boolean_ ->
  ?group_name:security_group_name ->
  ?group_id:security_group_id ->
  unit ->
  delete_security_group_request

val make_delete_secondary_subnet_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  secondary_subnet_id:secondary_subnet_id ->
  unit ->
  delete_secondary_subnet_request

val make_delete_secondary_network_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  secondary_network_id:secondary_network_id ->
  unit ->
  delete_secondary_network_request

val make_delete_route_table_request :
  ?dry_run:boolean_ -> route_table_id:route_table_id -> unit -> delete_route_table_request

val make_delete_route_server_request :
  ?dry_run:boolean_ -> route_server_id:route_server_id -> unit -> delete_route_server_request

val make_delete_route_server_peer_request :
  ?dry_run:boolean_ ->
  route_server_peer_id:route_server_peer_id ->
  unit ->
  delete_route_server_peer_request

val make_delete_route_server_endpoint_request :
  ?dry_run:boolean_ ->
  route_server_endpoint_id:route_server_endpoint_id ->
  unit ->
  delete_route_server_endpoint_request

val make_delete_route_request :
  ?destination_ipv6_cidr_block:string_ ->
  ?destination_cidr_block:string_ ->
  ?dry_run:boolean_ ->
  ?destination_prefix_list_id:prefix_list_resource_id ->
  route_table_id:route_table_id ->
  unit ->
  delete_route_request

val make_delete_queued_reserved_instances_request :
  ?dry_run:boolean_ ->
  reserved_instances_ids:delete_queued_reserved_instances_id_list ->
  unit ->
  delete_queued_reserved_instances_request

val make_delete_public_ipv4_pool_request :
  ?network_border_group:string_ ->
  ?dry_run:boolean_ ->
  pool_id:ipv4_pool_ec2_id ->
  unit ->
  delete_public_ipv4_pool_request

val make_delete_placement_group_request :
  ?dry_run:boolean_ ->
  group_name:placement_group_name_with_resolver ->
  unit ->
  delete_placement_group_request

val make_delete_network_interface_request :
  ?dry_run:boolean_ ->
  network_interface_id:network_interface_id ->
  unit ->
  delete_network_interface_request

val make_delete_network_interface_permission_request :
  ?dry_run:boolean_ ->
  ?force:boolean_ ->
  network_interface_permission_id:network_interface_permission_id ->
  unit ->
  delete_network_interface_permission_request

val make_delete_network_insights_path_request :
  ?dry_run:boolean_ ->
  network_insights_path_id:network_insights_path_id ->
  unit ->
  delete_network_insights_path_request

val make_delete_network_insights_analysis_request :
  ?dry_run:boolean_ ->
  network_insights_analysis_id:network_insights_analysis_id ->
  unit ->
  delete_network_insights_analysis_request

val make_delete_network_insights_access_scope_request :
  ?dry_run:boolean_ ->
  network_insights_access_scope_id:network_insights_access_scope_id ->
  unit ->
  delete_network_insights_access_scope_request

val make_delete_network_insights_access_scope_analysis_request :
  ?dry_run:boolean_ ->
  network_insights_access_scope_analysis_id:network_insights_access_scope_analysis_id ->
  unit ->
  delete_network_insights_access_scope_analysis_request

val make_delete_network_acl_request :
  ?dry_run:boolean_ -> network_acl_id:network_acl_id -> unit -> delete_network_acl_request

val make_delete_network_acl_entry_request :
  ?dry_run:boolean_ ->
  egress:boolean_ ->
  rule_number:integer ->
  network_acl_id:network_acl_id ->
  unit ->
  delete_network_acl_entry_request

val make_delete_nat_gateway_request :
  ?dry_run:boolean_ -> nat_gateway_id:nat_gateway_id -> unit -> delete_nat_gateway_request

val make_delete_managed_prefix_list_request :
  ?dry_run:boolean_ ->
  prefix_list_id:prefix_list_resource_id ->
  unit ->
  delete_managed_prefix_list_request

val make_delete_local_gateway_virtual_interface_request :
  ?dry_run:boolean_ ->
  local_gateway_virtual_interface_id:local_gateway_virtual_interface_id ->
  unit ->
  delete_local_gateway_virtual_interface_request

val make_delete_local_gateway_virtual_interface_group_request :
  ?dry_run:boolean_ ->
  local_gateway_virtual_interface_group_id:local_gateway_virtual_interface_group_id ->
  unit ->
  delete_local_gateway_virtual_interface_group_request

val make_delete_local_gateway_route_table_vpc_association_request :
  ?dry_run:boolean_ ->
  local_gateway_route_table_vpc_association_id:local_gateway_route_table_vpc_association_id ->
  unit ->
  delete_local_gateway_route_table_vpc_association_request

val make_delete_local_gateway_route_table_virtual_interface_group_association_request :
  ?dry_run:boolean_ ->
  local_gateway_route_table_virtual_interface_group_association_id:
    local_gateway_route_table_virtual_interface_group_association_id ->
  unit ->
  delete_local_gateway_route_table_virtual_interface_group_association_request

val make_delete_local_gateway_route_table_request :
  ?dry_run:boolean_ ->
  local_gateway_route_table_id:local_gateway_routetable_id ->
  unit ->
  delete_local_gateway_route_table_request

val make_delete_local_gateway_route_request :
  ?destination_prefix_list_id:prefix_list_resource_id ->
  ?dry_run:boolean_ ->
  ?destination_cidr_block:string_ ->
  local_gateway_route_table_id:local_gateway_routetable_id ->
  unit ->
  delete_local_gateway_route_request

val make_delete_launch_template_versions_response_success_item :
  ?version_number:long ->
  ?launch_template_name:string_ ->
  ?launch_template_id:string_ ->
  unit ->
  delete_launch_template_versions_response_success_item

val make_delete_launch_template_versions_response_error_item :
  ?response_error:response_error ->
  ?version_number:long ->
  ?launch_template_name:string_ ->
  ?launch_template_id:string_ ->
  unit ->
  delete_launch_template_versions_response_error_item

val make_delete_launch_template_versions_request :
  ?launch_template_name:launch_template_name ->
  ?launch_template_id:launch_template_id ->
  ?dry_run:boolean_ ->
  versions:version_string_list ->
  unit ->
  delete_launch_template_versions_request

val make_delete_launch_template_request :
  ?launch_template_name:launch_template_name ->
  ?launch_template_id:launch_template_id ->
  ?dry_run:boolean_ ->
  unit ->
  delete_launch_template_request

val make_delete_key_pair_request :
  ?dry_run:boolean_ ->
  ?key_pair_id:key_pair_id ->
  ?key_name:key_pair_name_with_resolver ->
  unit ->
  delete_key_pair_request

val make_delete_ipam_scope_request :
  ?dry_run:boolean_ -> ipam_scope_id:ipam_scope_id -> unit -> delete_ipam_scope_request

val make_delete_ipam_resource_discovery_request :
  ?dry_run:boolean_ ->
  ipam_resource_discovery_id:ipam_resource_discovery_id ->
  unit ->
  delete_ipam_resource_discovery_request

val make_delete_ipam_request :
  ?cascade:boolean_ -> ?dry_run:boolean_ -> ipam_id:ipam_id -> unit -> delete_ipam_request

val make_delete_ipam_prefix_list_resolver_target_request :
  ?dry_run:boolean_ ->
  ipam_prefix_list_resolver_target_id:ipam_prefix_list_resolver_target_id ->
  unit ->
  delete_ipam_prefix_list_resolver_target_request

val make_delete_ipam_prefix_list_resolver_request :
  ?dry_run:boolean_ ->
  ipam_prefix_list_resolver_id:ipam_prefix_list_resolver_id ->
  unit ->
  delete_ipam_prefix_list_resolver_request

val make_delete_ipam_pool_request :
  ?cascade:boolean_ ->
  ?dry_run:boolean_ ->
  ipam_pool_id:ipam_pool_id ->
  unit ->
  delete_ipam_pool_request

val make_delete_ipam_policy_request :
  ?dry_run:boolean_ -> ipam_policy_id:ipam_policy_id -> unit -> delete_ipam_policy_request

val make_delete_ipam_external_resource_verification_token_request :
  ?dry_run:boolean_ ->
  ipam_external_resource_verification_token_id:ipam_external_resource_verification_token_id ->
  unit ->
  delete_ipam_external_resource_verification_token_request

val make_delete_internet_gateway_request :
  ?dry_run:boolean_ ->
  internet_gateway_id:internet_gateway_id ->
  unit ->
  delete_internet_gateway_request

val make_delete_instance_event_window_request :
  ?force_delete:boolean_ ->
  ?dry_run:boolean_ ->
  instance_event_window_id:instance_event_window_id ->
  unit ->
  delete_instance_event_window_request

val make_delete_instance_connect_endpoint_request :
  ?dry_run:boolean_ ->
  instance_connect_endpoint_id:instance_connect_endpoint_id ->
  unit ->
  delete_instance_connect_endpoint_request

val make_delete_image_usage_report_request :
  ?dry_run:boolean_ -> report_id:image_usage_report_id -> unit -> delete_image_usage_report_request

val make_delete_fpga_image_request :
  ?dry_run:boolean_ -> fpga_image_id:fpga_image_id -> unit -> delete_fpga_image_request

val make_delete_flow_logs_request :
  ?dry_run:boolean_ -> flow_log_ids:flow_log_id_list -> unit -> delete_flow_logs_request

val make_delete_fleet_success_item :
  ?fleet_id:fleet_id ->
  ?previous_fleet_state:fleet_state_code ->
  ?current_fleet_state:fleet_state_code ->
  unit ->
  delete_fleet_success_item

val make_delete_fleet_error :
  ?message:string_ -> ?code:delete_fleet_error_code -> unit -> delete_fleet_error

val make_delete_fleet_error_item :
  ?fleet_id:fleet_id -> ?error:delete_fleet_error -> unit -> delete_fleet_error_item

val make_delete_fleets_request :
  ?dry_run:boolean_ ->
  terminate_instances:boolean_ ->
  fleet_ids:fleet_id_set ->
  unit ->
  delete_fleets_request

val make_delete_egress_only_internet_gateway_request :
  ?dry_run:boolean_ ->
  egress_only_internet_gateway_id:egress_only_internet_gateway_id ->
  unit ->
  delete_egress_only_internet_gateway_request

val make_delete_dhcp_options_request :
  ?dry_run:boolean_ -> dhcp_options_id:dhcp_options_id -> unit -> delete_dhcp_options_request

val make_delete_customer_gateway_request :
  ?dry_run:boolean_ ->
  customer_gateway_id:customer_gateway_id ->
  unit ->
  delete_customer_gateway_request

val make_delete_coip_pool_request :
  ?dry_run:boolean_ -> coip_pool_id:ipv4_pool_coip_id -> unit -> delete_coip_pool_request

val make_coip_cidr :
  ?local_gateway_route_table_id:string_ ->
  ?coip_pool_id:ipv4_pool_coip_id ->
  ?cidr:string_ ->
  unit ->
  coip_cidr

val make_delete_coip_cidr_request :
  ?dry_run:boolean_ ->
  coip_pool_id:ipv4_pool_coip_id ->
  cidr:string_ ->
  unit ->
  delete_coip_cidr_request

val make_delete_client_vpn_route_request :
  ?dry_run:boolean_ ->
  ?target_vpc_subnet_id:subnet_id ->
  destination_cidr_block:string_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  delete_client_vpn_route_request

val make_delete_client_vpn_endpoint_request :
  ?dry_run:boolean_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  delete_client_vpn_endpoint_request

val make_delete_carrier_gateway_request :
  ?dry_run:boolean_ ->
  carrier_gateway_id:carrier_gateway_id ->
  unit ->
  delete_carrier_gateway_request

val make_delete_capacity_manager_data_export_request :
  ?dry_run:boolean_ ->
  capacity_manager_data_export_id:capacity_manager_data_export_id ->
  unit ->
  delete_capacity_manager_data_export_request

val make_create_vpn_gateway_request :
  ?dry_run:boolean_ ->
  ?amazon_side_asn:long ->
  ?tag_specifications:tag_specification_list ->
  ?availability_zone:string_ ->
  type_:gateway_type ->
  unit ->
  create_vpn_gateway_request

val make_create_vpn_connection_route_request :
  vpn_connection_id:vpn_connection_id ->
  destination_cidr_block:string_ ->
  unit ->
  create_vpn_connection_route_request

val make_create_vpn_connection_request :
  ?options:vpn_connection_options_specification ->
  ?dry_run:boolean_ ->
  ?pre_shared_key_storage:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?vpn_concentrator_id:vpn_concentrator_id ->
  ?transit_gateway_id:transit_gateway_id ->
  ?vpn_gateway_id:vpn_gateway_id ->
  type_:string_ ->
  customer_gateway_id:customer_gateway_id ->
  unit ->
  create_vpn_connection_request

val make_create_vpn_concentrator_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?transit_gateway_id:transit_gateway_id ->
  type_:vpn_concentrator_type ->
  unit ->
  create_vpn_concentrator_request

val make_create_vpc_request :
  ?amazon_provided_ipv6_cidr_block:boolean_ ->
  ?instance_tenancy:tenancy ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?vpc_encryption_control:vpc_encryption_control_configuration ->
  ?ipv6_cidr_block_network_border_group:string_ ->
  ?ipv6_netmask_length:netmask_length ->
  ?ipv6_ipam_pool_id:ipam_pool_id ->
  ?ipv4_netmask_length:netmask_length ->
  ?ipv4_ipam_pool_id:ipam_pool_id ->
  ?ipv6_cidr_block:string_ ->
  ?ipv6_pool:ipv6_pool_ec2_id ->
  ?cidr_block:string_ ->
  unit ->
  create_vpc_request

val make_create_vpc_peering_connection_request :
  ?peer_owner_id:string_ ->
  ?peer_vpc_id:string_ ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?peer_region:string_ ->
  vpc_id:vpc_id ->
  unit ->
  create_vpc_peering_connection_request

val make_create_vpc_endpoint_service_configuration_request :
  ?tag_specifications:tag_specification_list ->
  ?client_token:string_ ->
  ?supported_regions:value_string_list ->
  ?supported_ip_address_types:value_string_list ->
  ?gateway_load_balancer_arns:value_string_list ->
  ?network_load_balancer_arns:value_string_list ->
  ?private_dns_name:string_ ->
  ?acceptance_required:boolean_ ->
  ?dry_run:boolean_ ->
  unit ->
  create_vpc_endpoint_service_configuration_request

val make_create_vpc_endpoint_request :
  ?service_region:string_ ->
  ?resource_configuration_arn:resource_configuration_arn ->
  ?service_network_arn:service_network_arn ->
  ?subnet_configurations:subnet_configurations_list ->
  ?tag_specifications:tag_specification_list ->
  ?private_dns_enabled:boolean_ ->
  ?client_token:string_ ->
  ?dns_options:dns_options_specification ->
  ?ip_address_type:ip_address_type ->
  ?security_group_ids:vpc_endpoint_security_group_id_list ->
  ?subnet_ids:vpc_endpoint_subnet_id_list ->
  ?route_table_ids:vpc_endpoint_route_table_id_list ->
  ?policy_document:string_ ->
  ?service_name:string_ ->
  ?vpc_endpoint_type:vpc_endpoint_type ->
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  unit ->
  create_vpc_endpoint_request

val make_create_vpc_endpoint_connection_notification_request :
  ?client_token:string_ ->
  ?vpc_endpoint_id:vpc_endpoint_id ->
  ?service_id:vpc_endpoint_service_id ->
  ?dry_run:boolean_ ->
  connection_events:value_string_list ->
  connection_notification_arn:string_ ->
  unit ->
  create_vpc_endpoint_connection_notification_request

val make_create_vpc_encryption_control_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  unit ->
  create_vpc_encryption_control_request

val make_create_vpc_block_public_access_exclusion_request :
  ?tag_specifications:tag_specification_list ->
  ?vpc_id:vpc_id ->
  ?subnet_id:subnet_id ->
  ?dry_run:boolean_ ->
  internet_gateway_exclusion_mode:internet_gateway_exclusion_mode ->
  unit ->
  create_vpc_block_public_access_exclusion_request

val make_create_volume_request :
  ?dry_run:boolean_ ->
  ?operator:operator_request ->
  ?volume_initialization_rate:integer ->
  ?client_token:string_ ->
  ?throughput:integer ->
  ?multi_attach_enabled:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?volume_type:volume_type ->
  ?snapshot_id:snapshot_id ->
  ?size:integer ->
  ?outpost_arn:string_ ->
  ?kms_key_id:kms_key_id ->
  ?iops:integer ->
  ?encrypted:boolean_ ->
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:availability_zone_name ->
  unit ->
  create_volume_request

val make_create_verified_access_trust_provider_oidc_options :
  ?scope:string_ ->
  ?client_secret:client_secret_type ->
  ?client_id:string_ ->
  ?user_info_endpoint:string_ ->
  ?token_endpoint:string_ ->
  ?authorization_endpoint:string_ ->
  ?issuer:string_ ->
  unit ->
  create_verified_access_trust_provider_oidc_options

val make_create_verified_access_trust_provider_device_options :
  ?public_signing_key_url:string_ ->
  ?tenant_id:string_ ->
  unit ->
  create_verified_access_trust_provider_device_options

val make_create_verified_access_native_application_oidc_options :
  ?scope:string_ ->
  ?client_secret:client_secret_type ->
  ?client_id:string_ ->
  ?user_info_endpoint:string_ ->
  ?token_endpoint:string_ ->
  ?authorization_endpoint:string_ ->
  ?issuer:string_ ->
  ?public_signing_key_endpoint:string_ ->
  unit ->
  create_verified_access_native_application_oidc_options

val make_create_verified_access_trust_provider_request :
  ?native_application_oidc_options:create_verified_access_native_application_oidc_options ->
  ?sse_specification:verified_access_sse_specification_request ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?description:string_ ->
  ?device_options:create_verified_access_trust_provider_device_options ->
  ?oidc_options:create_verified_access_trust_provider_oidc_options ->
  ?device_trust_provider_type:device_trust_provider_type ->
  ?user_trust_provider_type:user_trust_provider_type ->
  policy_reference_name:string_ ->
  trust_provider_type:trust_provider_type ->
  unit ->
  create_verified_access_trust_provider_request

val make_create_verified_access_instance_request :
  ?cidr_endpoints_custom_sub_domain:string_ ->
  ?fips_enabled:boolean_ ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?description:string_ ->
  unit ->
  create_verified_access_instance_request

val make_create_verified_access_group_request :
  ?sse_specification:verified_access_sse_specification_request ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?policy_document:string_ ->
  ?description:string_ ->
  verified_access_instance_id:verified_access_instance_id ->
  unit ->
  create_verified_access_group_request

val make_create_verified_access_endpoint_port_range :
  ?to_port:verified_access_endpoint_port_number ->
  ?from_port:verified_access_endpoint_port_number ->
  unit ->
  create_verified_access_endpoint_port_range

val make_create_verified_access_endpoint_load_balancer_options :
  ?port_ranges:create_verified_access_endpoint_port_range_list ->
  ?subnet_ids:create_verified_access_endpoint_subnet_id_list ->
  ?load_balancer_arn:load_balancer_arn ->
  ?port:verified_access_endpoint_port_number ->
  ?protocol:verified_access_endpoint_protocol ->
  unit ->
  create_verified_access_endpoint_load_balancer_options

val make_create_verified_access_endpoint_eni_options :
  ?port_ranges:create_verified_access_endpoint_port_range_list ->
  ?port:verified_access_endpoint_port_number ->
  ?protocol:verified_access_endpoint_protocol ->
  ?network_interface_id:network_interface_id ->
  unit ->
  create_verified_access_endpoint_eni_options

val make_create_verified_access_endpoint_rds_options :
  ?subnet_ids:create_verified_access_endpoint_subnet_id_list ->
  ?rds_endpoint:string_ ->
  ?rds_db_proxy_arn:rds_db_proxy_arn ->
  ?rds_db_cluster_arn:rds_db_cluster_arn ->
  ?rds_db_instance_arn:rds_db_instance_arn ->
  ?port:verified_access_endpoint_port_number ->
  ?protocol:verified_access_endpoint_protocol ->
  unit ->
  create_verified_access_endpoint_rds_options

val make_create_verified_access_endpoint_cidr_options :
  ?port_ranges:create_verified_access_endpoint_port_range_list ->
  ?cidr:string_ ->
  ?subnet_ids:create_verified_access_endpoint_subnet_id_list ->
  ?protocol:verified_access_endpoint_protocol ->
  unit ->
  create_verified_access_endpoint_cidr_options

val make_create_verified_access_endpoint_request :
  ?cidr_options:create_verified_access_endpoint_cidr_options ->
  ?rds_options:create_verified_access_endpoint_rds_options ->
  ?sse_specification:verified_access_sse_specification_request ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?policy_document:string_ ->
  ?description:string_ ->
  ?network_interface_options:create_verified_access_endpoint_eni_options ->
  ?load_balancer_options:create_verified_access_endpoint_load_balancer_options ->
  ?security_group_ids:security_group_id_list ->
  ?endpoint_domain_prefix:string_ ->
  ?application_domain:string_ ->
  ?domain_certificate_arn:certificate_arn ->
  attachment_type:verified_access_endpoint_attachment_type ->
  endpoint_type:verified_access_endpoint_type ->
  verified_access_group_id:verified_access_group_id ->
  unit ->
  create_verified_access_endpoint_request

val make_create_transit_gateway_vpc_attachment_request_options :
  ?appliance_mode_support:appliance_mode_support_value ->
  ?ipv6_support:ipv6_support_value ->
  ?security_group_referencing_support:security_group_referencing_support_value ->
  ?dns_support:dns_support_value ->
  unit ->
  create_transit_gateway_vpc_attachment_request_options

val make_create_transit_gateway_vpc_attachment_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?options:create_transit_gateway_vpc_attachment_request_options ->
  subnet_ids:transit_gateway_subnet_id_list ->
  vpc_id:vpc_id ->
  transit_gateway_id:transit_gateway_id ->
  unit ->
  create_transit_gateway_vpc_attachment_request

val make_create_transit_gateway_route_table_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  transit_gateway_id:transit_gateway_id ->
  unit ->
  create_transit_gateway_route_table_request

val make_create_transit_gateway_route_table_announcement_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  peering_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  create_transit_gateway_route_table_announcement_request

val make_create_transit_gateway_route_request :
  ?dry_run:boolean_ ->
  ?blackhole:boolean_ ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  destination_cidr_block:string_ ->
  unit ->
  create_transit_gateway_route_request

val make_create_transit_gateway_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?options:transit_gateway_request_options ->
  ?description:string_ ->
  unit ->
  create_transit_gateway_request

val make_create_transit_gateway_prefix_list_reference_request :
  ?dry_run:boolean_ ->
  ?blackhole:boolean_ ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  prefix_list_id:prefix_list_resource_id ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  create_transit_gateway_prefix_list_reference_request

val make_create_transit_gateway_policy_table_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  transit_gateway_id:transit_gateway_id ->
  unit ->
  create_transit_gateway_policy_table_request

val make_create_transit_gateway_peering_attachment_request_options :
  ?dynamic_routing:dynamic_routing_value ->
  unit ->
  create_transit_gateway_peering_attachment_request_options

val make_create_transit_gateway_peering_attachment_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?options:create_transit_gateway_peering_attachment_request_options ->
  peer_region:string_ ->
  peer_account_id:string_ ->
  peer_transit_gateway_id:transit_association_gateway_id ->
  transit_gateway_id:transit_gateway_id ->
  unit ->
  create_transit_gateway_peering_attachment_request

val make_create_transit_gateway_multicast_domain_request_options :
  ?auto_accept_shared_associations:auto_accept_shared_associations_value ->
  ?static_sources_support:static_sources_support_value ->
  ?igmpv2_support:igmpv2_support_value ->
  unit ->
  create_transit_gateway_multicast_domain_request_options

val make_create_transit_gateway_multicast_domain_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?options:create_transit_gateway_multicast_domain_request_options ->
  transit_gateway_id:transit_gateway_id ->
  unit ->
  create_transit_gateway_multicast_domain_request

val make_create_transit_gateway_metering_policy_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?middlebox_attachment_ids:transit_gateway_attachment_id_string_list ->
  transit_gateway_id:transit_gateway_id ->
  unit ->
  create_transit_gateway_metering_policy_request

val make_create_transit_gateway_metering_policy_entry_request :
  ?dry_run:boolean_ ->
  ?protocol:string_ ->
  ?destination_port_range:string_ ->
  ?destination_cidr_block:string_ ->
  ?destination_transit_gateway_attachment_type:transit_gateway_attachment_resource_type ->
  ?destination_transit_gateway_attachment_id:transit_gateway_attachment_id ->
  ?source_port_range:string_ ->
  ?source_cidr_block:string_ ->
  ?source_transit_gateway_attachment_type:transit_gateway_attachment_resource_type ->
  ?source_transit_gateway_attachment_id:transit_gateway_attachment_id ->
  metered_account:transit_gateway_metering_payer_type ->
  policy_rule_number:integer ->
  transit_gateway_metering_policy_id:transit_gateway_metering_policy_id ->
  unit ->
  create_transit_gateway_metering_policy_entry_request

val make_create_transit_gateway_connect_request_options :
  protocol:protocol_value -> unit -> create_transit_gateway_connect_request_options

val make_create_transit_gateway_connect_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  options:create_transit_gateway_connect_request_options ->
  transport_transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  create_transit_gateway_connect_request

val make_create_transit_gateway_connect_peer_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?bgp_options:transit_gateway_connect_request_bgp_options ->
  ?transit_gateway_address:string_ ->
  inside_cidr_blocks:inside_cidr_blocks_string_list ->
  peer_address:string_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  create_transit_gateway_connect_peer_request

val make_create_traffic_mirror_target_request :
  ?gateway_load_balancer_endpoint_id:vpc_endpoint_id ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?description:string_ ->
  ?network_load_balancer_arn:string_ ->
  ?network_interface_id:network_interface_id ->
  unit ->
  create_traffic_mirror_target_request

val make_create_traffic_mirror_session_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?description:string_ ->
  ?virtual_network_id:integer ->
  ?packet_length:integer ->
  session_number:integer ->
  traffic_mirror_filter_id:traffic_mirror_filter_id ->
  traffic_mirror_target_id:traffic_mirror_target_id ->
  network_interface_id:network_interface_id ->
  unit ->
  create_traffic_mirror_session_request

val make_create_traffic_mirror_filter_rule_request :
  ?tag_specifications:tag_specification_list ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  ?description:string_ ->
  ?protocol:integer ->
  ?source_port_range:traffic_mirror_port_range_request ->
  ?destination_port_range:traffic_mirror_port_range_request ->
  source_cidr_block:string_ ->
  destination_cidr_block:string_ ->
  rule_action:traffic_mirror_rule_action ->
  rule_number:integer ->
  traffic_direction:traffic_direction ->
  traffic_mirror_filter_id:traffic_mirror_filter_id ->
  unit ->
  create_traffic_mirror_filter_rule_request

val make_create_traffic_mirror_filter_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?description:string_ ->
  unit ->
  create_traffic_mirror_filter_request

val make_create_tags_request :
  ?dry_run:boolean_ -> tags:tag_list -> resources:resource_id_list -> unit -> create_tags_request

val make_create_subnet_request :
  ?dry_run:boolean_ ->
  ?ipv6_netmask_length:netmask_length ->
  ?ipv6_ipam_pool_id:ipam_pool_id ->
  ?ipv4_netmask_length:netmask_length ->
  ?ipv4_ipam_pool_id:ipam_pool_id ->
  ?ipv6_native:boolean_ ->
  ?outpost_arn:string_ ->
  ?ipv6_cidr_block:string_ ->
  ?cidr_block:string_ ->
  ?availability_zone_id:string_ ->
  ?availability_zone:string_ ->
  ?tag_specifications:tag_specification_list ->
  vpc_id:vpc_id ->
  unit ->
  create_subnet_request

val make_create_subnet_cidr_reservation_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?description:string_ ->
  reservation_type:subnet_cidr_reservation_type ->
  cidr:string_ ->
  subnet_id:subnet_id ->
  unit ->
  create_subnet_cidr_reservation_request

val make_create_store_image_task_request :
  ?dry_run:boolean_ ->
  ?s3_object_tags:s3_object_tag_list ->
  bucket:string_ ->
  image_id:image_id ->
  unit ->
  create_store_image_task_request

val make_create_spot_datafeed_subscription_request :
  ?prefix:string_ ->
  ?dry_run:boolean_ ->
  bucket:string_ ->
  unit ->
  create_spot_datafeed_subscription_request

val make_create_snapshots_request :
  ?location:snapshot_location_enum ->
  ?copy_tags_from_source:copy_tags_from_source ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?outpost_arn:string_ ->
  ?description:string_ ->
  instance_specification:instance_specification ->
  unit ->
  create_snapshots_request

val make_create_snapshot_request :
  ?dry_run:boolean_ ->
  ?location:snapshot_location_enum ->
  ?tag_specifications:tag_specification_list ->
  ?outpost_arn:string_ ->
  ?description:string_ ->
  volume_id:volume_id ->
  unit ->
  create_snapshot_request

val make_create_security_group_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?vpc_id:vpc_id ->
  group_name:string_ ->
  description:string_ ->
  unit ->
  create_security_group_request

val make_create_secondary_subnet_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:availability_zone_name ->
  ?client_token:string_ ->
  secondary_network_id:secondary_network_id ->
  ipv4_cidr_block:string_ ->
  unit ->
  create_secondary_subnet_request

val make_create_secondary_network_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  network_type:secondary_network_type ->
  ipv4_cidr_block:string_ ->
  unit ->
  create_secondary_network_request

val make_create_route_table_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  vpc_id:vpc_id ->
  unit ->
  create_route_table_request

val make_create_route_server_request :
  ?tag_specifications:tag_specification_list ->
  ?sns_notifications_enabled:boolean_ ->
  ?persist_routes_duration:boxed_long ->
  ?persist_routes:route_server_persist_routes_action ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  amazon_side_asn:long ->
  unit ->
  create_route_server_request

val make_create_route_server_peer_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  bgp_options:route_server_bgp_options_request ->
  peer_address:string_ ->
  route_server_endpoint_id:route_server_endpoint_id ->
  unit ->
  create_route_server_peer_request

val make_create_route_server_endpoint_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  subnet_id:subnet_id ->
  route_server_id:route_server_id ->
  unit ->
  create_route_server_endpoint_request

val make_create_route_request :
  ?nat_gateway_id:nat_gateway_id ->
  ?vpc_peering_connection_id:vpc_peering_connection_id ->
  ?network_interface_id:network_interface_id ->
  ?instance_id:instance_id ->
  ?egress_only_internet_gateway_id:egress_only_internet_gateway_id ->
  ?destination_ipv6_cidr_block:string_ ->
  ?gateway_id:route_gateway_id ->
  ?destination_cidr_block:string_ ->
  ?dry_run:boolean_ ->
  ?odb_network_arn:odb_network_arn ->
  ?core_network_arn:core_network_arn ->
  ?carrier_gateway_id:carrier_gateway_id ->
  ?local_gateway_id:local_gateway_id ->
  ?transit_gateway_id:transit_gateway_id ->
  ?vpc_endpoint_id:vpc_endpoint_id ->
  ?destination_prefix_list_id:prefix_list_resource_id ->
  route_table_id:route_table_id ->
  unit ->
  create_route_request

val make_create_restore_image_task_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?name:image_name_request ->
  object_key:string_ ->
  bucket:string_ ->
  unit ->
  create_restore_image_task_request

val make_create_reserved_instances_listing_request :
  client_token:string_ ->
  price_schedules:price_schedule_specification_list ->
  instance_count:integer ->
  reserved_instances_id:reservation_id ->
  unit ->
  create_reserved_instances_listing_request

val make_create_replace_root_volume_task_request :
  ?volume_initialization_rate:long ->
  ?delete_replaced_root_volume:boolean_ ->
  ?image_id:image_id ->
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?snapshot_id:snapshot_id ->
  instance_id:instance_id ->
  unit ->
  create_replace_root_volume_task_request

val make_create_public_ipv4_pool_request :
  ?network_border_group:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  unit ->
  create_public_ipv4_pool_request

val make_create_placement_group_request :
  ?strategy:placement_strategy ->
  ?group_name:string_ ->
  ?dry_run:boolean_ ->
  ?parent_group_id:placement_group_id ->
  ?operator:operator_request ->
  ?linked_group_id:placement_group_id ->
  ?spread_level:spread_level ->
  ?tag_specifications:tag_specification_list ->
  ?partition_count:integer ->
  unit ->
  create_placement_group_request

val make_create_network_interface_request :
  ?dry_run:boolean_ ->
  ?ipv6_address_count:integer ->
  ?ipv6_addresses:instance_ipv6_address_list ->
  ?secondary_private_ip_address_count:integer ->
  ?private_ip_addresses:private_ip_address_specification_list ->
  ?groups:security_group_id_string_list ->
  ?private_ip_address:string_ ->
  ?description:string_ ->
  ?operator:operator_request ->
  ?connection_tracking_specification:connection_tracking_specification_request ->
  ?enable_primary_ipv6:boolean_ ->
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?interface_type:network_interface_creation_type ->
  ?ipv6_prefix_count:integer ->
  ?ipv6_prefixes:ipv6_prefix_list ->
  ?ipv4_prefix_count:integer ->
  ?ipv4_prefixes:ipv4_prefix_list ->
  subnet_id:subnet_id ->
  unit ->
  create_network_interface_request

val make_create_network_interface_permission_request :
  ?dry_run:boolean_ ->
  ?aws_service:string_ ->
  ?aws_account_id:string_ ->
  permission:interface_permission_type ->
  network_interface_id:network_interface_id ->
  unit ->
  create_network_interface_permission_request

val make_create_network_insights_path_request :
  ?filter_at_destination:path_request_filter ->
  ?filter_at_source:path_request_filter ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?destination_port:port ->
  ?destination:network_insights_resource_id ->
  ?destination_ip:ip_address ->
  ?source_ip:ip_address ->
  client_token:string_ ->
  protocol:protocol ->
  source:network_insights_resource_id ->
  unit ->
  create_network_insights_path_request

val make_access_scope_path_request :
  ?through_resources:through_resources_statement_request_list ->
  ?destination:path_statement_request ->
  ?source:path_statement_request ->
  unit ->
  access_scope_path_request

val make_create_network_insights_access_scope_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?exclude_paths:access_scope_path_list_request ->
  ?match_paths:access_scope_path_list_request ->
  client_token:string_ ->
  unit ->
  create_network_insights_access_scope_request

val make_create_network_acl_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  vpc_id:vpc_id ->
  unit ->
  create_network_acl_request

val make_create_network_acl_entry_request :
  ?port_range:port_range ->
  ?icmp_type_code:icmp_type_code ->
  ?ipv6_cidr_block:string_ ->
  ?cidr_block:string_ ->
  ?dry_run:boolean_ ->
  egress:boolean_ ->
  rule_action:rule_action ->
  protocol:string_ ->
  rule_number:integer ->
  network_acl_id:network_acl_id ->
  unit ->
  create_network_acl_entry_request

val make_availability_zone_address :
  ?allocation_ids:allocation_id_list ->
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:availability_zone_name ->
  unit ->
  availability_zone_address

val make_create_nat_gateway_request :
  ?secondary_private_ip_address_count:private_ip_address_count ->
  ?secondary_private_ip_addresses:ip_list ->
  ?secondary_allocation_ids:allocation_id_list ->
  ?private_ip_address:string_ ->
  ?connectivity_type:connectivity_type ->
  ?tag_specifications:tag_specification_list ->
  ?availability_zone_addresses:availability_zone_addresses ->
  ?vpc_id:vpc_id ->
  ?subnet_id:subnet_id ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?allocation_id:allocation_id ->
  ?availability_mode:availability_mode ->
  unit ->
  create_nat_gateway_request

val make_create_managed_prefix_list_request :
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?entries:add_prefix_list_entries ->
  ?dry_run:boolean_ ->
  address_family:string_ ->
  max_entries:integer ->
  prefix_list_name:string_ ->
  unit ->
  create_managed_prefix_list_request

val make_create_mac_system_integrity_protection_modification_task_request :
  ?tag_specifications:tag_specification_list ->
  ?mac_system_integrity_protection_configuration:
    mac_system_integrity_protection_configuration_request ->
  ?mac_credentials:sensitive_mac_credentials ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  mac_system_integrity_protection_status:mac_system_integrity_protection_setting_status ->
  instance_id:instance_id ->
  unit ->
  create_mac_system_integrity_protection_modification_task_request

val make_create_local_gateway_virtual_interface_request :
  ?peer_bgp_asn_extended:long ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?peer_bgp_asn:integer ->
  peer_address:string_ ->
  local_address:string_ ->
  vlan:integer ->
  outpost_lag_id:outpost_lag_id ->
  local_gateway_virtual_interface_group_id:local_gateway_virtual_interface_group_id ->
  unit ->
  create_local_gateway_virtual_interface_request

val make_create_local_gateway_virtual_interface_group_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?local_bgp_asn_extended:long ->
  ?local_bgp_asn:integer ->
  local_gateway_id:local_gateway_id ->
  unit ->
  create_local_gateway_virtual_interface_group_request

val make_create_local_gateway_route_table_vpc_association_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  vpc_id:vpc_id ->
  local_gateway_route_table_id:local_gateway_routetable_id ->
  unit ->
  create_local_gateway_route_table_vpc_association_request

val make_create_local_gateway_route_table_virtual_interface_group_association_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  local_gateway_virtual_interface_group_id:local_gateway_virtual_interface_group_id ->
  local_gateway_route_table_id:local_gateway_routetable_id ->
  unit ->
  create_local_gateway_route_table_virtual_interface_group_association_request

val make_create_local_gateway_route_table_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?mode:local_gateway_route_table_mode ->
  local_gateway_id:local_gateway_id ->
  unit ->
  create_local_gateway_route_table_request

val make_create_local_gateway_route_request :
  ?destination_prefix_list_id:prefix_list_resource_id ->
  ?network_interface_id:network_interface_id ->
  ?dry_run:boolean_ ->
  ?local_gateway_virtual_interface_group_id:local_gateway_virtual_interface_group_id ->
  ?destination_cidr_block:string_ ->
  local_gateway_route_table_id:local_gateway_routetable_id ->
  unit ->
  create_local_gateway_route_request

val make_create_launch_template_version_request :
  ?resolve_alias:boolean_ ->
  ?version_description:version_description ->
  ?source_version:string_ ->
  ?launch_template_name:launch_template_name ->
  ?launch_template_id:launch_template_id ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  launch_template_data:request_launch_template_data ->
  unit ->
  create_launch_template_version_request

val make_create_launch_template_request :
  ?tag_specifications:tag_specification_list ->
  ?operator:operator_request ->
  ?version_description:version_description ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  launch_template_data:request_launch_template_data ->
  launch_template_name:string_ ->
  unit ->
  create_launch_template_request

val make_create_key_pair_request :
  ?dry_run:boolean_ ->
  ?key_format:key_format ->
  ?tag_specifications:tag_specification_list ->
  ?key_type:key_type ->
  key_name:string_ ->
  unit ->
  create_key_pair_request

val make_create_ipam_scope_request :
  ?external_authority_configuration:external_authority_configuration ->
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  ipam_id:ipam_id ->
  unit ->
  create_ipam_scope_request

val make_create_ipam_resource_discovery_request :
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?operating_regions:add_ipam_operating_region_set ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  unit ->
  create_ipam_resource_discovery_request

val make_create_ipam_request :
  ?metered_account:ipam_metered_account ->
  ?enable_private_gua:boolean_ ->
  ?tier:ipam_tier ->
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?operating_regions:add_ipam_operating_region_set ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  unit ->
  create_ipam_request

val make_create_ipam_prefix_list_resolver_target_request :
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?desired_version:boxed_long ->
  ?dry_run:boolean_ ->
  track_latest_version:boolean_ ->
  prefix_list_region:string_ ->
  prefix_list_id:string_ ->
  ipam_prefix_list_resolver_id:ipam_prefix_list_resolver_id ->
  unit ->
  create_ipam_prefix_list_resolver_target_request

val make_create_ipam_prefix_list_resolver_request :
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?rules:ipam_prefix_list_resolver_rule_request_set ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  address_family:address_family ->
  ipam_id:ipam_id ->
  unit ->
  create_ipam_prefix_list_resolver_request

val make_create_ipam_pool_request :
  ?source_resource:ipam_pool_source_resource_request ->
  ?public_ip_source:ipam_pool_public_ip_source ->
  ?aws_service:ipam_pool_aws_service ->
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?allocation_resource_tags:request_ipam_resource_tag_list ->
  ?allocation_default_netmask_length:ipam_netmask_length ->
  ?allocation_max_netmask_length:ipam_netmask_length ->
  ?allocation_min_netmask_length:ipam_netmask_length ->
  ?publicly_advertisable:boolean_ ->
  ?auto_import:boolean_ ->
  ?description:string_ ->
  ?source_ipam_pool_id:ipam_pool_id ->
  ?locale:string_ ->
  ?dry_run:boolean_ ->
  address_family:address_family ->
  ipam_scope_id:ipam_scope_id ->
  unit ->
  create_ipam_pool_request

val make_create_ipam_policy_request :
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ipam_id:ipam_id ->
  unit ->
  create_ipam_policy_request

val make_create_ipam_external_resource_verification_token_request :
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ipam_id:ipam_id ->
  unit ->
  create_ipam_external_resource_verification_token_request

val make_create_interruptible_capacity_reservation_allocation_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  instance_count:integer ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  create_interruptible_capacity_reservation_allocation_request

val make_create_internet_gateway_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  unit ->
  create_internet_gateway_request

val make_create_instance_export_task_request :
  ?description:string_ ->
  ?tag_specifications:tag_specification_list ->
  export_to_s3_task:export_to_s3_task_specification ->
  target_environment:export_environment ->
  instance_id:instance_id ->
  unit ->
  create_instance_export_task_request

val make_create_instance_event_window_request :
  ?tag_specifications:tag_specification_list ->
  ?cron_expression:instance_event_window_cron_expression ->
  ?time_ranges:instance_event_window_time_range_request_set ->
  ?name:string_ ->
  ?dry_run:boolean_ ->
  unit ->
  create_instance_event_window_request

val make_create_instance_connect_endpoint_request :
  ?ip_address_type:ip_address_type ->
  ?tag_specifications:tag_specification_list ->
  ?client_token:string_ ->
  ?preserve_client_ip:boolean_ ->
  ?security_group_ids:security_group_id_string_list_request ->
  ?dry_run:boolean_ ->
  subnet_id:subnet_id ->
  unit ->
  create_instance_connect_endpoint_request

val make_create_image_usage_report_request :
  ?tag_specifications:tag_specification_list ->
  ?client_token:create_image_usage_report_client_token ->
  ?account_ids:image_usage_report_user_id_string_list ->
  ?dry_run:boolean_ ->
  resource_types:image_usage_resource_type_request_list ->
  image_id:image_id ->
  unit ->
  create_image_usage_report_request

val make_create_image_request :
  ?block_device_mappings:block_device_mapping_request_list ->
  ?no_reboot:boolean_ ->
  ?description:image_description_request ->
  ?dry_run:boolean_ ->
  ?snapshot_location:snapshot_location_enum ->
  ?tag_specifications:tag_specification_list ->
  name:image_name_request ->
  instance_id:instance_id ->
  unit ->
  create_image_request

val make_create_fpga_image_request :
  ?tag_specifications:tag_specification_list ->
  ?client_token:string_ ->
  ?name:string_ ->
  ?description:string_ ->
  ?logs_storage_location:storage_location ->
  ?dry_run:boolean_ ->
  input_storage_location:storage_location ->
  unit ->
  create_fpga_image_request

val make_create_flow_logs_request :
  ?tag_field_specifications:tag_field_specification_list_request ->
  ?destination_options:destination_options_request ->
  ?max_aggregation_interval:integer ->
  ?tag_specifications:tag_specification_list ->
  ?log_format:string_ ->
  ?log_destination:string_ ->
  ?log_destination_type:log_destination_type ->
  ?traffic_type:traffic_type ->
  ?log_group_name:string_ ->
  ?deliver_cross_account_role:string_ ->
  ?deliver_logs_permission_arn:string_ ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  resource_type:flow_logs_resource_type ->
  resource_ids:flow_log_resource_ids ->
  unit ->
  create_flow_logs_request

val make_create_fleet_error :
  ?error_message:string_ ->
  ?error_code:string_ ->
  ?lifecycle:instance_lifecycle ->
  ?launch_template_and_overrides:launch_template_and_overrides_response ->
  unit ->
  create_fleet_error

val make_create_fleet_instance :
  ?platform:platform_values ->
  ?instance_type:instance_type ->
  ?instance_ids:instance_ids_set ->
  ?lifecycle:instance_lifecycle ->
  ?launch_template_and_overrides:launch_template_and_overrides_response ->
  unit ->
  create_fleet_instance

val make_create_fleet_request :
  ?context:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?replace_unhealthy_instances:boolean_ ->
  ?valid_until:date_time ->
  ?valid_from:date_time ->
  ?type_:fleet_type ->
  ?terminate_instances_with_expiration:boolean_ ->
  ?excess_capacity_termination_policy:fleet_excess_capacity_termination_policy ->
  ?reserved_capacity_options:reserved_capacity_options_request ->
  ?on_demand_options:on_demand_options_request ->
  ?spot_options:spot_options_request ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  target_capacity_specification:target_capacity_specification_request ->
  launch_template_configs:fleet_launch_template_config_list_request ->
  unit ->
  create_fleet_request

val make_create_egress_only_internet_gateway_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  vpc_id:vpc_id ->
  unit ->
  create_egress_only_internet_gateway_request

val make_create_dhcp_options_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  dhcp_configurations:new_dhcp_configuration_list ->
  unit ->
  create_dhcp_options_request

val make_create_delegate_mac_volume_ownership_task_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  mac_credentials:sensitive_mac_credentials ->
  instance_id:instance_id ->
  unit ->
  create_delegate_mac_volume_ownership_task_request

val make_create_default_vpc_request : ?dry_run:boolean_ -> unit -> create_default_vpc_request

val make_create_default_subnet_request :
  ?availability_zone_id:availability_zone_id ->
  ?ipv6_native:boolean_ ->
  ?dry_run:boolean_ ->
  ?availability_zone:availability_zone_name ->
  unit ->
  create_default_subnet_request

val make_create_customer_gateway_request :
  ?dry_run:boolean_ ->
  ?bgp_asn_extended:long ->
  ?ip_address:string_ ->
  ?device_name:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?certificate_arn:string_ ->
  ?public_ip:string_ ->
  ?bgp_asn:integer ->
  type_:gateway_type ->
  unit ->
  create_customer_gateway_request

val make_create_coip_pool_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  local_gateway_route_table_id:local_gateway_routetable_id ->
  unit ->
  create_coip_pool_request

val make_create_coip_cidr_request :
  ?dry_run:boolean_ ->
  coip_pool_id:ipv4_pool_coip_id ->
  cidr:string_ ->
  unit ->
  create_coip_cidr_request

val make_create_client_vpn_route_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?description:string_ ->
  ?target_vpc_subnet_id:subnet_id ->
  destination_cidr_block:string_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  create_client_vpn_route_request

val make_certificate_authentication_request :
  ?client_root_certificate_chain_arn:string_ -> unit -> certificate_authentication_request

val make_client_vpn_authentication_request :
  ?federated_authentication:federated_authentication_request ->
  ?mutual_authentication:certificate_authentication_request ->
  ?active_directory:directory_service_authentication_request ->
  ?type_:client_vpn_authentication_type ->
  unit ->
  client_vpn_authentication_request

val make_create_client_vpn_endpoint_request :
  ?transit_gateway_configuration:transit_gateway_configuration_input_structure ->
  ?traffic_ip_address_type:traffic_ip_address_type ->
  ?endpoint_ip_address_type:endpoint_ip_address_type ->
  ?disconnect_on_session_timeout:boolean_ ->
  ?client_route_enforcement_options:client_route_enforcement_options ->
  ?client_login_banner_options:client_login_banner_options ->
  ?session_timeout_hours:integer ->
  ?client_connect_options:client_connect_options ->
  ?self_service_portal:self_service_portal ->
  ?vpc_id:vpc_id ->
  ?security_group_ids:client_vpn_security_group_id_set ->
  ?tag_specifications:tag_specification_list ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  ?split_tunnel:boolean_ ->
  ?description:string_ ->
  ?vpn_port:integer ->
  ?transport_protocol:transport_protocol ->
  ?dns_servers:value_string_list ->
  ?client_cidr_block:string_ ->
  connection_log_options:connection_log_options ->
  authentication_options:client_vpn_authentication_request_list ->
  server_certificate_arn:string_ ->
  unit ->
  create_client_vpn_endpoint_request

val make_create_carrier_gateway_request :
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  vpc_id:vpc_id ->
  unit ->
  create_carrier_gateway_request

val make_create_capacity_reservation_request :
  ?delivery_preference:capacity_reservation_delivery_preference ->
  ?commitment_duration:capacity_reservation_commitment_duration ->
  ?start_date:millisecond_date_time ->
  ?placement_group_arn:placement_group_arn ->
  ?outpost_arn:outpost_arn ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?instance_match_criteria:instance_match_criteria ->
  ?end_date_type:end_date_type ->
  ?end_date:date_time ->
  ?ephemeral_storage:boolean_ ->
  ?ebs_optimized:boolean_ ->
  ?tenancy:capacity_reservation_tenancy ->
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:availability_zone_name ->
  ?client_token:string_ ->
  instance_count:integer ->
  instance_platform:capacity_reservation_instance_platform ->
  instance_type:string_ ->
  unit ->
  create_capacity_reservation_request

val make_create_capacity_reservation_fleet_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?instance_match_criteria:fleet_instance_match_criteria ->
  ?end_date:millisecond_date_time ->
  ?tenancy:fleet_capacity_reservation_tenancy ->
  ?instance_type_specifications:reservation_fleet_instance_specification_list ->
  ?client_token:string_ ->
  ?allocation_strategy:string_ ->
  total_target_capacity:integer ->
  unit ->
  create_capacity_reservation_fleet_request

val make_create_capacity_reservation_cancellation_quote_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?client_token:string_ ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  create_capacity_reservation_cancellation_quote_request

val make_create_capacity_reservation_by_splitting_request :
  ?tag_specifications:tag_specification_list ->
  ?client_token:string_ ->
  ?dry_run:boolean_ ->
  instance_count:integer ->
  source_capacity_reservation_id:capacity_reservation_id ->
  unit ->
  create_capacity_reservation_by_splitting_request

val make_create_capacity_manager_data_export_request :
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?s3_bucket_prefix:string_ ->
  output_format:output_format ->
  schedule:schedule ->
  s3_bucket_name:string_ ->
  unit ->
  create_capacity_manager_data_export_request

val make_copy_volumes_request :
  ?client_token:string_ ->
  ?throughput:integer ->
  ?multi_attach_enabled:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ?volume_type:volume_type ->
  ?size:integer ->
  ?iops:integer ->
  source_volume_id:volume_id ->
  unit ->
  copy_volumes_request

val make_copy_snapshot_request :
  ?dry_run:boolean_ ->
  ?destination_availability_zone:string_ ->
  ?completion_duration_minutes:snapshot_completion_duration_minutes_request ->
  ?tag_specifications:tag_specification_list ->
  ?presigned_url:copy_snapshot_request_ps_u ->
  ?kms_key_id:kms_key_id ->
  ?encrypted:boolean_ ->
  ?destination_region:string_ ->
  ?destination_outpost_arn:string_ ->
  ?description:string_ ->
  source_snapshot_id:string_ ->
  source_region:string_ ->
  unit ->
  copy_snapshot_request

val make_copy_image_request :
  ?dry_run:boolean_ ->
  ?destination_availability_zone_id:string_ ->
  ?destination_availability_zone:string_ ->
  ?snapshot_copy_completion_duration_minutes:long ->
  ?tag_specifications:tag_specification_list ->
  ?copy_image_tags:boolean_ ->
  ?destination_outpost_arn:string_ ->
  ?kms_key_id:kms_key_id ->
  ?encrypted:boolean_ ->
  ?description:image_description_request ->
  ?client_token:copy_image_client_token ->
  source_region:string_ ->
  source_image_id:string_ ->
  name:image_name_request ->
  unit ->
  copy_image_request

val make_copy_fpga_image_request :
  ?client_token:string_ ->
  ?name:string_ ->
  ?description:string_ ->
  ?dry_run:boolean_ ->
  source_region:string_ ->
  source_fpga_image_id:string_ ->
  unit ->
  copy_fpga_image_request

val make_confirm_product_instance_request :
  ?dry_run:boolean_ ->
  product_code:string_ ->
  instance_id:instance_id ->
  unit ->
  confirm_product_instance_request

val make_capacity_reservation_fleet_cancellation_state :
  ?capacity_reservation_fleet_id:capacity_reservation_fleet_id ->
  ?previous_fleet_state:capacity_reservation_fleet_state ->
  ?current_fleet_state:capacity_reservation_fleet_state ->
  unit ->
  capacity_reservation_fleet_cancellation_state

val make_cancelled_spot_instance_request :
  ?state:cancel_spot_instance_request_state ->
  ?spot_instance_request_id:string_ ->
  unit ->
  cancelled_spot_instance_request

val make_cancel_spot_instance_requests_request :
  ?dry_run:boolean_ ->
  spot_instance_request_ids:spot_instance_request_id_list ->
  unit ->
  cancel_spot_instance_requests_request

val make_cancel_spot_fleet_requests_success_item :
  ?spot_fleet_request_id:string_ ->
  ?previous_spot_fleet_request_state:batch_state ->
  ?current_spot_fleet_request_state:batch_state ->
  unit ->
  cancel_spot_fleet_requests_success_item

val make_cancel_spot_fleet_requests_error :
  ?message:string_ -> ?code:cancel_batch_error_code -> unit -> cancel_spot_fleet_requests_error

val make_cancel_spot_fleet_requests_error_item :
  ?spot_fleet_request_id:string_ ->
  ?error:cancel_spot_fleet_requests_error ->
  unit ->
  cancel_spot_fleet_requests_error_item

val make_cancel_spot_fleet_requests_response :
  ?unsuccessful_fleet_requests:cancel_spot_fleet_requests_error_set ->
  ?successful_fleet_requests:cancel_spot_fleet_requests_success_set ->
  unit ->
  cancel_spot_fleet_requests_response

val make_cancel_spot_fleet_requests_request :
  ?dry_run:boolean_ ->
  terminate_instances:boolean_ ->
  spot_fleet_request_ids:spot_fleet_request_id_list ->
  unit ->
  cancel_spot_fleet_requests_request

val make_cancel_reserved_instances_listing_request :
  reserved_instances_listing_id:reserved_instances_listing_id ->
  unit ->
  cancel_reserved_instances_listing_request

val make_cancel_import_task_request :
  ?import_task_id:import_task_id ->
  ?dry_run:boolean_ ->
  ?cancel_reason:string_ ->
  unit ->
  cancel_import_task_request

val make_cancel_image_launch_permission_request :
  ?dry_run:boolean_ -> image_id:image_id -> unit -> cancel_image_launch_permission_request

val make_cancel_export_task_request :
  export_task_id:export_vm_task_id -> unit -> cancel_export_task_request

val make_cancel_declarative_policies_report_request :
  ?dry_run:boolean_ ->
  report_id:declarative_policies_report_id ->
  unit ->
  cancel_declarative_policies_report_request

val make_cancel_conversion_request :
  ?reason_message:string_ ->
  ?dry_run:boolean_ ->
  conversion_task_id:conversion_task_id ->
  unit ->
  cancel_conversion_request

val make_cancel_capacity_reservation_request :
  ?quote_id:capacity_reservation_cancellation_quote_id ->
  ?apply_cancellation_charges:apply_cancellation_charges ->
  ?dry_run:boolean_ ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  cancel_capacity_reservation_request

val make_cancel_capacity_reservation_fleets_request :
  ?dry_run:boolean_ ->
  capacity_reservation_fleet_ids:capacity_reservation_fleet_id_set ->
  unit ->
  cancel_capacity_reservation_fleets_request

val make_cancel_bundle_task_request :
  ?dry_run:boolean_ -> bundle_id:bundle_id -> unit -> cancel_bundle_task_request

val make_bundle_instance_request :
  ?dry_run:boolean_ -> storage:storage -> instance_id:instance_id -> unit -> bundle_instance_request

val make_authorize_security_group_ingress_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  ?to_port:integer ->
  ?source_security_group_owner_id:string_ ->
  ?source_security_group_name:string_ ->
  ?ip_protocol:string_ ->
  ?ip_permissions:ip_permission_list ->
  ?group_name:security_group_name ->
  ?group_id:security_group_id ->
  ?from_port:integer ->
  ?cidr_ip:string_ ->
  unit ->
  authorize_security_group_ingress_request

val make_authorize_security_group_egress_request :
  ?ip_permissions:ip_permission_list ->
  ?cidr_ip:string_ ->
  ?to_port:integer ->
  ?from_port:integer ->
  ?ip_protocol:string_ ->
  ?source_security_group_owner_id:string_ ->
  ?source_security_group_name:string_ ->
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  group_id:security_group_id ->
  unit ->
  authorize_security_group_egress_request

val make_authorize_client_vpn_ingress_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?description:string_ ->
  ?authorize_all_groups:boolean_ ->
  ?access_group_id:string_ ->
  target_network_cidr:string_ ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  authorize_client_vpn_ingress_request

val make_attach_vpn_gateway_request :
  ?dry_run:boolean_ ->
  vpn_gateway_id:vpn_gateway_id ->
  vpc_id:vpc_id ->
  unit ->
  attach_vpn_gateway_request

val make_attach_volume_request :
  ?dry_run:boolean_ ->
  ?ebs_card_index:boxed_integer ->
  volume_id:volume_id ->
  instance_id:instance_id ->
  device:string_ ->
  unit ->
  attach_volume_request

val make_attach_verified_access_trust_provider_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  verified_access_trust_provider_id:verified_access_trust_provider_id ->
  verified_access_instance_id:verified_access_instance_id ->
  unit ->
  attach_verified_access_trust_provider_request

val make_attach_network_interface_request :
  ?dry_run:boolean_ ->
  ?ena_queue_count:integer ->
  ?ena_srd_specification:ena_srd_specification ->
  ?network_card_index:integer ->
  device_index:integer ->
  instance_id:instance_id ->
  network_interface_id:network_interface_id ->
  unit ->
  attach_network_interface_request

val make_attach_internet_gateway_request :
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  internet_gateway_id:internet_gateway_id ->
  unit ->
  attach_internet_gateway_request

val make_attach_image_watermark_request :
  ?dry_run:boolean_ ->
  watermark_name:image_watermark_name_request ->
  image_id:image_id ->
  unit ->
  attach_image_watermark_request

val make_attach_classic_link_vpc_request :
  ?dry_run:boolean_ ->
  groups:group_id_string_list ->
  vpc_id:vpc_id ->
  instance_id:instance_id ->
  unit ->
  attach_classic_link_vpc_request

val make_associate_vpc_cidr_block_request :
  ?amazon_provided_ipv6_cidr_block:boolean_ ->
  ?ipv6_netmask_length:netmask_length ->
  ?ipv6_ipam_pool_id:ipam_pool_id ->
  ?ipv4_netmask_length:netmask_length ->
  ?ipv4_ipam_pool_id:ipam_pool_id ->
  ?ipv6_cidr_block:string_ ->
  ?ipv6_pool:ipv6_pool_ec2_id ->
  ?ipv6_cidr_block_network_border_group:string_ ->
  ?cidr_block:string_ ->
  vpc_id:vpc_id ->
  unit ->
  associate_vpc_cidr_block_request

val make_associate_trunk_interface_request :
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?gre_key:integer ->
  ?vlan_id:integer ->
  trunk_interface_id:network_interface_id ->
  branch_interface_id:network_interface_id ->
  unit ->
  associate_trunk_interface_request

val make_associate_transit_gateway_route_table_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_route_table_id:transit_gateway_route_table_id ->
  unit ->
  associate_transit_gateway_route_table_request

val make_associate_transit_gateway_policy_table_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_policy_table_id:transit_gateway_policy_table_id ->
  unit ->
  associate_transit_gateway_policy_table_request

val make_associate_transit_gateway_multicast_domain_request :
  ?dry_run:boolean_ ->
  subnet_ids:transit_gateway_subnet_id_list ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  associate_transit_gateway_multicast_domain_request

val make_associate_subnet_cidr_block_request :
  ?ipv6_cidr_block:string_ ->
  ?ipv6_netmask_length:netmask_length ->
  ?ipv6_ipam_pool_id:ipam_pool_id ->
  subnet_id:subnet_id ->
  unit ->
  associate_subnet_cidr_block_request

val make_associate_security_group_vpc_request :
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  group_id:security_group_id ->
  unit ->
  associate_security_group_vpc_request

val make_associate_route_table_request :
  ?subnet_id:subnet_id ->
  ?dry_run:boolean_ ->
  ?public_ipv4_pool:ipv4_pool_ec2_id ->
  ?gateway_id:route_gateway_id ->
  route_table_id:route_table_id ->
  unit ->
  associate_route_table_request

val make_associate_route_server_request :
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  route_server_id:route_server_id ->
  unit ->
  associate_route_server_request

val make_associate_nat_gateway_address_request :
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:availability_zone_name ->
  ?dry_run:boolean_ ->
  ?private_ip_addresses:ip_list ->
  allocation_ids:allocation_id_list ->
  nat_gateway_id:nat_gateway_id ->
  unit ->
  associate_nat_gateway_address_request

val make_associate_ipam_resource_discovery_request :
  ?client_token:string_ ->
  ?tag_specifications:tag_specification_list ->
  ?dry_run:boolean_ ->
  ipam_resource_discovery_id:ipam_resource_discovery_id ->
  ipam_id:ipam_id ->
  unit ->
  associate_ipam_resource_discovery_request

val make_associate_ipam_byoasn_request :
  ?dry_run:boolean_ -> cidr:string_ -> asn:string_ -> unit -> associate_ipam_byoasn_request

val make_associate_instance_event_window_request :
  ?dry_run:boolean_ ->
  association_target:instance_event_window_association_request ->
  instance_event_window_id:instance_event_window_id ->
  unit ->
  associate_instance_event_window_request

val make_associate_iam_instance_profile_request :
  instance_id:instance_id ->
  iam_instance_profile:iam_instance_profile_specification ->
  unit ->
  associate_iam_instance_profile_request

val make_associate_enclave_certificate_iam_role_request :
  ?dry_run:boolean_ ->
  role_arn:role_id ->
  certificate_arn:certificate_id ->
  unit ->
  associate_enclave_certificate_iam_role_request

val make_associate_dhcp_options_request :
  ?dry_run:boolean_ ->
  vpc_id:vpc_id ->
  dhcp_options_id:defaulting_dhcp_options_id ->
  unit ->
  associate_dhcp_options_request

val make_associate_client_vpn_target_network_request :
  ?availability_zone_id:availability_zone_id ->
  ?availability_zone:availability_zone_name ->
  ?dry_run:boolean_ ->
  ?client_token:string_ ->
  ?subnet_id:subnet_id ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  associate_client_vpn_target_network_request

val make_associate_capacity_reservation_billing_owner_request :
  ?dry_run:boolean_ ->
  unused_reservation_billing_owner_id:account_i_d ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  associate_capacity_reservation_billing_owner_request

val make_associate_address_request :
  ?allow_reassociation:boolean_ ->
  ?private_ip_address:string_ ->
  ?network_interface_id:network_interface_id ->
  ?dry_run:boolean_ ->
  ?public_ip:eip_allocation_public_ip ->
  ?instance_id:instance_id ->
  ?allocation_id:allocation_id ->
  unit ->
  associate_address_request

val make_assigned_private_ip_address :
  ?private_ip_address:string_ -> unit -> assigned_private_ip_address

val make_assign_private_nat_gateway_address_request :
  ?dry_run:boolean_ ->
  ?private_ip_address_count:private_ip_address_count ->
  ?private_ip_addresses:ip_list ->
  nat_gateway_id:nat_gateway_id ->
  unit ->
  assign_private_nat_gateway_address_request

val make_assign_private_ip_addresses_request :
  ?allow_reassignment:boolean_ ->
  ?secondary_private_ip_address_count:integer ->
  ?private_ip_addresses:private_ip_address_string_list ->
  ?ipv4_prefix_count:integer ->
  ?ipv4_prefixes:ip_prefix_list ->
  network_interface_id:network_interface_id ->
  unit ->
  assign_private_ip_addresses_request

val make_assign_ipv6_addresses_request :
  ?ipv6_address_count:integer ->
  ?ipv6_addresses:ipv6_address_list ->
  ?ipv6_prefixes:ip_prefix_list ->
  ?ipv6_prefix_count:integer ->
  network_interface_id:network_interface_id ->
  unit ->
  assign_ipv6_addresses_request

val make_apply_security_groups_to_client_vpn_target_network_request :
  ?dry_run:boolean_ ->
  security_group_ids:client_vpn_security_group_id_set ->
  vpc_id:vpc_id ->
  client_vpn_endpoint_id:client_vpn_endpoint_id ->
  unit ->
  apply_security_groups_to_client_vpn_target_network_request

val make_allocate_ipam_pool_cidr_request :
  ?tag_specifications:tag_specification_list ->
  ?disallowed_cidrs:ipam_pool_allocation_disallowed_cidrs ->
  ?allowed_cidrs:ipam_pool_allocation_allowed_cidrs ->
  ?preview_next_cidr:boolean_ ->
  ?description:string_ ->
  ?client_token:string_ ->
  ?netmask_length:integer ->
  ?cidr:string_ ->
  ?dry_run:boolean_ ->
  ipam_pool_id:ipam_pool_id ->
  unit ->
  allocate_ipam_pool_cidr_request

val make_allocate_hosts_request :
  ?availability_zone:availability_zone_name ->
  ?quantity:integer ->
  ?instance_type:string_ ->
  ?client_token:string_ ->
  ?auto_placement:auto_placement ->
  ?cpu_options:host_cpu_options_request ->
  ?availability_zone_id:availability_zone_id ->
  ?asset_ids:asset_id_list ->
  ?host_maintenance:host_maintenance ->
  ?outpost_arn:string_ ->
  ?host_recovery:host_recovery ->
  ?tag_specifications:tag_specification_list ->
  ?instance_family:string_ ->
  unit ->
  allocate_hosts_request

val make_allocate_address_request :
  ?dry_run:boolean_ ->
  ?ipam_pool_id:ipam_pool_id ->
  ?tag_specifications:tag_specification_list ->
  ?customer_owned_ipv4_pool:string_ ->
  ?network_border_group:string_ ->
  ?public_ipv4_pool:ipv4_pool_ec2_id ->
  ?address:public_ip_address ->
  ?domain:domain_type ->
  unit ->
  allocate_address_request

val make_advertise_byoip_cidr_request :
  ?network_border_group:string_ ->
  ?dry_run:boolean_ ->
  ?asn:string_ ->
  cidr:string_ ->
  unit ->
  advertise_byoip_cidr_request

val make_accept_vpc_peering_connection_request :
  ?dry_run:boolean_ ->
  vpc_peering_connection_id:vpc_peering_connection_id_with_resolver ->
  unit ->
  accept_vpc_peering_connection_request

val make_accept_vpc_endpoint_connections_request :
  ?dry_run:boolean_ ->
  vpc_endpoint_ids:vpc_endpoint_id_list ->
  service_id:vpc_endpoint_service_id ->
  unit ->
  accept_vpc_endpoint_connections_request

val make_accept_transit_gateway_vpc_attachment_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  accept_transit_gateway_vpc_attachment_request

val make_accept_transit_gateway_peering_attachment_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  accept_transit_gateway_peering_attachment_request

val make_accept_transit_gateway_multicast_domain_associations_request :
  ?dry_run:boolean_ ->
  ?subnet_ids:value_string_list ->
  ?transit_gateway_attachment_id:transit_gateway_attachment_id ->
  ?transit_gateway_multicast_domain_id:transit_gateway_multicast_domain_id ->
  unit ->
  accept_transit_gateway_multicast_domain_associations_request

val make_accept_transit_gateway_client_vpn_attachment_request :
  ?dry_run:boolean_ ->
  transit_gateway_attachment_id:transit_gateway_attachment_id ->
  unit ->
  accept_transit_gateway_client_vpn_attachment_request

val make_accept_reserved_instances_exchange_quote_request :
  ?target_configurations:target_configuration_request_set ->
  ?dry_run:boolean_ ->
  reserved_instance_ids:reserved_instance_id_set ->
  unit ->
  accept_reserved_instances_exchange_quote_request

val make_accept_capacity_reservation_billing_ownership_request :
  ?dry_run:boolean_ ->
  capacity_reservation_id:capacity_reservation_id ->
  unit ->
  accept_capacity_reservation_billing_ownership_request

val make_accept_address_transfer_request :
  ?dry_run:boolean_ ->
  ?tag_specifications:tag_specification_list ->
  address:string_ ->
  unit ->
  accept_address_transfer_request
