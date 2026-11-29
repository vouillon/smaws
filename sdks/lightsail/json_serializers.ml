open Smaws_Lib.Json.SerializeHelpers
open Types

let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson
let string__to_yojson = string_to_yojson
let non_empty_string_to_yojson = string_to_yojson
let resource_name_to_yojson = string_to_yojson
let setup_domain_name_to_yojson = string_to_yojson
let setup_domain_name_list_to_yojson tree = list_to_yojson setup_domain_name_to_yojson tree

let certificate_provider_to_yojson (x : certificate_provider) =
  match x with LetsEncrypt -> `String "LetsEncrypt" | Unknown_value v -> `String v

let iso_date_to_yojson = timestamp_epoch_seconds_to_yojson

let region_name_to_yojson (x : region_name) =
  match x with
  | SA_EAST_1 -> `String "sa-east-1"
  | AP_SOUTHEAST_5 -> `String "ap-southeast-5"
  | AP_SOUTHEAST_3 -> `String "ap-southeast-3"
  | AP_NORTHEAST_2 -> `String "ap-northeast-2"
  | AP_NORTHEAST_1 -> `String "ap-northeast-1"
  | AP_SOUTHEAST_2 -> `String "ap-southeast-2"
  | AP_SOUTHEAST_1 -> `String "ap-southeast-1"
  | AP_SOUTH_1 -> `String "ap-south-1"
  | AP_EAST_1 -> `String "ap-east-1"
  | CA_CENTRAL_1 -> `String "ca-central-1"
  | EU_SOUTH_2 -> `String "eu-south-2"
  | EU_NORTH_1 -> `String "eu-north-1"
  | EU_CENTRAL_1 -> `String "eu-central-1"
  | EU_WEST_3 -> `String "eu-west-3"
  | EU_WEST_2 -> `String "eu-west-2"
  | EU_WEST_1 -> `String "eu-west-1"
  | US_WEST_2 -> `String "us-west-2"
  | US_WEST_1 -> `String "us-west-1"
  | US_EAST_2 -> `String "us-east-2"
  | US_EAST_1 -> `String "us-east-1"
  | Unknown_value v -> `String v

let resource_type_to_yojson (x : resource_type) =
  match x with
  | Bucket -> `String "Bucket"
  | Certificate -> `String "Certificate"
  | Distribution -> `String "Distribution"
  | ContactMethod -> `String "ContactMethod"
  | Alarm -> `String "Alarm"
  | CloudFormationStackRecord -> `String "CloudFormationStackRecord"
  | ExportSnapshotRecord -> `String "ExportSnapshotRecord"
  | RelationalDatabaseSnapshot -> `String "RelationalDatabaseSnapshot"
  | RelationalDatabase -> `String "RelationalDatabase"
  | DiskSnapshot -> `String "DiskSnapshot"
  | Disk -> `String "Disk"
  | LoadBalancerTlsCertificate -> `String "LoadBalancerTlsCertificate"
  | LoadBalancer -> `String "LoadBalancer"
  | PeeredVpc -> `String "PeeredVpc"
  | Domain -> `String "Domain"
  | InstanceSnapshot -> `String "InstanceSnapshot"
  | KeyPair -> `String "KeyPair"
  | StaticIp -> `String "StaticIp"
  | Instance -> `String "Instance"
  | ContainerService -> `String "ContainerService"
  | Unknown_value v -> `String v

let long_to_yojson = long_to_yojson
let integer_to_yojson = int_to_yojson
let double_to_yojson = double_to_yojson
let boolean__to_yojson = bool_to_yojson

let viewer_minimum_tls_protocol_version_enum_to_yojson
    (x : viewer_minimum_tls_protocol_version_enum) =
  match x with
  | TLSv12_2021 -> `String "TLSv1.2_2021"
  | TLSv12_2019 -> `String "TLSv1.2_2019"
  | TLSv12_2018 -> `String "TLSv1.2_2018"
  | TLSv11_2016 -> `String "TLSv1.1_2016"
  | Unknown_value v -> `String v

let sensitive_string_to_yojson = string_to_yojson

let update_relational_database_request_to_yojson (x : update_relational_database_request) =
  assoc_to_yojson
    [
      ( "relationalDatabaseBlueprintId",
        option_to_yojson string__to_yojson x.relational_database_blueprint_id );
      ("caCertificateIdentifier", option_to_yojson string__to_yojson x.ca_certificate_identifier);
      ("applyImmediately", option_to_yojson boolean__to_yojson x.apply_immediately);
      ("publiclyAccessible", option_to_yojson boolean__to_yojson x.publicly_accessible);
      ("disableBackupRetention", option_to_yojson boolean__to_yojson x.disable_backup_retention);
      ("enableBackupRetention", option_to_yojson boolean__to_yojson x.enable_backup_retention);
      ( "preferredMaintenanceWindow",
        option_to_yojson string__to_yojson x.preferred_maintenance_window );
      ("preferredBackupWindow", option_to_yojson string__to_yojson x.preferred_backup_window);
      ("rotateMasterUserPassword", option_to_yojson boolean__to_yojson x.rotate_master_user_password);
      ("masterUserPassword", option_to_yojson sensitive_string_to_yojson x.master_user_password);
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let relational_database_parameter_to_yojson (x : relational_database_parameter) =
  assoc_to_yojson
    [
      ("parameterValue", option_to_yojson string__to_yojson x.parameter_value);
      ("parameterName", option_to_yojson string__to_yojson x.parameter_name);
      ("isModifiable", option_to_yojson boolean__to_yojson x.is_modifiable);
      ("description", option_to_yojson string__to_yojson x.description);
      ("dataType", option_to_yojson string__to_yojson x.data_type);
      ("applyType", option_to_yojson string__to_yojson x.apply_type);
      ("applyMethod", option_to_yojson string__to_yojson x.apply_method);
      ("allowedValues", option_to_yojson string__to_yojson x.allowed_values);
    ]

let relational_database_parameter_list_to_yojson tree =
  list_to_yojson relational_database_parameter_to_yojson tree

let update_relational_database_parameters_request_to_yojson
    (x : update_relational_database_parameters_request) =
  assoc_to_yojson
    [
      ("parameters", Some (relational_database_parameter_list_to_yojson x.parameters));
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let load_balancer_attribute_name_to_yojson (x : load_balancer_attribute_name) =
  match x with
  | TlsPolicyName -> `String "TlsPolicyName"
  | HttpsRedirectionEnabled -> `String "HttpsRedirectionEnabled"
  | SessionStickiness_LB_CookieDurationSeconds ->
      `String "SessionStickiness_LB_CookieDurationSeconds"
  | SessionStickinessEnabled -> `String "SessionStickinessEnabled"
  | HealthCheckPath -> `String "HealthCheckPath"
  | Unknown_value v -> `String v

let string_max256_to_yojson = string_to_yojson

let update_load_balancer_attribute_request_to_yojson (x : update_load_balancer_attribute_request) =
  assoc_to_yojson
    [
      ("attributeValue", Some (string_max256_to_yojson x.attribute_value));
      ("attributeName", Some (load_balancer_attribute_name_to_yojson x.attribute_name));
      ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name));
    ]

let http_tokens_to_yojson (x : http_tokens) =
  match x with
  | Required -> `String "required"
  | Optional -> `String "optional"
  | Unknown_value v -> `String v

let http_endpoint_to_yojson (x : http_endpoint) =
  match x with
  | Enabled -> `String "enabled"
  | Disabled -> `String "disabled"
  | Unknown_value v -> `String v

let http_protocol_ipv6_to_yojson (x : http_protocol_ipv6) =
  match x with
  | Enabled -> `String "enabled"
  | Disabled -> `String "disabled"
  | Unknown_value v -> `String v

let update_instance_metadata_options_request_to_yojson
    (x : update_instance_metadata_options_request) =
  assoc_to_yojson
    [
      ("httpProtocolIpv6", option_to_yojson http_protocol_ipv6_to_yojson x.http_protocol_ipv6);
      ("httpPutResponseHopLimit", option_to_yojson integer_to_yojson x.http_put_response_hop_limit);
      ("httpEndpoint", option_to_yojson http_endpoint_to_yojson x.http_endpoint);
      ("httpTokens", option_to_yojson http_tokens_to_yojson x.http_tokens);
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
    ]

let domain_name_to_yojson = string_to_yojson
let domain_entry_type_to_yojson = string_to_yojson
let domain_entry_options_keys_to_yojson = string_to_yojson

let domain_entry_options_to_yojson tree =
  map_to_yojson domain_entry_options_keys_to_yojson string__to_yojson tree

let domain_entry_to_yojson (x : domain_entry) =
  assoc_to_yojson
    [
      ("options", option_to_yojson domain_entry_options_to_yojson x.options);
      ("type", option_to_yojson domain_entry_type_to_yojson x.type_);
      ("isAlias", option_to_yojson boolean__to_yojson x.is_alias);
      ("target", option_to_yojson string__to_yojson x.target);
      ("name", option_to_yojson domain_name_to_yojson x.name);
      ("id", option_to_yojson non_empty_string_to_yojson x.id);
    ]

let update_domain_entry_request_to_yojson (x : update_domain_entry_request) =
  assoc_to_yojson
    [
      ("domainEntry", Some (domain_entry_to_yojson x.domain_entry));
      ("domainName", Some (domain_name_to_yojson x.domain_name));
    ]

