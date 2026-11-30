open Smaws_Lib.Json.SerializeHelpers
open Types

let slurm_rest_mode_to_yojson (x : slurm_rest_mode) =
  match x with
  | NONE -> `String "NONE"
  | STANDARD -> `String "STANDARD"
  | Unknown_value v -> `String v

let update_slurm_rest_request_to_yojson (x : update_slurm_rest_request) =
  assoc_to_yojson [ ("mode", option_to_yojson slurm_rest_mode_to_yojson x.mode) ]

let update_scheduler_request_to_yojson (x : update_scheduler_request) =
  assoc_to_yojson
    [ ("version", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.version)) ]

let slurm_custom_setting_to_yojson (x : slurm_custom_setting) =
  assoc_to_yojson
    [
      ( "parameterValue",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.parameter_value) );
      ( "parameterName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.parameter_name) );
    ]

let slurm_custom_settings_to_yojson tree = list_to_yojson slurm_custom_setting_to_yojson tree

let update_queue_slurm_configuration_request_to_yojson
    (x : update_queue_slurm_configuration_request) =
  assoc_to_yojson
    [
      ( "slurmCustomSettings",
        option_to_yojson slurm_custom_settings_to_yojson x.slurm_custom_settings );
    ]

let queue_name_to_yojson = string_to_yojson

let compute_node_group_configuration_to_yojson (x : compute_node_group_configuration) =
  assoc_to_yojson
    [
      ( "computeNodeGroupId",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson
          x.compute_node_group_id );
    ]

let compute_node_group_configuration_list_to_yojson tree =
  list_to_yojson compute_node_group_configuration_to_yojson tree

let cluster_identifier_to_yojson = string_to_yojson
let queue_identifier_to_yojson = string_to_yojson
let sb_client_token_to_yojson = string_to_yojson

let update_queue_request_to_yojson (x : update_queue_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (sb_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "slurmConfiguration",
        option_to_yojson update_queue_slurm_configuration_request_to_yojson x.slurm_configuration );
      ( "computeNodeGroupConfigurations",
        option_to_yojson compute_node_group_configuration_list_to_yojson
          x.compute_node_group_configurations );
      ("queueIdentifier", Some (queue_identifier_to_yojson x.queue_identifier));
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let update_compute_node_group_slurm_configuration_request_to_yojson
    (x : update_compute_node_group_slurm_configuration_request) =
  assoc_to_yojson
    [
      ( "slurmCustomSettings",
        option_to_yojson slurm_custom_settings_to_yojson x.slurm_custom_settings );
      ( "scaleDownIdleTimeInSeconds",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.scale_down_idle_time_in_seconds );
    ]

let compute_node_group_name_to_yojson = string_to_yojson
let ami_id_to_yojson = string_to_yojson
let subnet_id_to_yojson = string_to_yojson
let subnet_id_list_to_yojson tree = list_to_yojson subnet_id_to_yojson tree

let purchase_option_to_yojson (x : purchase_option) =
  match x with
  | INTERRUPTIBLE_CAPACITY_RESERVATION -> `String "INTERRUPTIBLE_CAPACITY_RESERVATION"
  | CAPACITY_BLOCK -> `String "CAPACITY_BLOCK"
  | SPOT -> `String "SPOT"
  | ONDEMAND -> `String "ONDEMAND"
  | Unknown_value v -> `String v

let custom_launch_template_to_yojson (x : custom_launch_template) =
  assoc_to_yojson
    [
      ("version", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.version));
      ("id", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.id));
    ]

let instance_profile_arn_to_yojson = string_to_yojson

let instance_config_to_yojson (x : instance_config) =
  assoc_to_yojson
    [
      ( "instanceType",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.instance_type );
    ]

let instance_list_to_yojson tree = list_to_yojson instance_config_to_yojson tree

