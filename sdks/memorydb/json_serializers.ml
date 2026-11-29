open Smaws_Lib.Json.SerializeHelpers
open Types

let user_name_to_yojson = string_to_yojson
let user_name_list_input_to_yojson tree = list_to_yojson user_name_to_yojson tree
let string__to_yojson = string_to_yojson
let acl_name_to_yojson = string_to_yojson
let integer_optional_to_yojson = int_to_yojson

let input_authentication_type_to_yojson (x : input_authentication_type) =
  match x with
  | IAM -> `String "iam"
  | PASSWORD -> `String "password"
  | Unknown_value v -> `String v

let password_list_input_to_yojson tree = list_to_yojson string__to_yojson tree

let authentication_mode_to_yojson (x : authentication_mode) =
  assoc_to_yojson
    [
      ("Passwords", option_to_yojson password_list_input_to_yojson x.passwords);
      ("Type", option_to_yojson input_authentication_type_to_yojson x.type_);
    ]

let access_string_to_yojson = string_to_yojson

let update_user_request_to_yojson (x : update_user_request) =
  assoc_to_yojson
    [
      ("AccessString", option_to_yojson access_string_to_yojson x.access_string);
      ("AuthenticationMode", option_to_yojson authentication_mode_to_yojson x.authentication_mode);
      ("UserName", Some (user_name_to_yojson x.user_name));
    ]

let network_type_to_yojson (x : network_type) =
  match x with
  | DUAL_STACK -> `String "dual_stack"
  | IPV6 -> `String "ipv6"
  | IPV4 -> `String "ipv4"
  | Unknown_value v -> `String v

let subnet_identifier_list_to_yojson tree = list_to_yojson string__to_yojson tree

let update_subnet_group_request_to_yojson (x : update_subnet_group_request) =
  assoc_to_yojson
    [
      ("SubnetIds", option_to_yojson subnet_identifier_list_to_yojson x.subnet_ids);
      ("Description", option_to_yojson string__to_yojson x.description);
      ("SubnetGroupName", Some (string__to_yojson x.subnet_group_name));
    ]

let update_strategy_to_yojson (x : update_strategy) =
  match x with
  | UNCOORDINATED -> `String "uncoordinated"
  | COORDINATED -> `String "coordinated"
  | Unknown_value v -> `String v

let parameter_name_value_to_yojson (x : parameter_name_value) =
  assoc_to_yojson
    [
      ("ParameterValue", option_to_yojson string__to_yojson x.parameter_value);
      ("ParameterName", option_to_yojson string__to_yojson x.parameter_name);
    ]

let parameter_name_value_list_to_yojson tree = list_to_yojson parameter_name_value_to_yojson tree

let update_parameter_group_request_to_yojson (x : update_parameter_group_request) =
  assoc_to_yojson
    [
      ("ParameterNameValues", Some (parameter_name_value_list_to_yojson x.parameter_name_values));
      ("ParameterGroupName", Some (string__to_yojson x.parameter_group_name));
    ]

let boolean_optional_to_yojson = bool_to_yojson
let integer_to_yojson = int_to_yojson

let shard_configuration_request_to_yojson (x : shard_configuration_request) =
  assoc_to_yojson [ ("ShardCount", option_to_yojson integer_to_yojson x.shard_count) ]

let update_multi_region_cluster_request_to_yojson (x : update_multi_region_cluster_request) =
  assoc_to_yojson
    [
      ("UpdateStrategy", option_to_yojson update_strategy_to_yojson x.update_strategy);
      ( "MultiRegionParameterGroupName",
        option_to_yojson string__to_yojson x.multi_region_parameter_group_name );
      ( "ShardConfiguration",
        option_to_yojson shard_configuration_request_to_yojson x.shard_configuration );
      ("EngineVersion", option_to_yojson string__to_yojson x.engine_version);
      ("Description", option_to_yojson string__to_yojson x.description);
      ("NodeType", option_to_yojson string__to_yojson x.node_type);
      ("MultiRegionClusterName", Some (string__to_yojson x.multi_region_cluster_name));
    ]

let service_update_status_to_yojson (x : service_update_status) =
  match x with
  | SCHEDULED -> `String "scheduled"
  | COMPLETE -> `String "complete"
  | IN_PROGRESS -> `String "in-progress"
  | NOT_APPLIED -> `String "available"
  | Unknown_value v -> `String v

let t_stamp_to_yojson = timestamp_epoch_seconds_to_yojson

let ip_discovery_to_yojson (x : ip_discovery) =
  match x with IPV6 -> `String "ipv6" | IPV4 -> `String "ipv4" | Unknown_value v -> `String v