let origin_protocol_policy_enum_to_yojson (x : origin_protocol_policy_enum) =
  match x with
  | HTTPSOnly -> `String "https-only"
  | HTTPOnly -> `String "http-only"
  | Unknown_value v -> `String v

let origin_ip_address_type_enum_to_yojson (x : origin_ip_address_type_enum) =
  match x with
  | DUALSTACK -> `String "dualstack"
  | IPV6 -> `String "ipv6"
  | IPV4 -> `String "ipv4"
  | Unknown_value v -> `String v

let input_origin_to_yojson (x : input_origin) =
  assoc_to_yojson
    [
      ("ipAddressType", option_to_yojson origin_ip_address_type_enum_to_yojson x.ip_address_type);
      ("responseTimeout", option_to_yojson integer_to_yojson x.response_timeout);
      ("protocolPolicy", option_to_yojson origin_protocol_policy_enum_to_yojson x.protocol_policy);
      ("regionName", option_to_yojson region_name_to_yojson x.region_name);
      ("name", option_to_yojson resource_name_to_yojson x.name);
    ]

let behavior_enum_to_yojson (x : behavior_enum) =
  match x with
  | CacheSetting -> `String "cache"
  | DontCacheSetting -> `String "dont-cache"
  | Unknown_value v -> `String v

let cache_behavior_to_yojson (x : cache_behavior) =
  assoc_to_yojson [ ("behavior", option_to_yojson behavior_enum_to_yojson x.behavior) ]

let forward_values_to_yojson (x : forward_values) =
  match x with
  | All -> `String "all"
  | AllowList -> `String "allow-list"
  | None_ -> `String "none"
  | Unknown_value v -> `String v

let string_list_to_yojson tree = list_to_yojson string__to_yojson tree

let cookie_object_to_yojson (x : cookie_object) =
  assoc_to_yojson
    [
      ("cookiesAllowList", option_to_yojson string_list_to_yojson x.cookies_allow_list);
      ("option", option_to_yojson forward_values_to_yojson x.option_);
    ]

let header_enum_to_yojson (x : header_enum) =
  match x with
  | Referer -> `String "Referer"
  | Origin -> `String "Origin"
  | Host -> `String "Host"
  | CloudFrontViewerCountry -> `String "CloudFront-Viewer-Country"
  | CloudFrontIsTabletViewer -> `String "CloudFront-Is-Tablet-Viewer"
  | CloudFrontIsSmartTVViewer -> `String "CloudFront-Is-SmartTV-Viewer"
  | CloudFrontIsMobileViewer -> `String "CloudFront-Is-Mobile-Viewer"
  | CloudFrontIsDesktopViewer -> `String "CloudFront-Is-Desktop-Viewer"
  | CloudFrontForwardedProto -> `String "CloudFront-Forwarded-Proto"
  | Authorization -> `String "Authorization"
  | AcceptLanguage -> `String "Accept-Language"
  | AcceptEncoding -> `String "Accept-Encoding"
  | AcceptDatetime -> `String "Accept-Datetime"
  | AcceptCharset -> `String "Accept-Charset"
  | Accept -> `String "Accept"
  | Unknown_value v -> `String v

let header_forward_list_to_yojson tree = list_to_yojson header_enum_to_yojson tree

let header_object_to_yojson (x : header_object) =
  assoc_to_yojson
    [
      ("headersAllowList", option_to_yojson header_forward_list_to_yojson x.headers_allow_list);
      ("option", option_to_yojson forward_values_to_yojson x.option_);
    ]

let query_string_object_to_yojson (x : query_string_object) =
  assoc_to_yojson
    [
      ("queryStringsAllowList", option_to_yojson string_list_to_yojson x.query_strings_allow_list);
      ("option", option_to_yojson boolean__to_yojson x.option_);
    ]

let cache_settings_to_yojson (x : cache_settings) =
  assoc_to_yojson
    [
      ( "forwardedQueryStrings",
        option_to_yojson query_string_object_to_yojson x.forwarded_query_strings );
      ("forwardedHeaders", option_to_yojson header_object_to_yojson x.forwarded_headers);
      ("forwardedCookies", option_to_yojson cookie_object_to_yojson x.forwarded_cookies);
      ("cachedHTTPMethods", option_to_yojson non_empty_string_to_yojson x.cached_http_methods);
      ("allowedHTTPMethods", option_to_yojson non_empty_string_to_yojson x.allowed_http_methods);
      ("maximumTTL", option_to_yojson long_to_yojson x.maximum_tt_l);
      ("minimumTTL", option_to_yojson long_to_yojson x.minimum_tt_l);
      ("defaultTTL", option_to_yojson long_to_yojson x.default_tt_l);
    ]

let cache_behavior_per_path_to_yojson (x : cache_behavior_per_path) =
  assoc_to_yojson
    [
      ("behavior", option_to_yojson behavior_enum_to_yojson x.behavior);
      ("path", option_to_yojson string__to_yojson x.path);
    ]

let cache_behavior_list_to_yojson tree = list_to_yojson cache_behavior_per_path_to_yojson tree

let update_distribution_request_to_yojson (x : update_distribution_request) =
  assoc_to_yojson
    [
      ("useDefaultCertificate", option_to_yojson boolean__to_yojson x.use_default_certificate);
      ("certificateName", option_to_yojson resource_name_to_yojson x.certificate_name);
      ( "viewerMinimumTlsProtocolVersion",
        option_to_yojson viewer_minimum_tls_protocol_version_enum_to_yojson
          x.viewer_minimum_tls_protocol_version );
      ("isEnabled", option_to_yojson boolean__to_yojson x.is_enabled);
      ("cacheBehaviors", option_to_yojson cache_behavior_list_to_yojson x.cache_behaviors);
      ("cacheBehaviorSettings", option_to_yojson cache_settings_to_yojson x.cache_behavior_settings);
      ("defaultCacheBehavior", option_to_yojson cache_behavior_to_yojson x.default_cache_behavior);
      ("origin", option_to_yojson input_origin_to_yojson x.origin);
      ("distributionName", Some (resource_name_to_yojson x.distribution_name));
    ]

let update_distribution_bundle_request_to_yojson (x : update_distribution_bundle_request) =
  assoc_to_yojson
    [
      ("bundleId", option_to_yojson string__to_yojson x.bundle_id);
      ("distributionName", option_to_yojson resource_name_to_yojson x.distribution_name);
    ]

let container_service_name_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("value", option_to_yojson tag_value_to_yojson x.value);
      ("key", option_to_yojson tag_key_to_yojson x.key);
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let container_service_power_name_to_yojson (x : container_service_power_name) =
  match x with
  | Xlarge -> `String "xlarge"
  | Large -> `String "large"
  | Medium -> `String "medium"
  | Small -> `String "small"
  | Micro -> `String "micro"
  | Nano -> `String "nano"
  | Unknown_value v -> `String v

let container_service_scale_to_yojson = int_to_yojson
let environment_to_yojson tree = map_to_yojson string__to_yojson string__to_yojson tree

let container_service_protocol_to_yojson (x : container_service_protocol) =
  match x with
  | UDP -> `String "UDP"
  | TCP -> `String "TCP"
  | HTTPS -> `String "HTTPS"
  | HTTP -> `String "HTTP"
  | Unknown_value v -> `String v

let port_map_to_yojson tree =
  map_to_yojson string__to_yojson container_service_protocol_to_yojson tree

let container_to_yojson (x : container) =
  assoc_to_yojson
    [
      ("ports", option_to_yojson port_map_to_yojson x.ports);
      ("environment", option_to_yojson environment_to_yojson x.environment);
      ("command", option_to_yojson string_list_to_yojson x.command);
      ("image", option_to_yojson string__to_yojson x.image);
    ]

let container_name_to_yojson = string_to_yojson
let container_map_to_yojson tree = map_to_yojson container_name_to_yojson container_to_yojson tree

let container_service_health_check_config_to_yojson (x : container_service_health_check_config) =
  assoc_to_yojson
    [
      ("successCodes", option_to_yojson string__to_yojson x.success_codes);
      ("path", option_to_yojson string__to_yojson x.path);
      ("intervalSeconds", option_to_yojson integer_to_yojson x.interval_seconds);
      ("timeoutSeconds", option_to_yojson integer_to_yojson x.timeout_seconds);
      ("unhealthyThreshold", option_to_yojson integer_to_yojson x.unhealthy_threshold);
      ("healthyThreshold", option_to_yojson integer_to_yojson x.healthy_threshold);
    ]

let container_service_public_domains_list_to_yojson tree = list_to_yojson string__to_yojson tree

let container_service_public_domains_to_yojson tree =
  map_to_yojson string__to_yojson container_service_public_domains_list_to_yojson tree

let container_service_ecr_image_puller_role_request_to_yojson
    (x : container_service_ecr_image_puller_role_request) =
  assoc_to_yojson [ ("isActive", option_to_yojson boolean__to_yojson x.is_active) ]

let private_registry_access_request_to_yojson (x : private_registry_access_request) =
  assoc_to_yojson
    [
      ( "ecrImagePullerRole",
        option_to_yojson container_service_ecr_image_puller_role_request_to_yojson
          x.ecr_image_puller_role );
    ]

let update_container_service_request_to_yojson (x : update_container_service_request) =
  assoc_to_yojson
    [
      ( "privateRegistryAccess",
        option_to_yojson private_registry_access_request_to_yojson x.private_registry_access );
      ( "publicDomainNames",
        option_to_yojson container_service_public_domains_to_yojson x.public_domain_names );
      ("isDisabled", option_to_yojson boolean__to_yojson x.is_disabled);
      ("scale", option_to_yojson container_service_scale_to_yojson x.scale);
      ("power", option_to_yojson container_service_power_name_to_yojson x.power);
      ("serviceName", Some (container_service_name_to_yojson x.service_name));
    ]

