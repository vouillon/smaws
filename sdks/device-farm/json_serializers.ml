open Smaws_Lib.Json.SerializeHelpers
open Types

let subnet_id_to_yojson = string_to_yojson
let vpc_subnet_ids_to_yojson tree = list_to_yojson subnet_id_to_yojson tree
let security_group_id_to_yojson = string_to_yojson
let vpc_security_group_ids_to_yojson tree = list_to_yojson security_group_id_to_yojson tree
let non_empty_string_to_yojson = string_to_yojson

let vpc_config_to_yojson (x : vpc_config) =
  assoc_to_yojson
    [
      ("vpcId", Some (non_empty_string_to_yojson x.vpc_id));
      ("subnetIds", Some (vpc_subnet_ids_to_yojson x.subnet_ids));
      ("securityGroupIds", Some (vpc_security_group_ids_to_yojson x.security_group_ids));
    ]

let video_capture_to_yojson = bool_to_yojson
let vpce_service_name_to_yojson = string_to_yojson
let amazon_resource_name_to_yojson = string_to_yojson
let vpce_configuration_name_to_yojson = string_to_yojson
let service_dns_name_to_yojson = string_to_yojson
let vpce_configuration_description_to_yojson = string_to_yojson
let name_to_yojson = string_to_yojson
let date_time_to_yojson = timestamp_epoch_seconds_to_yojson