let spot_allocation_strategy_to_yojson (x : spot_allocation_strategy) =
  match x with
  | PRICE_CAPACITY_OPTIMIZED -> `String "price-capacity-optimized"
  | CAPACITY_OPTIMIZED -> `String "capacity-optimized"
  | LOWEST_PRICE -> `String "lowest-price"
  | Unknown_value v -> `String v

let spot_options_to_yojson (x : spot_options) =
  assoc_to_yojson
    [
      ( "allocationStrategy",
        option_to_yojson spot_allocation_strategy_to_yojson x.allocation_strategy );
    ]

let compute_node_group_identifier_to_yojson = string_to_yojson

let string_list_to_yojson tree =
  list_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson tree

let scaling_configuration_request_to_yojson (x : scaling_configuration_request) =
  assoc_to_yojson
    [
      ( "maxInstanceCount",
        Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.max_instance_count) );
      ( "minInstanceCount",
        Some (Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson x.min_instance_count) );
    ]

let update_compute_node_group_request_to_yojson (x : update_compute_node_group_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (sb_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "slurmConfiguration",
        option_to_yojson update_compute_node_group_slurm_configuration_request_to_yojson
          x.slurm_configuration );
      ( "iamInstanceProfileArn",
        option_to_yojson instance_profile_arn_to_yojson x.iam_instance_profile_arn );
      ( "scalingConfiguration",
        option_to_yojson scaling_configuration_request_to_yojson x.scaling_configuration );
      ("spotOptions", option_to_yojson spot_options_to_yojson x.spot_options);
      ("purchaseOption", option_to_yojson purchase_option_to_yojson x.purchase_option);
      ( "customLaunchTemplate",
        option_to_yojson custom_launch_template_to_yojson x.custom_launch_template );
      ("subnetIds", option_to_yojson string_list_to_yojson x.subnet_ids);
      ("amiId", option_to_yojson ami_id_to_yojson x.ami_id);
      ( "computeNodeGroupIdentifier",
        Some (compute_node_group_identifier_to_yojson x.compute_node_group_identifier) );
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let slurmdbd_custom_setting_to_yojson (x : slurmdbd_custom_setting) =
  assoc_to_yojson
    [
      ( "parameterValue",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.parameter_value) );
      ( "parameterName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.parameter_name) );
    ]

let slurmdbd_custom_settings_to_yojson tree = list_to_yojson slurmdbd_custom_setting_to_yojson tree

let cgroup_custom_setting_to_yojson (x : cgroup_custom_setting) =
  assoc_to_yojson
    [
      ( "parameterValue",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.parameter_value) );
      ( "parameterName",
        Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.parameter_name) );
    ]

let cgroup_custom_settings_to_yojson tree = list_to_yojson cgroup_custom_setting_to_yojson tree

let accounting_mode_to_yojson (x : accounting_mode) =
  match x with
  | NONE -> `String "NONE"
  | STANDARD -> `String "STANDARD"
  | Unknown_value v -> `String v

let update_accounting_request_to_yojson (x : update_accounting_request) =
  assoc_to_yojson
    [
      ("mode", option_to_yojson accounting_mode_to_yojson x.mode);
      ( "defaultPurgeTimeInDays",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.default_purge_time_in_days );
    ]

let update_cluster_slurm_configuration_request_to_yojson
    (x : update_cluster_slurm_configuration_request) =
  assoc_to_yojson
    [
      ("slurmRest", option_to_yojson update_slurm_rest_request_to_yojson x.slurm_rest);
      ("accounting", option_to_yojson update_accounting_request_to_yojson x.accounting);
      ( "cgroupCustomSettings",
        option_to_yojson cgroup_custom_settings_to_yojson x.cgroup_custom_settings );
      ( "slurmdbdCustomSettings",
        option_to_yojson slurmdbd_custom_settings_to_yojson x.slurmdbd_custom_settings );
      ( "slurmCustomSettings",
        option_to_yojson slurm_custom_settings_to_yojson x.slurm_custom_settings );
      ( "scaleDownIdleTimeInSeconds",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.scale_down_idle_time_in_seconds );
    ]

let scheduler_type_to_yojson (x : scheduler_type) =
  match x with SLURM -> `String "SLURM" | Unknown_value v -> `String v

let size_to_yojson (x : size) =
  match x with
  | LARGE -> `String "LARGE"
  | MEDIUM -> `String "MEDIUM"
  | SMALL -> `String "SMALL"
  | Unknown_value v -> `String v

let security_group_id_to_yojson = string_to_yojson
let security_group_id_list_to_yojson tree = list_to_yojson security_group_id_to_yojson tree

let network_type_to_yojson (x : network_type) =
  match x with IPV6 -> `String "IPV6" | IPV4 -> `String "IPV4" | Unknown_value v -> `String v