let access_type_to_yojson (x : access_type) =
  match x with
  | Private -> `String "private"
  | Public -> `String "public"
  | Unknown_value v -> `String v

let access_rules_to_yojson (x : access_rules) =
  assoc_to_yojson
    [
      ("allowPublicOverrides", option_to_yojson boolean__to_yojson x.allow_public_overrides);
      ("getObject", option_to_yojson access_type_to_yojson x.get_object);
    ]

let bucket_name_to_yojson = string_to_yojson
let partner_id_list_to_yojson tree = list_to_yojson non_empty_string_to_yojson tree
let bucket_access_log_prefix_to_yojson = string_to_yojson

let bucket_access_log_config_to_yojson (x : bucket_access_log_config) =
  assoc_to_yojson
    [
      ("prefix", option_to_yojson bucket_access_log_prefix_to_yojson x.prefix);
      ("destination", option_to_yojson bucket_name_to_yojson x.destination);
      ("enabled", Some (boolean__to_yojson x.enabled));
    ]

let bucket_cors_rule_id_to_yojson = string_to_yojson
let bucket_cors_allowed_method_to_yojson = string_to_yojson

let bucket_cors_allowed_methods_to_yojson tree =
  list_to_yojson bucket_cors_allowed_method_to_yojson tree

let bucket_cors_allowed_origins_to_yojson tree = list_to_yojson string__to_yojson tree
let bucket_cors_allowed_headers_to_yojson tree = list_to_yojson string__to_yojson tree
let bucket_cors_expose_headers_to_yojson tree = list_to_yojson string__to_yojson tree

let bucket_cors_rule_to_yojson (x : bucket_cors_rule) =
  assoc_to_yojson
    [
      ("maxAgeSeconds", option_to_yojson integer_to_yojson x.max_age_seconds);
      ("exposeHeaders", option_to_yojson bucket_cors_expose_headers_to_yojson x.expose_headers);
      ("allowedHeaders", option_to_yojson bucket_cors_allowed_headers_to_yojson x.allowed_headers);
      ("allowedOrigins", Some (bucket_cors_allowed_origins_to_yojson x.allowed_origins));
      ("allowedMethods", Some (bucket_cors_allowed_methods_to_yojson x.allowed_methods));
      ("id", option_to_yojson bucket_cors_rule_id_to_yojson x.id);
    ]

let bucket_cors_rules_to_yojson tree = list_to_yojson bucket_cors_rule_to_yojson tree

let bucket_cors_config_to_yojson (x : bucket_cors_config) =
  assoc_to_yojson [ ("rules", option_to_yojson bucket_cors_rules_to_yojson x.rules) ]

let update_bucket_request_to_yojson (x : update_bucket_request) =
  assoc_to_yojson
    [
      ("cors", option_to_yojson bucket_cors_config_to_yojson x.cors);
      ("accessLogConfig", option_to_yojson bucket_access_log_config_to_yojson x.access_log_config);
      ( "readonlyAccessAccounts",
        option_to_yojson partner_id_list_to_yojson x.readonly_access_accounts );
      ("versioning", option_to_yojson non_empty_string_to_yojson x.versioning);
      ("accessRules", option_to_yojson access_rules_to_yojson x.access_rules);
      ("bucketName", Some (bucket_name_to_yojson x.bucket_name));
    ]

let update_bucket_bundle_request_to_yojson (x : update_bucket_bundle_request) =
  assoc_to_yojson
    [
      ("bundleId", Some (non_empty_string_to_yojson x.bundle_id));
      ("bucketName", Some (bucket_name_to_yojson x.bucket_name));
    ]

let resource_arn_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("resourceArn", option_to_yojson resource_arn_to_yojson x.resource_arn);
      ("resourceName", Some (resource_name_to_yojson x.resource_name));
    ]

let unpeer_vpc_request_to_yojson = unit_to_yojson

let treat_missing_data_to_yojson (x : treat_missing_data) =
  match x with
  | Missing -> `String "missing"
  | Ignore -> `String "ignore"
  | NotBreaching -> `String "notBreaching"
  | Breaching -> `String "breaching"
  | Unknown_value v -> `String v

let time_of_day_to_yojson = string_to_yojson

let alarm_state_to_yojson (x : alarm_state) =
  match x with
  | INSUFFICIENT_DATA -> `String "INSUFFICIENT_DATA"
  | ALARM -> `String "ALARM"
  | OK -> `String "OK"
  | Unknown_value v -> `String v

let test_alarm_request_to_yojson (x : test_alarm_request) =
  assoc_to_yojson
    [
      ("state", Some (alarm_state_to_yojson x.state));
      ("alarmName", Some (resource_name_to_yojson x.alarm_name));
    ]

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("tags", Some (tag_list_to_yojson x.tags));
      ("resourceArn", option_to_yojson resource_arn_to_yojson x.resource_arn);
      ("resourceName", Some (resource_name_to_yojson x.resource_name));
    ]

let subject_alternative_name_list_to_yojson tree = list_to_yojson domain_name_to_yojson tree

let stop_relational_database_request_to_yojson (x : stop_relational_database_request) =
  assoc_to_yojson
    [
      ( "relationalDatabaseSnapshotName",
        option_to_yojson resource_name_to_yojson x.relational_database_snapshot_name );
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let stop_instance_request_to_yojson (x : stop_instance_request) =
  assoc_to_yojson
    [
      ("force", option_to_yojson boolean__to_yojson x.force);
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
    ]

let stop_instance_on_idle_request_to_yojson (x : stop_instance_on_idle_request) =
  assoc_to_yojson
    [
      ("duration", option_to_yojson string__to_yojson x.duration);
      ("threshold", option_to_yojson string__to_yojson x.threshold);
    ]

let stop_gui_session_request_to_yojson (x : stop_gui_session_request) =
  assoc_to_yojson [ ("resourceName", Some (resource_name_to_yojson x.resource_name)) ]

let start_relational_database_request_to_yojson (x : start_relational_database_request) =
  assoc_to_yojson
    [ ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name)) ]

let start_instance_request_to_yojson (x : start_instance_request) =
  assoc_to_yojson [ ("instanceName", Some (resource_name_to_yojson x.instance_name)) ]

let start_gui_session_request_to_yojson (x : start_gui_session_request) =
  assoc_to_yojson [ ("resourceName", Some (resource_name_to_yojson x.resource_name)) ]

let email_address_to_yojson = string_to_yojson

let setup_instance_https_request_to_yojson (x : setup_instance_https_request) =
  assoc_to_yojson
    [
      ("certificateProvider", Some (certificate_provider_to_yojson x.certificate_provider));
      ("domainNames", Some (setup_domain_name_list_to_yojson x.domain_names));
      ("emailAddress", Some (email_address_to_yojson x.email_address));
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
    ]

let setup_history_page_token_to_yojson = string_to_yojson

let resource_bucket_access_to_yojson (x : resource_bucket_access) =
  match x with Deny -> `String "deny" | Allow -> `String "allow" | Unknown_value v -> `String v

let set_resource_access_for_bucket_request_to_yojson (x : set_resource_access_for_bucket_request) =
  assoc_to_yojson
    [
      ("access", Some (resource_bucket_access_to_yojson x.access));
      ("bucketName", Some (bucket_name_to_yojson x.bucket_name));
      ("resourceName", Some (resource_name_to_yojson x.resource_name));
    ]

let ip_address_type_to_yojson (x : ip_address_type) =
  match x with
  | IPV6 -> `String "ipv6"
  | IPV4 -> `String "ipv4"
  | DUALSTACK -> `String "dualstack"
  | Unknown_value v -> `String v

let set_ip_address_type_request_to_yojson (x : set_ip_address_type_request) =
  assoc_to_yojson
    [
      ("acceptBundleUpdate", option_to_yojson boolean__to_yojson x.accept_bundle_update);
      ("ipAddressType", Some (ip_address_type_to_yojson x.ip_address_type));
      ("resourceName", Some (resource_name_to_yojson x.resource_name));
      ("resourceType", Some (resource_type_to_yojson x.resource_type));
    ]

let contact_method_verification_protocol_to_yojson (x : contact_method_verification_protocol) =
  match x with Email -> `String "Email" | Unknown_value v -> `String v

let send_contact_method_verification_request_to_yojson
    (x : send_contact_method_verification_request) =
  assoc_to_yojson [ ("protocol", Some (contact_method_verification_protocol_to_yojson x.protocol)) ]

let resource_name_list_to_yojson tree = list_to_yojson resource_name_to_yojson tree

let reset_distribution_cache_request_to_yojson (x : reset_distribution_cache_request) =
  assoc_to_yojson
    [ ("distributionName", option_to_yojson resource_name_to_yojson x.distribution_name) ]

let release_static_ip_request_to_yojson (x : release_static_ip_request) =
  assoc_to_yojson [ ("staticIpName", Some (resource_name_to_yojson x.static_ip_name)) ]

let relational_database_password_version_to_yojson (x : relational_database_password_version) =
  match x with
  | PENDING -> `String "PENDING"
  | PREVIOUS -> `String "PREVIOUS"
  | CURRENT -> `String "CURRENT"
  | Unknown_value v -> `String v

let relational_database_metric_name_to_yojson (x : relational_database_metric_name) =
  match x with
  | NetworkTransmitThroughput -> `String "NetworkTransmitThroughput"
  | NetworkReceiveThroughput -> `String "NetworkReceiveThroughput"
  | FreeStorageSpace -> `String "FreeStorageSpace"
  | DiskQueueDepth -> `String "DiskQueueDepth"
  | DatabaseConnections -> `String "DatabaseConnections"
  | CPUUtilization -> `String "CPUUtilization"
  | Unknown_value v -> `String v

let container_label_to_yojson = string_to_yojson

let register_container_image_request_to_yojson (x : register_container_image_request) =
  assoc_to_yojson
    [
      ("digest", Some (string__to_yojson x.digest));
      ("label", Some (container_label_to_yojson x.label));
      ("serviceName", Some (container_service_name_to_yojson x.service_name));
    ]

let reboot_relational_database_request_to_yojson (x : reboot_relational_database_request) =
  assoc_to_yojson
    [ ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name)) ]

let reboot_instance_request_to_yojson (x : reboot_instance_request) =
  assoc_to_yojson [ ("instanceName", Some (resource_name_to_yojson x.instance_name)) ]

let port_to_yojson = int_to_yojson

