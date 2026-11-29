open Types

let zone_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let vpc_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let string_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let rewrite_config_to_query path (x : rewrite_config) =
  List.concat
    [
      string_value_to_query (List.append path [ "Replace" ]) x.replace;
      string_value_to_query (List.append path [ "Regex" ]) x.regex;
    ]

let rewrite_config_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" rewrite_config_to_query path xs

let url_rewrite_config_to_query path (x : url_rewrite_config) =
  List.concat
    [
      (match x.rewrites with
      | None -> []
      | Some v -> rewrite_config_list_to_query (List.append path [ "Rewrites" ]) v);
    ]

let trust_store_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let trust_store_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let revocation_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.long_field path v

let revocation_type_to_query path (x : revocation_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with CRL -> "CRL" | Unknown_value v -> v)

let trust_store_names_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" trust_store_name_to_query path xs

let trust_store_association_status_enum_to_query path (x : trust_store_association_status_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with REMOVED -> "removed" | ACTIVE -> "active" | Unknown_value v -> v)

let trust_store_arns_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" trust_store_arn_to_query path xs

let transform_type_enum_to_query path (x : transform_type_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | URL_REWRITE -> "url-rewrite"
    | HOST_HEADER_REWRITE -> "host-header-rewrite"
    | Unknown_value v -> v)

let target_type_enum_to_query path (x : target_type_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | ALB -> "alb"
    | LAMBDA -> "lambda"
    | IP -> "ip"
    | INSTANCE -> "instance"
    | Unknown_value v -> v)

let target_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let port_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let quic_server_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let target_description_to_query path (x : target_description) =
  List.concat
    [
      (match x.quic_server_id with
      | None -> []
      | Some v -> quic_server_id_to_query (List.append path [ "QuicServerId" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> zone_name_to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.port with None -> [] | Some v -> port_to_query (List.append path [ "Port" ]) v);
      target_id_to_query (List.append path [ "Id" ]) x.id;
    ]

let health_check_port_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let target_group_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let target_group_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let protocol_enum_to_query path (x : protocol_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | TCP_QUIC -> "TCP_QUIC"
    | QUIC -> "QUIC"
    | GENEVE -> "GENEVE"
    | TCP_UDP -> "TCP_UDP"
    | UDP -> "UDP"
    | TLS -> "TLS"
    | TCP -> "TCP"
    | HTTPS -> "HTTPS"
    | HTTP -> "HTTP"
    | Unknown_value v -> v)

let health_check_enabled_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let health_check_interval_seconds_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let health_check_timeout_seconds_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let health_check_threshold_count_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let path_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let http_code_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let grpc_code_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let matcher_to_query path (x : matcher) =
  List.concat
    [
      (match x.grpc_code with
      | None -> []
      | Some v -> grpc_code_to_query (List.append path [ "GrpcCode" ]) v);
      (match x.http_code with
      | None -> []
      | Some v -> http_code_to_query (List.append path [ "HttpCode" ]) v);
    ]

let load_balancer_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let load_balancer_arns_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" load_balancer_arn_to_query path xs

let protocol_version_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let target_group_ip_address_type_enum_to_query path (x : target_group_ip_address_type_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with IPV6 -> "ipv6" | IPV4 -> "ipv4" | Unknown_value v -> v)

let target_control_port_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let target_group_weight_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let target_group_tuple_to_query path (x : target_group_tuple) =
  List.concat
    [
      (match x.weight with
      | None -> []
      | Some v -> target_group_weight_to_query (List.append path [ "Weight" ]) v);
      (match x.target_group_arn with
      | None -> []
      | Some v -> target_group_arn_to_query (List.append path [ "TargetGroupArn" ]) v);
    ]

let target_group_stickiness_enabled_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let target_group_stickiness_duration_seconds_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let target_group_stickiness_config_to_query path (x : target_group_stickiness_config) =
  List.concat
    [
      (match x.duration_seconds with
      | None -> []
      | Some v ->
          target_group_stickiness_duration_seconds_to_query
            (List.append path [ "DurationSeconds" ])
            v);
      (match x.enabled with
      | None -> []
      | Some v -> target_group_stickiness_enabled_to_query (List.append path [ "Enabled" ]) v);
    ]

let target_group_names_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" target_group_name_to_query path xs

let target_group_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" target_group_tuple_to_query path xs

let target_group_attribute_key_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let target_group_attribute_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let target_group_attribute_to_query path (x : target_group_attribute) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> target_group_attribute_value_to_query (List.append path [ "Value" ]) v);
      (match x.key with
      | None -> []
      | Some v -> target_group_attribute_key_to_query (List.append path [ "Key" ]) v);
    ]

let target_group_attributes_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" target_group_attribute_to_query path
    xs

let target_group_arns_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" target_group_arn_to_query path xs

let target_descriptions_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" target_description_to_query path xs

let tag_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let tag_key_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_to_query path (x : tag) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> tag_value_to_query (List.append path [ "Value" ]) v);
      tag_key_to_query (List.append path [ "Key" ]) x.key;
    ]

let tag_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_to_query path xs

let tag_keys_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" tag_key_to_query path xs

let resource_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let subnet_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let subnets_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" subnet_id_to_query path xs

let allocation_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let private_i_pv4_address_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let i_pv6_address_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let source_nat_ipv6_prefix_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let subnet_mapping_to_query path (x : subnet_mapping) =
  List.concat
    [
      (match x.source_nat_ipv6_prefix with
      | None -> []
      | Some v -> source_nat_ipv6_prefix_to_query (List.append path [ "SourceNatIpv6Prefix" ]) v);
      (match x.i_pv6_address with
      | None -> []
      | Some v -> i_pv6_address_to_query (List.append path [ "IPv6Address" ]) v);
      (match x.private_i_pv4_address with
      | None -> []
      | Some v -> private_i_pv4_address_to_query (List.append path [ "PrivateIPv4Address" ]) v);
      (match x.allocation_id with
      | None -> []
      | Some v -> allocation_id_to_query (List.append path [ "AllocationId" ]) v);
      (match x.subnet_id with
      | None -> []
      | Some v -> subnet_id_to_query (List.append path [ "SubnetId" ]) v);
    ]

let subnet_mappings_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" subnet_mapping_to_query path xs

let ssl_policy_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let ssl_policy_names_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" ssl_policy_name_to_query path xs

let list_of_string_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string_value_to_query path xs

let source_ip_condition_config_to_query path (x : source_ip_condition_config) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> list_of_string_to_query (List.append path [ "Values" ]) v);
    ]

