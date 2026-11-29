open Smaws_Lib.Json.SerializeHelpers
open Types

let wait_time_in_seconds_to_yojson = long_to_yojson

let minimum_healthy_hosts_per_zone_type_to_yojson (x : minimum_healthy_hosts_per_zone_type) =
  match x with
  | FLEET_PERCENT -> `String "FLEET_PERCENT"
  | HOST_COUNT -> `String "HOST_COUNT"
  | Unknown_value v -> `String v

let minimum_healthy_hosts_per_zone_value_to_yojson = int_to_yojson

let minimum_healthy_hosts_per_zone_to_yojson (x : minimum_healthy_hosts_per_zone) =
  assoc_to_yojson
    [
      ("value", option_to_yojson minimum_healthy_hosts_per_zone_value_to_yojson x.value);
      ("type", option_to_yojson minimum_healthy_hosts_per_zone_type_to_yojson x.type_);
    ]

let zonal_config_to_yojson (x : zonal_config) =
  assoc_to_yojson
    [
      ( "minimumHealthyHostsPerZone",
        option_to_yojson minimum_healthy_hosts_per_zone_to_yojson x.minimum_healthy_hosts_per_zone
      );
      ( "monitorDurationInSeconds",
        option_to_yojson wait_time_in_seconds_to_yojson x.monitor_duration_in_seconds );
      ( "firstZoneMonitorDurationInSeconds",
        option_to_yojson wait_time_in_seconds_to_yojson x.first_zone_monitor_duration_in_seconds );
    ]

let wait_time_in_mins_to_yojson = int_to_yojson
let version_id_to_yojson = string_to_yojson
let value_to_yojson = string_to_yojson
let auto_scaling_group_name_to_yojson = string_to_yojson
let application_name_to_yojson = string_to_yojson
let deployment_group_name_to_yojson = string_to_yojson
let deployment_config_name_to_yojson = string_to_yojson
let key_to_yojson = string_to_yojson

let ec2_tag_filter_type_to_yojson (x : ec2_tag_filter_type) =
  match x with
  | KEY_AND_VALUE -> `String "KEY_AND_VALUE"
  | VALUE_ONLY -> `String "VALUE_ONLY"
  | KEY_ONLY -> `String "KEY_ONLY"
  | Unknown_value v -> `String v

let ec2_tag_filter_to_yojson (x : ec2_tag_filter) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson ec2_tag_filter_type_to_yojson x.type_);
      ("Value", option_to_yojson value_to_yojson x.value);
      ("Key", option_to_yojson key_to_yojson x.key);
    ]

let ec2_tag_filter_list_to_yojson tree = list_to_yojson ec2_tag_filter_to_yojson tree

let tag_filter_type_to_yojson (x : tag_filter_type) =
  match x with
  | KEY_AND_VALUE -> `String "KEY_AND_VALUE"
  | VALUE_ONLY -> `String "VALUE_ONLY"
  | KEY_ONLY -> `String "KEY_ONLY"
  | Unknown_value v -> `String v

let tag_filter_to_yojson (x : tag_filter) =
  assoc_to_yojson
    [
      ("Type", option_to_yojson tag_filter_type_to_yojson x.type_);
      ("Value", option_to_yojson value_to_yojson x.value);
      ("Key", option_to_yojson key_to_yojson x.key);
    ]

let tag_filter_list_to_yojson tree = list_to_yojson tag_filter_to_yojson tree

let auto_scaling_group_name_list_to_yojson tree =
  list_to_yojson auto_scaling_group_name_to_yojson tree

let role_to_yojson = string_to_yojson
let trigger_name_to_yojson = string_to_yojson
let trigger_target_arn_to_yojson = string_to_yojson

let trigger_event_type_to_yojson (x : trigger_event_type) =
  match x with
  | INSTANCE_READY -> `String "InstanceReady"
  | INSTANCE_FAILURE -> `String "InstanceFailure"
  | INSTANCE_SUCCESS -> `String "InstanceSuccess"
  | INSTANCE_START -> `String "InstanceStart"
  | DEPLOYMENT_READY -> `String "DeploymentReady"
  | DEPLOYMENT_ROLLBACK -> `String "DeploymentRollback"
  | DEPLOYMENT_STOP -> `String "DeploymentStop"
  | DEPLOYMENT_FAILURE -> `String "DeploymentFailure"
  | DEPLOYMENT_SUCCESS -> `String "DeploymentSuccess"
  | DEPLOYMENT_START -> `String "DeploymentStart"
  | Unknown_value v -> `String v

let trigger_event_type_list_to_yojson tree = list_to_yojson trigger_event_type_to_yojson tree

let trigger_config_to_yojson (x : trigger_config) =
  assoc_to_yojson
    [
      ("triggerEvents", option_to_yojson trigger_event_type_list_to_yojson x.trigger_events);
      ("triggerTargetArn", option_to_yojson trigger_target_arn_to_yojson x.trigger_target_arn);
      ("triggerName", option_to_yojson trigger_name_to_yojson x.trigger_name);
    ]

let trigger_config_list_to_yojson tree = list_to_yojson trigger_config_to_yojson tree
let boolean__to_yojson = bool_to_yojson
let alarm_name_to_yojson = string_to_yojson

