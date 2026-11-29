open Smaws_Lib.Json.SerializeHelpers
open Types

let vpc_id_to_yojson = string_to_yojson
let trust_id_to_yojson = string_to_yojson

let verify_trust_request_to_yojson (x : verify_trust_request) =
  assoc_to_yojson [ ("TrustId", Some (trust_id_to_yojson x.trust_id)) ]

let user_password_to_yojson = string_to_yojson
let user_name_to_yojson = string_to_yojson
let use_same_username_to_yojson = bool_to_yojson

let os_version_to_yojson (x : os_version) =
  match x with
  | VERSION_2019 -> `String "SERVER_2019"
  | VERSION_2012 -> `String "SERVER_2012"
  | Unknown_value v -> `String v

let os_update_settings_to_yojson (x : os_update_settings) =
  assoc_to_yojson [ ("OSVersion", option_to_yojson os_version_to_yojson x.os_version) ]

let update_type_to_yojson (x : update_type) =
  match x with
  | SIZE -> `String "SIZE"
  | NETWORK -> `String "NETWORK"
  | OS -> `String "OS"
  | Unknown_value v -> `String v

let selective_auth_to_yojson (x : selective_auth) =
  match x with
  | DISABLED -> `String "Disabled"
  | ENABLED -> `String "Enabled"
  | Unknown_value v -> `String v

let update_trust_request_to_yojson (x : update_trust_request) =
  assoc_to_yojson
    [
      ("SelectiveAuth", option_to_yojson selective_auth_to_yojson x.selective_auth);
      ("TrustId", Some (trust_id_to_yojson x.trust_id));
    ]

let directory_id_to_yojson = string_to_yojson
let directory_configuration_setting_name_to_yojson = string_to_yojson
let directory_configuration_setting_value_to_yojson = string_to_yojson

let setting_to_yojson (x : setting) =
  assoc_to_yojson
    [
      ("Value", Some (directory_configuration_setting_value_to_yojson x.value));
      ("Name", Some (directory_configuration_setting_name_to_yojson x.name));
    ]

let settings_to_yojson tree = list_to_yojson setting_to_yojson tree