let ip_address_type_to_query path (x : ip_address_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | DUALSTACK_WITHOUT_PUBLIC_IPV4 -> "dualstack-without-public-ipv4"
    | DUALSTACK -> "dualstack"
    | IPV4 -> "ipv4"
    | Unknown_value v -> v)

let enable_prefix_for_ipv6_source_nat_enum_to_query path
    (x : enable_prefix_for_ipv6_source_nat_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with OFF -> "off" | ON -> "on" | Unknown_value v -> v)

let set_subnets_input_to_query path (x : set_subnets_input) =
  List.concat
    [
      (match x.enable_prefix_for_ipv6_source_nat with
      | None -> []
      | Some v ->
          enable_prefix_for_ipv6_source_nat_enum_to_query
            (List.append path [ "EnablePrefixForIpv6SourceNat" ])
            v);
      (match x.ip_address_type with
      | None -> []
      | Some v -> ip_address_type_to_query (List.append path [ "IpAddressType" ]) v);
      (match x.subnet_mappings with
      | None -> []
      | Some v -> subnet_mappings_to_query (List.append path [ "SubnetMappings" ]) v);
      (match x.subnets with
      | None -> []
      | Some v -> subnets_to_query (List.append path [ "Subnets" ]) v);
      load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) x.load_balancer_arn;
    ]

let security_group_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let security_groups_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" security_group_id_to_query path xs

let enforce_security_group_inbound_rules_on_private_link_traffic_enum_to_query path
    (x : enforce_security_group_inbound_rules_on_private_link_traffic_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with Off -> "off" | On -> "on" | Unknown_value v -> v)

let set_security_groups_input_to_query path (x : set_security_groups_input) =
  List.concat
    [
      (match x.enforce_security_group_inbound_rules_on_private_link_traffic with
      | None -> []
      | Some v ->
          enforce_security_group_inbound_rules_on_private_link_traffic_enum_to_query
            (List.append path [ "EnforceSecurityGroupInboundRulesOnPrivateLinkTraffic" ])
            v);
      security_groups_to_query (List.append path [ "SecurityGroups" ]) x.security_groups;
      load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) x.load_balancer_arn;
    ]

let rule_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let condition_field_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let host_header_condition_config_to_query path (x : host_header_condition_config) =
  List.concat
    [
      (match x.regex_values with
      | None -> []
      | Some v -> list_of_string_to_query (List.append path [ "RegexValues" ]) v);
      (match x.values with
      | None -> []
      | Some v -> list_of_string_to_query (List.append path [ "Values" ]) v);
    ]

let path_pattern_condition_config_to_query path (x : path_pattern_condition_config) =
  List.concat
    [
      (match x.regex_values with
      | None -> []
      | Some v -> list_of_string_to_query (List.append path [ "RegexValues" ]) v);
      (match x.values with
      | None -> []
      | Some v -> list_of_string_to_query (List.append path [ "Values" ]) v);
    ]

let http_header_condition_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let http_header_condition_config_to_query path (x : http_header_condition_config) =
  List.concat
    [
      (match x.regex_values with
      | None -> []
      | Some v -> list_of_string_to_query (List.append path [ "RegexValues" ]) v);
      (match x.values with
      | None -> []
      | Some v -> list_of_string_to_query (List.append path [ "Values" ]) v);
      (match x.http_header_name with
      | None -> []
      | Some v -> http_header_condition_name_to_query (List.append path [ "HttpHeaderName" ]) v);
    ]

let query_string_key_value_pair_to_query path (x : query_string_key_value_pair) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string_value_to_query (List.append path [ "Value" ]) v);
      (match x.key with
      | None -> []
      | Some v -> string_value_to_query (List.append path [ "Key" ]) v);
    ]

let query_string_key_value_pair_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" query_string_key_value_pair_to_query
    path xs

let query_string_condition_config_to_query path (x : query_string_condition_config) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> query_string_key_value_pair_list_to_query (List.append path [ "Values" ]) v);
    ]

let http_request_method_condition_config_to_query path (x : http_request_method_condition_config) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> list_of_string_to_query (List.append path [ "Values" ]) v);
    ]

let rule_condition_to_query path (x : rule_condition) =
  List.concat
    [
      (match x.regex_values with
      | None -> []
      | Some v -> list_of_string_to_query (List.append path [ "RegexValues" ]) v);
      (match x.source_ip_config with
      | None -> []
      | Some v -> source_ip_condition_config_to_query (List.append path [ "SourceIpConfig" ]) v);
      (match x.http_request_method_config with
      | None -> []
      | Some v ->
          http_request_method_condition_config_to_query
            (List.append path [ "HttpRequestMethodConfig" ])
            v);
      (match x.query_string_config with
      | None -> []
      | Some v ->
          query_string_condition_config_to_query (List.append path [ "QueryStringConfig" ]) v);
      (match x.http_header_config with
      | None -> []
      | Some v -> http_header_condition_config_to_query (List.append path [ "HttpHeaderConfig" ]) v);
      (match x.path_pattern_config with
      | None -> []
      | Some v ->
          path_pattern_condition_config_to_query (List.append path [ "PathPatternConfig" ]) v);
      (match x.host_header_config with
      | None -> []
      | Some v -> host_header_condition_config_to_query (List.append path [ "HostHeaderConfig" ]) v);
      (match x.values with
      | None -> []
      | Some v -> list_of_string_to_query (List.append path [ "Values" ]) v);
      (match x.field with
      | None -> []
      | Some v -> condition_field_name_to_query (List.append path [ "Field" ]) v);
    ]

let rule_condition_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" rule_condition_to_query path xs

let action_type_enum_to_query path (x : action_type_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | JWT_VALIDATION -> "jwt-validation"
    | FIXED_RESPONSE -> "fixed-response"
    | REDIRECT -> "redirect"
    | AUTHENTICATE_COGNITO -> "authenticate-cognito"
    | AUTHENTICATE_OIDC -> "authenticate-oidc"
    | FORWARD -> "forward"
    | Unknown_value v -> v)

let authenticate_oidc_action_issuer_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_oidc_action_authorization_endpoint_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_oidc_action_token_endpoint_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_oidc_action_user_info_endpoint_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_oidc_action_client_id_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_oidc_action_client_secret_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_oidc_action_session_cookie_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_oidc_action_scope_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_oidc_action_session_timeout_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.long_field path v

let authenticate_oidc_action_authentication_request_param_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_oidc_action_authentication_request_param_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_oidc_action_authentication_request_extra_params_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value"
    authenticate_oidc_action_authentication_request_param_name_to_query
    authenticate_oidc_action_authentication_request_param_value_to_query path pairs