let security_group_ids_list_to_yojson tree = list_to_yojson string__to_yojson tree

let replica_configuration_request_to_yojson (x : replica_configuration_request) =
  assoc_to_yojson [ ("ReplicaCount", option_to_yojson integer_to_yojson x.replica_count) ]

let update_cluster_request_to_yojson (x : update_cluster_request) =
  assoc_to_yojson
    [
      ("IpDiscovery", option_to_yojson ip_discovery_to_yojson x.ip_discovery);
      ("ACLName", option_to_yojson acl_name_to_yojson x.acl_name);
      ( "ShardConfiguration",
        option_to_yojson shard_configuration_request_to_yojson x.shard_configuration );
      ( "ReplicaConfiguration",
        option_to_yojson replica_configuration_request_to_yojson x.replica_configuration );
      ("EngineVersion", option_to_yojson string__to_yojson x.engine_version);
      ("Engine", option_to_yojson string__to_yojson x.engine);
      ("NodeType", option_to_yojson string__to_yojson x.node_type);
      ( "SnapshotRetentionLimit",
        option_to_yojson integer_optional_to_yojson x.snapshot_retention_limit );
      ("SnapshotWindow", option_to_yojson string__to_yojson x.snapshot_window);
      ("ParameterGroupName", option_to_yojson string__to_yojson x.parameter_group_name);
      ("SnsTopicStatus", option_to_yojson string__to_yojson x.sns_topic_status);
      ("SnsTopicArn", option_to_yojson string__to_yojson x.sns_topic_arn);
      ("MaintenanceWindow", option_to_yojson string__to_yojson x.maintenance_window);
      ("SecurityGroupIds", option_to_yojson security_group_ids_list_to_yojson x.security_group_ids);
      ("Description", option_to_yojson string__to_yojson x.description);
      ("ClusterName", Some (string__to_yojson x.cluster_name));
    ]

let update_acl_request_to_yojson (x : update_acl_request) =
  assoc_to_yojson
    [
      ("UserNamesToRemove", option_to_yojson user_name_list_input_to_yojson x.user_names_to_remove);
      ("UserNamesToAdd", option_to_yojson user_name_list_input_to_yojson x.user_names_to_add);
      ("ACLName", Some (string__to_yojson x.acl_name));
    ]

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", option_to_yojson string__to_yojson x.value);
      ("Key", option_to_yojson string__to_yojson x.key);
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree
let key_list_to_yojson tree = list_to_yojson string__to_yojson tree

let untag_resource_request_to_yojson (x : untag_resource_request) =
  assoc_to_yojson
    [
      ("TagKeys", Some (key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (string__to_yojson x.resource_arn));
    ]

let target_bucket_to_yojson = string_to_yojson

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceArn", Some (string__to_yojson x.resource_arn));
    ]

