open Smaws_Lib.Json.SerializeHelpers
open Types

let string__to_yojson = string_to_yojson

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

let integer_optional_to_yojson = int_to_yojson
let integer_to_yojson = int_to_yojson
let node_identifier_list_to_yojson tree = list_to_yojson string__to_yojson tree
let t_stamp_to_yojson = timestamp_epoch_seconds_to_yojson

let cluster_endpoint_encryption_type_to_yojson (x : cluster_endpoint_encryption_type) =
  match x with TLS -> `String "TLS" | NONE -> `String "NONE" | Unknown_value v -> `String v

let security_group_identifier_list_to_yojson tree = list_to_yojson string__to_yojson tree

let update_cluster_request_to_yojson (x : update_cluster_request) =
  assoc_to_yojson
    [
      ( "SecurityGroupIds",
        option_to_yojson security_group_identifier_list_to_yojson x.security_group_ids );
      ("ParameterGroupName", option_to_yojson string__to_yojson x.parameter_group_name);
      ("NotificationTopicStatus", option_to_yojson string__to_yojson x.notification_topic_status);
      ("NotificationTopicArn", option_to_yojson string__to_yojson x.notification_topic_arn);
      ( "PreferredMaintenanceWindow",
        option_to_yojson string__to_yojson x.preferred_maintenance_window );
      ("Description", option_to_yojson string__to_yojson x.description);
      ("ClusterName", Some (string__to_yojson x.cluster_name));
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
      ("ResourceName", Some (string__to_yojson x.resource_name));
    ]

let tag_resource_request_to_yojson (x : tag_resource_request) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceName", Some (string__to_yojson x.resource_name));
    ]

let subnet_group_name_list_to_yojson tree = list_to_yojson string__to_yojson tree

let source_type_to_yojson (x : source_type) =
  match x with
  | SUBNET_GROUP -> `String "SUBNET_GROUP"
  | PARAMETER_GROUP -> `String "PARAMETER_GROUP"
  | CLUSTER -> `String "CLUSTER"
  | Unknown_value v -> `String v

let sse_enabled_to_yojson = bool_to_yojson

let sse_specification_to_yojson (x : sse_specification) =
  assoc_to_yojson [ ("Enabled", Some (sse_enabled_to_yojson x.enabled)) ]

let reboot_node_request_to_yojson (x : reboot_node_request) =
  assoc_to_yojson
    [
      ("NodeId", Some (string__to_yojson x.node_id));
      ("ClusterName", Some (string__to_yojson x.cluster_name));
    ]

let parameter_group_name_list_to_yojson tree = list_to_yojson string__to_yojson tree

let list_tags_request_to_yojson (x : list_tags_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("ResourceName", Some (string__to_yojson x.resource_name));
    ]

let availability_zone_list_to_yojson tree = list_to_yojson string__to_yojson tree

let increase_replication_factor_request_to_yojson (x : increase_replication_factor_request) =
  assoc_to_yojson
    [
      ("AvailabilityZones", option_to_yojson availability_zone_list_to_yojson x.availability_zones);
      ("NewReplicationFactor", Some (integer_to_yojson x.new_replication_factor));
      ("ClusterName", Some (string__to_yojson x.cluster_name));
    ]

let describe_subnet_groups_request_to_yojson (x : describe_subnet_groups_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("SubnetGroupNames", option_to_yojson subnet_group_name_list_to_yojson x.subnet_group_names);
    ]

let describe_parameters_request_to_yojson (x : describe_parameters_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("Source", option_to_yojson string__to_yojson x.source);
      ("ParameterGroupName", Some (string__to_yojson x.parameter_group_name));
    ]

let describe_parameter_groups_request_to_yojson (x : describe_parameter_groups_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ( "ParameterGroupNames",
        option_to_yojson parameter_group_name_list_to_yojson x.parameter_group_names );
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

let describe_default_parameters_request_to_yojson (x : describe_default_parameters_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
    ]

let cluster_name_list_to_yojson tree = list_to_yojson string__to_yojson tree

let describe_clusters_request_to_yojson (x : describe_clusters_request) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson string__to_yojson x.next_token);
      ("MaxResults", option_to_yojson integer_optional_to_yojson x.max_results);
      ("ClusterNames", option_to_yojson cluster_name_list_to_yojson x.cluster_names);
    ]

let delete_subnet_group_request_to_yojson (x : delete_subnet_group_request) =
  assoc_to_yojson [ ("SubnetGroupName", Some (string__to_yojson x.subnet_group_name)) ]

let delete_parameter_group_request_to_yojson (x : delete_parameter_group_request) =
  assoc_to_yojson [ ("ParameterGroupName", Some (string__to_yojson x.parameter_group_name)) ]

let delete_cluster_request_to_yojson (x : delete_cluster_request) =
  assoc_to_yojson [ ("ClusterName", Some (string__to_yojson x.cluster_name)) ]

let decrease_replication_factor_request_to_yojson (x : decrease_replication_factor_request) =
  assoc_to_yojson
    [
      ("NodeIdsToRemove", option_to_yojson node_identifier_list_to_yojson x.node_ids_to_remove);
      ("AvailabilityZones", option_to_yojson availability_zone_list_to_yojson x.availability_zones);
      ("NewReplicationFactor", Some (integer_to_yojson x.new_replication_factor));
      ("ClusterName", Some (string__to_yojson x.cluster_name));
    ]

let create_subnet_group_request_to_yojson (x : create_subnet_group_request) =
  assoc_to_yojson
    [
      ("SubnetIds", Some (subnet_identifier_list_to_yojson x.subnet_ids));
      ("Description", option_to_yojson string__to_yojson x.description);
      ("SubnetGroupName", Some (string__to_yojson x.subnet_group_name));
    ]

let create_parameter_group_request_to_yojson (x : create_parameter_group_request) =
  assoc_to_yojson
    [
      ("Description", option_to_yojson string__to_yojson x.description);
      ("ParameterGroupName", Some (string__to_yojson x.parameter_group_name));
    ]

let create_cluster_request_to_yojson (x : create_cluster_request) =
  assoc_to_yojson
    [
      ("NetworkType", option_to_yojson network_type_to_yojson x.network_type);
      ( "ClusterEndpointEncryptionType",
        option_to_yojson cluster_endpoint_encryption_type_to_yojson
          x.cluster_endpoint_encryption_type );
      ("SSESpecification", option_to_yojson sse_specification_to_yojson x.sse_specification);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("ParameterGroupName", option_to_yojson string__to_yojson x.parameter_group_name);
      ("IamRoleArn", Some (string__to_yojson x.iam_role_arn));
      ("NotificationTopicArn", option_to_yojson string__to_yojson x.notification_topic_arn);
      ( "PreferredMaintenanceWindow",
        option_to_yojson string__to_yojson x.preferred_maintenance_window );
      ( "SecurityGroupIds",
        option_to_yojson security_group_identifier_list_to_yojson x.security_group_ids );
      ("SubnetGroupName", option_to_yojson string__to_yojson x.subnet_group_name);
      ("AvailabilityZones", option_to_yojson availability_zone_list_to_yojson x.availability_zones);
      ("ReplicationFactor", Some (integer_to_yojson x.replication_factor));
      ("Description", option_to_yojson string__to_yojson x.description);
      ("NodeType", Some (string__to_yojson x.node_type));
      ("ClusterName", Some (string__to_yojson x.cluster_name));
    ]