let authenticate_oidc_action_conditional_behavior_enum_to_query path
    (x : authenticate_oidc_action_conditional_behavior_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | AUTHENTICATE -> "authenticate"
    | ALLOW -> "allow"
    | DENY -> "deny"
    | Unknown_value v -> v)

let authenticate_oidc_action_use_existing_client_secret_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let authenticate_oidc_action_config_to_query path (x : authenticate_oidc_action_config) =
  List.concat
    [
      (match x.use_existing_client_secret with
      | None -> []
      | Some v ->
          authenticate_oidc_action_use_existing_client_secret_to_query
            (List.append path [ "UseExistingClientSecret" ])
            v);
      (match x.on_unauthenticated_request with
      | None -> []
      | Some v ->
          authenticate_oidc_action_conditional_behavior_enum_to_query
            (List.append path [ "OnUnauthenticatedRequest" ])
            v);
      (match x.authentication_request_extra_params with
      | None -> []
      | Some v ->
          authenticate_oidc_action_authentication_request_extra_params_to_query
            (List.append path [ "AuthenticationRequestExtraParams" ])
            v);
      (match x.session_timeout with
      | None -> []
      | Some v ->
          authenticate_oidc_action_session_timeout_to_query
            (List.append path [ "SessionTimeout" ])
            v);
      (match x.scope with
      | None -> []
      | Some v -> authenticate_oidc_action_scope_to_query (List.append path [ "Scope" ]) v);
      (match x.session_cookie_name with
      | None -> []
      | Some v ->
          authenticate_oidc_action_session_cookie_name_to_query
            (List.append path [ "SessionCookieName" ])
            v);
      (match x.client_secret with
      | None -> []
      | Some v ->
          authenticate_oidc_action_client_secret_to_query (List.append path [ "ClientSecret" ]) v);
      authenticate_oidc_action_client_id_to_query (List.append path [ "ClientId" ]) x.client_id;
      authenticate_oidc_action_user_info_endpoint_to_query
        (List.append path [ "UserInfoEndpoint" ])
        x.user_info_endpoint;
      authenticate_oidc_action_token_endpoint_to_query
        (List.append path [ "TokenEndpoint" ])
        x.token_endpoint;
      authenticate_oidc_action_authorization_endpoint_to_query
        (List.append path [ "AuthorizationEndpoint" ])
        x.authorization_endpoint;
      authenticate_oidc_action_issuer_to_query (List.append path [ "Issuer" ]) x.issuer;
    ]

let authenticate_cognito_action_user_pool_arn_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_cognito_action_user_pool_client_id_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_cognito_action_user_pool_domain_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_cognito_action_session_cookie_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_cognito_action_scope_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_cognito_action_session_timeout_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.long_field path v

let authenticate_cognito_action_authentication_request_param_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_cognito_action_authentication_request_param_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authenticate_cognito_action_authentication_request_extra_params_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value"
    authenticate_cognito_action_authentication_request_param_name_to_query
    authenticate_cognito_action_authentication_request_param_value_to_query path pairs

let authenticate_cognito_action_conditional_behavior_enum_to_query path
    (x : authenticate_cognito_action_conditional_behavior_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | AUTHENTICATE -> "authenticate"
    | ALLOW -> "allow"
    | DENY -> "deny"
    | Unknown_value v -> v)

let authenticate_cognito_action_config_to_query path (x : authenticate_cognito_action_config) =
  List.concat
    [
      (match x.on_unauthenticated_request with
      | None -> []
      | Some v ->
          authenticate_cognito_action_conditional_behavior_enum_to_query
            (List.append path [ "OnUnauthenticatedRequest" ])
            v);
      (match x.authentication_request_extra_params with
      | None -> []
      | Some v ->
          authenticate_cognito_action_authentication_request_extra_params_to_query
            (List.append path [ "AuthenticationRequestExtraParams" ])
            v);
      (match x.session_timeout with
      | None -> []
      | Some v ->
          authenticate_cognito_action_session_timeout_to_query
            (List.append path [ "SessionTimeout" ])
            v);
      (match x.scope with
      | None -> []
      | Some v -> authenticate_cognito_action_scope_to_query (List.append path [ "Scope" ]) v);
      (match x.session_cookie_name with
      | None -> []
      | Some v ->
          authenticate_cognito_action_session_cookie_name_to_query
            (List.append path [ "SessionCookieName" ])
            v);
      authenticate_cognito_action_user_pool_domain_to_query
        (List.append path [ "UserPoolDomain" ])
        x.user_pool_domain;
      authenticate_cognito_action_user_pool_client_id_to_query
        (List.append path [ "UserPoolClientId" ])
        x.user_pool_client_id;
      authenticate_cognito_action_user_pool_arn_to_query
        (List.append path [ "UserPoolArn" ])
        x.user_pool_arn;
    ]

let action_order_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let redirect_action_protocol_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let redirect_action_port_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let redirect_action_host_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let redirect_action_path_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let redirect_action_query_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let redirect_action_status_code_enum_to_query path (x : redirect_action_status_code_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with HTTP_302 -> "HTTP_302" | HTTP_301 -> "HTTP_301" | Unknown_value v -> v)

let redirect_action_config_to_query path (x : redirect_action_config) =
  List.concat
    [
      redirect_action_status_code_enum_to_query (List.append path [ "StatusCode" ]) x.status_code;
      (match x.query with
      | None -> []
      | Some v -> redirect_action_query_to_query (List.append path [ "Query" ]) v);
      (match x.path with
      | None -> []
      | Some v -> redirect_action_path_to_query (List.append path [ "Path" ]) v);
      (match x.host with
      | None -> []
      | Some v -> redirect_action_host_to_query (List.append path [ "Host" ]) v);
      (match x.port with
      | None -> []
      | Some v -> redirect_action_port_to_query (List.append path [ "Port" ]) v);
      (match x.protocol with
      | None -> []
      | Some v -> redirect_action_protocol_to_query (List.append path [ "Protocol" ]) v);
    ]

let fixed_response_action_message_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let fixed_response_action_status_code_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let fixed_response_action_content_type_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let fixed_response_action_config_to_query path (x : fixed_response_action_config) =
  List.concat
    [
      (match x.content_type with
      | None -> []
      | Some v -> fixed_response_action_content_type_to_query (List.append path [ "ContentType" ]) v);
      fixed_response_action_status_code_to_query (List.append path [ "StatusCode" ]) x.status_code;
      (match x.message_body with
      | None -> []
      | Some v -> fixed_response_action_message_to_query (List.append path [ "MessageBody" ]) v);
    ]

