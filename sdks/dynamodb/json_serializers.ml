open Smaws_Lib.Json.SerializeHelpers
open Types

let string_attribute_value_to_yojson = string_to_yojson
let number_attribute_value_to_yojson = string_to_yojson
let binary_attribute_value_to_yojson = blob_to_yojson
let string_set_attribute_value_to_yojson tree = list_to_yojson string_attribute_value_to_yojson tree
let number_set_attribute_value_to_yojson tree = list_to_yojson number_attribute_value_to_yojson tree
let binary_set_attribute_value_to_yojson tree = list_to_yojson binary_attribute_value_to_yojson tree
let attribute_name_to_yojson = string_to_yojson
let null_attribute_value_to_yojson = bool_to_yojson
let boolean_attribute_value_to_yojson = bool_to_yojson

let rec attribute_value_to_yojson (x : attribute_value) =
  match x with
  | BOOL arg -> assoc_to_yojson [ ("BOOL", Some (boolean_attribute_value_to_yojson arg)) ]
  | NULL arg -> assoc_to_yojson [ ("NULL", Some (null_attribute_value_to_yojson arg)) ]
  | L arg -> assoc_to_yojson [ ("L", Some (list_attribute_value_to_yojson arg)) ]
  | M arg -> assoc_to_yojson [ ("M", Some (map_attribute_value_to_yojson arg)) ]
  | BS arg -> assoc_to_yojson [ ("BS", Some (binary_set_attribute_value_to_yojson arg)) ]
  | NS arg -> assoc_to_yojson [ ("NS", Some (number_set_attribute_value_to_yojson arg)) ]
  | SS arg -> assoc_to_yojson [ ("SS", Some (string_set_attribute_value_to_yojson arg)) ]
  | B arg -> assoc_to_yojson [ ("B", Some (binary_attribute_value_to_yojson arg)) ]
  | N arg -> assoc_to_yojson [ ("N", Some (number_attribute_value_to_yojson arg)) ]
  | S arg -> assoc_to_yojson [ ("S", Some (string_attribute_value_to_yojson arg)) ]
  | Unknown_value _ -> Stdlib.invalid_arg "attribute_value: Unknown_value has no value to serialise"

and list_attribute_value_to_yojson tree = list_to_yojson attribute_value_to_yojson tree

and map_attribute_value_to_yojson tree =
  map_to_yojson attribute_name_to_yojson attribute_value_to_yojson tree

let put_item_input_attribute_map_to_yojson tree =
  map_to_yojson attribute_name_to_yojson attribute_value_to_yojson tree

let put_request_to_yojson (x : put_request) =
  assoc_to_yojson [ ("Item", Some (put_item_input_attribute_map_to_yojson x.item)) ]

let key_to_yojson tree = map_to_yojson attribute_name_to_yojson attribute_value_to_yojson tree

let delete_request_to_yojson (x : delete_request) =
  assoc_to_yojson [ ("Key", Some (key_to_yojson x.key)) ]

let write_request_to_yojson (x : write_request) =
  assoc_to_yojson
    [
      ("DeleteRequest", option_to_yojson delete_request_to_yojson x.delete_request);
      ("PutRequest", option_to_yojson put_request_to_yojson x.put_request);
    ]

let write_requests_to_yojson tree = list_to_yojson write_request_to_yojson tree
let long_object_to_yojson = long_to_yojson

let warm_throughput_to_yojson (x : warm_throughput) =
  assoc_to_yojson
    [
      ("WriteUnitsPerSecond", option_to_yojson long_object_to_yojson x.write_units_per_second);
      ("ReadUnitsPerSecond", option_to_yojson long_object_to_yojson x.read_units_per_second);
    ]

let time_to_live_enabled_to_yojson = bool_to_yojson
let time_to_live_attribute_name_to_yojson = string_to_yojson

let time_to_live_specification_to_yojson (x : time_to_live_specification) =
  assoc_to_yojson
    [
      ("AttributeName", Some (time_to_live_attribute_name_to_yojson x.attribute_name));
      ("Enabled", Some (time_to_live_enabled_to_yojson x.enabled));
    ]

let table_arn_to_yojson = string_to_yojson