let update_cluster_request_to_yojson (x : update_cluster_request) =
  assoc_to_yojson
    [
      ("scheduler", option_to_yojson update_scheduler_request_to_yojson x.scheduler);
      ( "slurmConfiguration",
        option_to_yojson update_cluster_slurm_configuration_request_to_yojson x.slurm_configuration
      );
      ( "clientToken",
        Some
          (sb_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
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

let slurm_rest_request_to_yojson (x : slurm_rest_request) =
  assoc_to_yojson [ ("mode", Some (slurm_rest_mode_to_yojson x.mode)) ]

let scheduler_request_to_yojson (x : scheduler_request) =
  assoc_to_yojson
    [
      ("version", Some (Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.version));
      ("type", Some (scheduler_type_to_yojson x.type_));
    ]

let bootstrap_id_to_yojson = string_to_yojson

let register_compute_node_group_instance_request_to_yojson
    (x : register_compute_node_group_instance_request) =
  assoc_to_yojson
    [
      ("bootstrapId", Some (bootstrap_id_to_yojson x.bootstrap_id));
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let queue_slurm_configuration_request_to_yojson (x : queue_slurm_configuration_request) =
  assoc_to_yojson
    [
      ( "slurmCustomSettings",
        option_to_yojson slurm_custom_settings_to_yojson x.slurm_custom_settings );
    ]

let max_results_to_yojson = int_to_yojson

let list_queues_request_to_yojson (x : list_queues_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let get_queue_request_to_yojson (x : get_queue_request) =
  assoc_to_yojson
    [
      ("queueIdentifier", Some (queue_identifier_to_yojson x.queue_identifier));
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let delete_queue_request_to_yojson (x : delete_queue_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (sb_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("queueIdentifier", Some (queue_identifier_to_yojson x.queue_identifier));
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let create_queue_request_to_yojson (x : create_queue_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ( "clientToken",
        Some
          (sb_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "slurmConfiguration",
        option_to_yojson queue_slurm_configuration_request_to_yojson x.slurm_configuration );
      ( "computeNodeGroupConfigurations",
        option_to_yojson compute_node_group_configuration_list_to_yojson
          x.compute_node_group_configurations );
      ("queueName", Some (queue_name_to_yojson x.queue_name));
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let networking_request_to_yojson (x : networking_request) =
  assoc_to_yojson
    [
      ("networkType", option_to_yojson network_type_to_yojson x.network_type);
      ("securityGroupIds", option_to_yojson security_group_id_list_to_yojson x.security_group_ids);
      ("subnetIds", option_to_yojson subnet_id_list_to_yojson x.subnet_ids);
    ]

let list_tags_for_resource_request_to_yojson (x : list_tags_for_resource_request) =
  assoc_to_yojson [ ("resourceArn", Some (arn_to_yojson x.resource_arn)) ]

let list_compute_node_groups_request_to_yojson (x : list_compute_node_groups_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let list_clusters_request_to_yojson (x : list_clusters_request) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ( "nextToken",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.string__to_yojson x.next_token );
    ]

let get_compute_node_group_request_to_yojson (x : get_compute_node_group_request) =
  assoc_to_yojson
    [
      ( "computeNodeGroupIdentifier",
        Some (compute_node_group_identifier_to_yojson x.compute_node_group_identifier) );
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let get_cluster_request_to_yojson (x : get_cluster_request) =
  assoc_to_yojson
    [ ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier)) ]

let delete_compute_node_group_request_to_yojson (x : delete_compute_node_group_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (sb_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "computeNodeGroupIdentifier",
        Some (compute_node_group_identifier_to_yojson x.compute_node_group_identifier) );
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let delete_cluster_request_to_yojson (x : delete_cluster_request) =
  assoc_to_yojson
    [
      ( "clientToken",
        Some
          (sb_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let compute_node_group_slurm_configuration_request_to_yojson
    (x : compute_node_group_slurm_configuration_request) =
  assoc_to_yojson
    [
      ( "slurmCustomSettings",
        option_to_yojson slurm_custom_settings_to_yojson x.slurm_custom_settings );
      ( "scaleDownIdleTimeInSeconds",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.scale_down_idle_time_in_seconds );
    ]

let create_compute_node_group_request_to_yojson (x : create_compute_node_group_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ( "clientToken",
        Some
          (sb_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "slurmConfiguration",
        option_to_yojson compute_node_group_slurm_configuration_request_to_yojson
          x.slurm_configuration );
      ("spotOptions", option_to_yojson spot_options_to_yojson x.spot_options);
      ("instanceConfigs", Some (instance_list_to_yojson x.instance_configs));
      ( "scalingConfiguration",
        Some (scaling_configuration_request_to_yojson x.scaling_configuration) );
      ("iamInstanceProfileArn", Some (instance_profile_arn_to_yojson x.iam_instance_profile_arn));
      ("customLaunchTemplate", Some (custom_launch_template_to_yojson x.custom_launch_template));
      ("purchaseOption", option_to_yojson purchase_option_to_yojson x.purchase_option);
      ("subnetIds", Some (string_list_to_yojson x.subnet_ids));
      ("amiId", option_to_yojson ami_id_to_yojson x.ami_id);
      ("computeNodeGroupName", Some (compute_node_group_name_to_yojson x.compute_node_group_name));
      ("clusterIdentifier", Some (cluster_identifier_to_yojson x.cluster_identifier));
    ]

let cluster_name_to_yojson = string_to_yojson

let accounting_request_to_yojson (x : accounting_request) =
  assoc_to_yojson
    [
      ("mode", Some (accounting_mode_to_yojson x.mode));
      ( "defaultPurgeTimeInDays",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.default_purge_time_in_days );
    ]

let cluster_slurm_configuration_request_to_yojson (x : cluster_slurm_configuration_request) =
  assoc_to_yojson
    [
      ("slurmRest", option_to_yojson slurm_rest_request_to_yojson x.slurm_rest);
      ("accounting", option_to_yojson accounting_request_to_yojson x.accounting);
      ( "cgroupCustomSettings",
        option_to_yojson cgroup_custom_settings_to_yojson x.cgroup_custom_settings );
      ( "slurmdbdCustomSettings",
        option_to_yojson slurmdbd_custom_settings_to_yojson x.slurmdbd_custom_settings );
      ( "slurmCustomSettings",
        option_to_yojson slurm_custom_settings_to_yojson x.slurm_custom_settings );
      ( "scaleDownIdleTimeInSeconds",
        option_to_yojson Smaws_Lib.Smithy_api.Json_serializers.integer_to_yojson
          x.scale_down_idle_time_in_seconds );
    ]

let create_cluster_request_to_yojson (x : create_cluster_request) =
  assoc_to_yojson
    [
      ("tags", option_to_yojson request_tag_map_to_yojson x.tags);
      ( "clientToken",
        Some
          (sb_client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ( "slurmConfiguration",
        option_to_yojson cluster_slurm_configuration_request_to_yojson x.slurm_configuration );
      ("networking", Some (networking_request_to_yojson x.networking));
      ("size", Some (size_to_yojson x.size));
      ("scheduler", Some (scheduler_request_to_yojson x.scheduler));
      ("clusterName", Some (cluster_name_to_yojson x.cluster_name));
    ]