let forward_action_config_to_query path (x : forward_action_config) =
  List.concat
    [
      (match x.target_group_stickiness_config with
      | None -> []
      | Some v ->
          target_group_stickiness_config_to_query
            (List.append path [ "TargetGroupStickinessConfig" ])
            v);
      (match x.target_groups with
      | None -> []
      | Some v -> target_group_list_to_query (List.append path [ "TargetGroups" ]) v);
    ]

let jwt_validation_action_jwks_endpoint_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let jwt_validation_action_issuer_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let jwt_validation_action_additional_claim_format_enum_to_query path
    (x : jwt_validation_action_additional_claim_format_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | SPACE_SEPARATED_VALUES -> "space-separated-values"
    | STRING_ARRAY -> "string-array"
    | SINGLE_STRING -> "single-string"
    | Unknown_value v -> v)

let jwt_validation_action_additional_claim_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let jwt_validation_action_additional_claim_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let jwt_validation_action_additional_claim_values_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    jwt_validation_action_additional_claim_value_to_query path xs

let jwt_validation_action_additional_claim_to_query path
    (x : jwt_validation_action_additional_claim) =
  List.concat
    [
      jwt_validation_action_additional_claim_values_to_query (List.append path [ "Values" ])
        x.values;
      jwt_validation_action_additional_claim_name_to_query (List.append path [ "Name" ]) x.name;
      jwt_validation_action_additional_claim_format_enum_to_query (List.append path [ "Format" ])
        x.format;
    ]

let jwt_validation_action_additional_claims_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    jwt_validation_action_additional_claim_to_query path xs

let jwt_validation_action_config_to_query path (x : jwt_validation_action_config) =
  List.concat
    [
      (match x.additional_claims with
      | None -> []
      | Some v ->
          jwt_validation_action_additional_claims_to_query
            (List.append path [ "AdditionalClaims" ])
            v);
      jwt_validation_action_issuer_to_query (List.append path [ "Issuer" ]) x.issuer;
      jwt_validation_action_jwks_endpoint_to_query
        (List.append path [ "JwksEndpoint" ])
        x.jwks_endpoint;
    ]

let action_to_query path (x : action) =
  List.concat
    [
      (match x.jwt_validation_config with
      | None -> []
      | Some v ->
          jwt_validation_action_config_to_query (List.append path [ "JwtValidationConfig" ]) v);
      (match x.forward_config with
      | None -> []
      | Some v -> forward_action_config_to_query (List.append path [ "ForwardConfig" ]) v);
      (match x.fixed_response_config with
      | None -> []
      | Some v ->
          fixed_response_action_config_to_query (List.append path [ "FixedResponseConfig" ]) v);
      (match x.redirect_config with
      | None -> []
      | Some v -> redirect_action_config_to_query (List.append path [ "RedirectConfig" ]) v);
      (match x.order with
      | None -> []
      | Some v -> action_order_to_query (List.append path [ "Order" ]) v);
      (match x.authenticate_cognito_config with
      | None -> []
      | Some v ->
          authenticate_cognito_action_config_to_query
            (List.append path [ "AuthenticateCognitoConfig" ])
            v);
      (match x.authenticate_oidc_config with
      | None -> []
      | Some v ->
          authenticate_oidc_action_config_to_query (List.append path [ "AuthenticateOidcConfig" ]) v);
      (match x.target_group_arn with
      | None -> []
      | Some v -> target_group_arn_to_query (List.append path [ "TargetGroupArn" ]) v);
      action_type_enum_to_query (List.append path [ "Type" ]) x.type_;
    ]

let actions_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" action_to_query path xs

let host_header_rewrite_config_to_query path (x : host_header_rewrite_config) =
  List.concat
    [
      (match x.rewrites with
      | None -> []
      | Some v -> rewrite_config_list_to_query (List.append path [ "Rewrites" ]) v);
    ]

let rule_transform_to_query path (x : rule_transform) =
  List.concat
    [
      (match x.url_rewrite_config with
      | None -> []
      | Some v -> url_rewrite_config_to_query (List.append path [ "UrlRewriteConfig" ]) v);
      (match x.host_header_rewrite_config with
      | None -> []
      | Some v ->
          host_header_rewrite_config_to_query (List.append path [ "HostHeaderRewriteConfig" ]) v);
      transform_type_enum_to_query (List.append path [ "Type" ]) x.type_;
    ]

let rule_transform_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" rule_transform_to_query path xs

let rule_priority_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let rule_priority_pair_to_query path (x : rule_priority_pair) =
  List.concat
    [
      (match x.priority with
      | None -> []
      | Some v -> rule_priority_to_query (List.append path [ "Priority" ]) v);
      (match x.rule_arn with
      | None -> []
      | Some v -> rule_arn_to_query (List.append path [ "RuleArn" ]) v);
    ]

let rule_priority_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" rule_priority_pair_to_query path xs

let set_rule_priorities_input_to_query path (x : set_rule_priorities_input) =
  List.concat
    [ rule_priority_list_to_query (List.append path [ "RulePriorities" ]) x.rule_priorities ]

let set_ip_address_type_input_to_query path (x : set_ip_address_type_input) =
  List.concat
    [
      ip_address_type_to_query (List.append path [ "IpAddressType" ]) x.ip_address_type;
      load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) x.load_balancer_arn;
    ]

let s3_object_version_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let s3_key_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let s3_bucket_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let rule_arns_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" rule_arn_to_query path xs

let revocation_ids_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" revocation_id_to_query path xs

let revocation_content_to_query path (x : revocation_content) =
  List.concat
    [
      (match x.revocation_type with
      | None -> []
      | Some v -> revocation_type_to_query (List.append path [ "RevocationType" ]) v);
      (match x.s3_object_version with
      | None -> []
      | Some v -> s3_object_version_to_query (List.append path [ "S3ObjectVersion" ]) v);
      (match x.s3_key with
      | None -> []
      | Some v -> s3_key_to_query (List.append path [ "S3Key" ]) v);
      (match x.s3_bucket with
      | None -> []
      | Some v -> s3_bucket_to_query (List.append path [ "S3Bucket" ]) v);
    ]

let revocation_contents_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" revocation_content_to_query path xs

let resource_arns_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" resource_arn_to_query path xs

let reset_transforms_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let reset_capacity_reservation_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let remove_trust_store_revocations_input_to_query path (x : remove_trust_store_revocations_input) =
  List.concat
    [
      revocation_ids_to_query (List.append path [ "RevocationIds" ]) x.revocation_ids;
      trust_store_arn_to_query (List.append path [ "TrustStoreArn" ]) x.trust_store_arn;
    ]

let remove_tags_input_to_query path (x : remove_tags_input) =
  List.concat
    [
      tag_keys_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      resource_arns_to_query (List.append path [ "ResourceArns" ]) x.resource_arns;
    ]