let alarm_to_yojson (x : alarm) =
  assoc_to_yojson [ ("name", option_to_yojson alarm_name_to_yojson x.name) ]

let alarm_list_to_yojson tree = list_to_yojson alarm_to_yojson tree

let alarm_configuration_to_yojson (x : alarm_configuration) =
  assoc_to_yojson
    [
      ("alarms", option_to_yojson alarm_list_to_yojson x.alarms);
      ("ignorePollAlarmFailure", option_to_yojson boolean__to_yojson x.ignore_poll_alarm_failure);
      ("enabled", option_to_yojson boolean__to_yojson x.enabled);
    ]

let auto_rollback_event_to_yojson (x : auto_rollback_event) =
  match x with
  | DEPLOYMENT_STOP_ON_REQUEST -> `String "DEPLOYMENT_STOP_ON_REQUEST"
  | DEPLOYMENT_STOP_ON_ALARM -> `String "DEPLOYMENT_STOP_ON_ALARM"
  | DEPLOYMENT_FAILURE -> `String "DEPLOYMENT_FAILURE"
  | Unknown_value v -> `String v

let auto_rollback_events_list_to_yojson tree = list_to_yojson auto_rollback_event_to_yojson tree

let auto_rollback_configuration_to_yojson (x : auto_rollback_configuration) =
  assoc_to_yojson
    [
      ("events", option_to_yojson auto_rollback_events_list_to_yojson x.events);
      ("enabled", option_to_yojson boolean__to_yojson x.enabled);
    ]

let outdated_instances_strategy_to_yojson (x : outdated_instances_strategy) =
  match x with
  | Ignore -> `String "IGNORE"
  | Update -> `String "UPDATE"
  | Unknown_value v -> `String v

let deployment_type_to_yojson (x : deployment_type) =
  match x with
  | BLUE_GREEN -> `String "BLUE_GREEN"
  | IN_PLACE -> `String "IN_PLACE"
  | Unknown_value v -> `String v

let deployment_option_to_yojson (x : deployment_option) =
  match x with
  | WITHOUT_TRAFFIC_CONTROL -> `String "WITHOUT_TRAFFIC_CONTROL"
  | WITH_TRAFFIC_CONTROL -> `String "WITH_TRAFFIC_CONTROL"
  | Unknown_value v -> `String v

let deployment_style_to_yojson (x : deployment_style) =
  assoc_to_yojson
    [
      ("deploymentOption", option_to_yojson deployment_option_to_yojson x.deployment_option);
      ("deploymentType", option_to_yojson deployment_type_to_yojson x.deployment_type);
    ]

let instance_action_to_yojson (x : instance_action) =
  match x with
  | KEEP_ALIVE -> `String "KEEP_ALIVE"
  | TERMINATE -> `String "TERMINATE"
  | Unknown_value v -> `String v

let duration_to_yojson = int_to_yojson

let blue_instance_termination_option_to_yojson (x : blue_instance_termination_option) =
  assoc_to_yojson
    [
      ( "terminationWaitTimeInMinutes",
        option_to_yojson duration_to_yojson x.termination_wait_time_in_minutes );
      ("action", option_to_yojson instance_action_to_yojson x.action);
    ]

let deployment_ready_action_to_yojson (x : deployment_ready_action) =
  match x with
  | STOP_DEPLOYMENT -> `String "STOP_DEPLOYMENT"
  | CONTINUE_DEPLOYMENT -> `String "CONTINUE_DEPLOYMENT"
  | Unknown_value v -> `String v

let deployment_ready_option_to_yojson (x : deployment_ready_option) =
  assoc_to_yojson
    [
      ("waitTimeInMinutes", option_to_yojson duration_to_yojson x.wait_time_in_minutes);
      ("actionOnTimeout", option_to_yojson deployment_ready_action_to_yojson x.action_on_timeout);
    ]

let green_fleet_provisioning_action_to_yojson (x : green_fleet_provisioning_action) =
  match x with
  | COPY_AUTO_SCALING_GROUP -> `String "COPY_AUTO_SCALING_GROUP"
  | DISCOVER_EXISTING -> `String "DISCOVER_EXISTING"
  | Unknown_value v -> `String v

let green_fleet_provisioning_option_to_yojson (x : green_fleet_provisioning_option) =
  assoc_to_yojson
    [ ("action", option_to_yojson green_fleet_provisioning_action_to_yojson x.action) ]

let blue_green_deployment_configuration_to_yojson (x : blue_green_deployment_configuration) =
  assoc_to_yojson
    [
      ( "greenFleetProvisioningOption",
        option_to_yojson green_fleet_provisioning_option_to_yojson x.green_fleet_provisioning_option
      );
      ( "deploymentReadyOption",
        option_to_yojson deployment_ready_option_to_yojson x.deployment_ready_option );
      ( "terminateBlueInstancesOnDeploymentSuccess",
        option_to_yojson blue_instance_termination_option_to_yojson
          x.terminate_blue_instances_on_deployment_success );
    ]

let elb_name_to_yojson = string_to_yojson