let network_protocol_to_yojson (x : network_protocol) =
  match x with
  | ICMPV6 -> `String "icmpv6"
  | ICMP -> `String "icmp"
  | UDP -> `String "udp"
  | ALL -> `String "all"
  | TCP -> `String "tcp"
  | Unknown_value v -> `String v

let port_info_to_yojson (x : port_info) =
  assoc_to_yojson
    [
      ("cidrListAliases", option_to_yojson string_list_to_yojson x.cidr_list_aliases);
      ("ipv6Cidrs", option_to_yojson string_list_to_yojson x.ipv6_cidrs);
      ("cidrs", option_to_yojson string_list_to_yojson x.cidrs);
      ("protocol", option_to_yojson network_protocol_to_yojson x.protocol);
      ("toPort", option_to_yojson port_to_yojson x.to_port);
      ("fromPort", option_to_yojson port_to_yojson x.from_port);
    ]

let port_info_list_to_yojson tree = list_to_yojson port_info_to_yojson tree

let put_instance_public_ports_request_to_yojson (x : put_instance_public_ports_request) =
  assoc_to_yojson
    [
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
      ("portInfos", Some (port_info_list_to_yojson x.port_infos));
    ]

let metric_name_to_yojson (x : metric_name) =
  match x with
  | BurstCapacityPercentage -> `String "BurstCapacityPercentage"
  | BurstCapacityTime -> `String "BurstCapacityTime"
  | NetworkTransmitThroughput -> `String "NetworkTransmitThroughput"
  | NetworkReceiveThroughput -> `String "NetworkReceiveThroughput"
  | FreeStorageSpace -> `String "FreeStorageSpace"
  | DiskQueueDepth -> `String "DiskQueueDepth"
  | DatabaseConnections -> `String "DatabaseConnections"
  | RequestCount -> `String "RequestCount"
  | RejectedConnectionCount -> `String "RejectedConnectionCount"
  | InstanceResponseTime -> `String "InstanceResponseTime"
  | HTTPCode_Instance_5XX_Count -> `String "HTTPCode_Instance_5XX_Count"
  | HTTPCode_Instance_4XX_Count -> `String "HTTPCode_Instance_4XX_Count"
  | HTTPCode_Instance_3XX_Count -> `String "HTTPCode_Instance_3XX_Count"
  | HTTPCode_Instance_2XX_Count -> `String "HTTPCode_Instance_2XX_Count"
  | HTTPCode_LB_5XX_Count -> `String "HTTPCode_LB_5XX_Count"
  | HTTPCode_LB_4XX_Count -> `String "HTTPCode_LB_4XX_Count"
  | UnhealthyHostCount -> `String "UnhealthyHostCount"
  | HealthyHostCount -> `String "HealthyHostCount"
  | ClientTLSNegotiationErrorCount -> `String "ClientTLSNegotiationErrorCount"
  | StatusCheckFailed_System -> `String "StatusCheckFailed_System"
  | StatusCheckFailed_Instance -> `String "StatusCheckFailed_Instance"
  | StatusCheckFailed -> `String "StatusCheckFailed"
  | NetworkOut -> `String "NetworkOut"
  | NetworkIn -> `String "NetworkIn"
  | CPUUtilization -> `String "CPUUtilization"
  | Unknown_value v -> `String v

let comparison_operator_to_yojson (x : comparison_operator) =
  match x with
  | LessThanOrEqualToThreshold -> `String "LessThanOrEqualToThreshold"
  | LessThanThreshold -> `String "LessThanThreshold"
  | GreaterThanThreshold -> `String "GreaterThanThreshold"
  | GreaterThanOrEqualToThreshold -> `String "GreaterThanOrEqualToThreshold"
  | Unknown_value v -> `String v

let contact_protocol_to_yojson (x : contact_protocol) =
  match x with SMS -> `String "SMS" | Email -> `String "Email" | Unknown_value v -> `String v

let contact_protocols_list_to_yojson tree = list_to_yojson contact_protocol_to_yojson tree
let notification_trigger_list_to_yojson tree = list_to_yojson alarm_state_to_yojson tree

let put_alarm_request_to_yojson (x : put_alarm_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("notificationEnabled", option_to_yojson boolean__to_yojson x.notification_enabled);
      ( "notificationTriggers",
        option_to_yojson notification_trigger_list_to_yojson x.notification_triggers );
      ("contactProtocols", option_to_yojson contact_protocols_list_to_yojson x.contact_protocols);
      ("treatMissingData", option_to_yojson treat_missing_data_to_yojson x.treat_missing_data);
      ("datapointsToAlarm", option_to_yojson integer_to_yojson x.datapoints_to_alarm);
      ("evaluationPeriods", Some (integer_to_yojson x.evaluation_periods));
      ("threshold", Some (double_to_yojson x.threshold));
      ("comparisonOperator", Some (comparison_operator_to_yojson x.comparison_operator));
      ("monitoredResourceName", Some (resource_name_to_yojson x.monitored_resource_name));
      ("metricName", Some (metric_name_to_yojson x.metric_name));
      ("alarmName", Some (resource_name_to_yojson x.alarm_name));
    ]

let port_info_source_type_to_yojson (x : port_info_source_type) =
  match x with
  | Closed -> `String "CLOSED"
  | None_ -> `String "NONE"
  | Instance -> `String "INSTANCE"
  | Default -> `String "DEFAULT"
  | Unknown_value v -> `String v

let peer_vpc_request_to_yojson = unit_to_yojson

let open_instance_public_ports_request_to_yojson (x : open_instance_public_ports_request) =
  assoc_to_yojson
    [
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
      ("portInfo", Some (port_info_to_yojson x.port_info));
    ]

let metric_unit_to_yojson (x : metric_unit) =
  match x with
  | None_ -> `String "None"
  | CountSecond -> `String "Count/Second"
  | TerabitsSecond -> `String "Terabits/Second"
  | GigabitsSecond -> `String "Gigabits/Second"
  | MegabitsSecond -> `String "Megabits/Second"
  | KilobitsSecond -> `String "Kilobits/Second"
  | BitsSecond -> `String "Bits/Second"
  | TerabytesSecond -> `String "Terabytes/Second"
  | GigabytesSecond -> `String "Gigabytes/Second"
  | MegabytesSecond -> `String "Megabytes/Second"
  | KilobytesSecond -> `String "Kilobytes/Second"
  | BytesSecond -> `String "Bytes/Second"
  | Count -> `String "Count"
  | Percent -> `String "Percent"
  | Terabits -> `String "Terabits"
  | Gigabits -> `String "Gigabits"
  | Megabits -> `String "Megabits"
  | Kilobits -> `String "Kilobits"
  | Bits -> `String "Bits"
  | Terabytes -> `String "Terabytes"
  | Gigabytes -> `String "Gigabytes"
  | Megabytes -> `String "Megabytes"
  | Kilobytes -> `String "Kilobytes"
  | Bytes -> `String "Bytes"
  | Milliseconds -> `String "Milliseconds"
  | Microseconds -> `String "Microseconds"
  | Seconds -> `String "Seconds"
  | Unknown_value v -> `String v

let metric_statistic_to_yojson (x : metric_statistic) =
  match x with
  | SampleCount -> `String "SampleCount"
  | Average -> `String "Average"
  | Sum -> `String "Sum"
  | Maximum -> `String "Maximum"
  | Minimum -> `String "Minimum"
  | Unknown_value v -> `String v

let metric_statistic_list_to_yojson tree = list_to_yojson metric_statistic_to_yojson tree
let metric_period_to_yojson = int_to_yojson

let load_balancer_metric_name_to_yojson (x : load_balancer_metric_name) =
  match x with
  | RequestCount -> `String "RequestCount"
  | RejectedConnectionCount -> `String "RejectedConnectionCount"
  | InstanceResponseTime -> `String "InstanceResponseTime"
  | HTTPCode_Instance_5XX_Count -> `String "HTTPCode_Instance_5XX_Count"
  | HTTPCode_Instance_4XX_Count -> `String "HTTPCode_Instance_4XX_Count"
  | HTTPCode_Instance_3XX_Count -> `String "HTTPCode_Instance_3XX_Count"
  | HTTPCode_Instance_2XX_Count -> `String "HTTPCode_Instance_2XX_Count"
  | HTTPCode_LB_5XX_Count -> `String "HTTPCode_LB_5XX_Count"
  | HTTPCode_LB_4XX_Count -> `String "HTTPCode_LB_4XX_Count"
  | UnhealthyHostCount -> `String "UnhealthyHostCount"
  | HealthyHostCount -> `String "HealthyHostCount"
  | ClientTLSNegotiationErrorCount -> `String "ClientTLSNegotiationErrorCount"
  | Unknown_value v -> `String v

let is_vpc_peered_request_to_yojson = unit_to_yojson
let base64_to_yojson = string_to_yojson

let import_key_pair_request_to_yojson (x : import_key_pair_request) =
  assoc_to_yojson
    [
      ("publicKeyBase64", Some (base64_to_yojson x.public_key_base64));
      ("keyPairName", Some (resource_name_to_yojson x.key_pair_name));
    ]