let listener_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let certificate_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let default_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let certificate_to_query path (x : certificate) =
  List.concat
    [
      (match x.is_default with
      | None -> []
      | Some v -> default_to_query (List.append path [ "IsDefault" ]) v);
      (match x.certificate_arn with
      | None -> []
      | Some v -> certificate_arn_to_query (List.append path [ "CertificateArn" ]) v);
    ]

let certificate_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" certificate_to_query path xs

let remove_listener_certificates_input_to_query path (x : remove_listener_certificates_input) =
  List.concat
    [
      certificate_list_to_query (List.append path [ "Certificates" ]) x.certificates;
      listener_arn_to_query (List.append path [ "ListenerArn" ]) x.listener_arn;
    ]

let remove_ipam_pool_enum_to_query path (x : remove_ipam_pool_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with Ipv4 -> "ipv4" | Unknown_value v -> v)

let remove_ipam_pools_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" remove_ipam_pool_enum_to_query path
    xs

let register_targets_input_to_query path (x : register_targets_input) =
  List.concat
    [
      target_descriptions_to_query (List.append path [ "Targets" ]) x.targets;
      target_group_arn_to_query (List.append path [ "TargetGroupArn" ]) x.target_group_arn;
    ]

let page_size_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let mode_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let ignore_client_certificate_expiry_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let advertise_trust_store_ca_names_enum_to_query path (x : advertise_trust_store_ca_names_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with Off -> "off" | On -> "on" | Unknown_value v -> v)

let mutual_authentication_attributes_to_query path (x : mutual_authentication_attributes) =
  List.concat
    [
      (match x.advertise_trust_store_ca_names with
      | None -> []
      | Some v ->
          advertise_trust_store_ca_names_enum_to_query
            (List.append path [ "AdvertiseTrustStoreCaNames" ])
            v);
      (match x.trust_store_association_status with
      | None -> []
      | Some v ->
          trust_store_association_status_enum_to_query
            (List.append path [ "TrustStoreAssociationStatus" ])
            v);
      (match x.ignore_client_certificate_expiry with
      | None -> []
      | Some v ->
          ignore_client_certificate_expiry_to_query
            (List.append path [ "IgnoreClientCertificateExpiry" ])
            v);
      (match x.trust_store_arn with
      | None -> []
      | Some v -> trust_store_arn_to_query (List.append path [ "TrustStoreArn" ]) v);
      (match x.mode with None -> [] | Some v -> mode_to_query (List.append path [ "Mode" ]) v);
    ]

let modify_trust_store_input_to_query path (x : modify_trust_store_input) =
  List.concat
    [
      (match x.ca_certificates_bundle_s3_object_version with
      | None -> []
      | Some v ->
          s3_object_version_to_query (List.append path [ "CaCertificatesBundleS3ObjectVersion" ]) v);
      s3_key_to_query
        (List.append path [ "CaCertificatesBundleS3Key" ])
        x.ca_certificates_bundle_s3_key;
      s3_bucket_to_query
        (List.append path [ "CaCertificatesBundleS3Bucket" ])
        x.ca_certificates_bundle_s3_bucket;
      trust_store_arn_to_query (List.append path [ "TrustStoreArn" ]) x.trust_store_arn;
    ]

let modify_target_group_input_to_query path (x : modify_target_group_input) =
  List.concat
    [
      (match x.matcher with
      | None -> []
      | Some v -> matcher_to_query (List.append path [ "Matcher" ]) v);
      (match x.unhealthy_threshold_count with
      | None -> []
      | Some v ->
          health_check_threshold_count_to_query (List.append path [ "UnhealthyThresholdCount" ]) v);
      (match x.healthy_threshold_count with
      | None -> []
      | Some v ->
          health_check_threshold_count_to_query (List.append path [ "HealthyThresholdCount" ]) v);
      (match x.health_check_timeout_seconds with
      | None -> []
      | Some v ->
          health_check_timeout_seconds_to_query (List.append path [ "HealthCheckTimeoutSeconds" ]) v);
      (match x.health_check_interval_seconds with
      | None -> []
      | Some v ->
          health_check_interval_seconds_to_query
            (List.append path [ "HealthCheckIntervalSeconds" ])
            v);
      (match x.health_check_enabled with
      | None -> []
      | Some v -> health_check_enabled_to_query (List.append path [ "HealthCheckEnabled" ]) v);
      (match x.health_check_path with
      | None -> []
      | Some v -> path_to_query (List.append path [ "HealthCheckPath" ]) v);
      (match x.health_check_port with
      | None -> []
      | Some v -> health_check_port_to_query (List.append path [ "HealthCheckPort" ]) v);
      (match x.health_check_protocol with
      | None -> []
      | Some v -> protocol_enum_to_query (List.append path [ "HealthCheckProtocol" ]) v);
      target_group_arn_to_query (List.append path [ "TargetGroupArn" ]) x.target_group_arn;
    ]

let modify_target_group_attributes_input_to_query path (x : modify_target_group_attributes_input) =
  List.concat
    [
      target_group_attributes_to_query (List.append path [ "Attributes" ]) x.attributes;
      target_group_arn_to_query (List.append path [ "TargetGroupArn" ]) x.target_group_arn;
    ]

let modify_rule_input_to_query path (x : modify_rule_input) =
  List.concat
    [
      (match x.reset_transforms with
      | None -> []
      | Some v -> reset_transforms_to_query (List.append path [ "ResetTransforms" ]) v);
      (match x.transforms with
      | None -> []
      | Some v -> rule_transform_list_to_query (List.append path [ "Transforms" ]) v);
      (match x.actions with
      | None -> []
      | Some v -> actions_to_query (List.append path [ "Actions" ]) v);
      (match x.conditions with
      | None -> []
      | Some v -> rule_condition_list_to_query (List.append path [ "Conditions" ]) v);
      rule_arn_to_query (List.append path [ "RuleArn" ]) x.rule_arn;
    ]

let load_balancer_attribute_key_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let load_balancer_attribute_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let load_balancer_attribute_to_query path (x : load_balancer_attribute) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> load_balancer_attribute_value_to_query (List.append path [ "Value" ]) v);
      (match x.key with
      | None -> []
      | Some v -> load_balancer_attribute_key_to_query (List.append path [ "Key" ]) v);
    ]

let load_balancer_attributes_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" load_balancer_attribute_to_query
    path xs

let modify_load_balancer_attributes_input_to_query path (x : modify_load_balancer_attributes_input)
    =
  List.concat
    [
      load_balancer_attributes_to_query (List.append path [ "Attributes" ]) x.attributes;
      load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) x.load_balancer_arn;
    ]