let update_settings_request_to_yojson (x : update_settings_request) =
  assoc_to_yojson
    [
      ("Settings", Some (settings_to_yojson x.settings));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let update_security_group_for_directory_controllers_to_yojson = bool_to_yojson
let server_to_yojson = string_to_yojson
let servers_to_yojson tree = list_to_yojson server_to_yojson tree
let port_number_to_yojson = int_to_yojson
let radius_timeout_to_yojson = int_to_yojson
let radius_retries_to_yojson = int_to_yojson
let radius_shared_secret_to_yojson = string_to_yojson

let radius_authentication_protocol_to_yojson (x : radius_authentication_protocol) =
  match x with
  | MSCHAPV2 -> `String "MS-CHAPv2"
  | MSCHAPV1 -> `String "MS-CHAPv1"
  | CHAP -> `String "CHAP"
  | PAP -> `String "PAP"
  | Unknown_value v -> `String v

let radius_display_label_to_yojson = string_to_yojson

let radius_settings_to_yojson (x : radius_settings) =
  assoc_to_yojson
    [
      ("UseSameUsername", option_to_yojson use_same_username_to_yojson x.use_same_username);
      ("DisplayLabel", option_to_yojson radius_display_label_to_yojson x.display_label);
      ( "AuthenticationProtocol",
        option_to_yojson radius_authentication_protocol_to_yojson x.authentication_protocol );
      ("SharedSecret", option_to_yojson radius_shared_secret_to_yojson x.shared_secret);
      ("RadiusRetries", option_to_yojson radius_retries_to_yojson x.radius_retries);
      ("RadiusTimeout", option_to_yojson radius_timeout_to_yojson x.radius_timeout);
      ("RadiusPort", option_to_yojson port_number_to_yojson x.radius_port);
      ("RadiusServersIpv6", option_to_yojson servers_to_yojson x.radius_servers_ipv6);
      ("RadiusServers", option_to_yojson servers_to_yojson x.radius_servers);
    ]

let update_radius_request_to_yojson (x : update_radius_request) =
  assoc_to_yojson
    [
      ("RadiusSettings", Some (radius_settings_to_yojson x.radius_settings));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let desired_number_of_domain_controllers_to_yojson = int_to_yojson

let update_number_of_domain_controllers_request_to_yojson
    (x : update_number_of_domain_controllers_request) =
  assoc_to_yojson
    [
      ("DesiredNumber", Some (desired_number_of_domain_controllers_to_yojson x.desired_number));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let region_name_to_yojson = string_to_yojson
let assessment_id_to_yojson = string_to_yojson
let secret_arn_to_yojson = string_to_yojson

let hybrid_administrator_account_update_to_yojson (x : hybrid_administrator_account_update) =
  assoc_to_yojson [ ("SecretArn", Some (secret_arn_to_yojson x.secret_arn)) ]

let ip_addr_to_yojson = string_to_yojson
let customer_dns_ips_to_yojson tree = list_to_yojson ip_addr_to_yojson tree
let assessment_instance_id_to_yojson = string_to_yojson
let assessment_instance_ids_to_yojson tree = list_to_yojson assessment_instance_id_to_yojson tree

let hybrid_customer_instances_settings_to_yojson (x : hybrid_customer_instances_settings) =
  assoc_to_yojson
    [
      ("InstanceIds", Some (assessment_instance_ids_to_yojson x.instance_ids));
      ("CustomerDnsIps", Some (customer_dns_ips_to_yojson x.customer_dns_ips));
    ]

let update_hybrid_ad_request_to_yojson (x : update_hybrid_ad_request) =
  assoc_to_yojson
    [
      ( "SelfManagedInstancesSettings",
        option_to_yojson hybrid_customer_instances_settings_to_yojson
          x.self_managed_instances_settings );
      ( "HybridAdministratorAccountUpdate",
        option_to_yojson hybrid_administrator_account_update_to_yojson
          x.hybrid_administrator_account_update );
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let directory_size_to_yojson (x : directory_size) =
  match x with LARGE -> `String "Large" | SMALL -> `String "Small" | Unknown_value v -> `String v

let directory_size_update_settings_to_yojson (x : directory_size_update_settings) =
  assoc_to_yojson [ ("DirectorySize", option_to_yojson directory_size_to_yojson x.directory_size) ]

let network_type_to_yojson (x : network_type) =
  match x with
  | IPV6_ONLY -> `String "IPv6"
  | IPV4_ONLY -> `String "IPv4"
  | DUAL_STACK -> `String "Dual-stack"
  | Unknown_value v -> `String v

let ipv6_addr_to_yojson = string_to_yojson
let dns_ipv6_addrs_to_yojson tree = list_to_yojson ipv6_addr_to_yojson tree

let network_update_settings_to_yojson (x : network_update_settings) =
  assoc_to_yojson
    [
      ("CustomerDnsIpsV6", option_to_yojson dns_ipv6_addrs_to_yojson x.customer_dns_ips_v6);
      ("NetworkType", option_to_yojson network_type_to_yojson x.network_type);
    ]

let create_snapshot_before_update_to_yojson = bool_to_yojson

let update_directory_setup_request_to_yojson (x : update_directory_setup_request) =
  assoc_to_yojson
    [
      ( "CreateSnapshotBeforeUpdate",
        option_to_yojson create_snapshot_before_update_to_yojson x.create_snapshot_before_update );
      ( "NetworkUpdateSettings",
        option_to_yojson network_update_settings_to_yojson x.network_update_settings );
      ( "DirectorySizeUpdateSettings",
        option_to_yojson directory_size_update_settings_to_yojson x.directory_size_update_settings
      );
      ("OSUpdateSettings", option_to_yojson os_update_settings_to_yojson x.os_update_settings);
      ("UpdateType", Some (update_type_to_yojson x.update_type));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let remote_domain_name_to_yojson = string_to_yojson
let dns_ip_addrs_to_yojson tree = list_to_yojson ip_addr_to_yojson tree

let update_conditional_forwarder_request_to_yojson (x : update_conditional_forwarder_request) =
  assoc_to_yojson
    [
      ("DnsIpv6Addrs", option_to_yojson dns_ipv6_addrs_to_yojson x.dns_ipv6_addrs);
      ("DnsIpAddrs", option_to_yojson dns_ip_addrs_to_yojson x.dns_ip_addrs);
      ("RemoteDomainName", Some (remote_domain_name_to_yojson x.remote_domain_name));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let target_id_to_yojson = string_to_yojson

let target_type_to_yojson (x : target_type) =
  match x with ACCOUNT -> `String "ACCOUNT" | Unknown_value v -> `String v

let unshare_target_to_yojson (x : unshare_target) =
  assoc_to_yojson
    [ ("Type", Some (target_type_to_yojson x.type_)); ("Id", Some (target_id_to_yojson x.id)) ]

let unshare_directory_request_to_yojson (x : unshare_directory_request) =
  assoc_to_yojson
    [
      ("UnshareTarget", Some (unshare_target_to_yojson x.unshare_target));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let trust_type_to_yojson (x : trust_type) =
  match x with
  | EXTERNAL -> `String "External"
  | FOREST -> `String "Forest"
  | Unknown_value v -> `String v

let trust_direction_to_yojson (x : trust_direction) =
  match x with
  | TWO_WAY -> `String "Two-Way"
  | ONE_WAY_INCOMING -> `String "One-Way: Incoming"
  | ONE_WAY_OUTGOING -> `String "One-Way: Outgoing"
  | Unknown_value v -> `String v

let trust_password_to_yojson = string_to_yojson
let trust_ids_to_yojson tree = list_to_yojson trust_id_to_yojson tree
let topic_name_to_yojson = string_to_yojson
let topic_names_to_yojson tree = list_to_yojson topic_name_to_yojson tree
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tags_to_yojson tree = list_to_yojson tag_to_yojson tree
let tag_keys_to_yojson tree = list_to_yojson tag_key_to_yojson tree
let subnet_id_to_yojson = string_to_yojson
let subnet_ids_to_yojson tree = list_to_yojson subnet_id_to_yojson tree
let schema_extension_id_to_yojson = string_to_yojson
let create_snapshot_before_schema_extension_to_yojson = bool_to_yojson
let ldif_content_to_yojson = string_to_yojson
let description_to_yojson = string_to_yojson

let start_schema_extension_request_to_yojson (x : start_schema_extension_request) =
  assoc_to_yojson
    [
      ("Description", Some (description_to_yojson x.description));
      ("LdifContent", Some (ldif_content_to_yojson x.ldif_content));
      ( "CreateSnapshotBeforeSchemaExtension",
        Some
          (create_snapshot_before_schema_extension_to_yojson
             x.create_snapshot_before_schema_extension) );
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let directory_name_to_yojson = string_to_yojson

let directory_vpc_settings_to_yojson (x : directory_vpc_settings) =
  assoc_to_yojson
    [
      ("SubnetIds", Some (subnet_ids_to_yojson x.subnet_ids));
      ("VpcId", Some (vpc_id_to_yojson x.vpc_id));
    ]

let security_group_id_to_yojson = string_to_yojson
let security_group_ids_to_yojson tree = list_to_yojson security_group_id_to_yojson tree

let assessment_configuration_to_yojson (x : assessment_configuration) =
  assoc_to_yojson
    [
      ("SecurityGroupIds", option_to_yojson security_group_ids_to_yojson x.security_group_ids);
      ("InstanceIds", Some (assessment_instance_ids_to_yojson x.instance_ids));
      ("VpcSettings", Some (directory_vpc_settings_to_yojson x.vpc_settings));
      ("DnsName", Some (directory_name_to_yojson x.dns_name));
      ("CustomerDnsIps", Some (customer_dns_ips_to_yojson x.customer_dns_ips));
    ]

let start_ad_assessment_request_to_yojson (x : start_ad_assessment_request) =
  assoc_to_yojson
    [
      ("DirectoryId", option_to_yojson directory_id_to_yojson x.directory_id);
      ( "AssessmentConfiguration",
        option_to_yojson assessment_configuration_to_yojson x.assessment_configuration );
    ]

let snapshot_id_to_yojson = string_to_yojson
let snapshot_name_to_yojson = string_to_yojson
let limit_to_yojson = int_to_yojson
let snapshot_ids_to_yojson tree = list_to_yojson snapshot_id_to_yojson tree

let share_method_to_yojson (x : share_method) =
  match x with
  | HANDSHAKE -> `String "HANDSHAKE"
  | ORGANIZATIONS -> `String "ORGANIZATIONS"
  | Unknown_value v -> `String v

let notes_to_yojson = string_to_yojson

let share_target_to_yojson (x : share_target) =
  assoc_to_yojson
    [ ("Type", Some (target_type_to_yojson x.type_)); ("Id", Some (target_id_to_yojson x.id)) ]

let share_directory_request_to_yojson (x : share_directory_request) =
  assoc_to_yojson
    [
      ("ShareMethod", Some (share_method_to_yojson x.share_method));
      ("ShareTarget", Some (share_target_to_yojson x.share_target));
      ("ShareNotes", option_to_yojson notes_to_yojson x.share_notes);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let directory_configuration_status_to_yojson (x : directory_configuration_status) =
  match x with
  | DEFAULT -> `String "Default"
  | FAILED -> `String "Failed"
  | UPDATED -> `String "Updated"
  | UPDATING -> `String "Updating"
  | REQUESTED -> `String "Requested"
  | Unknown_value v -> `String v

let restore_from_snapshot_request_to_yojson (x : restore_from_snapshot_request) =
  assoc_to_yojson [ ("SnapshotId", Some (snapshot_id_to_yojson x.snapshot_id)) ]

let resource_id_to_yojson = string_to_yojson
let customer_user_name_to_yojson = string_to_yojson

let reset_user_password_request_to_yojson (x : reset_user_password_request) =
  assoc_to_yojson
    [
      ("NewPassword", Some (user_password_to_yojson x.new_password));
      ("UserName", Some (customer_user_name_to_yojson x.user_name));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let remove_tags_from_resource_request_to_yojson (x : remove_tags_from_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_keys_to_yojson x.tag_keys));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let remove_region_request_to_yojson (x : remove_region_request) =
  assoc_to_yojson [ ("DirectoryId", Some (directory_id_to_yojson x.directory_id)) ]

let cidr_ip_to_yojson = string_to_yojson
let cidr_ips_to_yojson tree = list_to_yojson cidr_ip_to_yojson tree
let cidr_ipv6_to_yojson = string_to_yojson
let cidr_ipv6s_to_yojson tree = list_to_yojson cidr_ipv6_to_yojson tree

let remove_ip_routes_request_to_yojson (x : remove_ip_routes_request) =
  assoc_to_yojson
    [
      ("CidrIpv6s", option_to_yojson cidr_ipv6s_to_yojson x.cidr_ipv6s);
      ("CidrIps", option_to_yojson cidr_ips_to_yojson x.cidr_ips);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let remote_domain_names_to_yojson tree = list_to_yojson remote_domain_name_to_yojson tree

let reject_shared_directory_request_to_yojson (x : reject_shared_directory_request) =
  assoc_to_yojson [ ("SharedDirectoryId", Some (directory_id_to_yojson x.shared_directory_id)) ]

let register_event_topic_request_to_yojson (x : register_event_topic_request) =
  assoc_to_yojson
    [
      ("TopicName", Some (topic_name_to_yojson x.topic_name));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let certificate_id_to_yojson = string_to_yojson
let certificate_data_to_yojson = string_to_yojson

let certificate_type_to_yojson (x : certificate_type) =
  match x with
  | CLIENT_LDAPS -> `String "ClientLDAPS"
  | CLIENT_CERT_AUTH -> `String "ClientCertAuth"
  | Unknown_value v -> `String v

let ocsp_url_to_yojson = string_to_yojson

let client_cert_auth_settings_to_yojson (x : client_cert_auth_settings) =
  assoc_to_yojson [ ("OCSPUrl", option_to_yojson ocsp_url_to_yojson x.ocsp_url) ]

let register_certificate_request_to_yojson (x : register_certificate_request) =
  assoc_to_yojson
    [
      ( "ClientCertAuthSettings",
        option_to_yojson client_cert_auth_settings_to_yojson x.client_cert_auth_settings );
      ("Type", option_to_yojson certificate_type_to_yojson x.type_);
      ("CertificateData", Some (certificate_data_to_yojson x.certificate_data));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let pca_connector_arn_to_yojson = string_to_yojson
let password_to_yojson = string_to_yojson
let page_limit_to_yojson = int_to_yojson
let organizational_unit_d_n_to_yojson = string_to_yojson
let next_token_to_yojson = string_to_yojson
let log_group_name_to_yojson = string_to_yojson

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let list_schema_extensions_request_to_yojson (x : list_schema_extensions_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let list_log_subscriptions_request_to_yojson (x : list_log_subscriptions_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("DirectoryId", option_to_yojson directory_id_to_yojson x.directory_id);
    ]

let list_ip_routes_request_to_yojson (x : list_ip_routes_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let list_certificates_request_to_yojson (x : list_certificates_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson page_limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let assessment_limit_to_yojson = int_to_yojson

let list_ad_assessments_request_to_yojson (x : list_ad_assessments_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson assessment_limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("DirectoryId", option_to_yojson directory_id_to_yojson x.directory_id);
    ]

let ldaps_type_to_yojson (x : ldaps_type) =
  match x with CLIENT -> `String "Client" | Unknown_value v -> `String v

let ip_route_to_yojson (x : ip_route) =
  assoc_to_yojson
    [
      ("Description", option_to_yojson description_to_yojson x.description);
      ("CidrIpv6", option_to_yojson cidr_ipv6_to_yojson x.cidr_ipv6);
      ("CidrIp", option_to_yojson cidr_ip_to_yojson x.cidr_ip);
    ]

let ip_routes_to_yojson tree = list_to_yojson ip_route_to_yojson tree

let hybrid_update_type_to_yojson (x : hybrid_update_type) =
  match x with
  | HYBRID_ADMINISTRATOR_ACCOUNT -> `String "HybridAdministratorAccount"
  | SELF_MANAGED_INSTANCES -> `String "SelfManagedInstances"
  | Unknown_value v -> `String v

let get_snapshot_limits_request_to_yojson (x : get_snapshot_limits_request) =
  assoc_to_yojson [ ("DirectoryId", Some (directory_id_to_yojson x.directory_id)) ]

let get_directory_limits_request_to_yojson = unit_to_yojson
let connect_password_to_yojson = string_to_yojson

let enable_sso_request_to_yojson (x : enable_sso_request) =
  assoc_to_yojson
    [
      ("Password", option_to_yojson connect_password_to_yojson x.password);
      ("UserName", option_to_yojson user_name_to_yojson x.user_name);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let enable_radius_request_to_yojson (x : enable_radius_request) =
  assoc_to_yojson
    [
      ("RadiusSettings", Some (radius_settings_to_yojson x.radius_settings));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let enable_ldaps_request_to_yojson (x : enable_ldaps_request) =
  assoc_to_yojson
    [
      ("Type", Some (ldaps_type_to_yojson x.type_));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let enable_directory_data_access_request_to_yojson (x : enable_directory_data_access_request) =
  assoc_to_yojson [ ("DirectoryId", Some (directory_id_to_yojson x.directory_id)) ]

let client_authentication_type_to_yojson (x : client_authentication_type) =
  match x with
  | SMART_CARD_OR_PASSWORD -> `String "SmartCardOrPassword"
  | SMART_CARD -> `String "SmartCard"
  | Unknown_value v -> `String v

let enable_client_authentication_request_to_yojson (x : enable_client_authentication_request) =
  assoc_to_yojson
    [
      ("Type", Some (client_authentication_type_to_yojson x.type_));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let enable_ca_enrollment_policy_request_to_yojson (x : enable_ca_enrollment_policy_request) =
  assoc_to_yojson
    [
      ("PcaConnectorArn", Some (pca_connector_arn_to_yojson x.pca_connector_arn));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let domain_controller_id_to_yojson = string_to_yojson
let domain_controller_ids_to_yojson tree = list_to_yojson domain_controller_id_to_yojson tree

let disable_sso_request_to_yojson (x : disable_sso_request) =
  assoc_to_yojson
    [
      ("Password", option_to_yojson connect_password_to_yojson x.password);
      ("UserName", option_to_yojson user_name_to_yojson x.user_name);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let disable_radius_request_to_yojson (x : disable_radius_request) =
  assoc_to_yojson [ ("DirectoryId", Some (directory_id_to_yojson x.directory_id)) ]

let disable_ldaps_request_to_yojson (x : disable_ldaps_request) =
  assoc_to_yojson
    [
      ("Type", Some (ldaps_type_to_yojson x.type_));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let disable_directory_data_access_request_to_yojson (x : disable_directory_data_access_request) =
  assoc_to_yojson [ ("DirectoryId", Some (directory_id_to_yojson x.directory_id)) ]

let disable_client_authentication_request_to_yojson (x : disable_client_authentication_request) =
  assoc_to_yojson
    [
      ("Type", Some (client_authentication_type_to_yojson x.type_));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let disable_ca_enrollment_policy_request_to_yojson (x : disable_ca_enrollment_policy_request) =
  assoc_to_yojson [ ("DirectoryId", Some (directory_id_to_yojson x.directory_id)) ]

let directory_short_name_to_yojson = string_to_yojson

let describe_update_directory_request_to_yojson (x : describe_update_directory_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("RegionName", option_to_yojson region_name_to_yojson x.region_name);
      ("UpdateType", Some (update_type_to_yojson x.update_type));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let describe_trusts_request_to_yojson (x : describe_trusts_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("TrustIds", option_to_yojson trust_ids_to_yojson x.trust_ids);
      ("DirectoryId", option_to_yojson directory_id_to_yojson x.directory_id);
    ]

let describe_snapshots_request_to_yojson (x : describe_snapshots_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("SnapshotIds", option_to_yojson snapshot_ids_to_yojson x.snapshot_ids);
      ("DirectoryId", option_to_yojson directory_id_to_yojson x.directory_id);
    ]

let directory_ids_to_yojson tree = list_to_yojson directory_id_to_yojson tree

let describe_shared_directories_request_to_yojson (x : describe_shared_directories_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("SharedDirectoryIds", option_to_yojson directory_ids_to_yojson x.shared_directory_ids);
      ("OwnerDirectoryId", Some (directory_id_to_yojson x.owner_directory_id));
    ]

let describe_settings_request_to_yojson (x : describe_settings_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Status", option_to_yojson directory_configuration_status_to_yojson x.status);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let describe_regions_request_to_yojson (x : describe_regions_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("RegionName", option_to_yojson region_name_to_yojson x.region_name);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let describe_ldaps_settings_request_to_yojson (x : describe_ldaps_settings_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson page_limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Type", option_to_yojson ldaps_type_to_yojson x.type_);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let describe_hybrid_ad_update_request_to_yojson (x : describe_hybrid_ad_update_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("UpdateType", option_to_yojson hybrid_update_type_to_yojson x.update_type);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let describe_event_topics_request_to_yojson (x : describe_event_topics_request) =
  assoc_to_yojson
    [
      ("TopicNames", option_to_yojson topic_names_to_yojson x.topic_names);
      ("DirectoryId", option_to_yojson directory_id_to_yojson x.directory_id);
    ]

let describe_domain_controllers_request_to_yojson (x : describe_domain_controllers_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "DomainControllerIds",
        option_to_yojson domain_controller_ids_to_yojson x.domain_controller_ids );
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let describe_directory_data_access_request_to_yojson (x : describe_directory_data_access_request) =
  assoc_to_yojson [ ("DirectoryId", Some (directory_id_to_yojson x.directory_id)) ]

let directory_edition_to_yojson (x : directory_edition) =
  match x with
  | HYBRID -> `String "Hybrid"
  | STANDARD -> `String "Standard"
  | ENTERPRISE -> `String "Enterprise"
  | Unknown_value v -> `String v

let alias_name_to_yojson = string_to_yojson

let describe_directories_request_to_yojson (x : describe_directories_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("DirectoryIds", option_to_yojson directory_ids_to_yojson x.directory_ids);
    ]

let describe_conditional_forwarders_request_to_yojson (x : describe_conditional_forwarders_request)
    =
  assoc_to_yojson
    [
      ("RemoteDomainNames", option_to_yojson remote_domain_names_to_yojson x.remote_domain_names);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let describe_client_authentication_settings_request_to_yojson
    (x : describe_client_authentication_settings_request) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson page_limit_to_yojson x.limit);
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("Type", option_to_yojson client_authentication_type_to_yojson x.type_);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let describe_certificate_request_to_yojson (x : describe_certificate_request) =
  assoc_to_yojson
    [
      ("CertificateId", Some (certificate_id_to_yojson x.certificate_id));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let describe_ca_enrollment_policy_request_to_yojson (x : describe_ca_enrollment_policy_request) =
  assoc_to_yojson [ ("DirectoryId", Some (directory_id_to_yojson x.directory_id)) ]

let describe_ad_assessment_request_to_yojson (x : describe_ad_assessment_request) =
  assoc_to_yojson [ ("AssessmentId", Some (assessment_id_to_yojson x.assessment_id)) ]

let deregister_event_topic_request_to_yojson (x : deregister_event_topic_request) =
  assoc_to_yojson
    [
      ("TopicName", Some (topic_name_to_yojson x.topic_name));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let deregister_certificate_request_to_yojson (x : deregister_certificate_request) =
  assoc_to_yojson
    [
      ("CertificateId", Some (certificate_id_to_yojson x.certificate_id));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let delete_associated_conditional_forwarder_to_yojson = bool_to_yojson

let delete_trust_request_to_yojson (x : delete_trust_request) =
  assoc_to_yojson
    [
      ( "DeleteAssociatedConditionalForwarder",
        option_to_yojson delete_associated_conditional_forwarder_to_yojson
          x.delete_associated_conditional_forwarder );
      ("TrustId", Some (trust_id_to_yojson x.trust_id));
    ]

let delete_snapshot_request_to_yojson (x : delete_snapshot_request) =
  assoc_to_yojson [ ("SnapshotId", Some (snapshot_id_to_yojson x.snapshot_id)) ]

let delete_log_subscription_request_to_yojson (x : delete_log_subscription_request) =
  assoc_to_yojson [ ("DirectoryId", Some (directory_id_to_yojson x.directory_id)) ]

let delete_directory_request_to_yojson (x : delete_directory_request) =
  assoc_to_yojson [ ("DirectoryId", Some (directory_id_to_yojson x.directory_id)) ]

let delete_conditional_forwarder_request_to_yojson (x : delete_conditional_forwarder_request) =
  assoc_to_yojson
    [
      ("RemoteDomainName", Some (remote_domain_name_to_yojson x.remote_domain_name));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let delete_ad_assessment_request_to_yojson (x : delete_ad_assessment_request) =
  assoc_to_yojson [ ("AssessmentId", Some (assessment_id_to_yojson x.assessment_id)) ]

let create_trust_request_to_yojson (x : create_trust_request) =
  assoc_to_yojson
    [
      ("SelectiveAuth", option_to_yojson selective_auth_to_yojson x.selective_auth);
      ( "ConditionalForwarderIpv6Addrs",
        option_to_yojson dns_ipv6_addrs_to_yojson x.conditional_forwarder_ipv6_addrs );
      ( "ConditionalForwarderIpAddrs",
        option_to_yojson dns_ip_addrs_to_yojson x.conditional_forwarder_ip_addrs );
      ("TrustType", option_to_yojson trust_type_to_yojson x.trust_type);
      ("TrustDirection", Some (trust_direction_to_yojson x.trust_direction));
      ("TrustPassword", Some (trust_password_to_yojson x.trust_password));
      ("RemoteDomainName", Some (remote_domain_name_to_yojson x.remote_domain_name));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let create_snapshot_request_to_yojson (x : create_snapshot_request) =
  assoc_to_yojson
    [
      ("Name", option_to_yojson snapshot_name_to_yojson x.name);
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let create_microsoft_ad_request_to_yojson (x : create_microsoft_ad_request) =
  assoc_to_yojson
    [
      ("NetworkType", option_to_yojson network_type_to_yojson x.network_type);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("Edition", option_to_yojson directory_edition_to_yojson x.edition);
      ("VpcSettings", Some (directory_vpc_settings_to_yojson x.vpc_settings));
      ("Description", option_to_yojson description_to_yojson x.description);
      ("Password", Some (password_to_yojson x.password));
      ("ShortName", option_to_yojson directory_short_name_to_yojson x.short_name);
      ("Name", Some (directory_name_to_yojson x.name));
    ]

let create_log_subscription_request_to_yojson (x : create_log_subscription_request) =
  assoc_to_yojson
    [
      ("LogGroupName", Some (log_group_name_to_yojson x.log_group_name));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let create_hybrid_ad_request_to_yojson (x : create_hybrid_ad_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("AssessmentId", Some (assessment_id_to_yojson x.assessment_id));
      ("SecretArn", Some (secret_arn_to_yojson x.secret_arn));
    ]

let create_directory_request_to_yojson (x : create_directory_request) =
  assoc_to_yojson
    [
      ("NetworkType", option_to_yojson network_type_to_yojson x.network_type);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("VpcSettings", option_to_yojson directory_vpc_settings_to_yojson x.vpc_settings);
      ("Size", Some (directory_size_to_yojson x.size));
      ("Description", option_to_yojson description_to_yojson x.description);
      ("Password", Some (password_to_yojson x.password));
      ("ShortName", option_to_yojson directory_short_name_to_yojson x.short_name);
      ("Name", Some (directory_name_to_yojson x.name));
    ]

let create_conditional_forwarder_request_to_yojson (x : create_conditional_forwarder_request) =
  assoc_to_yojson
    [
      ("DnsIpv6Addrs", option_to_yojson dns_ipv6_addrs_to_yojson x.dns_ipv6_addrs);
      ("DnsIpAddrs", option_to_yojson dns_ip_addrs_to_yojson x.dns_ip_addrs);
      ("RemoteDomainName", Some (remote_domain_name_to_yojson x.remote_domain_name));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let computer_name_to_yojson = string_to_yojson
let attribute_name_to_yojson = string_to_yojson
let attribute_value_to_yojson = string_to_yojson

let attribute_to_yojson (x : attribute) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson attribute_value_to_yojson x.value);
      ("Name", option_to_yojson attribute_name_to_yojson x.name);
    ]

let attributes_to_yojson tree = list_to_yojson attribute_to_yojson tree
let computer_password_to_yojson = string_to_yojson

let create_computer_request_to_yojson (x : create_computer_request) =
  assoc_to_yojson
    [
      ("ComputerAttributes", option_to_yojson attributes_to_yojson x.computer_attributes);
      ( "OrganizationalUnitDistinguishedName",
        option_to_yojson organizational_unit_d_n_to_yojson x.organizational_unit_distinguished_name
      );
      ("Password", Some (computer_password_to_yojson x.password));
      ("ComputerName", Some (computer_name_to_yojson x.computer_name));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let create_alias_request_to_yojson (x : create_alias_request) =
  assoc_to_yojson
    [
      ("Alias", Some (alias_name_to_yojson x.alias));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let directory_connect_settings_to_yojson (x : directory_connect_settings) =
  assoc_to_yojson
    [
      ("CustomerUserName", Some (user_name_to_yojson x.customer_user_name));
      ("CustomerDnsIpsV6", option_to_yojson dns_ipv6_addrs_to_yojson x.customer_dns_ips_v6);
      ("CustomerDnsIps", option_to_yojson dns_ip_addrs_to_yojson x.customer_dns_ips);
      ("SubnetIds", Some (subnet_ids_to_yojson x.subnet_ids));
      ("VpcId", Some (vpc_id_to_yojson x.vpc_id));
    ]

let connect_directory_request_to_yojson (x : connect_directory_request) =
  assoc_to_yojson
    [
      ("NetworkType", option_to_yojson network_type_to_yojson x.network_type);
      ("Tags", option_to_yojson tags_to_yojson x.tags);
      ("ConnectSettings", Some (directory_connect_settings_to_yojson x.connect_settings));
      ("Size", Some (directory_size_to_yojson x.size));
      ("Description", option_to_yojson description_to_yojson x.description);
      ("Password", Some (connect_password_to_yojson x.password));
      ("ShortName", option_to_yojson directory_short_name_to_yojson x.short_name);
      ("Name", Some (directory_name_to_yojson x.name));
    ]

let cancel_schema_extension_request_to_yojson (x : cancel_schema_extension_request) =
  assoc_to_yojson
    [
      ("SchemaExtensionId", Some (schema_extension_id_to_yojson x.schema_extension_id));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let add_tags_to_resource_request_to_yojson (x : add_tags_to_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tags_to_yojson x.tags));
      ("ResourceId", Some (resource_id_to_yojson x.resource_id));
    ]

let add_region_request_to_yojson (x : add_region_request) =
  assoc_to_yojson
    [
      ("VPCSettings", Some (directory_vpc_settings_to_yojson x.vpc_settings));
      ("RegionName", Some (region_name_to_yojson x.region_name));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let add_ip_routes_request_to_yojson (x : add_ip_routes_request) =
  assoc_to_yojson
    [
      ( "UpdateSecurityGroupForDirectoryControllers",
        option_to_yojson update_security_group_for_directory_controllers_to_yojson
          x.update_security_group_for_directory_controllers );
      ("IpRoutes", Some (ip_routes_to_yojson x.ip_routes));
      ("DirectoryId", Some (directory_id_to_yojson x.directory_id));
    ]

let accept_shared_directory_request_to_yojson (x : accept_shared_directory_request) =
  assoc_to_yojson [ ("SharedDirectoryId", Some (directory_id_to_yojson x.shared_directory_id)) ]