let update_time_to_live_input_to_yojson (x : update_time_to_live_input) =
  assoc_to_yojson
    [
      ( "TimeToLiveSpecification",
        Some (time_to_live_specification_to_yojson x.time_to_live_specification) );
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let table_name_to_yojson = string_to_yojson
let region_name_to_yojson = string_to_yojson
let index_name_to_yojson = string_to_yojson
let positive_long_object_to_yojson = long_to_yojson
let boolean_object_to_yojson = bool_to_yojson
let auto_scaling_policy_name_to_yojson = string_to_yojson
let integer_object_to_yojson = int_to_yojson
let double_object_to_yojson = double_to_yojson
let auto_scaling_role_arn_to_yojson = string_to_yojson

let auto_scaling_target_tracking_scaling_policy_configuration_update_to_yojson
    (x : auto_scaling_target_tracking_scaling_policy_configuration_update) =
  assoc_to_yojson
    [
      ("TargetValue", Some (double_object_to_yojson x.target_value));
      ("ScaleOutCooldown", option_to_yojson integer_object_to_yojson x.scale_out_cooldown);
      ("ScaleInCooldown", option_to_yojson integer_object_to_yojson x.scale_in_cooldown);
      ("DisableScaleIn", option_to_yojson boolean_object_to_yojson x.disable_scale_in);
    ]

let auto_scaling_policy_update_to_yojson (x : auto_scaling_policy_update) =
  assoc_to_yojson
    [
      ( "TargetTrackingScalingPolicyConfiguration",
        Some
          (auto_scaling_target_tracking_scaling_policy_configuration_update_to_yojson
             x.target_tracking_scaling_policy_configuration) );
      ("PolicyName", option_to_yojson auto_scaling_policy_name_to_yojson x.policy_name);
    ]

let auto_scaling_settings_update_to_yojson (x : auto_scaling_settings_update) =
  assoc_to_yojson
    [
      ( "ScalingPolicyUpdate",
        option_to_yojson auto_scaling_policy_update_to_yojson x.scaling_policy_update );
      ( "AutoScalingRoleArn",
        option_to_yojson auto_scaling_role_arn_to_yojson x.auto_scaling_role_arn );
      ("AutoScalingDisabled", option_to_yojson boolean_object_to_yojson x.auto_scaling_disabled);
      ("MaximumUnits", option_to_yojson positive_long_object_to_yojson x.maximum_units);
      ("MinimumUnits", option_to_yojson positive_long_object_to_yojson x.minimum_units);
    ]

let global_secondary_index_auto_scaling_update_to_yojson
    (x : global_secondary_index_auto_scaling_update) =
  assoc_to_yojson
    [
      ( "ProvisionedWriteCapacityAutoScalingUpdate",
        option_to_yojson auto_scaling_settings_update_to_yojson
          x.provisioned_write_capacity_auto_scaling_update );
      ("IndexName", option_to_yojson index_name_to_yojson x.index_name);
    ]

let global_secondary_index_auto_scaling_update_list_to_yojson tree =
  list_to_yojson global_secondary_index_auto_scaling_update_to_yojson tree

let replica_global_secondary_index_auto_scaling_update_to_yojson
    (x : replica_global_secondary_index_auto_scaling_update) =
  assoc_to_yojson
    [
      ( "ProvisionedReadCapacityAutoScalingUpdate",
        option_to_yojson auto_scaling_settings_update_to_yojson
          x.provisioned_read_capacity_auto_scaling_update );
      ("IndexName", option_to_yojson index_name_to_yojson x.index_name);
    ]

let replica_global_secondary_index_auto_scaling_update_list_to_yojson tree =
  list_to_yojson replica_global_secondary_index_auto_scaling_update_to_yojson tree

let replica_auto_scaling_update_to_yojson (x : replica_auto_scaling_update) =
  assoc_to_yojson
    [
      ( "ReplicaProvisionedReadCapacityAutoScalingUpdate",
        option_to_yojson auto_scaling_settings_update_to_yojson
          x.replica_provisioned_read_capacity_auto_scaling_update );
      ( "ReplicaGlobalSecondaryIndexUpdates",
        option_to_yojson replica_global_secondary_index_auto_scaling_update_list_to_yojson
          x.replica_global_secondary_index_updates );
      ("RegionName", Some (region_name_to_yojson x.region_name));
    ]

let replica_auto_scaling_update_list_to_yojson tree =
  list_to_yojson replica_auto_scaling_update_to_yojson tree

let update_table_replica_auto_scaling_input_to_yojson (x : update_table_replica_auto_scaling_input)
    =
  assoc_to_yojson
    [
      ( "ReplicaUpdates",
        option_to_yojson replica_auto_scaling_update_list_to_yojson x.replica_updates );
      ( "ProvisionedWriteCapacityAutoScalingUpdate",
        option_to_yojson auto_scaling_settings_update_to_yojson
          x.provisioned_write_capacity_auto_scaling_update );
      ("TableName", Some (table_arn_to_yojson x.table_name));
      ( "GlobalSecondaryIndexUpdates",
        option_to_yojson global_secondary_index_auto_scaling_update_list_to_yojson
          x.global_secondary_index_updates );
    ]

let key_schema_attribute_name_to_yojson = string_to_yojson

let scalar_attribute_type_to_yojson (x : scalar_attribute_type) =
  match x with
  | B -> `String "B"
  | N -> `String "N"
  | S -> `String "S"
  | Unknown_value v -> `String v

let attribute_definition_to_yojson (x : attribute_definition) =
  assoc_to_yojson
    [
      ("AttributeType", Some (scalar_attribute_type_to_yojson x.attribute_type));
      ("AttributeName", Some (key_schema_attribute_name_to_yojson x.attribute_name));
    ]

let attribute_definitions_to_yojson tree = list_to_yojson attribute_definition_to_yojson tree

let key_type_to_yojson (x : key_type) =
  match x with RANGE -> `String "RANGE" | HASH -> `String "HASH" | Unknown_value v -> `String v

let key_schema_element_to_yojson (x : key_schema_element) =
  assoc_to_yojson
    [
      ("KeyType", Some (key_type_to_yojson x.key_type));
      ("AttributeName", Some (key_schema_attribute_name_to_yojson x.attribute_name));
    ]

let key_schema_to_yojson tree = list_to_yojson key_schema_element_to_yojson tree
let date_to_yojson = timestamp_epoch_seconds_to_yojson

let billing_mode_to_yojson (x : billing_mode) =
  match x with
  | PAY_PER_REQUEST -> `String "PAY_PER_REQUEST"
  | PROVISIONED -> `String "PROVISIONED"
  | Unknown_value v -> `String v

let projection_type_to_yojson (x : projection_type) =
  match x with
  | INCLUDE -> `String "INCLUDE"
  | KEYS_ONLY -> `String "KEYS_ONLY"
  | ALL -> `String "ALL"
  | Unknown_value v -> `String v

let non_key_attribute_name_to_yojson = string_to_yojson

let non_key_attribute_name_list_to_yojson tree =
  list_to_yojson non_key_attribute_name_to_yojson tree

let projection_to_yojson (x : projection) =
  assoc_to_yojson
    [
      ( "NonKeyAttributes",
        option_to_yojson non_key_attribute_name_list_to_yojson x.non_key_attributes );
      ("ProjectionType", option_to_yojson projection_type_to_yojson x.projection_type);
    ]

let on_demand_throughput_to_yojson (x : on_demand_throughput) =
  assoc_to_yojson
    [
      ("MaxWriteRequestUnits", option_to_yojson long_object_to_yojson x.max_write_request_units);
      ("MaxReadRequestUnits", option_to_yojson long_object_to_yojson x.max_read_request_units);
    ]

let stream_enabled_to_yojson = bool_to_yojson

let stream_view_type_to_yojson (x : stream_view_type) =
  match x with
  | KEYS_ONLY -> `String "KEYS_ONLY"
  | NEW_AND_OLD_IMAGES -> `String "NEW_AND_OLD_IMAGES"
  | OLD_IMAGE -> `String "OLD_IMAGE"
  | NEW_IMAGE -> `String "NEW_IMAGE"
  | Unknown_value v -> `String v

let stream_specification_to_yojson (x : stream_specification) =
  assoc_to_yojson
    [
      ("StreamViewType", option_to_yojson stream_view_type_to_yojson x.stream_view_type);
      ("StreamEnabled", Some (stream_enabled_to_yojson x.stream_enabled));
    ]

let stream_arn_to_yojson = string_to_yojson
let kms_master_key_id_to_yojson = string_to_yojson

let provisioned_throughput_override_to_yojson (x : provisioned_throughput_override) =
  assoc_to_yojson
    [ ("ReadCapacityUnits", option_to_yojson positive_long_object_to_yojson x.read_capacity_units) ]

let on_demand_throughput_override_to_yojson (x : on_demand_throughput_override) =
  assoc_to_yojson
    [ ("MaxReadRequestUnits", option_to_yojson long_object_to_yojson x.max_read_request_units) ]

let table_class_to_yojson (x : table_class) =
  match x with
  | STANDARD_INFREQUENT_ACCESS -> `String "STANDARD_INFREQUENT_ACCESS"
  | STANDARD -> `String "STANDARD"
  | Unknown_value v -> `String v

let global_table_settings_replication_mode_to_yojson (x : global_table_settings_replication_mode) =
  match x with
  | ENABLED_WITH_OVERRIDES -> `String "ENABLED_WITH_OVERRIDES"
  | DISABLED -> `String "DISABLED"
  | ENABLED -> `String "ENABLED"
  | Unknown_value v -> `String v

let backup_arn_to_yojson = string_to_yojson

let sse_type_to_yojson (x : sse_type) =
  match x with KMS -> `String "KMS" | AES256 -> `String "AES256" | Unknown_value v -> `String v

let deletion_protection_enabled_to_yojson = bool_to_yojson

let multi_region_consistency_to_yojson (x : multi_region_consistency) =
  match x with
  | STRONG -> `String "STRONG"
  | EVENTUAL -> `String "EVENTUAL"
  | Unknown_value v -> `String v

let provisioned_throughput_to_yojson (x : provisioned_throughput) =
  assoc_to_yojson
    [
      ("WriteCapacityUnits", Some (positive_long_object_to_yojson x.write_capacity_units));
      ("ReadCapacityUnits", Some (positive_long_object_to_yojson x.read_capacity_units));
    ]

let update_global_secondary_index_action_to_yojson (x : update_global_secondary_index_action) =
  assoc_to_yojson
    [
      ("WarmThroughput", option_to_yojson warm_throughput_to_yojson x.warm_throughput);
      ("OnDemandThroughput", option_to_yojson on_demand_throughput_to_yojson x.on_demand_throughput);
      ( "ProvisionedThroughput",
        option_to_yojson provisioned_throughput_to_yojson x.provisioned_throughput );
      ("IndexName", Some (index_name_to_yojson x.index_name));
    ]

let create_global_secondary_index_action_to_yojson (x : create_global_secondary_index_action) =
  assoc_to_yojson
    [
      ("WarmThroughput", option_to_yojson warm_throughput_to_yojson x.warm_throughput);
      ("OnDemandThroughput", option_to_yojson on_demand_throughput_to_yojson x.on_demand_throughput);
      ( "ProvisionedThroughput",
        option_to_yojson provisioned_throughput_to_yojson x.provisioned_throughput );
      ("Projection", Some (projection_to_yojson x.projection));
      ("KeySchema", Some (key_schema_to_yojson x.key_schema));
      ("IndexName", Some (index_name_to_yojson x.index_name));
    ]

let delete_global_secondary_index_action_to_yojson (x : delete_global_secondary_index_action) =
  assoc_to_yojson [ ("IndexName", Some (index_name_to_yojson x.index_name)) ]

let global_secondary_index_update_to_yojson (x : global_secondary_index_update) =
  assoc_to_yojson
    [
      ("Delete", option_to_yojson delete_global_secondary_index_action_to_yojson x.delete);
      ("Create", option_to_yojson create_global_secondary_index_action_to_yojson x.create);
      ("Update", option_to_yojson update_global_secondary_index_action_to_yojson x.update);
    ]

let global_secondary_index_update_list_to_yojson tree =
  list_to_yojson global_secondary_index_update_to_yojson tree

let sse_enabled_to_yojson = bool_to_yojson

let sse_specification_to_yojson (x : sse_specification) =
  assoc_to_yojson
    [
      ("KMSMasterKeyId", option_to_yojson kms_master_key_id_to_yojson x.kms_master_key_id);
      ("SSEType", option_to_yojson sse_type_to_yojson x.sse_type);
      ("Enabled", option_to_yojson sse_enabled_to_yojson x.enabled);
    ]

let replica_global_secondary_index_to_yojson (x : replica_global_secondary_index) =
  assoc_to_yojson
    [
      ( "OnDemandThroughputOverride",
        option_to_yojson on_demand_throughput_override_to_yojson x.on_demand_throughput_override );
      ( "ProvisionedThroughputOverride",
        option_to_yojson provisioned_throughput_override_to_yojson x.provisioned_throughput_override
      );
      ("IndexName", Some (index_name_to_yojson x.index_name));
    ]

let replica_global_secondary_index_list_to_yojson tree =
  list_to_yojson replica_global_secondary_index_to_yojson tree

let create_replication_group_member_action_to_yojson (x : create_replication_group_member_action) =
  assoc_to_yojson
    [
      ("TableClassOverride", option_to_yojson table_class_to_yojson x.table_class_override);
      ( "GlobalSecondaryIndexes",
        option_to_yojson replica_global_secondary_index_list_to_yojson x.global_secondary_indexes );
      ( "OnDemandThroughputOverride",
        option_to_yojson on_demand_throughput_override_to_yojson x.on_demand_throughput_override );
      ( "ProvisionedThroughputOverride",
        option_to_yojson provisioned_throughput_override_to_yojson x.provisioned_throughput_override
      );
      ("KMSMasterKeyId", option_to_yojson kms_master_key_id_to_yojson x.kms_master_key_id);
      ("RegionName", Some (region_name_to_yojson x.region_name));
    ]

let update_replication_group_member_action_to_yojson (x : update_replication_group_member_action) =
  assoc_to_yojson
    [
      ("TableClassOverride", option_to_yojson table_class_to_yojson x.table_class_override);
      ( "GlobalSecondaryIndexes",
        option_to_yojson replica_global_secondary_index_list_to_yojson x.global_secondary_indexes );
      ( "OnDemandThroughputOverride",
        option_to_yojson on_demand_throughput_override_to_yojson x.on_demand_throughput_override );
      ( "ProvisionedThroughputOverride",
        option_to_yojson provisioned_throughput_override_to_yojson x.provisioned_throughput_override
      );
      ("KMSMasterKeyId", option_to_yojson kms_master_key_id_to_yojson x.kms_master_key_id);
      ("RegionName", Some (region_name_to_yojson x.region_name));
    ]

let delete_replication_group_member_action_to_yojson (x : delete_replication_group_member_action) =
  assoc_to_yojson [ ("RegionName", Some (region_name_to_yojson x.region_name)) ]

let replication_group_update_to_yojson (x : replication_group_update) =
  assoc_to_yojson
    [
      ("Delete", option_to_yojson delete_replication_group_member_action_to_yojson x.delete);
      ("Update", option_to_yojson update_replication_group_member_action_to_yojson x.update);
      ("Create", option_to_yojson create_replication_group_member_action_to_yojson x.create);
    ]

let replication_group_update_list_to_yojson tree =
  list_to_yojson replication_group_update_to_yojson tree

let create_global_table_witness_group_member_action_to_yojson
    (x : create_global_table_witness_group_member_action) =
  assoc_to_yojson [ ("RegionName", Some (region_name_to_yojson x.region_name)) ]

let delete_global_table_witness_group_member_action_to_yojson
    (x : delete_global_table_witness_group_member_action) =
  assoc_to_yojson [ ("RegionName", Some (region_name_to_yojson x.region_name)) ]

let global_table_witness_group_update_to_yojson (x : global_table_witness_group_update) =
  assoc_to_yojson
    [
      ("Delete", option_to_yojson delete_global_table_witness_group_member_action_to_yojson x.delete);
      ("Create", option_to_yojson create_global_table_witness_group_member_action_to_yojson x.create);
    ]

let global_table_witness_group_update_list_to_yojson tree =
  list_to_yojson global_table_witness_group_update_to_yojson tree

let update_table_input_to_yojson (x : update_table_input) =
  assoc_to_yojson
    [
      ( "GlobalTableSettingsReplicationMode",
        option_to_yojson global_table_settings_replication_mode_to_yojson
          x.global_table_settings_replication_mode );
      ("WarmThroughput", option_to_yojson warm_throughput_to_yojson x.warm_throughput);
      ("OnDemandThroughput", option_to_yojson on_demand_throughput_to_yojson x.on_demand_throughput);
      ( "GlobalTableWitnessUpdates",
        option_to_yojson global_table_witness_group_update_list_to_yojson
          x.global_table_witness_updates );
      ( "MultiRegionConsistency",
        option_to_yojson multi_region_consistency_to_yojson x.multi_region_consistency );
      ( "DeletionProtectionEnabled",
        option_to_yojson deletion_protection_enabled_to_yojson x.deletion_protection_enabled );
      ("TableClass", option_to_yojson table_class_to_yojson x.table_class);
      ("ReplicaUpdates", option_to_yojson replication_group_update_list_to_yojson x.replica_updates);
      ("SSESpecification", option_to_yojson sse_specification_to_yojson x.sse_specification);
      ("StreamSpecification", option_to_yojson stream_specification_to_yojson x.stream_specification);
      ( "GlobalSecondaryIndexUpdates",
        option_to_yojson global_secondary_index_update_list_to_yojson
          x.global_secondary_index_updates );
      ( "ProvisionedThroughput",
        option_to_yojson provisioned_throughput_to_yojson x.provisioned_throughput );
      ("BillingMode", option_to_yojson billing_mode_to_yojson x.billing_mode);
      ("TableName", Some (table_arn_to_yojson x.table_name));
      ( "AttributeDefinitions",
        option_to_yojson attribute_definitions_to_yojson x.attribute_definitions );
    ]

let approximate_creation_date_time_precision_to_yojson
    (x : approximate_creation_date_time_precision) =
  match x with
  | MICROSECOND -> `String "MICROSECOND"
  | MILLISECOND -> `String "MILLISECOND"
  | Unknown_value v -> `String v

let update_kinesis_streaming_configuration_to_yojson (x : update_kinesis_streaming_configuration) =
  assoc_to_yojson
    [
      ( "ApproximateCreationDateTimePrecision",
        option_to_yojson approximate_creation_date_time_precision_to_yojson
          x.approximate_creation_date_time_precision );
    ]

let update_kinesis_streaming_destination_input_to_yojson
    (x : update_kinesis_streaming_destination_input) =
  assoc_to_yojson
    [
      ( "UpdateKinesisStreamingConfiguration",
        option_to_yojson update_kinesis_streaming_configuration_to_yojson
          x.update_kinesis_streaming_configuration );
      ("StreamArn", Some (stream_arn_to_yojson x.stream_arn));
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let attribute_action_to_yojson (x : attribute_action) =
  match x with
  | DELETE -> `String "DELETE"
  | PUT -> `String "PUT"
  | ADD -> `String "ADD"
  | Unknown_value v -> `String v

let attribute_value_update_to_yojson (x : attribute_value_update) =
  assoc_to_yojson
    [
      ("Action", option_to_yojson attribute_action_to_yojson x.action);
      ("Value", option_to_yojson attribute_value_to_yojson x.value);
    ]

let attribute_updates_to_yojson tree =
  map_to_yojson attribute_name_to_yojson attribute_value_update_to_yojson tree

let comparison_operator_to_yojson (x : comparison_operator) =
  match x with
  | BEGINS_WITH -> `String "BEGINS_WITH"
  | NOT_CONTAINS -> `String "NOT_CONTAINS"
  | CONTAINS -> `String "CONTAINS"
  | NULL -> `String "NULL"
  | NOT_NULL -> `String "NOT_NULL"
  | BETWEEN -> `String "BETWEEN"
  | GT -> `String "GT"
  | GE -> `String "GE"
  | LT -> `String "LT"
  | LE -> `String "LE"
  | IN -> `String "IN"
  | NE -> `String "NE"
  | EQ -> `String "EQ"
  | Unknown_value v -> `String v

let attribute_value_list_to_yojson tree = list_to_yojson attribute_value_to_yojson tree

let expected_attribute_value_to_yojson (x : expected_attribute_value) =
  assoc_to_yojson
    [
      ("AttributeValueList", option_to_yojson attribute_value_list_to_yojson x.attribute_value_list);
      ("ComparisonOperator", option_to_yojson comparison_operator_to_yojson x.comparison_operator);
      ("Exists", option_to_yojson boolean_object_to_yojson x.exists);
      ("Value", option_to_yojson attribute_value_to_yojson x.value);
    ]

let expected_attribute_map_to_yojson tree =
  map_to_yojson attribute_name_to_yojson expected_attribute_value_to_yojson tree

let conditional_operator_to_yojson (x : conditional_operator) =
  match x with OR -> `String "OR" | AND -> `String "AND" | Unknown_value v -> `String v

let return_value_to_yojson (x : return_value) =
  match x with
  | UPDATED_NEW -> `String "UPDATED_NEW"
  | ALL_NEW -> `String "ALL_NEW"
  | UPDATED_OLD -> `String "UPDATED_OLD"
  | ALL_OLD -> `String "ALL_OLD"
  | NONE -> `String "NONE"
  | Unknown_value v -> `String v

let return_consumed_capacity_to_yojson (x : return_consumed_capacity) =
  match x with
  | NONE -> `String "NONE"
  | TOTAL -> `String "TOTAL"
  | INDEXES -> `String "INDEXES"
  | Unknown_value v -> `String v

let return_item_collection_metrics_to_yojson (x : return_item_collection_metrics) =
  match x with NONE -> `String "NONE" | SIZE -> `String "SIZE" | Unknown_value v -> `String v

let update_expression_to_yojson = string_to_yojson
let condition_expression_to_yojson = string_to_yojson
let expression_attribute_name_variable_to_yojson = string_to_yojson

let expression_attribute_name_map_to_yojson tree =
  map_to_yojson expression_attribute_name_variable_to_yojson attribute_name_to_yojson tree

let expression_attribute_value_variable_to_yojson = string_to_yojson

let expression_attribute_value_map_to_yojson tree =
  map_to_yojson expression_attribute_value_variable_to_yojson attribute_value_to_yojson tree

let return_values_on_condition_check_failure_to_yojson
    (x : return_values_on_condition_check_failure) =
  match x with
  | NONE -> `String "NONE"
  | ALL_OLD -> `String "ALL_OLD"
  | Unknown_value v -> `String v

let update_item_input_to_yojson (x : update_item_input) =
  assoc_to_yojson
    [
      ( "ReturnValuesOnConditionCheckFailure",
        option_to_yojson return_values_on_condition_check_failure_to_yojson
          x.return_values_on_condition_check_failure );
      ( "ExpressionAttributeValues",
        option_to_yojson expression_attribute_value_map_to_yojson x.expression_attribute_values );
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ("ConditionExpression", option_to_yojson condition_expression_to_yojson x.condition_expression);
      ("UpdateExpression", option_to_yojson update_expression_to_yojson x.update_expression);
      ( "ReturnItemCollectionMetrics",
        option_to_yojson return_item_collection_metrics_to_yojson x.return_item_collection_metrics
      );
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("ReturnValues", option_to_yojson return_value_to_yojson x.return_values);
      ("ConditionalOperator", option_to_yojson conditional_operator_to_yojson x.conditional_operator);
      ("Expected", option_to_yojson expected_attribute_map_to_yojson x.expected);
      ("AttributeUpdates", option_to_yojson attribute_updates_to_yojson x.attribute_updates);
      ("Key", Some (key_to_yojson x.key));
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let global_table_global_secondary_index_settings_update_to_yojson
    (x : global_table_global_secondary_index_settings_update) =
  assoc_to_yojson
    [
      ( "ProvisionedWriteCapacityAutoScalingSettingsUpdate",
        option_to_yojson auto_scaling_settings_update_to_yojson
          x.provisioned_write_capacity_auto_scaling_settings_update );
      ( "ProvisionedWriteCapacityUnits",
        option_to_yojson positive_long_object_to_yojson x.provisioned_write_capacity_units );
      ("IndexName", Some (index_name_to_yojson x.index_name));
    ]

let global_table_global_secondary_index_settings_update_list_to_yojson tree =
  list_to_yojson global_table_global_secondary_index_settings_update_to_yojson tree

let replica_global_secondary_index_settings_update_to_yojson
    (x : replica_global_secondary_index_settings_update) =
  assoc_to_yojson
    [
      ( "ProvisionedReadCapacityAutoScalingSettingsUpdate",
        option_to_yojson auto_scaling_settings_update_to_yojson
          x.provisioned_read_capacity_auto_scaling_settings_update );
      ( "ProvisionedReadCapacityUnits",
        option_to_yojson positive_long_object_to_yojson x.provisioned_read_capacity_units );
      ("IndexName", Some (index_name_to_yojson x.index_name));
    ]

let replica_global_secondary_index_settings_update_list_to_yojson tree =
  list_to_yojson replica_global_secondary_index_settings_update_to_yojson tree

let replica_settings_update_to_yojson (x : replica_settings_update) =
  assoc_to_yojson
    [
      ("ReplicaTableClass", option_to_yojson table_class_to_yojson x.replica_table_class);
      ( "ReplicaGlobalSecondaryIndexSettingsUpdate",
        option_to_yojson replica_global_secondary_index_settings_update_list_to_yojson
          x.replica_global_secondary_index_settings_update );
      ( "ReplicaProvisionedReadCapacityAutoScalingSettingsUpdate",
        option_to_yojson auto_scaling_settings_update_to_yojson
          x.replica_provisioned_read_capacity_auto_scaling_settings_update );
      ( "ReplicaProvisionedReadCapacityUnits",
        option_to_yojson positive_long_object_to_yojson x.replica_provisioned_read_capacity_units );
      ("RegionName", Some (region_name_to_yojson x.region_name));
    ]

let replica_settings_update_list_to_yojson tree =
  list_to_yojson replica_settings_update_to_yojson tree

let update_global_table_settings_input_to_yojson (x : update_global_table_settings_input) =
  assoc_to_yojson
    [
      ( "ReplicaSettingsUpdate",
        option_to_yojson replica_settings_update_list_to_yojson x.replica_settings_update );
      ( "GlobalTableGlobalSecondaryIndexSettingsUpdate",
        option_to_yojson global_table_global_secondary_index_settings_update_list_to_yojson
          x.global_table_global_secondary_index_settings_update );
      ( "GlobalTableProvisionedWriteCapacityAutoScalingSettingsUpdate",
        option_to_yojson auto_scaling_settings_update_to_yojson
          x.global_table_provisioned_write_capacity_auto_scaling_settings_update );
      ( "GlobalTableProvisionedWriteCapacityUnits",
        option_to_yojson positive_long_object_to_yojson
          x.global_table_provisioned_write_capacity_units );
      ("GlobalTableBillingMode", option_to_yojson billing_mode_to_yojson x.global_table_billing_mode);
      ("GlobalTableName", Some (table_name_to_yojson x.global_table_name));
    ]

let create_replica_action_to_yojson (x : create_replica_action) =
  assoc_to_yojson [ ("RegionName", Some (region_name_to_yojson x.region_name)) ]

let delete_replica_action_to_yojson (x : delete_replica_action) =
  assoc_to_yojson [ ("RegionName", Some (region_name_to_yojson x.region_name)) ]

let replica_update_to_yojson (x : replica_update) =
  assoc_to_yojson
    [
      ("Delete", option_to_yojson delete_replica_action_to_yojson x.delete);
      ("Create", option_to_yojson create_replica_action_to_yojson x.create);
    ]

let replica_update_list_to_yojson tree = list_to_yojson replica_update_to_yojson tree

let update_global_table_input_to_yojson (x : update_global_table_input) =
  assoc_to_yojson
    [
      ("ReplicaUpdates", Some (replica_update_list_to_yojson x.replica_updates));
      ("GlobalTableName", Some (table_name_to_yojson x.global_table_name));
    ]

let contributor_insights_mode_to_yojson (x : contributor_insights_mode) =
  match x with
  | THROTTLED_KEYS -> `String "THROTTLED_KEYS"
  | ACCESSED_AND_THROTTLED_KEYS -> `String "ACCESSED_AND_THROTTLED_KEYS"
  | Unknown_value v -> `String v

let contributor_insights_action_to_yojson (x : contributor_insights_action) =
  match x with
  | DISABLE -> `String "DISABLE"
  | ENABLE -> `String "ENABLE"
  | Unknown_value v -> `String v

let update_contributor_insights_input_to_yojson (x : update_contributor_insights_input) =
  assoc_to_yojson
    [
      ( "ContributorInsightsMode",
        option_to_yojson contributor_insights_mode_to_yojson x.contributor_insights_mode );
      ( "ContributorInsightsAction",
        Some (contributor_insights_action_to_yojson x.contributor_insights_action) );
      ("IndexName", option_to_yojson index_name_to_yojson x.index_name);
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let recovery_period_in_days_to_yojson = int_to_yojson

let point_in_time_recovery_specification_to_yojson (x : point_in_time_recovery_specification) =
  assoc_to_yojson
    [
      ( "RecoveryPeriodInDays",
        option_to_yojson recovery_period_in_days_to_yojson x.recovery_period_in_days );
      ( "PointInTimeRecoveryEnabled",
        Some (boolean_object_to_yojson x.point_in_time_recovery_enabled) );
    ]

let update_continuous_backups_input_to_yojson (x : update_continuous_backups_input) =
  assoc_to_yojson
    [
      ( "PointInTimeRecoverySpecification",
        Some (point_in_time_recovery_specification_to_yojson x.point_in_time_recovery_specification)
      );
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let update_to_yojson (x : update) =
  assoc_to_yojson
    [
      ( "ReturnValuesOnConditionCheckFailure",
        option_to_yojson return_values_on_condition_check_failure_to_yojson
          x.return_values_on_condition_check_failure );
      ( "ExpressionAttributeValues",
        option_to_yojson expression_attribute_value_map_to_yojson x.expression_attribute_values );
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ("ConditionExpression", option_to_yojson condition_expression_to_yojson x.condition_expression);
      ("TableName", Some (table_arn_to_yojson x.table_name));
      ("UpdateExpression", Some (update_expression_to_yojson x.update_expression));
      ("Key", Some (key_to_yojson x.key));
    ]

let resource_arn_string_to_yojson = string_to_yojson
let tag_key_string_to_yojson = string_to_yojson
let tag_key_list_to_yojson tree = list_to_yojson tag_key_string_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("TagKeys", Some (tag_key_list_to_yojson x.tag_keys));
      ("ResourceArn", Some (resource_arn_string_to_yojson x.resource_arn));
    ]

let condition_check_to_yojson (x : condition_check) =
  assoc_to_yojson
    [
      ( "ReturnValuesOnConditionCheckFailure",
        option_to_yojson return_values_on_condition_check_failure_to_yojson
          x.return_values_on_condition_check_failure );
      ( "ExpressionAttributeValues",
        option_to_yojson expression_attribute_value_map_to_yojson x.expression_attribute_values );
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ("ConditionExpression", Some (condition_expression_to_yojson x.condition_expression));
      ("TableName", Some (table_arn_to_yojson x.table_name));
      ("Key", Some (key_to_yojson x.key));
    ]

let put_to_yojson (x : put) =
  assoc_to_yojson
    [
      ( "ReturnValuesOnConditionCheckFailure",
        option_to_yojson return_values_on_condition_check_failure_to_yojson
          x.return_values_on_condition_check_failure );
      ( "ExpressionAttributeValues",
        option_to_yojson expression_attribute_value_map_to_yojson x.expression_attribute_values );
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ("ConditionExpression", option_to_yojson condition_expression_to_yojson x.condition_expression);
      ("TableName", Some (table_arn_to_yojson x.table_name));
      ("Item", Some (put_item_input_attribute_map_to_yojson x.item));
    ]

let delete_to_yojson (x : delete) =
  assoc_to_yojson
    [
      ( "ReturnValuesOnConditionCheckFailure",
        option_to_yojson return_values_on_condition_check_failure_to_yojson
          x.return_values_on_condition_check_failure );
      ( "ExpressionAttributeValues",
        option_to_yojson expression_attribute_value_map_to_yojson x.expression_attribute_values );
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ("ConditionExpression", option_to_yojson condition_expression_to_yojson x.condition_expression);
      ("TableName", Some (table_arn_to_yojson x.table_name));
      ("Key", Some (key_to_yojson x.key));
    ]

let transact_write_item_to_yojson (x : transact_write_item) =
  assoc_to_yojson
    [
      ("Update", option_to_yojson update_to_yojson x.update);
      ("Delete", option_to_yojson delete_to_yojson x.delete);
      ("Put", option_to_yojson put_to_yojson x.put);
      ("ConditionCheck", option_to_yojson condition_check_to_yojson x.condition_check);
    ]

let transact_write_item_list_to_yojson tree = list_to_yojson transact_write_item_to_yojson tree
let client_request_token_to_yojson = string_to_yojson

let transact_write_items_input_to_yojson (x : transact_write_items_input) =
  assoc_to_yojson
    [
      ( "ClientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ( "ReturnItemCollectionMetrics",
        option_to_yojson return_item_collection_metrics_to_yojson x.return_item_collection_metrics
      );
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("TransactItems", Some (transact_write_item_list_to_yojson x.transact_items));
    ]

let projection_expression_to_yojson = string_to_yojson

let get_to_yojson (x : get) =
  assoc_to_yojson
    [
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ( "ProjectionExpression",
        option_to_yojson projection_expression_to_yojson x.projection_expression );
      ("TableName", Some (table_arn_to_yojson x.table_name));
      ("Key", Some (key_to_yojson x.key));
    ]

let transact_get_item_to_yojson (x : transact_get_item) =
  assoc_to_yojson [ ("Get", Some (get_to_yojson x.get)) ]

let transact_get_item_list_to_yojson tree = list_to_yojson transact_get_item_to_yojson tree

let transact_get_items_input_to_yojson (x : transact_get_items_input) =
  assoc_to_yojson
    [
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("TransactItems", Some (transact_get_item_list_to_yojson x.transact_items));
    ]

let time_range_upper_bound_to_yojson = timestamp_epoch_seconds_to_yojson
let time_range_lower_bound_to_yojson = timestamp_epoch_seconds_to_yojson
let tag_value_string_to_yojson = string_to_yojson

let tag_to_yojson (x : tag) =
  assoc_to_yojson
    [
      ("Value", Some (tag_value_string_to_yojson x.value));
      ("Key", Some (tag_key_string_to_yojson x.key));
    ]

let tag_list_to_yojson tree = list_to_yojson tag_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("Tags", Some (tag_list_to_yojson x.tags));
      ("ResourceArn", Some (resource_arn_string_to_yojson x.resource_arn));
    ]

let global_secondary_index_to_yojson (x : global_secondary_index) =
  assoc_to_yojson
    [
      ("WarmThroughput", option_to_yojson warm_throughput_to_yojson x.warm_throughput);
      ("OnDemandThroughput", option_to_yojson on_demand_throughput_to_yojson x.on_demand_throughput);
      ( "ProvisionedThroughput",
        option_to_yojson provisioned_throughput_to_yojson x.provisioned_throughput );
      ("Projection", Some (projection_to_yojson x.projection));
      ("KeySchema", Some (key_schema_to_yojson x.key_schema));
      ("IndexName", Some (index_name_to_yojson x.index_name));
    ]

let global_secondary_index_list_to_yojson tree =
  list_to_yojson global_secondary_index_to_yojson tree

let table_creation_parameters_to_yojson (x : table_creation_parameters) =
  assoc_to_yojson
    [
      ( "GlobalSecondaryIndexes",
        option_to_yojson global_secondary_index_list_to_yojson x.global_secondary_indexes );
      ("SSESpecification", option_to_yojson sse_specification_to_yojson x.sse_specification);
      ("OnDemandThroughput", option_to_yojson on_demand_throughput_to_yojson x.on_demand_throughput);
      ( "ProvisionedThroughput",
        option_to_yojson provisioned_throughput_to_yojson x.provisioned_throughput );
      ("BillingMode", option_to_yojson billing_mode_to_yojson x.billing_mode);
      ("KeySchema", Some (key_schema_to_yojson x.key_schema));
      ("AttributeDefinitions", Some (attribute_definitions_to_yojson x.attribute_definitions));
      ("TableName", Some (table_name_to_yojson x.table_name));
    ]

let select_to_yojson (x : select) =
  match x with
  | COUNT -> `String "COUNT"
  | SPECIFIC_ATTRIBUTES -> `String "SPECIFIC_ATTRIBUTES"
  | ALL_PROJECTED_ATTRIBUTES -> `String "ALL_PROJECTED_ATTRIBUTES"
  | ALL_ATTRIBUTES -> `String "ALL_ATTRIBUTES"
  | Unknown_value v -> `String v

let scan_total_segments_to_yojson = int_to_yojson
let scan_segment_to_yojson = int_to_yojson
let attribute_name_list_to_yojson tree = list_to_yojson attribute_name_to_yojson tree
let positive_integer_object_to_yojson = int_to_yojson

let condition_to_yojson (x : condition) =
  assoc_to_yojson
    [
      ("ComparisonOperator", Some (comparison_operator_to_yojson x.comparison_operator));
      ("AttributeValueList", option_to_yojson attribute_value_list_to_yojson x.attribute_value_list);
    ]

let filter_condition_map_to_yojson tree =
  map_to_yojson attribute_name_to_yojson condition_to_yojson tree

let consistent_read_to_yojson = bool_to_yojson

let scan_input_to_yojson (x : scan_input) =
  assoc_to_yojson
    [
      ("ConsistentRead", option_to_yojson consistent_read_to_yojson x.consistent_read);
      ( "ExpressionAttributeValues",
        option_to_yojson expression_attribute_value_map_to_yojson x.expression_attribute_values );
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ("FilterExpression", option_to_yojson condition_expression_to_yojson x.filter_expression);
      ( "ProjectionExpression",
        option_to_yojson projection_expression_to_yojson x.projection_expression );
      ("Segment", option_to_yojson scan_segment_to_yojson x.segment);
      ("TotalSegments", option_to_yojson scan_total_segments_to_yojson x.total_segments);
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("ExclusiveStartKey", option_to_yojson key_to_yojson x.exclusive_start_key);
      ("ConditionalOperator", option_to_yojson conditional_operator_to_yojson x.conditional_operator);
      ("ScanFilter", option_to_yojson filter_condition_map_to_yojson x.scan_filter);
      ("Select", option_to_yojson select_to_yojson x.select);
      ("Limit", option_to_yojson positive_integer_object_to_yojson x.limit);
      ("AttributesToGet", option_to_yojson attribute_name_list_to_yojson x.attributes_to_get);
      ("IndexName", option_to_yojson index_name_to_yojson x.index_name);
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let s3_sse_kms_key_id_to_yojson = string_to_yojson

let s3_sse_algorithm_to_yojson (x : s3_sse_algorithm) =
  match x with KMS -> `String "KMS" | AES256 -> `String "AES256" | Unknown_value v -> `String v

let s3_prefix_to_yojson = string_to_yojson
let s3_bucket_owner_to_yojson = string_to_yojson
let s3_bucket_to_yojson = string_to_yojson

let s3_bucket_source_to_yojson (x : s3_bucket_source) =
  assoc_to_yojson
    [
      ("S3KeyPrefix", option_to_yojson s3_prefix_to_yojson x.s3_key_prefix);
      ("S3Bucket", Some (s3_bucket_to_yojson x.s3_bucket));
      ("S3BucketOwner", option_to_yojson s3_bucket_owner_to_yojson x.s3_bucket_owner);
    ]

let local_secondary_index_to_yojson (x : local_secondary_index) =
  assoc_to_yojson
    [
      ("Projection", Some (projection_to_yojson x.projection));
      ("KeySchema", Some (key_schema_to_yojson x.key_schema));
      ("IndexName", Some (index_name_to_yojson x.index_name));
    ]

let local_secondary_index_list_to_yojson tree = list_to_yojson local_secondary_index_to_yojson tree

let restore_table_to_point_in_time_input_to_yojson (x : restore_table_to_point_in_time_input) =
  assoc_to_yojson
    [
      ( "SSESpecificationOverride",
        option_to_yojson sse_specification_to_yojson x.sse_specification_override );
      ( "OnDemandThroughputOverride",
        option_to_yojson on_demand_throughput_to_yojson x.on_demand_throughput_override );
      ( "ProvisionedThroughputOverride",
        option_to_yojson provisioned_throughput_to_yojson x.provisioned_throughput_override );
      ( "LocalSecondaryIndexOverride",
        option_to_yojson local_secondary_index_list_to_yojson x.local_secondary_index_override );
      ( "GlobalSecondaryIndexOverride",
        option_to_yojson global_secondary_index_list_to_yojson x.global_secondary_index_override );
      ("BillingModeOverride", option_to_yojson billing_mode_to_yojson x.billing_mode_override);
      ("RestoreDateTime", option_to_yojson date_to_yojson x.restore_date_time);
      ( "UseLatestRestorableTime",
        option_to_yojson boolean_object_to_yojson x.use_latest_restorable_time );
      ("TargetTableName", Some (table_name_to_yojson x.target_table_name));
      ("SourceTableName", option_to_yojson table_name_to_yojson x.source_table_name);
      ("SourceTableArn", option_to_yojson table_arn_to_yojson x.source_table_arn);
    ]

let restore_table_from_backup_input_to_yojson (x : restore_table_from_backup_input) =
  assoc_to_yojson
    [
      ( "SSESpecificationOverride",
        option_to_yojson sse_specification_to_yojson x.sse_specification_override );
      ( "OnDemandThroughputOverride",
        option_to_yojson on_demand_throughput_to_yojson x.on_demand_throughput_override );
      ( "ProvisionedThroughputOverride",
        option_to_yojson provisioned_throughput_to_yojson x.provisioned_throughput_override );
      ( "LocalSecondaryIndexOverride",
        option_to_yojson local_secondary_index_list_to_yojson x.local_secondary_index_override );
      ( "GlobalSecondaryIndexOverride",
        option_to_yojson global_secondary_index_list_to_yojson x.global_secondary_index_override );
      ("BillingModeOverride", option_to_yojson billing_mode_to_yojson x.billing_mode_override);
      ("BackupArn", Some (backup_arn_to_yojson x.backup_arn));
      ("TargetTableName", Some (table_name_to_yojson x.target_table_name));
    ]

let resource_policy_to_yojson = string_to_yojson

let replica_to_yojson (x : replica) =
  assoc_to_yojson [ ("RegionName", option_to_yojson region_name_to_yojson x.region_name) ]

let replica_list_to_yojson tree = list_to_yojson replica_to_yojson tree
let key_conditions_to_yojson tree = map_to_yojson attribute_name_to_yojson condition_to_yojson tree
let key_expression_to_yojson = string_to_yojson

let query_input_to_yojson (x : query_input) =
  assoc_to_yojson
    [
      ( "ExpressionAttributeValues",
        option_to_yojson expression_attribute_value_map_to_yojson x.expression_attribute_values );
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ( "KeyConditionExpression",
        option_to_yojson key_expression_to_yojson x.key_condition_expression );
      ("FilterExpression", option_to_yojson condition_expression_to_yojson x.filter_expression);
      ( "ProjectionExpression",
        option_to_yojson projection_expression_to_yojson x.projection_expression );
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("ExclusiveStartKey", option_to_yojson key_to_yojson x.exclusive_start_key);
      ("ScanIndexForward", option_to_yojson boolean_object_to_yojson x.scan_index_forward);
      ("ConditionalOperator", option_to_yojson conditional_operator_to_yojson x.conditional_operator);
      ("QueryFilter", option_to_yojson filter_condition_map_to_yojson x.query_filter);
      ("KeyConditions", option_to_yojson key_conditions_to_yojson x.key_conditions);
      ("ConsistentRead", option_to_yojson consistent_read_to_yojson x.consistent_read);
      ("Limit", option_to_yojson positive_integer_object_to_yojson x.limit);
      ("AttributesToGet", option_to_yojson attribute_name_list_to_yojson x.attributes_to_get);
      ("Select", option_to_yojson select_to_yojson x.select);
      ("IndexName", option_to_yojson index_name_to_yojson x.index_name);
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let policy_revision_id_to_yojson = string_to_yojson
let confirm_remove_self_resource_access_to_yojson = bool_to_yojson

let put_resource_policy_input_to_yojson (x : put_resource_policy_input) =
  assoc_to_yojson
    [
      ( "ConfirmRemoveSelfResourceAccess",
        option_to_yojson confirm_remove_self_resource_access_to_yojson
          x.confirm_remove_self_resource_access );
      ("ExpectedRevisionId", option_to_yojson policy_revision_id_to_yojson x.expected_revision_id);
      ("Policy", Some (resource_policy_to_yojson x.policy));
      ("ResourceArn", Some (resource_arn_string_to_yojson x.resource_arn));
    ]

let put_item_input_to_yojson (x : put_item_input) =
  assoc_to_yojson
    [
      ( "ReturnValuesOnConditionCheckFailure",
        option_to_yojson return_values_on_condition_check_failure_to_yojson
          x.return_values_on_condition_check_failure );
      ( "ExpressionAttributeValues",
        option_to_yojson expression_attribute_value_map_to_yojson x.expression_attribute_values );
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ("ConditionExpression", option_to_yojson condition_expression_to_yojson x.condition_expression);
      ("ConditionalOperator", option_to_yojson conditional_operator_to_yojson x.conditional_operator);
      ( "ReturnItemCollectionMetrics",
        option_to_yojson return_item_collection_metrics_to_yojson x.return_item_collection_metrics
      );
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("ReturnValues", option_to_yojson return_value_to_yojson x.return_values);
      ("Expected", option_to_yojson expected_attribute_map_to_yojson x.expected);
      ("Item", Some (put_item_input_attribute_map_to_yojson x.item));
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let prepared_statement_parameters_to_yojson tree = list_to_yojson attribute_value_to_yojson tree
let parti_ql_statement_to_yojson = string_to_yojson
let parti_ql_next_token_to_yojson = string_to_yojson

let batch_statement_request_to_yojson (x : batch_statement_request) =
  assoc_to_yojson
    [
      ( "ReturnValuesOnConditionCheckFailure",
        option_to_yojson return_values_on_condition_check_failure_to_yojson
          x.return_values_on_condition_check_failure );
      ("ConsistentRead", option_to_yojson consistent_read_to_yojson x.consistent_read);
      ("Parameters", option_to_yojson prepared_statement_parameters_to_yojson x.parameters);
      ("Statement", Some (parti_ql_statement_to_yojson x.statement));
    ]

let parti_ql_batch_request_to_yojson tree = list_to_yojson batch_statement_request_to_yojson tree

let parameterized_statement_to_yojson (x : parameterized_statement) =
  assoc_to_yojson
    [
      ( "ReturnValuesOnConditionCheckFailure",
        option_to_yojson return_values_on_condition_check_failure_to_yojson
          x.return_values_on_condition_check_failure );
      ("Parameters", option_to_yojson prepared_statement_parameters_to_yojson x.parameters);
      ("Statement", Some (parti_ql_statement_to_yojson x.statement));
    ]

let parameterized_statements_to_yojson tree = list_to_yojson parameterized_statement_to_yojson tree
let next_token_string_to_yojson = string_to_yojson

let list_tags_of_resource_input_to_yojson (x : list_tags_of_resource_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_string_to_yojson x.next_token);
      ("ResourceArn", Some (resource_arn_string_to_yojson x.resource_arn));
    ]

let list_tables_input_limit_to_yojson = int_to_yojson

let list_tables_input_to_yojson (x : list_tables_input) =
  assoc_to_yojson
    [
      ("Limit", option_to_yojson list_tables_input_limit_to_yojson x.limit);
      ("ExclusiveStartTableName", option_to_yojson table_name_to_yojson x.exclusive_start_table_name);
    ]

let import_arn_to_yojson = string_to_yojson

let input_format_to_yojson (x : input_format) =
  match x with
  | CSV -> `String "CSV"
  | ION -> `String "ION"
  | DYNAMODB_JSON -> `String "DYNAMODB_JSON"
  | Unknown_value v -> `String v

let import_next_token_to_yojson = string_to_yojson
let list_imports_max_limit_to_yojson = int_to_yojson

let list_imports_input_to_yojson (x : list_imports_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson import_next_token_to_yojson x.next_token);
      ("PageSize", option_to_yojson list_imports_max_limit_to_yojson x.page_size);
      ("TableArn", option_to_yojson table_arn_to_yojson x.table_arn);
    ]

let list_global_tables_input_to_yojson (x : list_global_tables_input) =
  assoc_to_yojson
    [
      ("RegionName", option_to_yojson region_name_to_yojson x.region_name);
      ("Limit", option_to_yojson positive_integer_object_to_yojson x.limit);
      ( "ExclusiveStartGlobalTableName",
        option_to_yojson table_name_to_yojson x.exclusive_start_global_table_name );
    ]

let export_arn_to_yojson = string_to_yojson

let export_type_to_yojson (x : export_type) =
  match x with
  | INCREMENTAL_EXPORT -> `String "INCREMENTAL_EXPORT"
  | FULL_EXPORT -> `String "FULL_EXPORT"
  | Unknown_value v -> `String v

let export_next_token_to_yojson = string_to_yojson
let list_exports_max_limit_to_yojson = int_to_yojson

let list_exports_input_to_yojson (x : list_exports_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson export_next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson list_exports_max_limit_to_yojson x.max_results);
      ("TableArn", option_to_yojson table_arn_to_yojson x.table_arn);
    ]

let list_contributor_insights_limit_to_yojson = int_to_yojson

let list_contributor_insights_input_to_yojson (x : list_contributor_insights_input) =
  assoc_to_yojson
    [
      ("MaxResults", option_to_yojson list_contributor_insights_limit_to_yojson x.max_results);
      ("NextToken", option_to_yojson next_token_string_to_yojson x.next_token);
      ("TableName", option_to_yojson table_arn_to_yojson x.table_name);
    ]

let backup_name_to_yojson = string_to_yojson
let backups_input_limit_to_yojson = int_to_yojson

let backup_type_filter_to_yojson (x : backup_type_filter) =
  match x with
  | ALL -> `String "ALL"
  | AWS_BACKUP -> `String "AWS_BACKUP"
  | SYSTEM -> `String "SYSTEM"
  | USER -> `String "USER"
  | Unknown_value v -> `String v

let list_backups_input_to_yojson (x : list_backups_input) =
  assoc_to_yojson
    [
      ("BackupType", option_to_yojson backup_type_filter_to_yojson x.backup_type);
      ("ExclusiveStartBackupArn", option_to_yojson backup_arn_to_yojson x.exclusive_start_backup_arn);
      ( "TimeRangeUpperBound",
        option_to_yojson time_range_upper_bound_to_yojson x.time_range_upper_bound );
      ( "TimeRangeLowerBound",
        option_to_yojson time_range_lower_bound_to_yojson x.time_range_lower_bound );
      ("Limit", option_to_yojson backups_input_limit_to_yojson x.limit);
      ("TableName", option_to_yojson table_arn_to_yojson x.table_name);
    ]

let enable_kinesis_streaming_configuration_to_yojson (x : enable_kinesis_streaming_configuration) =
  assoc_to_yojson
    [
      ( "ApproximateCreationDateTimePrecision",
        option_to_yojson approximate_creation_date_time_precision_to_yojson
          x.approximate_creation_date_time_precision );
    ]

let kinesis_streaming_destination_input_to_yojson (x : kinesis_streaming_destination_input) =
  assoc_to_yojson
    [
      ( "EnableKinesisStreamingConfiguration",
        option_to_yojson enable_kinesis_streaming_configuration_to_yojson
          x.enable_kinesis_streaming_configuration );
      ("StreamArn", Some (stream_arn_to_yojson x.stream_arn));
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let key_list_to_yojson tree = list_to_yojson key_to_yojson tree

let keys_and_attributes_to_yojson (x : keys_and_attributes) =
  assoc_to_yojson
    [
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ( "ProjectionExpression",
        option_to_yojson projection_expression_to_yojson x.projection_expression );
      ("ConsistentRead", option_to_yojson consistent_read_to_yojson x.consistent_read);
      ("AttributesToGet", option_to_yojson attribute_name_list_to_yojson x.attributes_to_get);
      ("Keys", Some (key_list_to_yojson x.keys));
    ]

let csv_delimiter_to_yojson = string_to_yojson
let csv_header_to_yojson = string_to_yojson
let csv_header_list_to_yojson tree = list_to_yojson csv_header_to_yojson tree

let csv_options_to_yojson (x : csv_options) =
  assoc_to_yojson
    [
      ("HeaderList", option_to_yojson csv_header_list_to_yojson x.header_list);
      ("Delimiter", option_to_yojson csv_delimiter_to_yojson x.delimiter);
    ]

let input_format_options_to_yojson (x : input_format_options) =
  assoc_to_yojson [ ("Csv", option_to_yojson csv_options_to_yojson x.csv) ]

let input_compression_type_to_yojson (x : input_compression_type) =
  match x with
  | NONE -> `String "NONE"
  | ZSTD -> `String "ZSTD"
  | GZIP -> `String "GZIP"
  | Unknown_value v -> `String v

let export_from_time_to_yojson = timestamp_epoch_seconds_to_yojson
let export_to_time_to_yojson = timestamp_epoch_seconds_to_yojson

let export_view_type_to_yojson (x : export_view_type) =
  match x with
  | NEW_AND_OLD_IMAGES -> `String "NEW_AND_OLD_IMAGES"
  | NEW_IMAGE -> `String "NEW_IMAGE"
  | Unknown_value v -> `String v

let incremental_export_specification_to_yojson (x : incremental_export_specification) =
  assoc_to_yojson
    [
      ("ExportViewType", option_to_yojson export_view_type_to_yojson x.export_view_type);
      ("ExportToTime", option_to_yojson export_to_time_to_yojson x.export_to_time);
      ("ExportFromTime", option_to_yojson export_from_time_to_yojson x.export_from_time);
    ]

let client_token_to_yojson = string_to_yojson

let import_table_input_to_yojson (x : import_table_input) =
  assoc_to_yojson
    [
      ( "TableCreationParameters",
        Some (table_creation_parameters_to_yojson x.table_creation_parameters) );
      ( "InputCompressionType",
        option_to_yojson input_compression_type_to_yojson x.input_compression_type );
      ("InputFormatOptions", option_to_yojson input_format_options_to_yojson x.input_format_options);
      ("InputFormat", Some (input_format_to_yojson x.input_format));
      ("S3BucketSource", Some (s3_bucket_source_to_yojson x.s3_bucket_source));
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
    ]

let get_resource_policy_input_to_yojson (x : get_resource_policy_input) =
  assoc_to_yojson [ ("ResourceArn", Some (resource_arn_string_to_yojson x.resource_arn)) ]

let get_item_input_to_yojson (x : get_item_input) =
  assoc_to_yojson
    [
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ( "ProjectionExpression",
        option_to_yojson projection_expression_to_yojson x.projection_expression );
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("ConsistentRead", option_to_yojson consistent_read_to_yojson x.consistent_read);
      ("AttributesToGet", option_to_yojson attribute_name_list_to_yojson x.attributes_to_get);
      ("Key", Some (key_to_yojson x.key));
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let export_time_to_yojson = timestamp_epoch_seconds_to_yojson

let export_format_to_yojson (x : export_format) =
  match x with
  | ION -> `String "ION"
  | DYNAMODB_JSON -> `String "DYNAMODB_JSON"
  | Unknown_value v -> `String v

let export_table_to_point_in_time_input_to_yojson (x : export_table_to_point_in_time_input) =
  assoc_to_yojson
    [
      ( "IncrementalExportSpecification",
        option_to_yojson incremental_export_specification_to_yojson
          x.incremental_export_specification );
      ("ExportType", option_to_yojson export_type_to_yojson x.export_type);
      ("ExportFormat", option_to_yojson export_format_to_yojson x.export_format);
      ("S3SseKmsKeyId", option_to_yojson s3_sse_kms_key_id_to_yojson x.s3_sse_kms_key_id);
      ("S3SseAlgorithm", option_to_yojson s3_sse_algorithm_to_yojson x.s3_sse_algorithm);
      ("S3Prefix", option_to_yojson s3_prefix_to_yojson x.s3_prefix);
      ("S3BucketOwner", option_to_yojson s3_bucket_owner_to_yojson x.s3_bucket_owner);
      ("S3Bucket", Some (s3_bucket_to_yojson x.s3_bucket));
      ( "ClientToken",
        Some
          (client_token_to_yojson
             (match x.client_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ())) );
      ("ExportTime", option_to_yojson export_time_to_yojson x.export_time);
      ("TableArn", Some (table_arn_to_yojson x.table_arn));
    ]

let execute_transaction_input_to_yojson (x : execute_transaction_input) =
  assoc_to_yojson
    [
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ( "ClientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("TransactStatements", Some (parameterized_statements_to_yojson x.transact_statements));
    ]

let execute_statement_input_to_yojson (x : execute_statement_input) =
  assoc_to_yojson
    [
      ( "ReturnValuesOnConditionCheckFailure",
        option_to_yojson return_values_on_condition_check_failure_to_yojson
          x.return_values_on_condition_check_failure );
      ("Limit", option_to_yojson positive_integer_object_to_yojson x.limit);
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("NextToken", option_to_yojson parti_ql_next_token_to_yojson x.next_token);
      ("ConsistentRead", option_to_yojson consistent_read_to_yojson x.consistent_read);
      ("Parameters", option_to_yojson prepared_statement_parameters_to_yojson x.parameters);
      ("Statement", Some (parti_ql_statement_to_yojson x.statement));
    ]

let describe_time_to_live_input_to_yojson (x : describe_time_to_live_input) =
  assoc_to_yojson [ ("TableName", Some (table_arn_to_yojson x.table_name)) ]

let describe_table_replica_auto_scaling_input_to_yojson
    (x : describe_table_replica_auto_scaling_input) =
  assoc_to_yojson [ ("TableName", Some (table_arn_to_yojson x.table_name)) ]

let describe_table_input_to_yojson (x : describe_table_input) =
  assoc_to_yojson [ ("TableName", Some (table_arn_to_yojson x.table_name)) ]

let describe_limits_input_to_yojson = unit_to_yojson

let describe_kinesis_streaming_destination_input_to_yojson
    (x : describe_kinesis_streaming_destination_input) =
  assoc_to_yojson [ ("TableName", Some (table_arn_to_yojson x.table_name)) ]

let describe_import_input_to_yojson (x : describe_import_input) =
  assoc_to_yojson [ ("ImportArn", Some (import_arn_to_yojson x.import_arn)) ]

let describe_global_table_settings_input_to_yojson (x : describe_global_table_settings_input) =
  assoc_to_yojson [ ("GlobalTableName", Some (table_name_to_yojson x.global_table_name)) ]

let describe_global_table_input_to_yojson (x : describe_global_table_input) =
  assoc_to_yojson [ ("GlobalTableName", Some (table_name_to_yojson x.global_table_name)) ]

let describe_export_input_to_yojson (x : describe_export_input) =
  assoc_to_yojson [ ("ExportArn", Some (export_arn_to_yojson x.export_arn)) ]

let describe_endpoints_request_to_yojson = unit_to_yojson

let describe_contributor_insights_input_to_yojson (x : describe_contributor_insights_input) =
  assoc_to_yojson
    [
      ("IndexName", option_to_yojson index_name_to_yojson x.index_name);
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let describe_continuous_backups_input_to_yojson (x : describe_continuous_backups_input) =
  assoc_to_yojson [ ("TableName", Some (table_arn_to_yojson x.table_name)) ]

let describe_backup_input_to_yojson (x : describe_backup_input) =
  assoc_to_yojson [ ("BackupArn", Some (backup_arn_to_yojson x.backup_arn)) ]

let delete_table_input_to_yojson (x : delete_table_input) =
  assoc_to_yojson [ ("TableName", Some (table_arn_to_yojson x.table_name)) ]

let delete_resource_policy_input_to_yojson (x : delete_resource_policy_input) =
  assoc_to_yojson
    [
      ("ExpectedRevisionId", option_to_yojson policy_revision_id_to_yojson x.expected_revision_id);
      ("ResourceArn", Some (resource_arn_string_to_yojson x.resource_arn));
    ]

let delete_item_input_to_yojson (x : delete_item_input) =
  assoc_to_yojson
    [
      ( "ReturnValuesOnConditionCheckFailure",
        option_to_yojson return_values_on_condition_check_failure_to_yojson
          x.return_values_on_condition_check_failure );
      ( "ExpressionAttributeValues",
        option_to_yojson expression_attribute_value_map_to_yojson x.expression_attribute_values );
      ( "ExpressionAttributeNames",
        option_to_yojson expression_attribute_name_map_to_yojson x.expression_attribute_names );
      ("ConditionExpression", option_to_yojson condition_expression_to_yojson x.condition_expression);
      ( "ReturnItemCollectionMetrics",
        option_to_yojson return_item_collection_metrics_to_yojson x.return_item_collection_metrics
      );
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("ReturnValues", option_to_yojson return_value_to_yojson x.return_values);
      ("ConditionalOperator", option_to_yojson conditional_operator_to_yojson x.conditional_operator);
      ("Expected", option_to_yojson expected_attribute_map_to_yojson x.expected);
      ("Key", Some (key_to_yojson x.key));
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let delete_backup_input_to_yojson (x : delete_backup_input) =
  assoc_to_yojson [ ("BackupArn", Some (backup_arn_to_yojson x.backup_arn)) ]

let create_table_input_to_yojson (x : create_table_input) =
  assoc_to_yojson
    [
      ( "GlobalTableSettingsReplicationMode",
        option_to_yojson global_table_settings_replication_mode_to_yojson
          x.global_table_settings_replication_mode );
      ("GlobalTableSourceArn", option_to_yojson table_arn_to_yojson x.global_table_source_arn);
      ("OnDemandThroughput", option_to_yojson on_demand_throughput_to_yojson x.on_demand_throughput);
      ("ResourcePolicy", option_to_yojson resource_policy_to_yojson x.resource_policy);
      ("WarmThroughput", option_to_yojson warm_throughput_to_yojson x.warm_throughput);
      ( "DeletionProtectionEnabled",
        option_to_yojson deletion_protection_enabled_to_yojson x.deletion_protection_enabled );
      ("TableClass", option_to_yojson table_class_to_yojson x.table_class);
      ("Tags", option_to_yojson tag_list_to_yojson x.tags);
      ("SSESpecification", option_to_yojson sse_specification_to_yojson x.sse_specification);
      ("StreamSpecification", option_to_yojson stream_specification_to_yojson x.stream_specification);
      ( "ProvisionedThroughput",
        option_to_yojson provisioned_throughput_to_yojson x.provisioned_throughput );
      ("BillingMode", option_to_yojson billing_mode_to_yojson x.billing_mode);
      ( "GlobalSecondaryIndexes",
        option_to_yojson global_secondary_index_list_to_yojson x.global_secondary_indexes );
      ( "LocalSecondaryIndexes",
        option_to_yojson local_secondary_index_list_to_yojson x.local_secondary_indexes );
      ("KeySchema", option_to_yojson key_schema_to_yojson x.key_schema);
      ("TableName", Some (table_arn_to_yojson x.table_name));
      ( "AttributeDefinitions",
        option_to_yojson attribute_definitions_to_yojson x.attribute_definitions );
    ]

let create_global_table_input_to_yojson (x : create_global_table_input) =
  assoc_to_yojson
    [
      ("ReplicationGroup", Some (replica_list_to_yojson x.replication_group));
      ("GlobalTableName", Some (table_name_to_yojson x.global_table_name));
    ]

let create_backup_input_to_yojson (x : create_backup_input) =
  assoc_to_yojson
    [
      ("BackupName", Some (backup_name_to_yojson x.backup_name));
      ("TableName", Some (table_arn_to_yojson x.table_name));
    ]

let batch_write_item_request_map_to_yojson tree =
  map_to_yojson table_arn_to_yojson write_requests_to_yojson tree

let batch_write_item_input_to_yojson (x : batch_write_item_input) =
  assoc_to_yojson
    [
      ( "ReturnItemCollectionMetrics",
        option_to_yojson return_item_collection_metrics_to_yojson x.return_item_collection_metrics
      );
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("RequestItems", Some (batch_write_item_request_map_to_yojson x.request_items));
    ]

let batch_get_request_map_to_yojson tree =
  map_to_yojson table_arn_to_yojson keys_and_attributes_to_yojson tree

let batch_get_item_input_to_yojson (x : batch_get_item_input) =
  assoc_to_yojson
    [
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("RequestItems", Some (batch_get_request_map_to_yojson x.request_items));
    ]

let batch_execute_statement_input_to_yojson (x : batch_execute_statement_input) =
  assoc_to_yojson
    [
      ( "ReturnConsumedCapacity",
        option_to_yojson return_consumed_capacity_to_yojson x.return_consumed_capacity );
      ("Statements", Some (parti_ql_batch_request_to_yojson x.statements));
    ]