let alpn_policy_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let alpn_policy_name_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" alpn_policy_value_to_query path xs

let modify_listener_input_to_query path (x : modify_listener_input) =
  List.concat
    [
      (match x.mutual_authentication with
      | None -> []
      | Some v ->
          mutual_authentication_attributes_to_query (List.append path [ "MutualAuthentication" ]) v);
      (match x.alpn_policy with
      | None -> []
      | Some v -> alpn_policy_name_to_query (List.append path [ "AlpnPolicy" ]) v);
      (match x.default_actions with
      | None -> []
      | Some v -> actions_to_query (List.append path [ "DefaultActions" ]) v);
      (match x.certificates with
      | None -> []
      | Some v -> certificate_list_to_query (List.append path [ "Certificates" ]) v);
      (match x.ssl_policy with
      | None -> []
      | Some v -> ssl_policy_name_to_query (List.append path [ "SslPolicy" ]) v);
      (match x.protocol with
      | None -> []
      | Some v -> protocol_enum_to_query (List.append path [ "Protocol" ]) v);
      (match x.port with None -> [] | Some v -> port_to_query (List.append path [ "Port" ]) v);
      listener_arn_to_query (List.append path [ "ListenerArn" ]) x.listener_arn;
    ]

let listener_attribute_key_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let listener_attribute_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let listener_attribute_to_query path (x : listener_attribute) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> listener_attribute_value_to_query (List.append path [ "Value" ]) v);
      (match x.key with
      | None -> []
      | Some v -> listener_attribute_key_to_query (List.append path [ "Key" ]) v);
    ]

let listener_attributes_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" listener_attribute_to_query path xs

let modify_listener_attributes_input_to_query path (x : modify_listener_attributes_input) =
  List.concat
    [
      listener_attributes_to_query (List.append path [ "Attributes" ]) x.attributes;
      listener_arn_to_query (List.append path [ "ListenerArn" ]) x.listener_arn;
    ]

let ipam_pool_id_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let ipam_pools_to_query path (x : ipam_pools) =
  List.concat
    [
      (match x.ipv4_ipam_pool_id with
      | None -> []
      | Some v -> ipam_pool_id_to_query (List.append path [ "Ipv4IpamPoolId" ]) v);
    ]

let modify_ip_pools_input_to_query path (x : modify_ip_pools_input) =
  List.concat
    [
      (match x.remove_ipam_pools with
      | None -> []
      | Some v -> remove_ipam_pools_to_query (List.append path [ "RemoveIpamPools" ]) v);
      (match x.ipam_pools with
      | None -> []
      | Some v -> ipam_pools_to_query (List.append path [ "IpamPools" ]) v);
      load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) x.load_balancer_arn;
    ]

let capacity_units_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let minimum_load_balancer_capacity_to_query path (x : minimum_load_balancer_capacity) =
  List.concat
    [
      (match x.capacity_units with
      | None -> []
      | Some v -> capacity_units_to_query (List.append path [ "CapacityUnits" ]) v);
    ]

let modify_capacity_reservation_input_to_query path (x : modify_capacity_reservation_input) =
  List.concat
    [
      (match x.reset_capacity_reservation with
      | None -> []
      | Some v ->
          reset_capacity_reservation_to_query (List.append path [ "ResetCapacityReservation" ]) v);
      (match x.minimum_load_balancer_capacity with
      | None -> []
      | Some v ->
          minimum_load_balancer_capacity_to_query
            (List.append path [ "MinimumLoadBalancerCapacity" ])
            v);
      load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) x.load_balancer_arn;
    ]

let marker_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let load_balancer_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let load_balancer_scheme_enum_to_query path (x : load_balancer_scheme_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | INTERNAL -> "internal"
    | INTERNET_FACING -> "internet-facing"
    | Unknown_value v -> v)

let load_balancer_type_enum_to_query path (x : load_balancer_type_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | GATEWAY -> "gateway"
    | NETWORK -> "network"
    | APPLICATION -> "application"
    | Unknown_value v -> v)

let customer_owned_ipv4_pool_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let load_balancer_names_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" load_balancer_name_to_query path xs

let listener_arns_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" listener_arn_to_query path xs

let describe_target_health_input_include_enum_to_query path
    (x : describe_target_health_input_include_enum) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with ALL -> "All" | ANOMALY -> "AnomalyDetection" | Unknown_value v -> v)

let list_of_describe_target_health_include_options_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    describe_target_health_input_include_enum_to_query path xs

let get_trust_store_revocation_content_input_to_query path
    (x : get_trust_store_revocation_content_input) =
  List.concat
    [
      revocation_id_to_query (List.append path [ "RevocationId" ]) x.revocation_id;
      trust_store_arn_to_query (List.append path [ "TrustStoreArn" ]) x.trust_store_arn;
    ]

let get_trust_store_ca_certificates_bundle_input_to_query path
    (x : get_trust_store_ca_certificates_bundle_input) =
  List.concat [ trust_store_arn_to_query (List.append path [ "TrustStoreArn" ]) x.trust_store_arn ]

let get_resource_policy_input_to_query path (x : get_resource_policy_input) =
  List.concat [ resource_arn_to_query (List.append path [ "ResourceArn" ]) x.resource_arn ]