let source_type_to_yojson (x : source_type) =
  match x with
  | Acl -> `String "acl"
  | User -> `String "user"
  | Cluster -> `String "cluster"
  | Subnet_group -> `String "subnet-group"
  | Parameter_group -> `String "parameter-group"
  | Node -> `String "node"
  | Unknown_value v -> `String v

let snapshot_arns_list_to_yojson tree = list_to_yojson string__to_yojson tree
let service_update_status_list_to_yojson tree = list_to_yojson service_update_status_to_yojson tree

let service_update_request_to_yojson (x : service_update_request) =
  assoc_to_yojson
    [
      ("ServiceUpdateNameToApply", option_to_yojson string__to_yojson x.service_update_name_to_apply);
    ]

let boolean__to_yojson = bool_to_yojson
let parameter_name_list_to_yojson tree = list_to_yojson string__to_yojson tree

let reset_parameter_group_request_to_yojson (x : reset_parameter_group_request) =
  assoc_to_yojson
    [
      ("ParameterNames", option_to_yojson parameter_name_list_to_yojson x.parameter_names);
      ("AllParameters", option_to_yojson boolean__to_yojson x.all_parameters);
      ("ParameterGroupName", Some (string__to_yojson x.parameter_group_name));
    ]

let purchase_reserved_nodes_offering_request_to_yojson
    (x : purchase_reserved_nodes_offering_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("NodeCount", option_to_yojson integer_optional_to_yojson x.node_count);
      ("ReservationId", option_to_yojson string__to_yojson x.reservation_id);
      ("ReservedNodesOfferingId", Some (string__to_yojson x.reserved_nodes_offering_id));
    ]

let list_tags_request_to_yojson (x : list_tags_request) =
  assoc_to_yojson [ ("ResourceArn", Some (string__to_yojson x.resource_arn)) ]

let list_allowed_node_type_updates_request_to_yojson (x : list_allowed_node_type_updates_request) =
  assoc_to_yojson [ ("ClusterName", Some (string__to_yojson x.cluster_name)) ]

let list_allowed_multi_region_cluster_updates_request_to_yojson
    (x : list_allowed_multi_region_cluster_updates_request) =
  assoc_to_yojson
    [ ("MultiRegionClusterName", Some (string__to_yojson x.multi_region_cluster_name)) ]

let kms_key_id_to_yojson = string_to_yojson
let filter_value_to_yojson = string_to_yojson
let filter_value_list_to_yojson tree = list_to_yojson filter_value_to_yojson tree
let filter_name_to_yojson = string_to_yojson

let filter_to_yojson (x : filter) =
  assoc_to_yojson
    [
      ("Values", Some (filter_value_list_to_yojson x.values));
      ("Name", Some (filter_name_to_yojson x.name));
    ]

let filter_list_to_yojson tree = list_to_yojson filter_to_yojson tree

let failover_shard_request_to_yojson (x : failover_shard_request) =
  assoc_to_yojson
    [
      ("ShardName", Some (string__to_yojson x.shard_name));
      ("ClusterName", Some (string__to_yojson x.cluster_name));
    ]

let describe_users_request_to_yojson (x : describe_users_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("Filters", option_to_yojson filter_list_to_yojson x.filters);
      ("UserName", option_to_yojson user_name_to_yojson x.user_name);
    ]

let describe_subnet_groups_request_to_yojson (x : describe_subnet_groups_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("SubnetGroupName", option_to_yojson string__to_yojson x.subnet_group_name);
    ]

let describe_snapshots_request_to_yojson (x : describe_snapshots_request) =
  assoc_to_yojson
    [
      ("ShowDetail", option_to_yojson boolean_optional_to_yojson x.show_detail);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("Source", option_to_yojson string__to_yojson x.source);
      ("SnapshotName", option_to_yojson string__to_yojson x.snapshot_name);
      ("ClusterName", option_to_yojson string__to_yojson x.cluster_name);
    ]

let cluster_name_list_to_yojson tree = list_to_yojson string__to_yojson tree

let describe_service_updates_request_to_yojson (x : describe_service_updates_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("Status", option_to_yojson service_update_status_list_to_yojson x.status);
      ("ClusterNames", option_to_yojson cluster_name_list_to_yojson x.cluster_names);
      ("ServiceUpdateName", option_to_yojson string__to_yojson x.service_update_name);
    ]

let describe_reserved_nodes_request_to_yojson (x : describe_reserved_nodes_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("OfferingType", option_to_yojson string__to_yojson x.offering_type);
      ("Duration", option_to_yojson string__to_yojson x.duration);
      ("NodeType", option_to_yojson string__to_yojson x.node_type);
      ("ReservedNodesOfferingId", option_to_yojson string__to_yojson x.reserved_nodes_offering_id);
      ("ReservationId", option_to_yojson string__to_yojson x.reservation_id);
    ]

let describe_reserved_nodes_offerings_request_to_yojson
    (x : describe_reserved_nodes_offerings_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("OfferingType", option_to_yojson string__to_yojson x.offering_type);
      ("Duration", option_to_yojson string__to_yojson x.duration);
      ("NodeType", option_to_yojson string__to_yojson x.node_type);
      ("ReservedNodesOfferingId", option_to_yojson string__to_yojson x.reserved_nodes_offering_id);
    ]

let describe_parameters_request_to_yojson (x : describe_parameters_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("ParameterGroupName", Some (string__to_yojson x.parameter_group_name));
    ]

let describe_parameter_groups_request_to_yojson (x : describe_parameter_groups_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("ParameterGroupName", option_to_yojson string__to_yojson x.parameter_group_name);
    ]

let describe_multi_region_parameters_request_to_yojson
    (x : describe_multi_region_parameters_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("Source", option_to_yojson string__to_yojson x.source);
      ("MultiRegionParameterGroupName", Some (string__to_yojson x.multi_region_parameter_group_name));
    ]

let describe_multi_region_parameter_groups_request_to_yojson
    (x : describe_multi_region_parameter_groups_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ( "MultiRegionParameterGroupName",
        option_to_yojson string__to_yojson x.multi_region_parameter_group_name );
    ]

let describe_multi_region_clusters_request_to_yojson (x : describe_multi_region_clusters_request) =
  assoc_to_yojson
    [
      ("ShowClusterDetails", option_to_yojson boolean_optional_to_yojson x.show_cluster_details);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("MultiRegionClusterName", option_to_yojson string__to_yojson x.multi_region_cluster_name);
    ]

let describe_events_request_to_yojson (x : describe_events_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("Duration", option_to_yojson integer_optional_to_yojson x.duration);
      ("EndTime", option_to_yojson t_stamp_to_yojson x.end_time);
      ("StartTime", option_to_yojson t_stamp_to_yojson x.start_time);
      ("SourceType", option_to_yojson source_type_to_yojson x.source_type);
      ("SourceName", option_to_yojson string__to_yojson x.source_name);
    ]

let describe_engine_versions_request_to_yojson (x : describe_engine_versions_request) =
  assoc_to_yojson
    [
      ("DefaultOnly", option_to_yojson boolean__to_yojson x.default_only);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("ParameterGroupFamily", option_to_yojson string__to_yojson x.parameter_group_family);
      ("EngineVersion", option_to_yojson string__to_yojson x.engine_version);
      ("Engine", option_to_yojson string__to_yojson x.engine);
    ]

let describe_clusters_request_to_yojson (x : describe_clusters_request) =
  assoc_to_yojson
    [
      ("ShowShardDetails", option_to_yojson boolean_optional_to_yojson x.show_shard_details);
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("ClusterName", option_to_yojson string__to_yojson x.cluster_name);
    ]

let describe_ac_ls_request_to_yojson (x : describe_ac_ls_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("ACLName", option_to_yojson string__to_yojson x.acl_name);
    ]

let delete_user_request_to_yojson (x : delete_user_request) =
  assoc_to_yojson [ ("UserName", Some (user_name_to_yojson x.user_name)) ]

let delete_subnet_group_request_to_yojson (x : delete_subnet_group_request) =
  assoc_to_yojson [ ("SubnetGroupName", Some (string__to_yojson x.subnet_group_name)) ]

let delete_snapshot_request_to_yojson (x : delete_snapshot_request) =
  assoc_to_yojson [ ("SnapshotName", Some (string__to_yojson x.snapshot_name)) ]

let delete_parameter_group_request_to_yojson (x : delete_parameter_group_request) =
  assoc_to_yojson [ ("ParameterGroupName", Some (string__to_yojson x.parameter_group_name)) ]

let delete_multi_region_cluster_request_to_yojson (x : delete_multi_region_cluster_request) =
  assoc_to_yojson
    [ ("MultiRegionClusterName", Some (string__to_yojson x.multi_region_cluster_name)) ]

let delete_cluster_request_to_yojson (x : delete_cluster_request) =
  assoc_to_yojson
    [
      ("FinalSnapshotName", option_to_yojson string__to_yojson x.final_snapshot_name);
      ("MultiRegionClusterName", option_to_yojson string__to_yojson x.multi_region_cluster_name);
      ("ClusterName", Some (string__to_yojson x.cluster_name));
    ]

let delete_acl_request_to_yojson (x : delete_acl_request) =
  assoc_to_yojson [ ("ACLName", Some (string__to_yojson x.acl_name)) ]

let create_user_request_to_yojson (x : create_user_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("AccessString", Some (access_string_to_yojson x.access_string));
      ("AuthenticationMode", Some (authentication_mode_to_yojson x.authentication_mode));
      ("UserName", Some (user_name_to_yojson x.user_name));
    ]

let create_subnet_group_request_to_yojson (x : create_subnet_group_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("SubnetIds", Some (subnet_identifier_list_to_yojson x.subnet_ids));
      ("Description", option_to_yojson string__to_yojson x.description);
      ("SubnetGroupName", Some (string__to_yojson x.subnet_group_name));
    ]

let create_snapshot_request_to_yojson (x : create_snapshot_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("KmsKeyId", option_to_yojson string__to_yojson x.kms_key_id);
      ("SnapshotName", Some (string__to_yojson x.snapshot_name));
      ("ClusterName", Some (string__to_yojson x.cluster_name));
    ]

let create_parameter_group_request_to_yojson (x : create_parameter_group_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("Description", option_to_yojson string__to_yojson x.description);
      ("Family", Some (string__to_yojson x.family));
      ("ParameterGroupName", Some (string__to_yojson x.parameter_group_name));
    ]

let create_multi_region_cluster_request_to_yojson (x : create_multi_region_cluster_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("TLSEnabled", option_to_yojson boolean_optional_to_yojson x.tls_enabled);
      ("NumShards", option_to_yojson integer_optional_to_yojson x.num_shards);
      ( "MultiRegionParameterGroupName",
        option_to_yojson string__to_yojson x.multi_region_parameter_group_name );
      ("NodeType", Some (string__to_yojson x.node_type));
      ("EngineVersion", option_to_yojson string__to_yojson x.engine_version);
      ("Engine", option_to_yojson string__to_yojson x.engine);
      ("Description", option_to_yojson string__to_yojson x.description);
      ("MultiRegionClusterNameSuffix", Some (string__to_yojson x.multi_region_cluster_name_suffix));
    ]

let create_cluster_request_to_yojson (x : create_cluster_request) =
  assoc_to_yojson
    [
      ("IpDiscovery", option_to_yojson ip_discovery_to_yojson x.ip_discovery);
      ("NetworkType", option_to_yojson network_type_to_yojson x.network_type);
      ("DataTiering", option_to_yojson boolean_optional_to_yojson x.data_tiering);
      ( "AutoMinorVersionUpgrade",
        option_to_yojson boolean_optional_to_yojson x.auto_minor_version_upgrade );
      ("EngineVersion", option_to_yojson string__to_yojson x.engine_version);
      ("Engine", option_to_yojson string__to_yojson x.engine);
      ("ACLName", Some (acl_name_to_yojson x.acl_name));
      ("SnapshotWindow", option_to_yojson string__to_yojson x.snapshot_window);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ( "SnapshotRetentionLimit",
        option_to_yojson integer_optional_to_yojson x.snapshot_retention_limit );
      ("SnapshotName", option_to_yojson string__to_yojson x.snapshot_name);
      ("SnapshotArns", option_to_yojson snapshot_arns_list_to_yojson x.snapshot_arns);
      ("KmsKeyId", option_to_yojson string__to_yojson x.kms_key_id);
      ("TLSEnabled", option_to_yojson boolean_optional_to_yojson x.tls_enabled);
      ("SnsTopicArn", option_to_yojson string__to_yojson x.sns_topic_arn);
      ("Port", option_to_yojson integer_optional_to_yojson x.port);
      ("MaintenanceWindow", option_to_yojson string__to_yojson x.maintenance_window);
      ("SecurityGroupIds", option_to_yojson security_group_ids_list_to_yojson x.security_group_ids);
      ("SubnetGroupName", option_to_yojson string__to_yojson x.subnet_group_name);
      ("NumReplicasPerShard", option_to_yojson integer_optional_to_yojson x.num_replicas_per_shard);
      ("NumShards", option_to_yojson integer_optional_to_yojson x.num_shards);
      ("Description", option_to_yojson string__to_yojson x.description);
      ("ParameterGroupName", option_to_yojson string__to_yojson x.parameter_group_name);
      ("MultiRegionClusterName", option_to_yojson string__to_yojson x.multi_region_cluster_name);
      ("NodeType", Some (string__to_yojson x.node_type));
      ("ClusterName", Some (string__to_yojson x.cluster_name));
    ]

let create_acl_request_to_yojson (x : create_acl_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("UserNames", option_to_yojson user_name_list_input_to_yojson x.user_names);
      ("ACLName", Some (string__to_yojson x.acl_name));
    ]

let copy_snapshot_request_to_yojson (x : copy_snapshot_request) =
  assoc_to_yojson
    [
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("KmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("TargetBucket", option_to_yojson target_bucket_to_yojson x.target_bucket);
      ("TargetSnapshotName", Some (string__to_yojson x.target_snapshot_name));
      ("SourceSnapshotName", Some (string__to_yojson x.source_snapshot_name));
    ]

let batch_update_cluster_request_to_yojson (x : batch_update_cluster_request) =
  assoc_to_yojson
    [
      ("ServiceUpdate", option_to_yojson service_update_request_to_yojson x.service_update);
      ("ClusterNames", Some (cluster_name_list_to_yojson x.cluster_names));
    ]