let elb_info_to_yojson (x : elb_info) =
  assoc_to_yojson [ ("name", option_to_yojson elb_name_to_yojson x.name) ]

let elb_info_list_to_yojson tree = list_to_yojson elb_info_to_yojson tree
let target_group_name_to_yojson = string_to_yojson

let target_group_info_to_yojson (x : target_group_info) =
  assoc_to_yojson [ ("name", option_to_yojson target_group_name_to_yojson x.name) ]

let target_group_info_list_to_yojson tree = list_to_yojson target_group_info_to_yojson tree
let listener_arn_to_yojson = string_to_yojson
let listener_arn_list_to_yojson tree = list_to_yojson listener_arn_to_yojson tree

let traffic_route_to_yojson (x : traffic_route) =
  assoc_to_yojson [ ("listenerArns", option_to_yojson listener_arn_list_to_yojson x.listener_arns) ]

let target_group_pair_info_to_yojson (x : target_group_pair_info) =
  assoc_to_yojson
    [
      ("testTrafficRoute", option_to_yojson traffic_route_to_yojson x.test_traffic_route);
      ("prodTrafficRoute", option_to_yojson traffic_route_to_yojson x.prod_traffic_route);
      ("targetGroups", option_to_yojson target_group_info_list_to_yojson x.target_groups);
    ]

let target_group_pair_info_list_to_yojson tree =
  list_to_yojson target_group_pair_info_to_yojson tree

let load_balancer_info_to_yojson (x : load_balancer_info) =
  assoc_to_yojson
    [
      ( "targetGroupPairInfoList",
        option_to_yojson target_group_pair_info_list_to_yojson x.target_group_pair_info_list );
      ( "targetGroupInfoList",
        option_to_yojson target_group_info_list_to_yojson x.target_group_info_list );
      ("elbInfoList", option_to_yojson elb_info_list_to_yojson x.elb_info_list);
    ]

let ec2_tag_set_list_to_yojson tree = list_to_yojson ec2_tag_filter_list_to_yojson tree

let ec2_tag_set_to_yojson (x : ec2_tag_set) =
  assoc_to_yojson
    [ ("ec2TagSetList", option_to_yojson ec2_tag_set_list_to_yojson x.ec2_tag_set_list) ]

let ecs_service_name_to_yojson = string_to_yojson
let ecs_cluster_name_to_yojson = string_to_yojson

let ecs_service_to_yojson (x : ecs_service) =
  assoc_to_yojson
    [
      ("clusterName", option_to_yojson ecs_cluster_name_to_yojson x.cluster_name);
      ("serviceName", option_to_yojson ecs_service_name_to_yojson x.service_name);
    ]

let ecs_service_list_to_yojson tree = list_to_yojson ecs_service_to_yojson tree
let on_premises_tag_set_list_to_yojson tree = list_to_yojson tag_filter_list_to_yojson tree

let on_premises_tag_set_to_yojson (x : on_premises_tag_set) =
  assoc_to_yojson
    [
      ( "onPremisesTagSetList",
        option_to_yojson on_premises_tag_set_list_to_yojson x.on_premises_tag_set_list );
    ]

let nullable_boolean_to_yojson = bool_to_yojson