let upload_type_to_yojson (x : upload_type) =
  match x with
  | XCTEST_UI_TEST_SPEC -> `String "XCTEST_UI_TEST_SPEC"
  | INSTRUMENTATION_TEST_SPEC -> `String "INSTRUMENTATION_TEST_SPEC"
  | APPIUM_WEB_RUBY_TEST_SPEC -> `String "APPIUM_WEB_RUBY_TEST_SPEC"
  | APPIUM_WEB_NODE_TEST_SPEC -> `String "APPIUM_WEB_NODE_TEST_SPEC"
  | APPIUM_WEB_PYTHON_TEST_SPEC -> `String "APPIUM_WEB_PYTHON_TEST_SPEC"
  | APPIUM_WEB_JAVA_TESTNG_TEST_SPEC -> `String "APPIUM_WEB_JAVA_TESTNG_TEST_SPEC"
  | APPIUM_WEB_JAVA_JUNIT_TEST_SPEC -> `String "APPIUM_WEB_JAVA_JUNIT_TEST_SPEC"
  | APPIUM_RUBY_TEST_SPEC -> `String "APPIUM_RUBY_TEST_SPEC"
  | APPIUM_NODE_TEST_SPEC -> `String "APPIUM_NODE_TEST_SPEC"
  | APPIUM_PYTHON_TEST_SPEC -> `String "APPIUM_PYTHON_TEST_SPEC"
  | APPIUM_JAVA_TESTNG_TEST_SPEC -> `String "APPIUM_JAVA_TESTNG_TEST_SPEC"
  | APPIUM_JAVA_JUNIT_TEST_SPEC -> `String "APPIUM_JAVA_JUNIT_TEST_SPEC"
  | XCTEST_UI_TEST_PACKAGE -> `String "XCTEST_UI_TEST_PACKAGE"
  | XCTEST_TEST_PACKAGE -> `String "XCTEST_TEST_PACKAGE"
  | UIAUTOMATOR_TEST_PACKAGE -> `String "UIAUTOMATOR_TEST_PACKAGE"
  | UIAUTOMATION_TEST_PACKAGE -> `String "UIAUTOMATION_TEST_PACKAGE"
  | INSTRUMENTATION_TEST_PACKAGE -> `String "INSTRUMENTATION_TEST_PACKAGE"
  | CALABASH_TEST_PACKAGE -> `String "CALABASH_TEST_PACKAGE"
  | APPIUM_WEB_RUBY_TEST_PACKAGE -> `String "APPIUM_WEB_RUBY_TEST_PACKAGE"
  | APPIUM_WEB_NODE_TEST_PACKAGE -> `String "APPIUM_WEB_NODE_TEST_PACKAGE"
  | APPIUM_WEB_PYTHON_TEST_PACKAGE -> `String "APPIUM_WEB_PYTHON_TEST_PACKAGE"
  | APPIUM_WEB_JAVA_TESTNG_TEST_PACKAGE -> `String "APPIUM_WEB_JAVA_TESTNG_TEST_PACKAGE"
  | APPIUM_WEB_JAVA_JUNIT_TEST_PACKAGE -> `String "APPIUM_WEB_JAVA_JUNIT_TEST_PACKAGE"
  | APPIUM_RUBY_TEST_PACKAGE -> `String "APPIUM_RUBY_TEST_PACKAGE"
  | APPIUM_NODE_TEST_PACKAGE -> `String "APPIUM_NODE_TEST_PACKAGE"
  | APPIUM_PYTHON_TEST_PACKAGE -> `String "APPIUM_PYTHON_TEST_PACKAGE"
  | APPIUM_JAVA_TESTNG_TEST_PACKAGE -> `String "APPIUM_JAVA_TESTNG_TEST_PACKAGE"
  | APPIUM_JAVA_JUNIT_TEST_PACKAGE -> `String "APPIUM_JAVA_JUNIT_TEST_PACKAGE"
  | EXTERNAL_DATA -> `String "EXTERNAL_DATA"
  | WEB_APP -> `String "WEB_APP"
  | IOS_APP -> `String "IOS_APP"
  | ANDROID_APP -> `String "ANDROID_APP"
  | Unknown_value v -> `String v

let content_type_to_yojson = string_to_yojson
let message_to_yojson = string_to_yojson

let update_vpce_configuration_request_to_yojson (x : update_vpce_configuration_request) =
  assoc_to_yojson
    [
      ( "vpceConfigurationDescription",
        option_to_yojson vpce_configuration_description_to_yojson x.vpce_configuration_description
      );
      ("serviceDnsName", option_to_yojson service_dns_name_to_yojson x.service_dns_name);
      ("vpceServiceName", option_to_yojson vpce_service_name_to_yojson x.vpce_service_name);
      ( "vpceConfigurationName",
        option_to_yojson vpce_configuration_name_to_yojson x.vpce_configuration_name );
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let boolean__to_yojson = bool_to_yojson

let update_upload_request_to_yojson (x : update_upload_request) =
  assoc_to_yojson
    [
      ("editContent", option_to_yojson boolean__to_yojson x.edit_content);
      ("contentType", option_to_yojson content_type_to_yojson x.content_type);
      ("name", option_to_yojson name_to_yojson x.name);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let device_farm_arn_to_yojson = string_to_yojson
let string__to_yojson = string_to_yojson
let security_group_ids_to_yojson tree = list_to_yojson non_empty_string_to_yojson tree
let subnet_ids_to_yojson tree = list_to_yojson non_empty_string_to_yojson tree

let test_grid_vpc_config_to_yojson (x : test_grid_vpc_config) =
  assoc_to_yojson
    [
      ("vpcId", Some (non_empty_string_to_yojson x.vpc_id));
      ("subnetIds", Some (subnet_ids_to_yojson x.subnet_ids));
      ("securityGroupIds", Some (security_group_ids_to_yojson x.security_group_ids));
    ]

let resource_name_to_yojson = string_to_yojson
let resource_description_to_yojson = string_to_yojson

let update_test_grid_project_request_to_yojson (x : update_test_grid_project_request) =
  assoc_to_yojson
    [
      ("vpcConfig", option_to_yojson test_grid_vpc_config_to_yojson x.vpc_config);
      ("description", option_to_yojson resource_description_to_yojson x.description);
      ("name", option_to_yojson resource_name_to_yojson x.name);
      ("projectArn", Some (device_farm_arn_to_yojson x.project_arn));
    ]

let job_timeout_minutes_to_yojson = int_to_yojson
let environment_variable_name_to_yojson = string_to_yojson
let environment_variable_value_to_yojson = string_to_yojson

let environment_variable_to_yojson (x : environment_variable) =
  assoc_to_yojson
    [
      ("value", Some (environment_variable_value_to_yojson x.value));
      ("name", Some (environment_variable_name_to_yojson x.name));
    ]

let environment_variables_to_yojson tree = list_to_yojson environment_variable_to_yojson tree
let amazon_role_resource_name_to_yojson = string_to_yojson

let update_project_request_to_yojson (x : update_project_request) =
  assoc_to_yojson
    [
      ("executionRoleArn", option_to_yojson amazon_role_resource_name_to_yojson x.execution_role_arn);
      ( "environmentVariables",
        option_to_yojson environment_variables_to_yojson x.environment_variables );
      ("vpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ( "defaultJobTimeoutMinutes",
        option_to_yojson job_timeout_minutes_to_yojson x.default_job_timeout_minutes );
      ("name", option_to_yojson name_to_yojson x.name);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let network_profile_type_to_yojson (x : network_profile_type) =
  match x with
  | PRIVATE -> `String "PRIVATE"
  | CURATED -> `String "CURATED"
  | Unknown_value v -> `String v

let long_to_yojson = long_to_yojson
let percent_integer_to_yojson = int_to_yojson