let describe_trust_stores_input_to_query path (x : describe_trust_stores_input) =
  List.concat
    [
      (match x.page_size with
      | None -> []
      | Some v -> page_size_to_query (List.append path [ "PageSize" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      (match x.names with
      | None -> []
      | Some v -> trust_store_names_to_query (List.append path [ "Names" ]) v);
      (match x.trust_store_arns with
      | None -> []
      | Some v -> trust_store_arns_to_query (List.append path [ "TrustStoreArns" ]) v);
    ]

let describe_trust_store_revocations_input_to_query path
    (x : describe_trust_store_revocations_input) =
  List.concat
    [
      (match x.page_size with
      | None -> []
      | Some v -> page_size_to_query (List.append path [ "PageSize" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      (match x.revocation_ids with
      | None -> []
      | Some v -> revocation_ids_to_query (List.append path [ "RevocationIds" ]) v);
      trust_store_arn_to_query (List.append path [ "TrustStoreArn" ]) x.trust_store_arn;
    ]

let describe_trust_store_associations_input_to_query path
    (x : describe_trust_store_associations_input) =
  List.concat
    [
      (match x.page_size with
      | None -> []
      | Some v -> page_size_to_query (List.append path [ "PageSize" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      trust_store_arn_to_query (List.append path [ "TrustStoreArn" ]) x.trust_store_arn;
    ]

let describe_target_health_input_to_query path (x : describe_target_health_input) =
  List.concat
    [
      (match x.include_ with
      | None -> []
      | Some v ->
          list_of_describe_target_health_include_options_to_query (List.append path [ "Include" ]) v);
      (match x.targets with
      | None -> []
      | Some v -> target_descriptions_to_query (List.append path [ "Targets" ]) v);
      target_group_arn_to_query (List.append path [ "TargetGroupArn" ]) x.target_group_arn;
    ]

let describe_target_groups_input_to_query path (x : describe_target_groups_input) =
  List.concat
    [
      (match x.page_size with
      | None -> []
      | Some v -> page_size_to_query (List.append path [ "PageSize" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      (match x.names with
      | None -> []
      | Some v -> target_group_names_to_query (List.append path [ "Names" ]) v);
      (match x.target_group_arns with
      | None -> []
      | Some v -> target_group_arns_to_query (List.append path [ "TargetGroupArns" ]) v);
      (match x.load_balancer_arn with
      | None -> []
      | Some v -> load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) v);
    ]

let describe_target_group_attributes_input_to_query path
    (x : describe_target_group_attributes_input) =
  List.concat
    [ target_group_arn_to_query (List.append path [ "TargetGroupArn" ]) x.target_group_arn ]

let describe_tags_input_to_query path (x : describe_tags_input) =
  List.concat [ resource_arns_to_query (List.append path [ "ResourceArns" ]) x.resource_arns ]

let describe_ssl_policies_input_to_query path (x : describe_ssl_policies_input) =
  List.concat
    [
      (match x.load_balancer_type with
      | None -> []
      | Some v -> load_balancer_type_enum_to_query (List.append path [ "LoadBalancerType" ]) v);
      (match x.page_size with
      | None -> []
      | Some v -> page_size_to_query (List.append path [ "PageSize" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      (match x.names with
      | None -> []
      | Some v -> ssl_policy_names_to_query (List.append path [ "Names" ]) v);
    ]

let describe_rules_input_to_query path (x : describe_rules_input) =
  List.concat
    [
      (match x.page_size with
      | None -> []
      | Some v -> page_size_to_query (List.append path [ "PageSize" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      (match x.rule_arns with
      | None -> []
      | Some v -> rule_arns_to_query (List.append path [ "RuleArns" ]) v);
      (match x.listener_arn with
      | None -> []
      | Some v -> listener_arn_to_query (List.append path [ "ListenerArn" ]) v);
    ]

let describe_load_balancers_input_to_query path (x : describe_load_balancers_input) =
  List.concat
    [
      (match x.page_size with
      | None -> []
      | Some v -> page_size_to_query (List.append path [ "PageSize" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      (match x.names with
      | None -> []
      | Some v -> load_balancer_names_to_query (List.append path [ "Names" ]) v);
      (match x.load_balancer_arns with
      | None -> []
      | Some v -> load_balancer_arns_to_query (List.append path [ "LoadBalancerArns" ]) v);
    ]

let describe_load_balancer_attributes_input_to_query path
    (x : describe_load_balancer_attributes_input) =
  List.concat
    [ load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) x.load_balancer_arn ]

let describe_listeners_input_to_query path (x : describe_listeners_input) =
  List.concat
    [
      (match x.page_size with
      | None -> []
      | Some v -> page_size_to_query (List.append path [ "PageSize" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      (match x.listener_arns with
      | None -> []
      | Some v -> listener_arns_to_query (List.append path [ "ListenerArns" ]) v);
      (match x.load_balancer_arn with
      | None -> []
      | Some v -> load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) v);
    ]

let describe_listener_certificates_input_to_query path (x : describe_listener_certificates_input) =
  List.concat
    [
      (match x.page_size with
      | None -> []
      | Some v -> page_size_to_query (List.append path [ "PageSize" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      listener_arn_to_query (List.append path [ "ListenerArn" ]) x.listener_arn;
    ]

let describe_listener_attributes_input_to_query path (x : describe_listener_attributes_input) =
  List.concat [ listener_arn_to_query (List.append path [ "ListenerArn" ]) x.listener_arn ]

let describe_capacity_reservation_input_to_query path (x : describe_capacity_reservation_input) =
  List.concat
    [ load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) x.load_balancer_arn ]

let describe_account_limits_input_to_query path (x : describe_account_limits_input) =
  List.concat
    [
      (match x.page_size with
      | None -> []
      | Some v -> page_size_to_query (List.append path [ "PageSize" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
    ]

let deregister_targets_input_to_query path (x : deregister_targets_input) =
  List.concat
    [
      target_descriptions_to_query (List.append path [ "Targets" ]) x.targets;
      target_group_arn_to_query (List.append path [ "TargetGroupArn" ]) x.target_group_arn;
    ]

let delete_trust_store_input_to_query path (x : delete_trust_store_input) =
  List.concat [ trust_store_arn_to_query (List.append path [ "TrustStoreArn" ]) x.trust_store_arn ]

let delete_target_group_input_to_query path (x : delete_target_group_input) =
  List.concat
    [ target_group_arn_to_query (List.append path [ "TargetGroupArn" ]) x.target_group_arn ]

let delete_shared_trust_store_association_input_to_query path
    (x : delete_shared_trust_store_association_input) =
  List.concat
    [
      resource_arn_to_query (List.append path [ "ResourceArn" ]) x.resource_arn;
      trust_store_arn_to_query (List.append path [ "TrustStoreArn" ]) x.trust_store_arn;
    ]

let delete_rule_input_to_query path (x : delete_rule_input) =
  List.concat [ rule_arn_to_query (List.append path [ "RuleArn" ]) x.rule_arn ]

let delete_load_balancer_input_to_query path (x : delete_load_balancer_input) =
  List.concat
    [ load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) x.load_balancer_arn ]

let delete_listener_input_to_query path (x : delete_listener_input) =
  List.concat [ listener_arn_to_query (List.append path [ "ListenerArn" ]) x.listener_arn ]

let create_trust_store_input_to_query path (x : create_trust_store_input) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.ca_certificates_bundle_s3_object_version with
      | None -> []
      | Some v ->
          s3_object_version_to_query (List.append path [ "CaCertificatesBundleS3ObjectVersion" ]) v);
      s3_key_to_query
        (List.append path [ "CaCertificatesBundleS3Key" ])
        x.ca_certificates_bundle_s3_key;
      s3_bucket_to_query
        (List.append path [ "CaCertificatesBundleS3Bucket" ])
        x.ca_certificates_bundle_s3_bucket;
      trust_store_name_to_query (List.append path [ "Name" ]) x.name;
    ]

let create_target_group_input_to_query path (x : create_target_group_input) =
  List.concat
    [
      (match x.target_control_port with
      | None -> []
      | Some v -> target_control_port_to_query (List.append path [ "TargetControlPort" ]) v);
      (match x.ip_address_type with
      | None -> []
      | Some v ->
          target_group_ip_address_type_enum_to_query (List.append path [ "IpAddressType" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.target_type with
      | None -> []
      | Some v -> target_type_enum_to_query (List.append path [ "TargetType" ]) v);
      (match x.matcher with
      | None -> []
      | Some v -> matcher_to_query (List.append path [ "Matcher" ]) v);
      (match x.unhealthy_threshold_count with
      | None -> []
      | Some v ->
          health_check_threshold_count_to_query (List.append path [ "UnhealthyThresholdCount" ]) v);
      (match x.healthy_threshold_count with
      | None -> []
      | Some v ->
          health_check_threshold_count_to_query (List.append path [ "HealthyThresholdCount" ]) v);
      (match x.health_check_timeout_seconds with
      | None -> []
      | Some v ->
          health_check_timeout_seconds_to_query (List.append path [ "HealthCheckTimeoutSeconds" ]) v);
      (match x.health_check_interval_seconds with
      | None -> []
      | Some v ->
          health_check_interval_seconds_to_query
            (List.append path [ "HealthCheckIntervalSeconds" ])
            v);
      (match x.health_check_path with
      | None -> []
      | Some v -> path_to_query (List.append path [ "HealthCheckPath" ]) v);
      (match x.health_check_enabled with
      | None -> []
      | Some v -> health_check_enabled_to_query (List.append path [ "HealthCheckEnabled" ]) v);
      (match x.health_check_port with
      | None -> []
      | Some v -> health_check_port_to_query (List.append path [ "HealthCheckPort" ]) v);
      (match x.health_check_protocol with
      | None -> []
      | Some v -> protocol_enum_to_query (List.append path [ "HealthCheckProtocol" ]) v);
      (match x.vpc_id with
      | None -> []
      | Some v -> vpc_id_to_query (List.append path [ "VpcId" ]) v);
      (match x.port with None -> [] | Some v -> port_to_query (List.append path [ "Port" ]) v);
      (match x.protocol_version with
      | None -> []
      | Some v -> protocol_version_to_query (List.append path [ "ProtocolVersion" ]) v);
      (match x.protocol with
      | None -> []
      | Some v -> protocol_enum_to_query (List.append path [ "Protocol" ]) v);
      target_group_name_to_query (List.append path [ "Name" ]) x.name;
    ]

let create_rule_input_to_query path (x : create_rule_input) =
  List.concat
    [
      (match x.transforms with
      | None -> []
      | Some v -> rule_transform_list_to_query (List.append path [ "Transforms" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      actions_to_query (List.append path [ "Actions" ]) x.actions;
      rule_priority_to_query (List.append path [ "Priority" ]) x.priority;
      rule_condition_list_to_query (List.append path [ "Conditions" ]) x.conditions;
      listener_arn_to_query (List.append path [ "ListenerArn" ]) x.listener_arn;
    ]

let create_load_balancer_input_to_query path (x : create_load_balancer_input) =
  List.concat
    [
      (match x.ipam_pools with
      | None -> []
      | Some v -> ipam_pools_to_query (List.append path [ "IpamPools" ]) v);
      (match x.enable_prefix_for_ipv6_source_nat with
      | None -> []
      | Some v ->
          enable_prefix_for_ipv6_source_nat_enum_to_query
            (List.append path [ "EnablePrefixForIpv6SourceNat" ])
            v);
      (match x.customer_owned_ipv4_pool with
      | None -> []
      | Some v -> customer_owned_ipv4_pool_to_query (List.append path [ "CustomerOwnedIpv4Pool" ]) v);
      (match x.ip_address_type with
      | None -> []
      | Some v -> ip_address_type_to_query (List.append path [ "IpAddressType" ]) v);
      (match x.type_ with
      | None -> []
      | Some v -> load_balancer_type_enum_to_query (List.append path [ "Type" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.scheme with
      | None -> []
      | Some v -> load_balancer_scheme_enum_to_query (List.append path [ "Scheme" ]) v);
      (match x.security_groups with
      | None -> []
      | Some v -> security_groups_to_query (List.append path [ "SecurityGroups" ]) v);
      (match x.subnet_mappings with
      | None -> []
      | Some v -> subnet_mappings_to_query (List.append path [ "SubnetMappings" ]) v);
      (match x.subnets with
      | None -> []
      | Some v -> subnets_to_query (List.append path [ "Subnets" ]) v);
      load_balancer_name_to_query (List.append path [ "Name" ]) x.name;
    ]

let create_listener_input_to_query path (x : create_listener_input) =
  List.concat
    [
      (match x.mutual_authentication with
      | None -> []
      | Some v ->
          mutual_authentication_attributes_to_query (List.append path [ "MutualAuthentication" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.alpn_policy with
      | None -> []
      | Some v -> alpn_policy_name_to_query (List.append path [ "AlpnPolicy" ]) v);
      actions_to_query (List.append path [ "DefaultActions" ]) x.default_actions;
      (match x.certificates with
      | None -> []
      | Some v -> certificate_list_to_query (List.append path [ "Certificates" ]) v);
      (match x.ssl_policy with
      | None -> []
      | Some v -> ssl_policy_name_to_query (List.append path [ "SslPolicy" ]) v);
      (match x.port with None -> [] | Some v -> port_to_query (List.append path [ "Port" ]) v);
      (match x.protocol with
      | None -> []
      | Some v -> protocol_enum_to_query (List.append path [ "Protocol" ]) v);
      load_balancer_arn_to_query (List.append path [ "LoadBalancerArn" ]) x.load_balancer_arn;
    ]

let add_trust_store_revocations_input_to_query path (x : add_trust_store_revocations_input) =
  List.concat
    [
      (match x.revocation_contents with
      | None -> []
      | Some v -> revocation_contents_to_query (List.append path [ "RevocationContents" ]) v);
      trust_store_arn_to_query (List.append path [ "TrustStoreArn" ]) x.trust_store_arn;
    ]

let add_tags_input_to_query path (x : add_tags_input) =
  List.concat
    [
      tag_list_to_query (List.append path [ "Tags" ]) x.tags;
      resource_arns_to_query (List.append path [ "ResourceArns" ]) x.resource_arns;
    ]

let add_listener_certificates_input_to_query path (x : add_listener_certificates_input) =
  List.concat
    [
      certificate_list_to_query (List.append path [ "Certificates" ]) x.certificates;
      listener_arn_to_query (List.append path [ "ListenerArn" ]) x.listener_arn;
    ]