let update_deployment_group_input_to_yojson (x : update_deployment_group_input) =
  assoc_to_yojson
    [
      ( "terminationHookEnabled",
        option_to_yojson nullable_boolean_to_yojson x.termination_hook_enabled );
      ("onPremisesTagSet", option_to_yojson on_premises_tag_set_to_yojson x.on_premises_tag_set);
      ("ecsServices", option_to_yojson ecs_service_list_to_yojson x.ecs_services);
      ("ec2TagSet", option_to_yojson ec2_tag_set_to_yojson x.ec2_tag_set);
      ("loadBalancerInfo", option_to_yojson load_balancer_info_to_yojson x.load_balancer_info);
      ( "blueGreenDeploymentConfiguration",
        option_to_yojson blue_green_deployment_configuration_to_yojson
          x.blue_green_deployment_configuration );
      ("deploymentStyle", option_to_yojson deployment_style_to_yojson x.deployment_style);
      ( "outdatedInstancesStrategy",
        option_to_yojson outdated_instances_strategy_to_yojson x.outdated_instances_strategy );
      ( "autoRollbackConfiguration",
        option_to_yojson auto_rollback_configuration_to_yojson x.auto_rollback_configuration );
      ("alarmConfiguration", option_to_yojson alarm_configuration_to_yojson x.alarm_configuration);
      ( "triggerConfigurations",
        option_to_yojson trigger_config_list_to_yojson x.trigger_configurations );
      ("serviceRoleArn", option_to_yojson role_to_yojson x.service_role_arn);
      ( "autoScalingGroups",
        option_to_yojson auto_scaling_group_name_list_to_yojson x.auto_scaling_groups );
      ( "onPremisesInstanceTagFilters",
        option_to_yojson tag_filter_list_to_yojson x.on_premises_instance_tag_filters );
      ("ec2TagFilters", option_to_yojson ec2_tag_filter_list_to_yojson x.ec2_tag_filters);
      ( "deploymentConfigName",
        option_to_yojson deployment_config_name_to_yojson x.deployment_config_name );
      ( "newDeploymentGroupName",
        option_to_yojson deployment_group_name_to_yojson x.new_deployment_group_name );
      ( "currentDeploymentGroupName",
        Some (deployment_group_name_to_yojson x.current_deployment_group_name) );
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let update_application_input_to_yojson (x : update_application_input) =
  assoc_to_yojson
    [
      ("newApplicationName", option_to_yojson application_name_to_yojson x.new_application_name);
      ("applicationName", option_to_yojson application_name_to_yojson x.application_name);
    ]

let arn_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let traffic_routing_type_to_yojson (x : traffic_routing_type) =
  match x with
  | AllAtOnce -> `String "AllAtOnce"
  | TimeBasedLinear -> `String "TimeBasedLinear"
  | TimeBasedCanary -> `String "TimeBasedCanary"
  | Unknown_value v -> `String v

let percentage_to_yojson = int_to_yojson

let time_based_canary_to_yojson (x : time_based_canary) =
  assoc_to_yojson
    [
      ("canaryInterval", option_to_yojson wait_time_in_mins_to_yojson x.canary_interval);
      ("canaryPercentage", option_to_yojson percentage_to_yojson x.canary_percentage);
    ]

let time_based_linear_to_yojson (x : time_based_linear) =
  assoc_to_yojson
    [
      ("linearInterval", option_to_yojson wait_time_in_mins_to_yojson x.linear_interval);
      ("linearPercentage", option_to_yojson percentage_to_yojson x.linear_percentage);
    ]

let traffic_routing_config_to_yojson (x : traffic_routing_config) =
  assoc_to_yojson
    [
      ("timeBasedLinear", option_to_yojson time_based_linear_to_yojson x.time_based_linear);
      ("timeBasedCanary", option_to_yojson time_based_canary_to_yojson x.time_based_canary);
      ("type", option_to_yojson traffic_routing_type_to_yojson x.type_);
    ]

let timestamp_to_yojson = timestamp_epoch_seconds_to_yojson

let time_range_to_yojson (x : time_range) =
  assoc_to_yojson
    [
      ("end", option_to_yojson timestamp_to_yojson x.end_);
      ("start", option_to_yojson timestamp_to_yojson x.start);
    ]

let target_instances_to_yojson (x : target_instances) =
  assoc_to_yojson
    [
      ("ec2TagSet", option_to_yojson ec2_tag_set_to_yojson x.ec2_tag_set);
      ( "autoScalingGroups",
        option_to_yojson auto_scaling_group_name_list_to_yojson x.auto_scaling_groups );
      ("tagFilters", option_to_yojson ec2_tag_filter_list_to_yojson x.tag_filters);
    ]

let target_id_to_yojson = string_to_yojson
let target_id_list_to_yojson tree = list_to_yojson target_id_to_yojson tree
let filter_value_to_yojson = string_to_yojson
let filter_value_list_to_yojson tree = list_to_yojson filter_value_to_yojson tree

let target_filter_name_to_yojson (x : target_filter_name) =
  match x with
  | SERVER_INSTANCE_LABEL -> `String "ServerInstanceLabel"
  | TARGET_STATUS -> `String "TargetStatus"
  | Unknown_value v -> `String v

let target_filters_to_yojson tree =
  map_to_yojson target_filter_name_to_yojson filter_value_list_to_yojson tree

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson value_to_yojson x.value);
      ("Key", option_to_yojson key_to_yojson x.key);
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let deployment_id_to_yojson = string_to_yojson

let stop_deployment_input_to_yojson (x : stop_deployment_input) =
  assoc_to_yojson
    [
      ("autoRollbackEnabled", option_to_yojson nullable_boolean_to_yojson x.auto_rollback_enabled);
      ("deploymentId", Some (deployment_id_to_yojson x.deployment_id));
    ]

let sort_order_to_yojson (x : sort_order) =
  match x with
  | Descending -> `String "descending"
  | Ascending -> `String "ascending"
  | Unknown_value v -> `String v

let skip_wait_time_for_instance_termination_input_to_yojson
    (x : skip_wait_time_for_instance_termination_input) =
  assoc_to_yojson [ ("deploymentId", option_to_yojson deployment_id_to_yojson x.deployment_id) ]

let s3_bucket_to_yojson = string_to_yojson
let s3_key_to_yojson = string_to_yojson

let bundle_type_to_yojson (x : bundle_type) =
  match x with
  | JSON -> `String "JSON"
  | YAML -> `String "YAML"
  | Zip -> `String "zip"
  | TarGZip -> `String "tgz"
  | Tar -> `String "tar"
  | Unknown_value v -> `String v

let e_tag_to_yojson = string_to_yojson

let s3_location_to_yojson (x : s3_location) =
  assoc_to_yojson
    [
      ("eTag", option_to_yojson e_tag_to_yojson x.e_tag);
      ("version", option_to_yojson version_id_to_yojson x.version);
      ("bundleType", option_to_yojson bundle_type_to_yojson x.bundle_type);
      ("key", option_to_yojson s3_key_to_yojson x.key);
      ("bucket", option_to_yojson s3_bucket_to_yojson x.bucket);
    ]

let description_to_yojson = string_to_yojson

let revision_location_type_to_yojson (x : revision_location_type) =
  match x with
  | AppSpecContent -> `String "AppSpecContent"
  | String -> `String "String"
  | GitHub -> `String "GitHub"
  | S3 -> `String "S3"
  | Unknown_value v -> `String v

let repository_to_yojson = string_to_yojson
let commit_id_to_yojson = string_to_yojson

let git_hub_location_to_yojson (x : git_hub_location) =
  assoc_to_yojson
    [
      ("commitId", option_to_yojson commit_id_to_yojson x.commit_id);
      ("repository", option_to_yojson repository_to_yojson x.repository);
    ]

let raw_string_content_to_yojson = string_to_yojson
let raw_string_sha256_to_yojson = string_to_yojson

let raw_string_to_yojson (x : raw_string) =
  assoc_to_yojson
    [
      ("sha256", option_to_yojson raw_string_sha256_to_yojson x.sha256);
      ("content", option_to_yojson raw_string_content_to_yojson x.content);
    ]

let app_spec_content_to_yojson (x : app_spec_content) =
  assoc_to_yojson
    [
      ("sha256", option_to_yojson raw_string_sha256_to_yojson x.sha256);
      ("content", option_to_yojson raw_string_content_to_yojson x.content);
    ]

let revision_location_to_yojson (x : revision_location) =
  assoc_to_yojson
    [
      ("appSpecContent", option_to_yojson app_spec_content_to_yojson x.app_spec_content);
      ("string", option_to_yojson raw_string_to_yojson x.string_);
      ("gitHubLocation", option_to_yojson git_hub_location_to_yojson x.git_hub_location);
      ("s3Location", option_to_yojson s3_location_to_yojson x.s3_location);
      ("revisionType", option_to_yojson revision_location_type_to_yojson x.revision_type);
    ]

let revision_location_list_to_yojson tree = list_to_yojson revision_location_to_yojson tree
let deployment_groups_list_to_yojson tree = list_to_yojson deployment_group_name_to_yojson tree
let instance_name_to_yojson = string_to_yojson
let instance_name_list_to_yojson tree = list_to_yojson instance_name_to_yojson tree

let remove_tags_from_on_premises_instances_input_to_yojson
    (x : remove_tags_from_on_premises_instances_input) =
  assoc_to_yojson
    [
      ("instanceNames", Some (instance_name_list_to_yojson x.instance_names));
      ("tags", Some (tag_list_to_yojson x.tags));
    ]

let deployments_list_to_yojson tree = list_to_yojson deployment_id_to_yojson tree

let registration_status_to_yojson (x : registration_status) =
  match x with
  | Deregistered -> `String "Deregistered"
  | Registered -> `String "Registered"
  | Unknown_value v -> `String v

let iam_session_arn_to_yojson = string_to_yojson
let iam_user_arn_to_yojson = string_to_yojson

let register_on_premises_instance_input_to_yojson (x : register_on_premises_instance_input) =
  assoc_to_yojson
    [
      ("iamUserArn", option_to_yojson iam_user_arn_to_yojson x.iam_user_arn);
      ("iamSessionArn", option_to_yojson iam_session_arn_to_yojson x.iam_session_arn);
      ("instanceName", Some (instance_name_to_yojson x.instance_name));
    ]

let register_application_revision_input_to_yojson (x : register_application_revision_input) =
  assoc_to_yojson
    [
      ("revision", Some (revision_location_to_yojson x.revision));
      ("description", option_to_yojson description_to_yojson x.description);
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let lifecycle_event_hook_execution_id_to_yojson = string_to_yojson

let lifecycle_event_status_to_yojson (x : lifecycle_event_status) =
  match x with
  | UNKNOWN -> `String "Unknown"
  | SKIPPED -> `String "Skipped"
  | FAILED -> `String "Failed"
  | SUCCEEDED -> `String "Succeeded"
  | IN_PROGRESS -> `String "InProgress"
  | PENDING -> `String "Pending"
  | Unknown_value v -> `String v

let put_lifecycle_event_hook_execution_status_input_to_yojson
    (x : put_lifecycle_event_hook_execution_status_input) =
  assoc_to_yojson
    [
      ("status", option_to_yojson lifecycle_event_status_to_yojson x.status);
      ( "lifecycleEventHookExecutionId",
        option_to_yojson lifecycle_event_hook_execution_id_to_yojson
          x.lifecycle_event_hook_execution_id );
      ("deploymentId", option_to_yojson deployment_id_to_yojson x.deployment_id);
    ]

let next_token_to_yojson = string_to_yojson
let minimum_healthy_hosts_value_to_yojson = int_to_yojson

let minimum_healthy_hosts_type_to_yojson (x : minimum_healthy_hosts_type) =
  match x with
  | FLEET_PERCENT -> `String "FLEET_PERCENT"
  | HOST_COUNT -> `String "HOST_COUNT"
  | Unknown_value v -> `String v

let minimum_healthy_hosts_to_yojson (x : minimum_healthy_hosts) =
  assoc_to_yojson
    [
      ("value", option_to_yojson minimum_healthy_hosts_value_to_yojson x.value);
      ("type", option_to_yojson minimum_healthy_hosts_type_to_yojson x.type_);
    ]

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("ResourceArn", Some (arn_to_yojson x.resource_arn));
    ]

let list_state_filter_action_to_yojson (x : list_state_filter_action) =
  match x with
  | Ignore -> `String "ignore"
  | Exclude -> `String "exclude"
  | Include -> `String "include"
  | Unknown_value v -> `String v

let list_on_premises_instances_input_to_yojson (x : list_on_premises_instances_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("tagFilters", option_to_yojson tag_filter_list_to_yojson x.tag_filters);
      ("registrationStatus", option_to_yojson registration_status_to_yojson x.registration_status);
    ]

let git_hub_account_token_name_to_yojson = string_to_yojson

let list_git_hub_account_token_names_input_to_yojson (x : list_git_hub_account_token_names_input) =
  assoc_to_yojson [ ("nextToken", option_to_yojson next_token_to_yojson x.next_token) ]

let external_id_to_yojson = string_to_yojson

let deployment_status_to_yojson (x : deployment_status) =
  match x with
  | READY -> `String "Ready"
  | STOPPED -> `String "Stopped"
  | FAILED -> `String "Failed"
  | SUCCEEDED -> `String "Succeeded"
  | BAKING -> `String "Baking"
  | IN_PROGRESS -> `String "InProgress"
  | QUEUED -> `String "Queued"
  | CREATED -> `String "Created"
  | Unknown_value v -> `String v

let deployment_status_list_to_yojson tree = list_to_yojson deployment_status_to_yojson tree

let list_deployments_input_to_yojson (x : list_deployments_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("createTimeRange", option_to_yojson time_range_to_yojson x.create_time_range);
      ( "includeOnlyStatuses",
        option_to_yojson deployment_status_list_to_yojson x.include_only_statuses );
      ("externalId", option_to_yojson external_id_to_yojson x.external_id);
      ( "deploymentGroupName",
        option_to_yojson deployment_group_name_to_yojson x.deployment_group_name );
      ("applicationName", option_to_yojson application_name_to_yojson x.application_name);
    ]

let list_deployment_targets_input_to_yojson (x : list_deployment_targets_input) =
  assoc_to_yojson
    [
      ("targetFilters", option_to_yojson target_filters_to_yojson x.target_filters);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("deploymentId", Some (deployment_id_to_yojson x.deployment_id));
    ]

let instance_id_to_yojson = string_to_yojson
let instances_list_to_yojson tree = list_to_yojson instance_id_to_yojson tree

let instance_status_to_yojson (x : instance_status) =
  match x with
  | READY -> `String "Ready"
  | UNKNOWN -> `String "Unknown"
  | SKIPPED -> `String "Skipped"
  | FAILED -> `String "Failed"
  | SUCCEEDED -> `String "Succeeded"
  | IN_PROGRESS -> `String "InProgress"
  | PENDING -> `String "Pending"
  | Unknown_value v -> `String v

let instance_status_list_to_yojson tree = list_to_yojson instance_status_to_yojson tree

let instance_type_to_yojson (x : instance_type) =
  match x with GREEN -> `String "Green" | BLUE -> `String "Blue" | Unknown_value v -> `String v

let instance_type_list_to_yojson tree = list_to_yojson instance_type_to_yojson tree

let list_deployment_instances_input_to_yojson (x : list_deployment_instances_input) =
  assoc_to_yojson
    [
      ("instanceTypeFilter", option_to_yojson instance_type_list_to_yojson x.instance_type_filter);
      ( "instanceStatusFilter",
        option_to_yojson instance_status_list_to_yojson x.instance_status_filter );
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("deploymentId", Some (deployment_id_to_yojson x.deployment_id));
    ]

let list_deployment_groups_input_to_yojson (x : list_deployment_groups_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let list_deployment_configs_input_to_yojson (x : list_deployment_configs_input) =
  assoc_to_yojson [ ("nextToken", option_to_yojson next_token_to_yojson x.next_token) ]

let applications_list_to_yojson tree = list_to_yojson application_name_to_yojson tree

let list_applications_input_to_yojson (x : list_applications_input) =
  assoc_to_yojson [ ("nextToken", option_to_yojson next_token_to_yojson x.next_token) ]

let application_revision_sort_by_to_yojson (x : application_revision_sort_by) =
  match x with
  | LastUsedTime -> `String "lastUsedTime"
  | FirstUsedTime -> `String "firstUsedTime"
  | RegisterTime -> `String "registerTime"
  | Unknown_value v -> `String v

let list_application_revisions_input_to_yojson (x : list_application_revisions_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("deployed", option_to_yojson list_state_filter_action_to_yojson x.deployed);
      ("s3KeyPrefix", option_to_yojson s3_key_to_yojson x.s3_key_prefix);
      ("s3Bucket", option_to_yojson s3_bucket_to_yojson x.s3_bucket);
      ("sortOrder", option_to_yojson sort_order_to_yojson x.sort_order);
      ("sortBy", option_to_yojson application_revision_sort_by_to_yojson x.sort_by);
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let get_on_premises_instance_input_to_yojson (x : get_on_premises_instance_input) =
  assoc_to_yojson [ ("instanceName", Some (instance_name_to_yojson x.instance_name)) ]

let get_deployment_target_input_to_yojson (x : get_deployment_target_input) =
  assoc_to_yojson
    [
      ("targetId", Some (target_id_to_yojson x.target_id));
      ("deploymentId", Some (deployment_id_to_yojson x.deployment_id));
    ]

let file_exists_behavior_to_yojson (x : file_exists_behavior) =
  match x with
  | RETAIN -> `String "RETAIN"
  | OVERWRITE -> `String "OVERWRITE"
  | DISALLOW -> `String "DISALLOW"
  | Unknown_value v -> `String v

let compute_platform_to_yojson (x : compute_platform) =
  match x with
  | ECS -> `String "ECS"
  | LAMBDA -> `String "Lambda"
  | SERVER -> `String "Server"
  | Unknown_value v -> `String v

let get_deployment_instance_input_to_yojson (x : get_deployment_instance_input) =
  assoc_to_yojson
    [
      ("instanceId", Some (instance_id_to_yojson x.instance_id));
      ("deploymentId", Some (deployment_id_to_yojson x.deployment_id));
    ]

let get_deployment_input_to_yojson (x : get_deployment_input) =
  assoc_to_yojson [ ("deploymentId", Some (deployment_id_to_yojson x.deployment_id)) ]

let get_deployment_group_input_to_yojson (x : get_deployment_group_input) =
  assoc_to_yojson
    [
      ("deploymentGroupName", Some (deployment_group_name_to_yojson x.deployment_group_name));
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let get_deployment_config_input_to_yojson (x : get_deployment_config_input) =
  assoc_to_yojson
    [ ("deploymentConfigName", Some (deployment_config_name_to_yojson x.deployment_config_name)) ]

let get_application_revision_input_to_yojson (x : get_application_revision_input) =
  assoc_to_yojson
    [
      ("revision", Some (revision_location_to_yojson x.revision));
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let get_application_input_to_yojson (x : get_application_input) =
  assoc_to_yojson [ ("applicationName", Some (application_name_to_yojson x.application_name)) ]

let deregister_on_premises_instance_input_to_yojson (x : deregister_on_premises_instance_input) =
  assoc_to_yojson [ ("instanceName", Some (instance_name_to_yojson x.instance_name)) ]

let deployment_wait_type_to_yojson (x : deployment_wait_type) =
  match x with
  | TERMINATION_WAIT -> `String "TERMINATION_WAIT"
  | READY_WAIT -> `String "READY_WAIT"
  | Unknown_value v -> `String v

let delete_resources_by_external_id_input_to_yojson (x : delete_resources_by_external_id_input) =
  assoc_to_yojson [ ("externalId", option_to_yojson external_id_to_yojson x.external_id) ]

let delete_git_hub_account_token_input_to_yojson (x : delete_git_hub_account_token_input) =
  assoc_to_yojson
    [ ("tokenName", option_to_yojson git_hub_account_token_name_to_yojson x.token_name) ]

let delete_deployment_group_input_to_yojson (x : delete_deployment_group_input) =
  assoc_to_yojson
    [
      ("deploymentGroupName", Some (deployment_group_name_to_yojson x.deployment_group_name));
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let delete_deployment_config_input_to_yojson (x : delete_deployment_config_input) =
  assoc_to_yojson
    [ ("deploymentConfigName", Some (deployment_config_name_to_yojson x.deployment_config_name)) ]

let delete_application_input_to_yojson (x : delete_application_input) =
  assoc_to_yojson [ ("applicationName", Some (application_name_to_yojson x.application_name)) ]

let create_deployment_input_to_yojson (x : create_deployment_input) =
  assoc_to_yojson
    [
      ( "overrideAlarmConfiguration",
        option_to_yojson alarm_configuration_to_yojson x.override_alarm_configuration );
      ("fileExistsBehavior", option_to_yojson file_exists_behavior_to_yojson x.file_exists_behavior);
      ( "updateOutdatedInstancesOnly",
        option_to_yojson boolean__to_yojson x.update_outdated_instances_only );
      ( "autoRollbackConfiguration",
        option_to_yojson auto_rollback_configuration_to_yojson x.auto_rollback_configuration );
      ("targetInstances", option_to_yojson target_instances_to_yojson x.target_instances);
      ( "ignoreApplicationStopFailures",
        option_to_yojson boolean__to_yojson x.ignore_application_stop_failures );
      ("description", option_to_yojson description_to_yojson x.description);
      ( "deploymentConfigName",
        option_to_yojson deployment_config_name_to_yojson x.deployment_config_name );
      ("revision", option_to_yojson revision_location_to_yojson x.revision);
      ( "deploymentGroupName",
        option_to_yojson deployment_group_name_to_yojson x.deployment_group_name );
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let create_deployment_group_input_to_yojson (x : create_deployment_group_input) =
  assoc_to_yojson
    [
      ( "terminationHookEnabled",
        option_to_yojson nullable_boolean_to_yojson x.termination_hook_enabled );
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("onPremisesTagSet", option_to_yojson on_premises_tag_set_to_yojson x.on_premises_tag_set);
      ("ecsServices", option_to_yojson ecs_service_list_to_yojson x.ecs_services);
      ("ec2TagSet", option_to_yojson ec2_tag_set_to_yojson x.ec2_tag_set);
      ("loadBalancerInfo", option_to_yojson load_balancer_info_to_yojson x.load_balancer_info);
      ( "blueGreenDeploymentConfiguration",
        option_to_yojson blue_green_deployment_configuration_to_yojson
          x.blue_green_deployment_configuration );
      ("deploymentStyle", option_to_yojson deployment_style_to_yojson x.deployment_style);
      ( "outdatedInstancesStrategy",
        option_to_yojson outdated_instances_strategy_to_yojson x.outdated_instances_strategy );
      ( "autoRollbackConfiguration",
        option_to_yojson auto_rollback_configuration_to_yojson x.auto_rollback_configuration );
      ("alarmConfiguration", option_to_yojson alarm_configuration_to_yojson x.alarm_configuration);
      ( "triggerConfigurations",
        option_to_yojson trigger_config_list_to_yojson x.trigger_configurations );
      ("serviceRoleArn", Some (role_to_yojson x.service_role_arn));
      ( "autoScalingGroups",
        option_to_yojson auto_scaling_group_name_list_to_yojson x.auto_scaling_groups );
      ( "onPremisesInstanceTagFilters",
        option_to_yojson tag_filter_list_to_yojson x.on_premises_instance_tag_filters );
      ("ec2TagFilters", option_to_yojson ec2_tag_filter_list_to_yojson x.ec2_tag_filters);
      ( "deploymentConfigName",
        option_to_yojson deployment_config_name_to_yojson x.deployment_config_name );
      ("deploymentGroupName", Some (deployment_group_name_to_yojson x.deployment_group_name));
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let create_deployment_config_input_to_yojson (x : create_deployment_config_input) =
  assoc_to_yojson
    [
      ("zonalConfig", option_to_yojson zonal_config_to_yojson x.zonal_config);
      ("computePlatform", option_to_yojson compute_platform_to_yojson x.compute_platform);
      ( "trafficRoutingConfig",
        option_to_yojson traffic_routing_config_to_yojson x.traffic_routing_config );
      ( "minimumHealthyHosts",
        option_to_yojson minimum_healthy_hosts_to_yojson x.minimum_healthy_hosts );
      ("deploymentConfigName", Some (deployment_config_name_to_yojson x.deployment_config_name));
    ]

let create_application_input_to_yojson (x : create_application_input) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson tag_list_to_yojson x.tags);
      ("computePlatform", option_to_yojson compute_platform_to_yojson x.compute_platform);
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let continue_deployment_input_to_yojson (x : continue_deployment_input) =
  assoc_to_yojson
    [
      ("deploymentWaitType", option_to_yojson deployment_wait_type_to_yojson x.deployment_wait_type);
      ("deploymentId", option_to_yojson deployment_id_to_yojson x.deployment_id);
    ]

let batch_get_on_premises_instances_input_to_yojson (x : batch_get_on_premises_instances_input) =
  assoc_to_yojson [ ("instanceNames", Some (instance_name_list_to_yojson x.instance_names)) ]

let batch_get_deployment_targets_input_to_yojson (x : batch_get_deployment_targets_input) =
  assoc_to_yojson
    [
      ("targetIds", Some (target_id_list_to_yojson x.target_ids));
      ("deploymentId", Some (deployment_id_to_yojson x.deployment_id));
    ]

let batch_get_deployments_input_to_yojson (x : batch_get_deployments_input) =
  assoc_to_yojson [ ("deploymentIds", Some (deployments_list_to_yojson x.deployment_ids)) ]

let batch_get_deployment_instances_input_to_yojson (x : batch_get_deployment_instances_input) =
  assoc_to_yojson
    [
      ("instanceIds", Some (instances_list_to_yojson x.instance_ids));
      ("deploymentId", Some (deployment_id_to_yojson x.deployment_id));
    ]

let batch_get_deployment_groups_input_to_yojson (x : batch_get_deployment_groups_input) =
  assoc_to_yojson
    [
      ("deploymentGroupNames", Some (deployment_groups_list_to_yojson x.deployment_group_names));
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let batch_get_applications_input_to_yojson (x : batch_get_applications_input) =
  assoc_to_yojson [ ("applicationNames", Some (applications_list_to_yojson x.application_names)) ]

let batch_get_application_revisions_input_to_yojson (x : batch_get_application_revisions_input) =
  assoc_to_yojson
    [
      ("revisions", Some (revision_location_list_to_yojson x.revisions));
      ("applicationName", Some (application_name_to_yojson x.application_name));
    ]

let add_tags_to_on_premises_instances_input_to_yojson (x : add_tags_to_on_premises_instances_input)
    =
  assoc_to_yojson
    [
      ("instanceNames", Some (instance_name_list_to_yojson x.instance_names));
      ("tags", Some (tag_list_to_yojson x.tags));
    ]