let update_network_profile_request_to_yojson (x : update_network_profile_request) =
  assoc_to_yojson
    [
      ("downlinkLossPercent", option_to_yojson percent_integer_to_yojson x.downlink_loss_percent);
      ("uplinkLossPercent", option_to_yojson percent_integer_to_yojson x.uplink_loss_percent);
      ("downlinkJitterMs", option_to_yojson long_to_yojson x.downlink_jitter_ms);
      ("uplinkJitterMs", option_to_yojson long_to_yojson x.uplink_jitter_ms);
      ("downlinkDelayMs", option_to_yojson long_to_yojson x.downlink_delay_ms);
      ("uplinkDelayMs", option_to_yojson long_to_yojson x.uplink_delay_ms);
      ("downlinkBandwidthBits", option_to_yojson long_to_yojson x.downlink_bandwidth_bits);
      ("uplinkBandwidthBits", option_to_yojson long_to_yojson x.uplink_bandwidth_bits);
      ("type", option_to_yojson network_profile_type_to_yojson x.type_);
      ("description", option_to_yojson message_to_yojson x.description);
      ("name", option_to_yojson name_to_yojson x.name);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let package_ids_to_yojson tree = list_to_yojson string__to_yojson tree

let update_instance_profile_request_to_yojson (x : update_instance_profile_request) =
  assoc_to_yojson
    [
      ("rebootAfterUse", option_to_yojson boolean__to_yojson x.reboot_after_use);
      ( "excludeAppPackagesFromCleanup",
        option_to_yojson package_ids_to_yojson x.exclude_app_packages_from_cleanup );
      ("packageCleanup", option_to_yojson boolean__to_yojson x.package_cleanup);
      ("description", option_to_yojson message_to_yojson x.description);
      ("name", option_to_yojson name_to_yojson x.name);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let device_pool_type_to_yojson (x : device_pool_type) =
  match x with
  | PRIVATE -> `String "PRIVATE"
  | CURATED -> `String "CURATED"
  | Unknown_value v -> `String v

let device_attribute_to_yojson (x : device_attribute) =
  match x with
  | AVAILABILITY -> `String "AVAILABILITY"
  | MODEL -> `String "MODEL"
  | OS_VERSION -> `String "OS_VERSION"
  | FLEET_TYPE -> `String "FLEET_TYPE"
  | INSTANCE_LABELS -> `String "INSTANCE_LABELS"
  | INSTANCE_ARN -> `String "INSTANCE_ARN"
  | APPIUM_VERSION -> `String "APPIUM_VERSION"
  | REMOTE_DEBUG_ENABLED -> `String "REMOTE_DEBUG_ENABLED"
  | REMOTE_ACCESS_ENABLED -> `String "REMOTE_ACCESS_ENABLED"
  | MANUFACTURER -> `String "MANUFACTURER"
  | FORM_FACTOR -> `String "FORM_FACTOR"
  | PLATFORM -> `String "PLATFORM"
  | ARN -> `String "ARN"
  | Unknown_value v -> `String v

let rule_operator_to_yojson (x : rule_operator) =
  match x with
  | CONTAINS -> `String "CONTAINS"
  | NOT_IN -> `String "NOT_IN"
  | IN -> `String "IN"
  | GREATER_THAN_OR_EQUALS -> `String "GREATER_THAN_OR_EQUALS"
  | GREATER_THAN -> `String "GREATER_THAN"
  | LESS_THAN_OR_EQUALS -> `String "LESS_THAN_OR_EQUALS"
  | LESS_THAN -> `String "LESS_THAN"
  | EQUALS -> `String "EQUALS"
  | Unknown_value v -> `String v

let rule_to_yojson (x : rule) =
  assoc_to_yojson
    [
      ("value", option_to_yojson string__to_yojson x.value);
      ("operator", option_to_yojson rule_operator_to_yojson x.operator);
      ("attribute", option_to_yojson device_attribute_to_yojson x.attribute);
    ]

let rules_to_yojson tree = list_to_yojson rule_to_yojson tree
let integer_to_yojson = int_to_yojson

let update_device_pool_request_to_yojson (x : update_device_pool_request) =
  assoc_to_yojson
    [
      ("clearMaxDevices", option_to_yojson boolean__to_yojson x.clear_max_devices);
      ("maxDevices", option_to_yojson integer_to_yojson x.max_devices);
      ("rules", option_to_yojson rules_to_yojson x.rules);
      ("description", option_to_yojson message_to_yojson x.description);
      ("name", option_to_yojson name_to_yojson x.name);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let instance_labels_to_yojson tree = list_to_yojson string__to_yojson tree

let update_device_instance_request_to_yojson (x : update_device_instance_request) =
  assoc_to_yojson
    [
      ("labels", option_to_yojson instance_labels_to_yojson x.labels);
      ("profileArn", option_to_yojson amazon_resource_name_to_yojson x.profile_arn);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let tag_key_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceARN", Some (device_farm_arn_to_yojson x.resource_ar_n));
    ]

let double_to_yojson = double_to_yojson

let test_type_to_yojson (x : test_type) =
  match x with
  | XCTEST_UI -> `String "XCTEST_UI"
  | XCTEST -> `String "XCTEST"
  | INSTRUMENTATION -> `String "INSTRUMENTATION"
  | APPIUM_WEB_RUBY -> `String "APPIUM_WEB_RUBY"
  | APPIUM_WEB_NODE -> `String "APPIUM_WEB_NODE"
  | APPIUM_WEB_PYTHON -> `String "APPIUM_WEB_PYTHON"
  | APPIUM_WEB_JAVA_TESTNG -> `String "APPIUM_WEB_JAVA_TESTNG"
  | APPIUM_WEB_JAVA_JUNIT -> `String "APPIUM_WEB_JAVA_JUNIT"
  | APPIUM_RUBY -> `String "APPIUM_RUBY"
  | APPIUM_NODE -> `String "APPIUM_NODE"
  | APPIUM_PYTHON -> `String "APPIUM_PYTHON"
  | APPIUM_JAVA_TESTNG -> `String "APPIUM_JAVA_TESTNG"
  | APPIUM_JAVA_JUNIT -> `String "APPIUM_JAVA_JUNIT"
  | BUILTIN_FUZZ -> `String "BUILTIN_FUZZ"
  | Unknown_value v -> `String v

let test_parameters_to_yojson tree = map_to_yojson string__to_yojson string__to_yojson tree
let test_grid_url_expires_in_seconds_input_to_yojson = int_to_yojson

let test_grid_session_status_to_yojson (x : test_grid_session_status) =
  match x with
  | ERRORED -> `String "ERRORED"
  | CLOSED -> `String "CLOSED"
  | ACTIVE -> `String "ACTIVE"
  | Unknown_value v -> `String v

let test_grid_session_artifact_category_to_yojson (x : test_grid_session_artifact_category) =
  match x with LOG -> `String "LOG" | VIDEO -> `String "VIDEO" | Unknown_value v -> `String v

let tag_value_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [ ("Value", Some (tag_value_to_yojson x.value)); ("Key", Some (tag_key_to_yojson x.key)) ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceARN", Some (device_farm_arn_to_yojson x.resource_ar_n));
    ]

let billing_method_to_yojson (x : billing_method) =
  match x with
  | UNMETERED -> `String "UNMETERED"
  | METERED -> `String "METERED"
  | Unknown_value v -> `String v

let device_proxy_host_to_yojson = string_to_yojson
let device_proxy_port_to_yojson = int_to_yojson

let device_proxy_to_yojson (x : device_proxy) =
  assoc_to_yojson
    [
      ("port", Some (device_proxy_port_to_yojson x.port));
      ("host", Some (device_proxy_host_to_yojson x.host));
    ]

let radios_to_yojson (x : radios) =
  assoc_to_yojson
    [
      ("gps", option_to_yojson boolean__to_yojson x.gps);
      ("nfc", option_to_yojson boolean__to_yojson x.nfc);
      ("bluetooth", option_to_yojson boolean__to_yojson x.bluetooth);
      ("wifi", option_to_yojson boolean__to_yojson x.wifi);
    ]

let location_to_yojson (x : location) =
  assoc_to_yojson
    [
      ("longitude", Some (double_to_yojson x.longitude));
      ("latitude", Some (double_to_yojson x.latitude));
    ]

let ios_paths_to_yojson tree = list_to_yojson string__to_yojson tree
let android_paths_to_yojson tree = list_to_yojson string__to_yojson tree
let device_host_paths_to_yojson tree = list_to_yojson string__to_yojson tree

let customer_artifact_paths_to_yojson (x : customer_artifact_paths) =
  assoc_to_yojson
    [
      ("deviceHostPaths", option_to_yojson device_host_paths_to_yojson x.device_host_paths);
      ("androidPaths", option_to_yojson android_paths_to_yojson x.android_paths);
      ("iosPaths", option_to_yojson ios_paths_to_yojson x.ios_paths);
    ]

let skip_app_resign_to_yojson = bool_to_yojson

let device_filter_attribute_to_yojson (x : device_filter_attribute) =
  match x with
  | FLEET_TYPE -> `String "FLEET_TYPE"
  | INSTANCE_LABELS -> `String "INSTANCE_LABELS"
  | INSTANCE_ARN -> `String "INSTANCE_ARN"
  | REMOTE_DEBUG_ENABLED -> `String "REMOTE_DEBUG_ENABLED"
  | REMOTE_ACCESS_ENABLED -> `String "REMOTE_ACCESS_ENABLED"
  | MANUFACTURER -> `String "MANUFACTURER"
  | FORM_FACTOR -> `String "FORM_FACTOR"
  | AVAILABILITY -> `String "AVAILABILITY"
  | MODEL -> `String "MODEL"
  | OS_VERSION -> `String "OS_VERSION"
  | PLATFORM -> `String "PLATFORM"
  | ARN -> `String "ARN"
  | Unknown_value v -> `String v

let device_filter_values_to_yojson tree = list_to_yojson string__to_yojson tree

let device_filter_to_yojson (x : device_filter) =
  assoc_to_yojson
    [
      ("values", Some (device_filter_values_to_yojson x.values));
      ("operator", Some (rule_operator_to_yojson x.operator));
      ("attribute", Some (device_filter_attribute_to_yojson x.attribute));
    ]

let device_filters_to_yojson tree = list_to_yojson device_filter_to_yojson tree

let stop_run_request_to_yojson (x : stop_run_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let interaction_mode_to_yojson (x : interaction_mode) =
  match x with
  | VIDEO_ONLY -> `String "VIDEO_ONLY"
  | NO_VIDEO -> `String "NO_VIDEO"
  | INTERACTIVE -> `String "INTERACTIVE"
  | Unknown_value v -> `String v

let stop_remote_access_session_request_to_yojson (x : stop_remote_access_session_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let stop_job_request_to_yojson (x : stop_job_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let filter_to_yojson = string_to_yojson

let schedule_run_test_to_yojson (x : schedule_run_test) =
  assoc_to_yojson
    [
      ("parameters", option_to_yojson test_parameters_to_yojson x.parameters);
      ("filter", option_to_yojson filter_to_yojson x.filter);
      ("testSpecArn", option_to_yojson amazon_resource_name_to_yojson x.test_spec_arn);
      ("testPackageArn", option_to_yojson amazon_resource_name_to_yojson x.test_package_arn);
      ("type", Some (test_type_to_yojson x.type_));
    ]

let device_selection_configuration_to_yojson (x : device_selection_configuration) =
  assoc_to_yojson
    [
      ("maxDevices", Some (integer_to_yojson x.max_devices));
      ("filters", Some (device_filters_to_yojson x.filters));
    ]

let amazon_resource_names_to_yojson tree = list_to_yojson amazon_resource_name_to_yojson tree

let schedule_run_configuration_to_yojson (x : schedule_run_configuration) =
  assoc_to_yojson
    [
      ("executionRoleArn", option_to_yojson amazon_role_resource_name_to_yojson x.execution_role_arn);
      ( "environmentVariables",
        option_to_yojson environment_variables_to_yojson x.environment_variables );
      ("billingMethod", option_to_yojson billing_method_to_yojson x.billing_method);
      ("auxiliaryApps", option_to_yojson amazon_resource_names_to_yojson x.auxiliary_apps);
      ("radios", option_to_yojson radios_to_yojson x.radios);
      ( "customerArtifactPaths",
        option_to_yojson customer_artifact_paths_to_yojson x.customer_artifact_paths );
      ("deviceProxy", option_to_yojson device_proxy_to_yojson x.device_proxy);
      ( "vpceConfigurationArns",
        option_to_yojson amazon_resource_names_to_yojson x.vpce_configuration_arns );
      ("location", option_to_yojson location_to_yojson x.location);
      ("locale", option_to_yojson string__to_yojson x.locale);
      ("networkProfileArn", option_to_yojson amazon_resource_name_to_yojson x.network_profile_arn);
      ( "extraDataPackageArn",
        option_to_yojson amazon_resource_name_to_yojson x.extra_data_package_arn );
    ]

let accounts_cleanup_to_yojson = bool_to_yojson
let app_packages_cleanup_to_yojson = bool_to_yojson

let execution_configuration_to_yojson (x : execution_configuration) =
  assoc_to_yojson
    [
      ("skipAppResign", option_to_yojson skip_app_resign_to_yojson x.skip_app_resign);
      ("videoCapture", option_to_yojson video_capture_to_yojson x.video_capture);
      ("appPackagesCleanup", option_to_yojson app_packages_cleanup_to_yojson x.app_packages_cleanup);
      ("accountsCleanup", option_to_yojson accounts_cleanup_to_yojson x.accounts_cleanup);
      ("jobTimeoutMinutes", option_to_yojson job_timeout_minutes_to_yojson x.job_timeout_minutes);
    ]

let schedule_run_request_to_yojson (x : schedule_run_request) =
  assoc_to_yojson
    [
      ( "executionConfiguration",
        option_to_yojson execution_configuration_to_yojson x.execution_configuration );
      ("configuration", option_to_yojson schedule_run_configuration_to_yojson x.configuration);
      ("test", Some (schedule_run_test_to_yojson x.test));
      ("name", option_to_yojson name_to_yojson x.name);
      ( "deviceSelectionConfiguration",
        option_to_yojson device_selection_configuration_to_yojson x.device_selection_configuration
      );
      ("devicePoolArn", option_to_yojson amazon_resource_name_to_yojson x.device_pool_arn);
      ("appArn", option_to_yojson amazon_resource_name_to_yojson x.app_arn);
      ("projectArn", Some (amazon_resource_name_to_yojson x.project_arn));
    ]

let resource_id_to_yojson = string_to_yojson
let offering_identifier_to_yojson = string_to_yojson
let offering_promotion_identifier_to_yojson = string_to_yojson

let renew_offering_request_to_yojson (x : renew_offering_request) =
  assoc_to_yojson
    [
      ("quantity", Some (integer_to_yojson x.quantity));
      ("offeringId", Some (offering_identifier_to_yojson x.offering_id));
    ]

let purchase_offering_request_to_yojson (x : purchase_offering_request) =
  assoc_to_yojson
    [
      ( "offeringPromotionId",
        option_to_yojson offering_promotion_identifier_to_yojson x.offering_promotion_id );
      ("quantity", Some (integer_to_yojson x.quantity));
      ("offeringId", Some (offering_identifier_to_yojson x.offering_id));
    ]

let pagination_token_to_yojson = string_to_yojson
let max_page_size_to_yojson = int_to_yojson

let list_vpce_configurations_request_to_yojson (x : list_vpce_configurations_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson integer_to_yojson x.max_results);
    ]

let list_uploads_request_to_yojson (x : list_uploads_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("type", option_to_yojson upload_type_to_yojson x.type_);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let list_unique_problems_request_to_yojson (x : list_unique_problems_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let list_tests_request_to_yojson (x : list_tests_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let list_test_grid_sessions_request_to_yojson (x : list_test_grid_sessions_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResult", option_to_yojson max_page_size_to_yojson x.max_result);
      ("endTimeBefore", option_to_yojson date_time_to_yojson x.end_time_before);
      ("endTimeAfter", option_to_yojson date_time_to_yojson x.end_time_after);
      ("creationTimeBefore", option_to_yojson date_time_to_yojson x.creation_time_before);
      ("creationTimeAfter", option_to_yojson date_time_to_yojson x.creation_time_after);
      ("status", option_to_yojson test_grid_session_status_to_yojson x.status);
      ("projectArn", Some (device_farm_arn_to_yojson x.project_arn));
    ]

let list_test_grid_session_artifacts_request_to_yojson
    (x : list_test_grid_session_artifacts_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResult", option_to_yojson max_page_size_to_yojson x.max_result);
      ("type", option_to_yojson test_grid_session_artifact_category_to_yojson x.type_);
      ("sessionArn", Some (device_farm_arn_to_yojson x.session_arn));
    ]

let list_test_grid_session_actions_request_to_yojson (x : list_test_grid_session_actions_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResult", option_to_yojson max_page_size_to_yojson x.max_result);
      ("sessionArn", Some (device_farm_arn_to_yojson x.session_arn));
    ]

let list_test_grid_projects_request_to_yojson (x : list_test_grid_projects_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResult", option_to_yojson max_page_size_to_yojson x.max_result);
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("ResourceARN", Some (device_farm_arn_to_yojson x.resource_ar_n)) ]

let list_suites_request_to_yojson (x : list_suites_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let list_samples_request_to_yojson (x : list_samples_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let list_runs_request_to_yojson (x : list_runs_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let list_remote_access_sessions_request_to_yojson (x : list_remote_access_sessions_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let list_projects_request_to_yojson (x : list_projects_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("arn", option_to_yojson amazon_resource_name_to_yojson x.arn);
    ]

let list_offerings_request_to_yojson (x : list_offerings_request) =
  assoc_to_yojson [ ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token) ]

let list_offering_transactions_request_to_yojson (x : list_offering_transactions_request) =
  assoc_to_yojson [ ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token) ]

let list_offering_promotions_request_to_yojson (x : list_offering_promotions_request) =
  assoc_to_yojson [ ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token) ]

let list_network_profiles_request_to_yojson (x : list_network_profiles_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("type", option_to_yojson network_profile_type_to_yojson x.type_);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let list_jobs_request_to_yojson (x : list_jobs_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let list_instance_profiles_request_to_yojson (x : list_instance_profiles_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson integer_to_yojson x.max_results);
    ]

let list_devices_request_to_yojson (x : list_devices_request) =
  assoc_to_yojson
    [
      ("filters", option_to_yojson device_filters_to_yojson x.filters);
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("arn", option_to_yojson amazon_resource_name_to_yojson x.arn);
    ]

let list_device_pools_request_to_yojson (x : list_device_pools_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("type", option_to_yojson device_pool_type_to_yojson x.type_);
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let list_device_instances_request_to_yojson (x : list_device_instances_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson integer_to_yojson x.max_results);
    ]

let artifact_category_to_yojson (x : artifact_category) =
  match x with
  | LOG -> `String "LOG"
  | FILE -> `String "FILE"
  | SCREENSHOT -> `String "SCREENSHOT"
  | Unknown_value v -> `String v

let list_artifacts_request_to_yojson (x : list_artifacts_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token);
      ("type", Some (artifact_category_to_yojson x.type_));
      ("arn", Some (amazon_resource_name_to_yojson x.arn));
    ]

let install_to_remote_access_session_request_to_yojson
    (x : install_to_remote_access_session_request) =
  assoc_to_yojson
    [
      ("appArn", Some (amazon_resource_name_to_yojson x.app_arn));
      ("remoteAccessSessionArn", Some (amazon_resource_name_to_yojson x.remote_access_session_arn));
    ]

let get_vpce_configuration_request_to_yojson (x : get_vpce_configuration_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_upload_request_to_yojson (x : get_upload_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_test_request_to_yojson (x : get_test_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_test_grid_session_request_to_yojson (x : get_test_grid_session_request) =
  assoc_to_yojson
    [
      ("sessionArn", option_to_yojson device_farm_arn_to_yojson x.session_arn);
      ("sessionId", option_to_yojson resource_id_to_yojson x.session_id);
      ("projectArn", option_to_yojson device_farm_arn_to_yojson x.project_arn);
    ]

let get_test_grid_project_request_to_yojson (x : get_test_grid_project_request) =
  assoc_to_yojson [ ("projectArn", Some (device_farm_arn_to_yojson x.project_arn)) ]

let get_suite_request_to_yojson (x : get_suite_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_run_request_to_yojson (x : get_run_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_remote_access_session_request_to_yojson (x : get_remote_access_session_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_project_request_to_yojson (x : get_project_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_offering_status_request_to_yojson (x : get_offering_status_request) =
  assoc_to_yojson [ ("nextToken", option_to_yojson pagination_token_to_yojson x.next_token) ]

let get_network_profile_request_to_yojson (x : get_network_profile_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_job_request_to_yojson (x : get_job_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_instance_profile_request_to_yojson (x : get_instance_profile_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_device_request_to_yojson (x : get_device_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_device_pool_request_to_yojson (x : get_device_pool_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_device_pool_compatibility_request_to_yojson (x : get_device_pool_compatibility_request) =
  assoc_to_yojson
    [
      ("projectArn", option_to_yojson amazon_resource_name_to_yojson x.project_arn);
      ("configuration", option_to_yojson schedule_run_configuration_to_yojson x.configuration);
      ("test", option_to_yojson schedule_run_test_to_yojson x.test);
      ("testType", option_to_yojson test_type_to_yojson x.test_type);
      ("appArn", option_to_yojson amazon_resource_name_to_yojson x.app_arn);
      ("devicePoolArn", Some (amazon_resource_name_to_yojson x.device_pool_arn));
    ]

let get_device_instance_request_to_yojson (x : get_device_instance_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let get_account_settings_request_to_yojson = unit_to_yojson

let delete_vpce_configuration_request_to_yojson (x : delete_vpce_configuration_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let delete_upload_request_to_yojson (x : delete_upload_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let delete_test_grid_project_request_to_yojson (x : delete_test_grid_project_request) =
  assoc_to_yojson [ ("projectArn", Some (device_farm_arn_to_yojson x.project_arn)) ]

let delete_run_request_to_yojson (x : delete_run_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let delete_remote_access_session_request_to_yojson (x : delete_remote_access_session_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let delete_project_request_to_yojson (x : delete_project_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let delete_network_profile_request_to_yojson (x : delete_network_profile_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let delete_instance_profile_request_to_yojson (x : delete_instance_profile_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let delete_device_pool_request_to_yojson (x : delete_device_pool_request) =
  assoc_to_yojson [ ("arn", Some (amazon_resource_name_to_yojson x.arn)) ]

let create_vpce_configuration_request_to_yojson (x : create_vpce_configuration_request) =
  assoc_to_yojson
    [
      ( "vpceConfigurationDescription",
        option_to_yojson vpce_configuration_description_to_yojson x.vpce_configuration_description
      );
      ("serviceDnsName", Some (service_dns_name_to_yojson x.service_dns_name));
      ("vpceServiceName", Some (vpce_service_name_to_yojson x.vpce_service_name));
      ("vpceConfigurationName", Some (vpce_configuration_name_to_yojson x.vpce_configuration_name));
    ]

let create_upload_request_to_yojson (x : create_upload_request) =
  assoc_to_yojson
    [
      ("contentType", option_to_yojson content_type_to_yojson x.content_type);
      ("type", Some (upload_type_to_yojson x.type_));
      ("name", Some (name_to_yojson x.name));
      ("projectArn", Some (amazon_resource_name_to_yojson x.project_arn));
    ]

let create_test_grid_url_request_to_yojson (x : create_test_grid_url_request) =
  assoc_to_yojson
    [
      ( "expiresInSeconds",
        Some (test_grid_url_expires_in_seconds_input_to_yojson x.expires_in_seconds) );
      ("projectArn", Some (device_farm_arn_to_yojson x.project_arn));
    ]

let create_test_grid_project_request_to_yojson (x : create_test_grid_project_request) =
  assoc_to_yojson
    [
      ("vpcConfig", option_to_yojson test_grid_vpc_config_to_yojson x.vpc_config);
      ("description", option_to_yojson resource_description_to_yojson x.description);
      ("name", Some (resource_name_to_yojson x.name));
    ]

let auxiliary_app_arn_list_to_yojson tree = list_to_yojson amazon_resource_name_to_yojson tree

let create_remote_access_session_configuration_to_yojson
    (x : create_remote_access_session_configuration) =
  assoc_to_yojson
    [
      ("deviceProxy", option_to_yojson device_proxy_to_yojson x.device_proxy);
      ( "vpceConfigurationArns",
        option_to_yojson amazon_resource_names_to_yojson x.vpce_configuration_arns );
      ("billingMethod", option_to_yojson billing_method_to_yojson x.billing_method);
      ("auxiliaryApps", option_to_yojson auxiliary_app_arn_list_to_yojson x.auxiliary_apps);
    ]

let create_remote_access_session_request_to_yojson (x : create_remote_access_session_request) =
  assoc_to_yojson
    [
      ("skipAppResign", option_to_yojson boolean__to_yojson x.skip_app_resign);
      ("interactionMode", option_to_yojson interaction_mode_to_yojson x.interaction_mode);
      ( "configuration",
        option_to_yojson create_remote_access_session_configuration_to_yojson x.configuration );
      ("name", option_to_yojson name_to_yojson x.name);
      ("instanceArn", option_to_yojson amazon_resource_name_to_yojson x.instance_arn);
      ("appArn", option_to_yojson amazon_resource_name_to_yojson x.app_arn);
      ("deviceArn", Some (amazon_resource_name_to_yojson x.device_arn));
      ("projectArn", Some (amazon_resource_name_to_yojson x.project_arn));
    ]

let create_project_request_to_yojson (x : create_project_request) =
  assoc_to_yojson
    [
      ("executionRoleArn", option_to_yojson amazon_role_resource_name_to_yojson x.execution_role_arn);
      ( "environmentVariables",
        option_to_yojson environment_variables_to_yojson x.environment_variables );
      ("vpcConfig", option_to_yojson vpc_config_to_yojson x.vpc_config);
      ( "defaultJobTimeoutMinutes",
        option_to_yojson job_timeout_minutes_to_yojson x.default_job_timeout_minutes );
      ("name", Some (name_to_yojson x.name));
    ]

let create_network_profile_request_to_yojson (x : create_network_profile_request) =
  assoc_to_yojson
    [
      ("downlinkLossPercent", option_to_yojson percent_integer_to_yojson x.downlink_loss_percent);
      ("uplinkLossPercent", option_to_yojson percent_integer_to_yojson x.uplink_loss_percent);
      ("downlinkJitterMs", option_to_yojson long_to_yojson x.downlink_jitter_ms);
      ("uplinkJitterMs", option_to_yojson long_to_yojson x.uplink_jitter_ms);
      ("downlinkDelayMs", option_to_yojson long_to_yojson x.downlink_delay_ms);
      ("uplinkDelayMs", option_to_yojson long_to_yojson x.uplink_delay_ms);
      ("downlinkBandwidthBits", option_to_yojson long_to_yojson x.downlink_bandwidth_bits);
      ("uplinkBandwidthBits", option_to_yojson long_to_yojson x.uplink_bandwidth_bits);
      ("type", option_to_yojson network_profile_type_to_yojson x.type_);
      ("description", option_to_yojson message_to_yojson x.description);
      ("name", Some (name_to_yojson x.name));
      ("projectArn", Some (amazon_resource_name_to_yojson x.project_arn));
    ]

let create_instance_profile_request_to_yojson (x : create_instance_profile_request) =
  assoc_to_yojson
    [
      ("rebootAfterUse", option_to_yojson boolean__to_yojson x.reboot_after_use);
      ( "excludeAppPackagesFromCleanup",
        option_to_yojson package_ids_to_yojson x.exclude_app_packages_from_cleanup );
      ("packageCleanup", option_to_yojson boolean__to_yojson x.package_cleanup);
      ("description", option_to_yojson message_to_yojson x.description);
      ("name", Some (name_to_yojson x.name));
    ]

let create_device_pool_request_to_yojson (x : create_device_pool_request) =
  assoc_to_yojson
    [
      ("maxDevices", option_to_yojson integer_to_yojson x.max_devices);
      ("rules", Some (rules_to_yojson x.rules));
      ("description", option_to_yojson message_to_yojson x.description);
      ("name", Some (name_to_yojson x.name));
      ("projectArn", Some (amazon_resource_name_to_yojson x.project_arn));
    ]