let get_static_ips_request_to_yojson (x : get_static_ips_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_static_ip_request_to_yojson (x : get_static_ip_request) =
  assoc_to_yojson [ ("staticIpName", Some (resource_name_to_yojson x.static_ip_name)) ]

let get_setup_history_request_to_yojson (x : get_setup_history_request) =
  assoc_to_yojson
    [
      ("pageToken", option_to_yojson setup_history_page_token_to_yojson x.page_token);
      ("resourceName", Some (resource_name_to_yojson x.resource_name));
    ]

let get_relational_database_snapshots_request_to_yojson
    (x : get_relational_database_snapshots_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_relational_database_snapshot_request_to_yojson
    (x : get_relational_database_snapshot_request) =
  assoc_to_yojson
    [
      ( "relationalDatabaseSnapshotName",
        Some (resource_name_to_yojson x.relational_database_snapshot_name) );
    ]

let get_relational_databases_request_to_yojson (x : get_relational_databases_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_relational_database_parameters_request_to_yojson
    (x : get_relational_database_parameters_request) =
  assoc_to_yojson
    [
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let get_relational_database_metric_data_request_to_yojson
    (x : get_relational_database_metric_data_request) =
  assoc_to_yojson
    [
      ("statistics", Some (metric_statistic_list_to_yojson x.statistics));
      ("unit", Some (metric_unit_to_yojson x.unit_));
      ("endTime", Some (iso_date_to_yojson x.end_time));
      ("startTime", Some (iso_date_to_yojson x.start_time));
      ("period", Some (metric_period_to_yojson x.period));
      ("metricName", Some (relational_database_metric_name_to_yojson x.metric_name));
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let get_relational_database_master_user_password_request_to_yojson
    (x : get_relational_database_master_user_password_request) =
  assoc_to_yojson
    [
      ( "passwordVersion",
        option_to_yojson relational_database_password_version_to_yojson x.password_version );
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let get_relational_database_log_streams_request_to_yojson
    (x : get_relational_database_log_streams_request) =
  assoc_to_yojson
    [ ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name)) ]

let get_relational_database_log_events_request_to_yojson
    (x : get_relational_database_log_events_request) =
  assoc_to_yojson
    [
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("startFromHead", option_to_yojson boolean__to_yojson x.start_from_head);
      ("endTime", option_to_yojson iso_date_to_yojson x.end_time);
      ("startTime", option_to_yojson iso_date_to_yojson x.start_time);
      ("logStreamName", Some (string__to_yojson x.log_stream_name));
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let get_relational_database_events_request_to_yojson (x : get_relational_database_events_request) =
  assoc_to_yojson
    [
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("durationInMinutes", option_to_yojson integer_to_yojson x.duration_in_minutes);
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let get_relational_database_bundles_request_to_yojson (x : get_relational_database_bundles_request)
    =
  assoc_to_yojson
    [
      ("includeInactive", option_to_yojson boolean__to_yojson x.include_inactive);
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
    ]

let get_relational_database_blueprints_request_to_yojson
    (x : get_relational_database_blueprints_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_relational_database_request_to_yojson (x : get_relational_database_request) =
  assoc_to_yojson
    [ ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name)) ]

let get_regions_request_to_yojson (x : get_regions_request) =
  assoc_to_yojson
    [
      ( "includeRelationalDatabaseAvailabilityZones",
        option_to_yojson boolean__to_yojson x.include_relational_database_availability_zones );
      ("includeAvailabilityZones", option_to_yojson boolean__to_yojson x.include_availability_zones);
    ]

let get_operations_for_resource_request_to_yojson (x : get_operations_for_resource_request) =
  assoc_to_yojson
    [
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("resourceName", Some (resource_name_to_yojson x.resource_name));
    ]

let get_operations_request_to_yojson (x : get_operations_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_operation_request_to_yojson (x : get_operation_request) =
  assoc_to_yojson [ ("operationId", Some (non_empty_string_to_yojson x.operation_id)) ]

let get_load_balancer_tls_policies_request_to_yojson (x : get_load_balancer_tls_policies_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_load_balancer_tls_certificates_request_to_yojson
    (x : get_load_balancer_tls_certificates_request) =
  assoc_to_yojson [ ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name)) ]

let get_load_balancers_request_to_yojson (x : get_load_balancers_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_load_balancer_metric_data_request_to_yojson (x : get_load_balancer_metric_data_request) =
  assoc_to_yojson
    [
      ("statistics", Some (metric_statistic_list_to_yojson x.statistics));
      ("unit", Some (metric_unit_to_yojson x.unit_));
      ("endTime", Some (timestamp_to_yojson x.end_time));
      ("startTime", Some (timestamp_to_yojson x.start_time));
      ("period", Some (metric_period_to_yojson x.period));
      ("metricName", Some (load_balancer_metric_name_to_yojson x.metric_name));
      ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name));
    ]

let get_load_balancer_request_to_yojson (x : get_load_balancer_request) =
  assoc_to_yojson [ ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name)) ]

let get_key_pairs_request_to_yojson (x : get_key_pairs_request) =
  assoc_to_yojson
    [
      ("includeDefaultKeyPair", option_to_yojson boolean__to_yojson x.include_default_key_pair);
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
    ]

let get_key_pair_request_to_yojson (x : get_key_pair_request) =
  assoc_to_yojson [ ("keyPairName", Some (resource_name_to_yojson x.key_pair_name)) ]

let get_instance_state_request_to_yojson (x : get_instance_state_request) =
  assoc_to_yojson [ ("instanceName", Some (resource_name_to_yojson x.instance_name)) ]

let get_instance_snapshots_request_to_yojson (x : get_instance_snapshots_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_instance_snapshot_request_to_yojson (x : get_instance_snapshot_request) =
  assoc_to_yojson
    [ ("instanceSnapshotName", Some (resource_name_to_yojson x.instance_snapshot_name)) ]

let get_instances_request_to_yojson (x : get_instances_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_instance_port_states_request_to_yojson (x : get_instance_port_states_request) =
  assoc_to_yojson [ ("instanceName", Some (resource_name_to_yojson x.instance_name)) ]

let instance_metric_name_to_yojson (x : instance_metric_name) =
  match x with
  | MetadataNoToken -> `String "MetadataNoToken"
  | BurstCapacityPercentage -> `String "BurstCapacityPercentage"
  | BurstCapacityTime -> `String "BurstCapacityTime"
  | StatusCheckFailed_System -> `String "StatusCheckFailed_System"
  | StatusCheckFailed_Instance -> `String "StatusCheckFailed_Instance"
  | StatusCheckFailed -> `String "StatusCheckFailed"
  | NetworkOut -> `String "NetworkOut"
  | NetworkIn -> `String "NetworkIn"
  | CPUUtilization -> `String "CPUUtilization"
  | Unknown_value v -> `String v

let get_instance_metric_data_request_to_yojson (x : get_instance_metric_data_request) =
  assoc_to_yojson
    [
      ("statistics", Some (metric_statistic_list_to_yojson x.statistics));
      ("unit", Some (metric_unit_to_yojson x.unit_));
      ("endTime", Some (timestamp_to_yojson x.end_time));
      ("startTime", Some (timestamp_to_yojson x.start_time));
      ("period", Some (metric_period_to_yojson x.period));
      ("metricName", Some (instance_metric_name_to_yojson x.metric_name));
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
    ]

let instance_access_protocol_to_yojson (x : instance_access_protocol) =
  match x with Rdp -> `String "rdp" | Ssh -> `String "ssh" | Unknown_value v -> `String v

let get_instance_access_details_request_to_yojson (x : get_instance_access_details_request) =
  assoc_to_yojson
    [
      ("protocol", option_to_yojson instance_access_protocol_to_yojson x.protocol);
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
    ]

let get_instance_request_to_yojson (x : get_instance_request) =
  assoc_to_yojson [ ("instanceName", Some (resource_name_to_yojson x.instance_name)) ]

let get_export_snapshot_records_request_to_yojson (x : get_export_snapshot_records_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_domains_request_to_yojson (x : get_domains_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_domain_request_to_yojson (x : get_domain_request) =
  assoc_to_yojson [ ("domainName", Some (domain_name_to_yojson x.domain_name)) ]

let get_distributions_request_to_yojson (x : get_distributions_request) =
  assoc_to_yojson
    [
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("distributionName", option_to_yojson resource_name_to_yojson x.distribution_name);
    ]

let distribution_metric_name_to_yojson (x : distribution_metric_name) =
  match x with
  | Http5xxErrorRate -> `String "Http5xxErrorRate"
  | Http4xxErrorRate -> `String "Http4xxErrorRate"
  | TotalErrorRate -> `String "TotalErrorRate"
  | BytesUploaded -> `String "BytesUploaded"
  | BytesDownloaded -> `String "BytesDownloaded"
  | Requests -> `String "Requests"
  | Unknown_value v -> `String v

let get_distribution_metric_data_request_to_yojson (x : get_distribution_metric_data_request) =
  assoc_to_yojson
    [
      ("statistics", Some (metric_statistic_list_to_yojson x.statistics));
      ("unit", Some (metric_unit_to_yojson x.unit_));
      ("period", Some (metric_period_to_yojson x.period));
      ("endTime", Some (timestamp_to_yojson x.end_time));
      ("startTime", Some (timestamp_to_yojson x.start_time));
      ("metricName", Some (distribution_metric_name_to_yojson x.metric_name));
      ("distributionName", Some (resource_name_to_yojson x.distribution_name));
    ]

let get_distribution_latest_cache_reset_request_to_yojson
    (x : get_distribution_latest_cache_reset_request) =
  assoc_to_yojson
    [ ("distributionName", option_to_yojson resource_name_to_yojson x.distribution_name) ]

let get_distribution_bundles_request_to_yojson = unit_to_yojson

let get_disk_snapshots_request_to_yojson (x : get_disk_snapshots_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_disk_snapshot_request_to_yojson (x : get_disk_snapshot_request) =
  assoc_to_yojson [ ("diskSnapshotName", Some (resource_name_to_yojson x.disk_snapshot_name)) ]

let get_disks_request_to_yojson (x : get_disks_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let get_disk_request_to_yojson (x : get_disk_request) =
  assoc_to_yojson [ ("diskName", Some (resource_name_to_yojson x.disk_name)) ]

let get_cost_estimate_request_to_yojson (x : get_cost_estimate_request) =
  assoc_to_yojson
    [
      ("endTime", Some (iso_date_to_yojson x.end_time));
      ("startTime", Some (iso_date_to_yojson x.start_time));
      ("resourceName", Some (resource_name_to_yojson x.resource_name));
    ]

let get_container_services_request_to_yojson (x : get_container_services_request) =
  assoc_to_yojson
    [ ("serviceName", option_to_yojson container_service_name_to_yojson x.service_name) ]

let get_container_service_powers_request_to_yojson = unit_to_yojson

let container_service_metric_name_to_yojson (x : container_service_metric_name) =
  match x with
  | MemoryUtilization -> `String "MemoryUtilization"
  | CPUUtilization -> `String "CPUUtilization"
  | Unknown_value v -> `String v

let get_container_service_metric_data_request_to_yojson
    (x : get_container_service_metric_data_request) =
  assoc_to_yojson
    [
      ("statistics", Some (metric_statistic_list_to_yojson x.statistics));
      ("period", Some (metric_period_to_yojson x.period));
      ("endTime", Some (iso_date_to_yojson x.end_time));
      ("startTime", Some (iso_date_to_yojson x.start_time));
      ("metricName", Some (container_service_metric_name_to_yojson x.metric_name));
      ("serviceName", Some (container_service_name_to_yojson x.service_name));
    ]

let get_container_service_deployments_request_to_yojson
    (x : get_container_service_deployments_request) =
  assoc_to_yojson [ ("serviceName", Some (container_service_name_to_yojson x.service_name)) ]

let get_container_log_request_to_yojson (x : get_container_log_request) =
  assoc_to_yojson
    [
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("filterPattern", option_to_yojson string__to_yojson x.filter_pattern);
      ("endTime", option_to_yojson iso_date_to_yojson x.end_time);
      ("startTime", option_to_yojson iso_date_to_yojson x.start_time);
      ("containerName", Some (string__to_yojson x.container_name));
      ("serviceName", Some (container_service_name_to_yojson x.service_name));
    ]

let get_container_images_request_to_yojson (x : get_container_images_request) =
  assoc_to_yojson [ ("serviceName", Some (container_service_name_to_yojson x.service_name)) ]

let get_container_api_metadata_request_to_yojson = unit_to_yojson

let get_contact_methods_request_to_yojson (x : get_contact_methods_request) =
  assoc_to_yojson [ ("protocols", option_to_yojson contact_protocols_list_to_yojson x.protocols) ]

let get_cloud_formation_stack_records_request_to_yojson
    (x : get_cloud_formation_stack_records_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let certificate_name_to_yojson = string_to_yojson

let certificate_status_to_yojson (x : certificate_status) =
  match x with
  | Failed -> `String "FAILED"
  | Revoked -> `String "REVOKED"
  | ValidationTimedOut -> `String "VALIDATION_TIMED_OUT"
  | Expired -> `String "EXPIRED"
  | Inactive -> `String "INACTIVE"
  | Issued -> `String "ISSUED"
  | PendingValidation -> `String "PENDING_VALIDATION"
  | Unknown_value v -> `String v

let certificate_status_list_to_yojson tree = list_to_yojson certificate_status_to_yojson tree
let include_certificate_details_to_yojson = bool_to_yojson

let get_certificates_request_to_yojson (x : get_certificates_request) =
  assoc_to_yojson
    [
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("certificateName", option_to_yojson certificate_name_to_yojson x.certificate_name);
      ( "includeCertificateDetails",
        option_to_yojson include_certificate_details_to_yojson x.include_certificate_details );
      ( "certificateStatuses",
        option_to_yojson certificate_status_list_to_yojson x.certificate_statuses );
    ]

let app_category_to_yojson (x : app_category) =
  match x with LfR -> `String "LfR" | Unknown_value v -> `String v

let get_bundles_request_to_yojson (x : get_bundles_request) =
  assoc_to_yojson
    [
      ("appCategory", option_to_yojson app_category_to_yojson x.app_category);
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("includeInactive", option_to_yojson boolean__to_yojson x.include_inactive);
    ]

let get_buckets_request_to_yojson (x : get_buckets_request) =
  assoc_to_yojson
    [
      ("includeCors", option_to_yojson boolean__to_yojson x.include_cors);
      ( "includeConnectedResources",
        option_to_yojson boolean__to_yojson x.include_connected_resources );
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("bucketName", option_to_yojson bucket_name_to_yojson x.bucket_name);
    ]

let bucket_metric_name_to_yojson (x : bucket_metric_name) =
  match x with
  | NumberOfObjects -> `String "NumberOfObjects"
  | BucketSizeBytes -> `String "BucketSizeBytes"
  | Unknown_value v -> `String v

let get_bucket_metric_data_request_to_yojson (x : get_bucket_metric_data_request) =
  assoc_to_yojson
    [
      ("unit", Some (metric_unit_to_yojson x.unit_));
      ("statistics", Some (metric_statistic_list_to_yojson x.statistics));
      ("period", Some (metric_period_to_yojson x.period));
      ("endTime", Some (iso_date_to_yojson x.end_time));
      ("startTime", Some (iso_date_to_yojson x.start_time));
      ("metricName", Some (bucket_metric_name_to_yojson x.metric_name));
      ("bucketName", Some (bucket_name_to_yojson x.bucket_name));
    ]

let get_bucket_bundles_request_to_yojson (x : get_bucket_bundles_request) =
  assoc_to_yojson [ ("includeInactive", option_to_yojson boolean__to_yojson x.include_inactive) ]

let get_bucket_access_keys_request_to_yojson (x : get_bucket_access_keys_request) =
  assoc_to_yojson [ ("bucketName", Some (bucket_name_to_yojson x.bucket_name)) ]

let get_blueprints_request_to_yojson (x : get_blueprints_request) =
  assoc_to_yojson
    [
      ("appCategory", option_to_yojson app_category_to_yojson x.app_category);
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("includeInactive", option_to_yojson boolean__to_yojson x.include_inactive);
    ]

let get_auto_snapshots_request_to_yojson (x : get_auto_snapshots_request) =
  assoc_to_yojson [ ("resourceName", Some (resource_name_to_yojson x.resource_name)) ]

let get_alarms_request_to_yojson (x : get_alarms_request) =
  assoc_to_yojson
    [
      ("monitoredResourceName", option_to_yojson resource_name_to_yojson x.monitored_resource_name);
      ("pageToken", option_to_yojson string__to_yojson x.page_token);
      ("alarmName", option_to_yojson resource_name_to_yojson x.alarm_name);
    ]

let get_active_names_request_to_yojson (x : get_active_names_request) =
  assoc_to_yojson [ ("pageToken", option_to_yojson string__to_yojson x.page_token) ]

let export_snapshot_request_to_yojson (x : export_snapshot_request) =
  assoc_to_yojson [ ("sourceSnapshotName", Some (resource_name_to_yojson x.source_snapshot_name)) ]

let add_on_type_to_yojson (x : add_on_type) =
  match x with
  | StopInstanceOnIdle -> `String "StopInstanceOnIdle"
  | AutoSnapshot -> `String "AutoSnapshot"
  | Unknown_value v -> `String v

let auto_snapshot_add_on_request_to_yojson (x : auto_snapshot_add_on_request) =
  assoc_to_yojson
    [ ("snapshotTimeOfDay", option_to_yojson time_of_day_to_yojson x.snapshot_time_of_day) ]

let add_on_request_to_yojson (x : add_on_request) =
  assoc_to_yojson
    [
      ( "stopInstanceOnIdleRequest",
        option_to_yojson stop_instance_on_idle_request_to_yojson x.stop_instance_on_idle_request );
      ( "autoSnapshotAddOnRequest",
        option_to_yojson auto_snapshot_add_on_request_to_yojson x.auto_snapshot_add_on_request );
      ("addOnType", Some (add_on_type_to_yojson x.add_on_type));
    ]

let enable_add_on_request_to_yojson (x : enable_add_on_request) =
  assoc_to_yojson
    [
      ("addOnRequest", Some (add_on_request_to_yojson x.add_on_request));
      ("resourceName", Some (resource_name_to_yojson x.resource_name));
    ]

let download_default_key_pair_request_to_yojson = unit_to_yojson

let disable_add_on_request_to_yojson (x : disable_add_on_request) =
  assoc_to_yojson
    [
      ("resourceName", Some (resource_name_to_yojson x.resource_name));
      ("addOnType", Some (add_on_type_to_yojson x.add_on_type));
    ]

let detach_static_ip_request_to_yojson (x : detach_static_ip_request) =
  assoc_to_yojson [ ("staticIpName", Some (resource_name_to_yojson x.static_ip_name)) ]

let detach_instances_from_load_balancer_request_to_yojson
    (x : detach_instances_from_load_balancer_request) =
  assoc_to_yojson
    [
      ("instanceNames", Some (resource_name_list_to_yojson x.instance_names));
      ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name));
    ]

let detach_disk_request_to_yojson (x : detach_disk_request) =
  assoc_to_yojson [ ("diskName", Some (resource_name_to_yojson x.disk_name)) ]

let detach_certificate_from_distribution_request_to_yojson
    (x : detach_certificate_from_distribution_request) =
  assoc_to_yojson [ ("distributionName", Some (resource_name_to_yojson x.distribution_name)) ]

let delete_relational_database_snapshot_request_to_yojson
    (x : delete_relational_database_snapshot_request) =
  assoc_to_yojson
    [
      ( "relationalDatabaseSnapshotName",
        Some (resource_name_to_yojson x.relational_database_snapshot_name) );
    ]

let delete_relational_database_request_to_yojson (x : delete_relational_database_request) =
  assoc_to_yojson
    [
      ( "finalRelationalDatabaseSnapshotName",
        option_to_yojson resource_name_to_yojson x.final_relational_database_snapshot_name );
      ("skipFinalSnapshot", option_to_yojson boolean__to_yojson x.skip_final_snapshot);
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let delete_load_balancer_tls_certificate_request_to_yojson
    (x : delete_load_balancer_tls_certificate_request) =
  assoc_to_yojson
    [
      ("force", option_to_yojson boolean__to_yojson x.force);
      ("certificateName", Some (resource_name_to_yojson x.certificate_name));
      ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name));
    ]

let delete_load_balancer_request_to_yojson (x : delete_load_balancer_request) =
  assoc_to_yojson [ ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name)) ]

let delete_known_host_keys_request_to_yojson (x : delete_known_host_keys_request) =
  assoc_to_yojson [ ("instanceName", Some (resource_name_to_yojson x.instance_name)) ]

let delete_key_pair_request_to_yojson (x : delete_key_pair_request) =
  assoc_to_yojson
    [
      ("expectedFingerprint", option_to_yojson string__to_yojson x.expected_fingerprint);
      ("keyPairName", Some (resource_name_to_yojson x.key_pair_name));
    ]

let delete_instance_snapshot_request_to_yojson (x : delete_instance_snapshot_request) =
  assoc_to_yojson
    [ ("instanceSnapshotName", Some (resource_name_to_yojson x.instance_snapshot_name)) ]

let delete_instance_request_to_yojson (x : delete_instance_request) =
  assoc_to_yojson
    [
      ("forceDeleteAddOns", option_to_yojson boolean__to_yojson x.force_delete_add_ons);
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
    ]

let delete_domain_entry_request_to_yojson (x : delete_domain_entry_request) =
  assoc_to_yojson
    [
      ("domainEntry", Some (domain_entry_to_yojson x.domain_entry));
      ("domainName", Some (domain_name_to_yojson x.domain_name));
    ]

let delete_domain_request_to_yojson (x : delete_domain_request) =
  assoc_to_yojson [ ("domainName", Some (domain_name_to_yojson x.domain_name)) ]

let delete_distribution_request_to_yojson (x : delete_distribution_request) =
  assoc_to_yojson
    [ ("distributionName", option_to_yojson resource_name_to_yojson x.distribution_name) ]

let delete_disk_snapshot_request_to_yojson (x : delete_disk_snapshot_request) =
  assoc_to_yojson [ ("diskSnapshotName", Some (resource_name_to_yojson x.disk_snapshot_name)) ]

let delete_disk_request_to_yojson (x : delete_disk_request) =
  assoc_to_yojson
    [
      ("forceDeleteAddOns", option_to_yojson boolean__to_yojson x.force_delete_add_ons);
      ("diskName", Some (resource_name_to_yojson x.disk_name));
    ]

let delete_container_service_request_to_yojson (x : delete_container_service_request) =
  assoc_to_yojson [ ("serviceName", Some (container_service_name_to_yojson x.service_name)) ]

let delete_container_image_request_to_yojson (x : delete_container_image_request) =
  assoc_to_yojson
    [
      ("image", Some (string__to_yojson x.image));
      ("serviceName", Some (container_service_name_to_yojson x.service_name));
    ]

let delete_contact_method_request_to_yojson (x : delete_contact_method_request) =
  assoc_to_yojson [ ("protocol", Some (contact_protocol_to_yojson x.protocol)) ]

let delete_certificate_request_to_yojson (x : delete_certificate_request) =
  assoc_to_yojson [ ("certificateName", Some (certificate_name_to_yojson x.certificate_name)) ]

let delete_bucket_access_key_request_to_yojson (x : delete_bucket_access_key_request) =
  assoc_to_yojson
    [
      ("accessKeyId", Some (non_empty_string_to_yojson x.access_key_id));
      ("bucketName", Some (bucket_name_to_yojson x.bucket_name));
    ]

let delete_bucket_request_to_yojson (x : delete_bucket_request) =
  assoc_to_yojson
    [
      ("forceDelete", option_to_yojson boolean__to_yojson x.force_delete);
      ("bucketName", Some (bucket_name_to_yojson x.bucket_name));
    ]

let auto_snapshot_date_to_yojson = string_to_yojson

let delete_auto_snapshot_request_to_yojson (x : delete_auto_snapshot_request) =
  assoc_to_yojson
    [
      ("date", Some (auto_snapshot_date_to_yojson x.date));
      ("resourceName", Some (resource_name_to_yojson x.resource_name));
    ]

let delete_alarm_request_to_yojson (x : delete_alarm_request) =
  assoc_to_yojson [ ("alarmName", Some (resource_name_to_yojson x.alarm_name)) ]

let create_relational_database_snapshot_request_to_yojson
    (x : create_relational_database_snapshot_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "relationalDatabaseSnapshotName",
        Some (resource_name_to_yojson x.relational_database_snapshot_name) );
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let create_relational_database_from_snapshot_request_to_yojson
    (x : create_relational_database_from_snapshot_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("useLatestRestorableTime", option_to_yojson boolean__to_yojson x.use_latest_restorable_time);
      ("restoreTime", option_to_yojson iso_date_to_yojson x.restore_time);
      ( "sourceRelationalDatabaseName",
        option_to_yojson resource_name_to_yojson x.source_relational_database_name );
      ( "relationalDatabaseBundleId",
        option_to_yojson string__to_yojson x.relational_database_bundle_id );
      ( "relationalDatabaseSnapshotName",
        option_to_yojson resource_name_to_yojson x.relational_database_snapshot_name );
      ("publiclyAccessible", option_to_yojson boolean__to_yojson x.publicly_accessible);
      ("availabilityZone", option_to_yojson string__to_yojson x.availability_zone);
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let create_relational_database_request_to_yojson (x : create_relational_database_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("publiclyAccessible", option_to_yojson boolean__to_yojson x.publicly_accessible);
      ( "preferredMaintenanceWindow",
        option_to_yojson string__to_yojson x.preferred_maintenance_window );
      ("preferredBackupWindow", option_to_yojson string__to_yojson x.preferred_backup_window);
      ("masterUserPassword", option_to_yojson sensitive_string_to_yojson x.master_user_password);
      ("masterUsername", Some (string__to_yojson x.master_username));
      ("masterDatabaseName", Some (string__to_yojson x.master_database_name));
      ("relationalDatabaseBundleId", Some (string__to_yojson x.relational_database_bundle_id));
      ("relationalDatabaseBlueprintId", Some (string__to_yojson x.relational_database_blueprint_id));
      ("availabilityZone", option_to_yojson string__to_yojson x.availability_zone);
      ("relationalDatabaseName", Some (resource_name_to_yojson x.relational_database_name));
    ]

let domain_name_list_to_yojson tree = list_to_yojson domain_name_to_yojson tree

let create_load_balancer_tls_certificate_request_to_yojson
    (x : create_load_balancer_tls_certificate_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "certificateAlternativeNames",
        option_to_yojson domain_name_list_to_yojson x.certificate_alternative_names );
      ("certificateDomainName", Some (domain_name_to_yojson x.certificate_domain_name));
      ("certificateName", Some (resource_name_to_yojson x.certificate_name));
      ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name));
    ]

let create_load_balancer_request_to_yojson (x : create_load_balancer_request) =
  assoc_to_yojson
    [
      ("tlsPolicyName", option_to_yojson string__to_yojson x.tls_policy_name);
      ("ipAddressType", option_to_yojson ip_address_type_to_yojson x.ip_address_type);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "certificateAlternativeNames",
        option_to_yojson domain_name_list_to_yojson x.certificate_alternative_names );
      ("certificateDomainName", option_to_yojson domain_name_to_yojson x.certificate_domain_name);
      ("certificateName", option_to_yojson resource_name_to_yojson x.certificate_name);
      ("healthCheckPath", option_to_yojson string__to_yojson x.health_check_path);
      ("instancePort", Some (port_to_yojson x.instance_port));
      ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name));
    ]

let create_key_pair_request_to_yojson (x : create_key_pair_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("keyPairName", Some (resource_name_to_yojson x.key_pair_name));
    ]

let create_instance_snapshot_request_to_yojson (x : create_instance_snapshot_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
      ("instanceSnapshotName", Some (resource_name_to_yojson x.instance_snapshot_name));
    ]

let disk_map_to_yojson (x : disk_map) =
  assoc_to_yojson
    [
      ("newDiskName", option_to_yojson resource_name_to_yojson x.new_disk_name);
      ("originalDiskPath", option_to_yojson non_empty_string_to_yojson x.original_disk_path);
    ]

let disk_map_list_to_yojson tree = list_to_yojson disk_map_to_yojson tree

let attached_disk_map_to_yojson tree =
  map_to_yojson resource_name_to_yojson disk_map_list_to_yojson tree

let add_on_request_list_to_yojson tree = list_to_yojson add_on_request_to_yojson tree

let create_instances_from_snapshot_request_to_yojson (x : create_instances_from_snapshot_request) =
  assoc_to_yojson
    [
      ( "useLatestRestorableAutoSnapshot",
        option_to_yojson boolean__to_yojson x.use_latest_restorable_auto_snapshot );
      ("restoreDate", option_to_yojson string__to_yojson x.restore_date);
      ("sourceInstanceName", option_to_yojson string__to_yojson x.source_instance_name);
      ("ipAddressType", option_to_yojson ip_address_type_to_yojson x.ip_address_type);
      ("addOns", option_to_yojson add_on_request_list_to_yojson x.add_ons);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("keyPairName", option_to_yojson resource_name_to_yojson x.key_pair_name);
      ("userData", option_to_yojson string__to_yojson x.user_data);
      ("bundleId", Some (non_empty_string_to_yojson x.bundle_id));
      ("instanceSnapshotName", option_to_yojson resource_name_to_yojson x.instance_snapshot_name);
      ("availabilityZone", Some (string__to_yojson x.availability_zone));
      ("attachedDiskMapping", option_to_yojson attached_disk_map_to_yojson x.attached_disk_mapping);
      ("instanceNames", Some (string_list_to_yojson x.instance_names));
    ]

let create_instances_request_to_yojson (x : create_instances_request) =
  assoc_to_yojson
    [
      ("ipAddressType", option_to_yojson ip_address_type_to_yojson x.ip_address_type);
      ("addOns", option_to_yojson add_on_request_list_to_yojson x.add_ons);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("keyPairName", option_to_yojson resource_name_to_yojson x.key_pair_name);
      ("userData", option_to_yojson string__to_yojson x.user_data);
      ("bundleId", Some (non_empty_string_to_yojson x.bundle_id));
      ("blueprintId", Some (non_empty_string_to_yojson x.blueprint_id));
      ("customImageName", option_to_yojson resource_name_to_yojson x.custom_image_name);
      ("availabilityZone", Some (string__to_yojson x.availability_zone));
      ("instanceNames", Some (string_list_to_yojson x.instance_names));
    ]

let create_gui_session_access_details_request_to_yojson
    (x : create_gui_session_access_details_request) =
  assoc_to_yojson [ ("resourceName", Some (resource_name_to_yojson x.resource_name)) ]

let create_domain_entry_request_to_yojson (x : create_domain_entry_request) =
  assoc_to_yojson
    [
      ("domainEntry", Some (domain_entry_to_yojson x.domain_entry));
      ("domainName", Some (domain_name_to_yojson x.domain_name));
    ]

let create_domain_request_to_yojson (x : create_domain_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("domainName", Some (domain_name_to_yojson x.domain_name));
    ]

let create_distribution_request_to_yojson (x : create_distribution_request) =
  assoc_to_yojson
    [
      ( "viewerMinimumTlsProtocolVersion",
        option_to_yojson viewer_minimum_tls_protocol_version_enum_to_yojson
          x.viewer_minimum_tls_protocol_version );
      ("certificateName", option_to_yojson resource_name_to_yojson x.certificate_name);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ipAddressType", option_to_yojson ip_address_type_to_yojson x.ip_address_type);
      ("bundleId", Some (string__to_yojson x.bundle_id));
      ("cacheBehaviors", option_to_yojson cache_behavior_list_to_yojson x.cache_behaviors);
      ("cacheBehaviorSettings", option_to_yojson cache_settings_to_yojson x.cache_behavior_settings);
      ("defaultCacheBehavior", Some (cache_behavior_to_yojson x.default_cache_behavior));
      ("origin", Some (input_origin_to_yojson x.origin));
      ("distributionName", Some (resource_name_to_yojson x.distribution_name));
    ]

let create_disk_snapshot_request_to_yojson (x : create_disk_snapshot_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("instanceName", option_to_yojson resource_name_to_yojson x.instance_name);
      ("diskSnapshotName", Some (resource_name_to_yojson x.disk_snapshot_name));
      ("diskName", option_to_yojson resource_name_to_yojson x.disk_name);
    ]

let create_disk_from_snapshot_request_to_yojson (x : create_disk_from_snapshot_request) =
  assoc_to_yojson
    [
      ( "useLatestRestorableAutoSnapshot",
        option_to_yojson boolean__to_yojson x.use_latest_restorable_auto_snapshot );
      ("restoreDate", option_to_yojson string__to_yojson x.restore_date);
      ("sourceDiskName", option_to_yojson string__to_yojson x.source_disk_name);
      ("addOns", option_to_yojson add_on_request_list_to_yojson x.add_ons);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("sizeInGb", Some (integer_to_yojson x.size_in_gb));
      ("availabilityZone", Some (non_empty_string_to_yojson x.availability_zone));
      ("diskSnapshotName", option_to_yojson resource_name_to_yojson x.disk_snapshot_name);
      ("diskName", Some (resource_name_to_yojson x.disk_name));
    ]

let create_disk_request_to_yojson (x : create_disk_request) =
  assoc_to_yojson
    [
      ("addOns", option_to_yojson add_on_request_list_to_yojson x.add_ons);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("sizeInGb", Some (integer_to_yojson x.size_in_gb));
      ("availabilityZone", Some (non_empty_string_to_yojson x.availability_zone));
      ("diskName", Some (resource_name_to_yojson x.disk_name));
    ]

let create_container_service_registry_login_request_to_yojson = unit_to_yojson

let endpoint_request_to_yojson (x : endpoint_request) =
  assoc_to_yojson
    [
      ( "healthCheck",
        option_to_yojson container_service_health_check_config_to_yojson x.health_check );
      ("containerPort", Some (integer_to_yojson x.container_port));
      ("containerName", Some (string__to_yojson x.container_name));
    ]

let create_container_service_deployment_request_to_yojson
    (x : create_container_service_deployment_request) =
  assoc_to_yojson
    [
      ("publicEndpoint", option_to_yojson endpoint_request_to_yojson x.public_endpoint);
      ("containers", option_to_yojson container_map_to_yojson x.containers);
      ("serviceName", Some (container_service_name_to_yojson x.service_name));
    ]

let container_service_deployment_request_to_yojson (x : container_service_deployment_request) =
  assoc_to_yojson
    [
      ("publicEndpoint", option_to_yojson endpoint_request_to_yojson x.public_endpoint);
      ("containers", option_to_yojson container_map_to_yojson x.containers);
    ]

let create_container_service_request_to_yojson (x : create_container_service_request) =
  assoc_to_yojson
    [
      ( "privateRegistryAccess",
        option_to_yojson private_registry_access_request_to_yojson x.private_registry_access );
      ("deployment", option_to_yojson container_service_deployment_request_to_yojson x.deployment);
      ( "publicDomainNames",
        option_to_yojson container_service_public_domains_to_yojson x.public_domain_names );
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("scale", Some (container_service_scale_to_yojson x.scale));
      ("power", Some (container_service_power_name_to_yojson x.power));
      ("serviceName", Some (container_service_name_to_yojson x.service_name));
    ]

let create_contact_method_request_to_yojson (x : create_contact_method_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("contactEndpoint", Some (string_max256_to_yojson x.contact_endpoint));
      ("protocol", Some (contact_protocol_to_yojson x.protocol));
    ]

let instance_entry_to_yojson (x : instance_entry) =
  assoc_to_yojson
    [
      ("availabilityZone", Some (string__to_yojson x.availability_zone));
      ("userData", option_to_yojson string__to_yojson x.user_data);
      ("portInfoSource", Some (port_info_source_type_to_yojson x.port_info_source));
      ("instanceType", Some (non_empty_string_to_yojson x.instance_type));
      ("sourceName", Some (resource_name_to_yojson x.source_name));
    ]

let instance_entry_list_to_yojson tree = list_to_yojson instance_entry_to_yojson tree

let create_cloud_formation_stack_request_to_yojson (x : create_cloud_formation_stack_request) =
  assoc_to_yojson [ ("instances", Some (instance_entry_list_to_yojson x.instances)) ]

let create_certificate_request_to_yojson (x : create_certificate_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "subjectAlternativeNames",
        option_to_yojson subject_alternative_name_list_to_yojson x.subject_alternative_names );
      ("domainName", Some (domain_name_to_yojson x.domain_name));
      ("certificateName", Some (certificate_name_to_yojson x.certificate_name));
    ]

let create_bucket_access_key_request_to_yojson (x : create_bucket_access_key_request) =
  assoc_to_yojson [ ("bucketName", Some (bucket_name_to_yojson x.bucket_name)) ]

let create_bucket_request_to_yojson (x : create_bucket_request) =
  assoc_to_yojson
    [
      ("enableObjectVersioning", option_to_yojson boolean__to_yojson x.enable_object_versioning);
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("bundleId", Some (non_empty_string_to_yojson x.bundle_id));
      ("bucketName", Some (bucket_name_to_yojson x.bucket_name));
    ]

let copy_snapshot_request_to_yojson (x : copy_snapshot_request) =
  assoc_to_yojson
    [
      ("sourceRegion", Some (region_name_to_yojson x.source_region));
      ("targetSnapshotName", Some (resource_name_to_yojson x.target_snapshot_name));
      ( "useLatestRestorableAutoSnapshot",
        option_to_yojson boolean__to_yojson x.use_latest_restorable_auto_snapshot );
      ("restoreDate", option_to_yojson string__to_yojson x.restore_date);
      ("sourceResourceName", option_to_yojson string__to_yojson x.source_resource_name);
      ("sourceSnapshotName", option_to_yojson resource_name_to_yojson x.source_snapshot_name);
    ]

let close_instance_public_ports_request_to_yojson (x : close_instance_public_ports_request) =
  assoc_to_yojson
    [
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
      ("portInfo", Some (port_info_to_yojson x.port_info));
    ]

let attach_static_ip_request_to_yojson (x : attach_static_ip_request) =
  assoc_to_yojson
    [
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
      ("staticIpName", Some (resource_name_to_yojson x.static_ip_name));
    ]

let attach_load_balancer_tls_certificate_request_to_yojson
    (x : attach_load_balancer_tls_certificate_request) =
  assoc_to_yojson
    [
      ("certificateName", Some (resource_name_to_yojson x.certificate_name));
      ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name));
    ]

let attach_instances_to_load_balancer_request_to_yojson
    (x : attach_instances_to_load_balancer_request) =
  assoc_to_yojson
    [
      ("instanceNames", Some (resource_name_list_to_yojson x.instance_names));
      ("loadBalancerName", Some (resource_name_to_yojson x.load_balancer_name));
    ]

let attach_disk_request_to_yojson (x : attach_disk_request) =
  assoc_to_yojson
    [
      ("autoMounting", option_to_yojson boolean__to_yojson x.auto_mounting);
      ("diskPath", Some (non_empty_string_to_yojson x.disk_path));
      ("instanceName", Some (resource_name_to_yojson x.instance_name));
      ("diskName", Some (resource_name_to_yojson x.disk_name));
    ]

let attach_certificate_to_distribution_request_to_yojson
    (x : attach_certificate_to_distribution_request) =
  assoc_to_yojson
    [
      ("certificateName", Some (resource_name_to_yojson x.certificate_name));
      ("distributionName", Some (resource_name_to_yojson x.distribution_name));
    ]

let allocate_static_ip_request_to_yojson (x : allocate_static_ip_request) =
  assoc_to_yojson [ ("staticIpName", Some (resource_name_to_yojson x.static_ip_name)) ]
