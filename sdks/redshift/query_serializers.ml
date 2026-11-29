open Types

let string__to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let vpc_security_group_id_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "VpcSecurityGroupId" string__to_query path xs

let vpc_identifier_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "VpcIdentifier" string__to_query path xs

let value_string_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "item" string__to_query path xs

let usage_limit_feature_type_to_query path (x : usage_limit_feature_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | EXTRA_COMPUTE_FOR_AUTOMATIC_OPTIMIZATION -> "extra-compute-for-automatic-optimization"
    | CROSS_REGION_DATASHARING -> "cross-region-datasharing"
    | CONCURRENCY_SCALING -> "concurrency-scaling"
    | SPECTRUM -> "spectrum"
    | Unknown_value v -> v)

let usage_limit_limit_type_to_query path (x : usage_limit_limit_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with DATA_SCANNED -> "data-scanned" | TIME -> "time" | Unknown_value v -> v)

let long_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.long_field path v

let usage_limit_period_to_query path (x : usage_limit_period) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | MONTHLY -> "monthly"
    | WEEKLY -> "weekly"
    | DAILY -> "daily"
    | Unknown_value v -> v)

let usage_limit_breach_action_to_query path (x : usage_limit_breach_action) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | DISABLE -> "disable"
    | EMIT_METRIC -> "emit-metric"
    | LOG -> "log"
    | Unknown_value v -> v)

let tag_to_query path (x : tag) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
      (match x.key with None -> [] | Some v -> string__to_query (List.append path [ "Key" ]) v);
    ]

let tag_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "Tag" tag_to_query path xs

let partner_integration_account_id_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let partner_integration_cluster_identifier_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let partner_integration_database_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let partner_integration_partner_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let partner_integration_status_to_query path (x : partner_integration_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | ConnectionFailure -> "ConnectionFailure"
    | RuntimeFailure -> "RuntimeFailure"
    | Inactive -> "Inactive"
    | Active -> "Active"
    | Unknown_value v -> v)

let partner_integration_status_message_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let update_partner_status_input_message_to_query path (x : update_partner_status_input_message) =
  List.concat
    [
      (match x.status_message with
      | None -> []
      | Some v ->
          partner_integration_status_message_to_query (List.append path [ "StatusMessage" ]) v);
      partner_integration_status_to_query (List.append path [ "Status" ]) x.status;
      partner_integration_partner_name_to_query (List.append path [ "PartnerName" ]) x.partner_name;
      partner_integration_database_name_to_query
        (List.append path [ "DatabaseName" ])
        x.database_name;
      partner_integration_cluster_identifier_to_query
        (List.append path [ "ClusterIdentifier" ])
        x.cluster_identifier;
      partner_integration_account_id_to_query (List.append path [ "AccountId" ]) x.account_id;
    ]

let target_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let tag_value_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "TagValue" string__to_query path xs

let tag_key_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "TagKey" string__to_query path xs

let t_stamp_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.timestamp_iso_field path v
let long_optional_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.long_field path v

let subnet_identifier_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "SubnetIdentifier" string__to_query path xs

let source_type_to_query path (x : source_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Scheduled_action -> "scheduled-action"
    | Cluster_snapshot -> "cluster-snapshot"
    | Cluster_security_group -> "cluster-security-group"
    | Cluster_parameter_group -> "cluster-parameter-group"
    | Cluster -> "cluster"
    | Unknown_value v -> v)

let source_ids_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "SourceId" string__to_query path xs

let source_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let sort_by_order_to_query path (x : sort_by_order) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with DESCENDING -> "DESC" | ASCENDING -> "ASC" | Unknown_value v -> v)

let snapshot_attribute_to_sort_by_to_query path (x : snapshot_attribute_to_sort_by) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | CREATE_TIME -> "CREATE_TIME"
    | TOTAL_SIZE -> "TOTAL_SIZE"
    | SOURCE_TYPE -> "SOURCE_TYPE"
    | Unknown_value v -> v)

let snapshot_sorting_entity_to_query path (x : snapshot_sorting_entity) =
  List.concat
    [
      (match x.sort_order with
      | None -> []
      | Some v -> sort_by_order_to_query (List.append path [ "SortOrder" ]) v);
      snapshot_attribute_to_sort_by_to_query (List.append path [ "Attribute" ]) x.attribute;
    ]

let snapshot_sorting_entity_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "SnapshotSortingEntity"
    snapshot_sorting_entity_to_query path xs

let schedule_definition_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "ScheduleDefinition" string__to_query path xs

let integer_optional_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let integer_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let boolean__to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let snapshot_identifier_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "String" string__to_query path xs

let service_authorization_to_query path (x : service_authorization) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with DISABLED -> "Disabled" | ENABLED -> "Enabled" | Unknown_value v -> v)

let lake_formation_query_to_query path (x : lake_formation_query) =
  List.concat
    [ service_authorization_to_query (List.append path [ "Authorization" ]) x.authorization ]

let lake_formation_scope_union_to_query path (x : lake_formation_scope_union) =
  match x with
  | LakeFormationQuery v ->
      lake_formation_query_to_query (List.append path [ "LakeFormationQuery" ]) v
  | Unknown_value _ ->
      Stdlib.invalid_arg "lake_formation_scope_union: Unknown_value has no value to serialise"

let lake_formation_service_integrations_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" lake_formation_scope_union_to_query
    path xs

let read_write_access_to_query path (x : read_write_access) =
  List.concat
    [ service_authorization_to_query (List.append path [ "Authorization" ]) x.authorization ]

let s3_access_grants_scope_union_to_query path (x : s3_access_grants_scope_union) =
  match x with
  | ReadWriteAccess v -> read_write_access_to_query (List.append path [ "ReadWriteAccess" ]) v
  | Unknown_value _ ->
      Stdlib.invalid_arg "s3_access_grants_scope_union: Unknown_value has no value to serialise"

let s3_access_grants_service_integrations_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    s3_access_grants_scope_union_to_query path xs

let connect_to_query path (x : connect) =
  List.concat
    [ service_authorization_to_query (List.append path [ "Authorization" ]) x.authorization ]

let redshift_scope_union_to_query path (x : redshift_scope_union) =
  match x with
  | Connect v -> connect_to_query (List.append path [ "Connect" ]) v
  | Unknown_value _ ->
      Stdlib.invalid_arg "redshift_scope_union: Unknown_value has no value to serialise"

let redshift_service_integrations_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" redshift_scope_union_to_query path
    xs

let service_integrations_union_to_query path (x : service_integrations_union) =
  match x with
  | Redshift v -> redshift_service_integrations_to_query (List.append path [ "Redshift" ]) v
  | S3AccessGrants v ->
      s3_access_grants_service_integrations_to_query (List.append path [ "S3AccessGrants" ]) v
  | LakeFormation v ->
      lake_formation_service_integrations_to_query (List.append path [ "LakeFormation" ]) v
  | Unknown_value _ ->
      Stdlib.invalid_arg "service_integrations_union: Unknown_value has no value to serialise"

let service_integration_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" service_integrations_union_to_query
    path xs

let serverless_identifier_to_query path (x : serverless_identifier) =
  List.concat
    [
      string__to_query (List.append path [ "WorkgroupIdentifier" ]) x.workgroup_identifier;
      string__to_query (List.append path [ "NamespaceIdentifier" ]) x.namespace_identifier;
    ]

let sensitive_string_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let boolean_optional_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let resize_cluster_message_to_query path (x : resize_cluster_message) =
  List.concat
    [
      (match x.target_reserved_node_offering_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TargetReservedNodeOfferingId" ]) v);
      (match x.reserved_node_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReservedNodeId" ]) v);
      (match x.classic with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Classic" ]) v);
      (match x.number_of_nodes with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "NumberOfNodes" ]) v);
      (match x.node_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NodeType" ]) v);
      (match x.cluster_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterType" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let pause_cluster_message_to_query path (x : pause_cluster_message) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let resume_cluster_message_to_query path (x : resume_cluster_message) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let scheduled_action_type_to_query path (x : scheduled_action_type) =
  List.concat
    [
      (match x.resume_cluster with
      | None -> []
      | Some v -> resume_cluster_message_to_query (List.append path [ "ResumeCluster" ]) v);
      (match x.pause_cluster with
      | None -> []
      | Some v -> pause_cluster_message_to_query (List.append path [ "PauseCluster" ]) v);
      (match x.resize_cluster with
      | None -> []
      | Some v -> resize_cluster_message_to_query (List.append path [ "ResizeCluster" ]) v);
    ]

let scheduled_action_type_values_to_query path (x : scheduled_action_type_values) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | RESUME_CLUSTER -> "ResumeCluster"
    | PAUSE_CLUSTER -> "PauseCluster"
    | RESIZE_CLUSTER -> "ResizeCluster"
    | Unknown_value v -> v)

let scheduled_action_filter_name_to_query path (x : scheduled_action_filter_name) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | IAM_ROLE -> "iam-role"
    | CLUSTER_IDENTIFIER -> "cluster-identifier"
    | Unknown_value v -> v)

let scheduled_action_filter_to_query path (x : scheduled_action_filter) =
  List.concat
    [
      value_string_list_to_query (List.append path [ "Values" ]) x.values;
      scheduled_action_filter_name_to_query (List.append path [ "Name" ]) x.name;
    ]

let scheduled_action_filter_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "ScheduledActionFilter"
    scheduled_action_filter_to_query path xs

let s3_key_prefix_value_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let aqua_configuration_status_to_query path (x : aqua_configuration_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | AUTO -> "auto"
    | DISABLED -> "disabled"
    | ENABLED -> "enabled"
    | Unknown_value v -> v)

let rotate_encryption_key_message_to_query path (x : rotate_encryption_key_message) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let revoke_snapshot_access_message_to_query path (x : revoke_snapshot_access_message) =
  List.concat
    [
      string__to_query
        (List.append path [ "AccountWithRestoreAccess" ])
        x.account_with_restore_access;
      (match x.snapshot_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotClusterIdentifier" ]) v);
      (match x.snapshot_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotArn" ]) v);
      (match x.snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotIdentifier" ]) v);
    ]

let revoke_endpoint_access_message_to_query path (x : revoke_endpoint_access_message) =
  List.concat
    [
      (match x.force with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Force" ]) v);
      (match x.vpc_ids with
      | None -> []
      | Some v -> vpc_identifier_list_to_query (List.append path [ "VpcIds" ]) v);
      (match x.account with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Account" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let revoke_cluster_security_group_ingress_message_to_query path
    (x : revoke_cluster_security_group_ingress_message) =
  List.concat
    [
      (match x.ec2_security_group_owner_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EC2SecurityGroupOwnerId" ]) v);
      (match x.ec2_security_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EC2SecurityGroupName" ]) v);
      (match x.cidri_p with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CIDRIP" ]) v);
      string__to_query
        (List.append path [ "ClusterSecurityGroupName" ])
        x.cluster_security_group_name;
    ]

let restore_table_from_cluster_snapshot_message_to_query path
    (x : restore_table_from_cluster_snapshot_message) =
  List.concat
    [
      (match x.enable_case_sensitive_identifier with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableCaseSensitiveIdentifier" ]) v);
      string__to_query (List.append path [ "NewTableName" ]) x.new_table_name;
      (match x.target_schema_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TargetSchemaName" ]) v);
      (match x.target_database_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TargetDatabaseName" ]) v);
      string__to_query (List.append path [ "SourceTableName" ]) x.source_table_name;
      (match x.source_schema_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceSchemaName" ]) v);
      string__to_query (List.append path [ "SourceDatabaseName" ]) x.source_database_name;
      string__to_query (List.append path [ "SnapshotIdentifier" ]) x.snapshot_identifier;
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let cluster_security_group_name_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "ClusterSecurityGroupName" string__to_query
    path xs

let iam_role_arn_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "IamRoleArn" string__to_query path xs

let catalog_name_string_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let restore_from_cluster_snapshot_message_to_query path (x : restore_from_cluster_snapshot_message)
    =
  List.concat
    [
      (match x.redshift_idc_application_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RedshiftIdcApplicationArn" ]) v);
      (match x.catalog_name with
      | None -> []
      | Some v -> catalog_name_string_to_query (List.append path [ "CatalogName" ]) v);
      (match x.multi_a_z with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiAZ" ]) v);
      (match x.ip_address_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpAddressType" ]) v);
      (match x.master_password_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterPasswordSecretKmsKeyId" ]) v);
      (match x.manage_master_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterPassword" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Encrypted" ]) v);
      (match x.target_reserved_node_offering_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TargetReservedNodeOfferingId" ]) v);
      (match x.reserved_node_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReservedNodeId" ]) v);
      (match x.default_iam_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DefaultIamRoleArn" ]) v);
      (match x.aqua_configuration_status with
      | None -> []
      | Some v ->
          aqua_configuration_status_to_query (List.append path [ "AquaConfigurationStatus" ]) v);
      (match x.availability_zone_relocation with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AvailabilityZoneRelocation" ]) v);
      (match x.number_of_nodes with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "NumberOfNodes" ]) v);
      (match x.snapshot_schedule_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotScheduleIdentifier" ]) v);
      (match x.maintenance_track_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MaintenanceTrackName" ]) v);
      (match x.iam_roles with
      | None -> []
      | Some v -> iam_role_arn_list_to_query (List.append path [ "IamRoles" ]) v);
      (match x.additional_info with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AdditionalInfo" ]) v);
      (match x.enhanced_vpc_routing with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnhancedVpcRouting" ]) v);
      (match x.node_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NodeType" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.manual_snapshot_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ManualSnapshotRetentionPeriod" ]) v);
      (match x.automated_snapshot_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "AutomatedSnapshotRetentionPeriod" ]) v);
      (match x.preferred_maintenance_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredMaintenanceWindow" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.cluster_security_groups with
      | None -> []
      | Some v ->
          cluster_security_group_name_list_to_query (List.append path [ "ClusterSecurityGroups" ]) v);
      (match x.cluster_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterParameterGroupName" ]) v);
      (match x.elastic_ip with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ElasticIp" ]) v);
      (match x.hsm_configuration_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HsmConfigurationIdentifier" ]) v);
      (match x.hsm_client_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HsmClientCertificateIdentifier" ]) v);
      (match x.owner_account with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OwnerAccount" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.cluster_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterSubnetGroupName" ]) v);
      (match x.allow_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AllowVersionUpgrade" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.snapshot_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotClusterIdentifier" ]) v);
      (match x.snapshot_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotArn" ]) v);
      (match x.snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotIdentifier" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let parameter_apply_type_to_query path (x : parameter_apply_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with Dynamic -> "dynamic" | Static -> "static" | Unknown_value v -> v)

let parameter_to_query path (x : parameter) =
  List.concat
    [
      (match x.minimum_engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MinimumEngineVersion" ]) v);
      (match x.is_modifiable with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IsModifiable" ]) v);
      (match x.apply_type with
      | None -> []
      | Some v -> parameter_apply_type_to_query (List.append path [ "ApplyType" ]) v);
      (match x.allowed_values with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AllowedValues" ]) v);
      (match x.data_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DataType" ]) v);
      (match x.source with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Source" ]) v);
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.parameter_value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ParameterValue" ]) v);
      (match x.parameter_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ParameterName" ]) v);
    ]

let parameters_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "Parameter" parameter_to_query path xs

let reset_cluster_parameter_group_message_to_query path (x : reset_cluster_parameter_group_message)
    =
  List.concat
    [
      (match x.parameters with
      | None -> []
      | Some v -> parameters_list_to_query (List.append path [ "Parameters" ]) v);
      (match x.reset_all_parameters with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ResetAllParameters" ]) v);
      string__to_query (List.append path [ "ParameterGroupName" ]) x.parameter_group_name;
    ]

let reserved_node_exchange_action_type_to_query path (x : reserved_node_exchange_action_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | RESIZE_CLUSTER -> "resize-cluster"
    | RESTORE_CLUSTER -> "restore-cluster"
    | Unknown_value v -> v)

let reject_data_share_message_to_query path (x : reject_data_share_message) =
  List.concat [ string__to_query (List.append path [ "DataShareArn" ]) x.data_share_arn ]

let provisioned_identifier_to_query path (x : provisioned_identifier) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let namespace_identifier_union_to_query path (x : namespace_identifier_union) =
  match x with
  | ProvisionedIdentifier v ->
      provisioned_identifier_to_query (List.append path [ "ProvisionedIdentifier" ]) v
  | ServerlessIdentifier v ->
      serverless_identifier_to_query (List.append path [ "ServerlessIdentifier" ]) v
  | Unknown_value _ ->
      Stdlib.invalid_arg "namespace_identifier_union: Unknown_value has no value to serialise"

let consumer_identifier_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let register_namespace_input_message_to_query path (x : register_namespace_input_message) =
  List.concat
    [
      consumer_identifier_list_to_query
        (List.append path [ "ConsumerIdentifiers" ])
        x.consumer_identifiers;
      namespace_identifier_union_to_query
        (List.append path [ "NamespaceIdentifier" ])
        x.namespace_identifier;
    ]

let reboot_cluster_message_to_query path (x : reboot_cluster_message) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let put_resource_policy_message_to_query path (x : put_resource_policy_message) =
  List.concat
    [
      string__to_query (List.append path [ "Policy" ]) x.policy;
      string__to_query (List.append path [ "ResourceArn" ]) x.resource_arn;
    ]

let purchase_reserved_node_offering_message_to_query path
    (x : purchase_reserved_node_offering_message) =
  List.concat
    [
      (match x.node_count with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "NodeCount" ]) v);
      string__to_query (List.append path [ "ReservedNodeOfferingId" ]) x.reserved_node_offering_id;
    ]

let modify_usage_limit_message_to_query path (x : modify_usage_limit_message) =
  List.concat
    [
      (match x.breach_action with
      | None -> []
      | Some v -> usage_limit_breach_action_to_query (List.append path [ "BreachAction" ]) v);
      (match x.amount with
      | None -> []
      | Some v -> long_optional_to_query (List.append path [ "Amount" ]) v);
      string__to_query (List.append path [ "UsageLimitId" ]) x.usage_limit_id;
    ]

let modify_snapshot_schedule_message_to_query path (x : modify_snapshot_schedule_message) =
  List.concat
    [
      schedule_definition_list_to_query
        (List.append path [ "ScheduleDefinitions" ])
        x.schedule_definitions;
      string__to_query (List.append path [ "ScheduleIdentifier" ]) x.schedule_identifier;
    ]

let modify_snapshot_copy_retention_period_message_to_query path
    (x : modify_snapshot_copy_retention_period_message) =
  List.concat
    [
      (match x.manual with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Manual" ]) v);
      integer_to_query (List.append path [ "RetentionPeriod" ]) x.retention_period;
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let modify_scheduled_action_message_to_query path (x : modify_scheduled_action_message) =
  List.concat
    [
      (match x.enable with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Enable" ]) v);
      (match x.end_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "StartTime" ]) v);
      (match x.scheduled_action_description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ScheduledActionDescription" ]) v);
      (match x.iam_role with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IamRole" ]) v);
      (match x.schedule with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Schedule" ]) v);
      (match x.target_action with
      | None -> []
      | Some v -> scheduled_action_type_to_query (List.append path [ "TargetAction" ]) v);
      string__to_query (List.append path [ "ScheduledActionName" ]) x.scheduled_action_name;
    ]

let redshift_idc_application_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let identity_namespace_string_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let idc_display_name_string_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let authorized_audience_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let authorized_token_issuer_to_query path (x : authorized_token_issuer) =
  List.concat
    [
      (match x.authorized_audiences_list with
      | None -> []
      | Some v ->
          authorized_audience_list_to_query (List.append path [ "AuthorizedAudiencesList" ]) v);
      (match x.trusted_token_issuer_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TrustedTokenIssuerArn" ]) v);
    ]

let authorized_token_issuer_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" authorized_token_issuer_to_query
    path xs

let application_type_to_query path (x : application_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with LAKEHOUSE -> "Lakehouse" | NONE -> "None" | Unknown_value v -> v)

let modify_redshift_idc_application_message_to_query path
    (x : modify_redshift_idc_application_message) =
  List.concat
    [
      (match x.service_integrations with
      | None -> []
      | Some v -> service_integration_list_to_query (List.append path [ "ServiceIntegrations" ]) v);
      (match x.authorized_token_issuer_list with
      | None -> []
      | Some v ->
          authorized_token_issuer_list_to_query (List.append path [ "AuthorizedTokenIssuerList" ]) v);
      (match x.idc_display_name with
      | None -> []
      | Some v -> idc_display_name_string_to_query (List.append path [ "IdcDisplayName" ]) v);
      (match x.iam_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IamRoleArn" ]) v);
      (match x.identity_namespace with
      | None -> []
      | Some v -> identity_namespace_string_to_query (List.append path [ "IdentityNamespace" ]) v);
      string__to_query
        (List.append path [ "RedshiftIdcApplicationArn" ])
        x.redshift_idc_application_arn;
    ]

let lakehouse_registration_to_query path (x : lakehouse_registration) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with DEREGISTER -> "Deregister" | REGISTER -> "Register" | Unknown_value v -> v)

let lakehouse_idc_registration_to_query path (x : lakehouse_idc_registration) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | DISASSOCIATE -> "Disassociate"
    | ASSOCIATE -> "Associate"
    | Unknown_value v -> v)

let modify_lakehouse_configuration_message_to_query path
    (x : modify_lakehouse_configuration_message) =
  List.concat
    [
      (match x.dry_run with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DryRun" ]) v);
      (match x.lakehouse_idc_application_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LakehouseIdcApplicationArn" ]) v);
      (match x.lakehouse_idc_registration with
      | None -> []
      | Some v ->
          lakehouse_idc_registration_to_query (List.append path [ "LakehouseIdcRegistration" ]) v);
      (match x.catalog_name with
      | None -> []
      | Some v -> catalog_name_string_to_query (List.append path [ "CatalogName" ]) v);
      (match x.lakehouse_registration with
      | None -> []
      | Some v -> lakehouse_registration_to_query (List.append path [ "LakehouseRegistration" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let integration_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let integration_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let encryption_context_map_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value" string__to_query
    string__to_query path pairs

let integration_description_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let modify_integration_message_to_query path (x : modify_integration_message) =
  List.concat
    [
      (match x.integration_name with
      | None -> []
      | Some v -> integration_name_to_query (List.append path [ "IntegrationName" ]) v);
      (match x.description with
      | None -> []
      | Some v -> integration_description_to_query (List.append path [ "Description" ]) v);
      integration_arn_to_query (List.append path [ "IntegrationArn" ]) x.integration_arn;
    ]

let event_categories_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "EventCategory" string__to_query path xs

let modify_event_subscription_message_to_query path (x : modify_event_subscription_message) =
  List.concat
    [
      (match x.enabled with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Enabled" ]) v);
      (match x.severity with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Severity" ]) v);
      (match x.event_categories with
      | None -> []
      | Some v -> event_categories_list_to_query (List.append path [ "EventCategories" ]) v);
      (match x.source_ids with
      | None -> []
      | Some v -> source_ids_list_to_query (List.append path [ "SourceIds" ]) v);
      (match x.source_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceType" ]) v);
      (match x.sns_topic_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnsTopicArn" ]) v);
      string__to_query (List.append path [ "SubscriptionName" ]) x.subscription_name;
    ]

let modify_endpoint_access_message_to_query path (x : modify_endpoint_access_message) =
  List.concat
    [
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      string__to_query (List.append path [ "EndpointName" ]) x.endpoint_name;
    ]

let custom_domain_name_string_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let custom_domain_certificate_arn_string_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let modify_custom_domain_association_message_to_query path
    (x : modify_custom_domain_association_message) =
  List.concat
    [
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
      custom_domain_certificate_arn_string_to_query
        (List.append path [ "CustomDomainCertificateArn" ])
        x.custom_domain_certificate_arn;
      custom_domain_name_string_to_query
        (List.append path [ "CustomDomainName" ])
        x.custom_domain_name;
    ]

let modify_cluster_subnet_group_message_to_query path (x : modify_cluster_subnet_group_message) =
  List.concat
    [
      subnet_identifier_list_to_query (List.append path [ "SubnetIds" ]) x.subnet_ids;
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      string__to_query (List.append path [ "ClusterSubnetGroupName" ]) x.cluster_subnet_group_name;
    ]

let modify_cluster_snapshot_schedule_message_to_query path
    (x : modify_cluster_snapshot_schedule_message) =
  List.concat
    [
      (match x.disassociate_schedule with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DisassociateSchedule" ]) v);
      (match x.schedule_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ScheduleIdentifier" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let modify_cluster_snapshot_message_to_query path (x : modify_cluster_snapshot_message) =
  List.concat
    [
      (match x.force with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Force" ]) v);
      (match x.manual_snapshot_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ManualSnapshotRetentionPeriod" ]) v);
      string__to_query (List.append path [ "SnapshotIdentifier" ]) x.snapshot_identifier;
    ]

let modify_cluster_parameter_group_message_to_query path
    (x : modify_cluster_parameter_group_message) =
  List.concat
    [
      parameters_list_to_query (List.append path [ "Parameters" ]) x.parameters;
      string__to_query (List.append path [ "ParameterGroupName" ]) x.parameter_group_name;
    ]

let modify_cluster_maintenance_message_to_query path (x : modify_cluster_maintenance_message) =
  List.concat
    [
      (match x.defer_maintenance_duration with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "DeferMaintenanceDuration" ]) v);
      (match x.defer_maintenance_end_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "DeferMaintenanceEndTime" ]) v);
      (match x.defer_maintenance_start_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "DeferMaintenanceStartTime" ]) v);
      (match x.defer_maintenance_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DeferMaintenanceIdentifier" ]) v);
      (match x.defer_maintenance with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeferMaintenance" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let modify_cluster_iam_roles_message_to_query path (x : modify_cluster_iam_roles_message) =
  List.concat
    [
      (match x.default_iam_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DefaultIamRoleArn" ]) v);
      (match x.remove_iam_roles with
      | None -> []
      | Some v -> iam_role_arn_list_to_query (List.append path [ "RemoveIamRoles" ]) v);
      (match x.add_iam_roles with
      | None -> []
      | Some v -> iam_role_arn_list_to_query (List.append path [ "AddIamRoles" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let modify_cluster_db_revision_message_to_query path (x : modify_cluster_db_revision_message) =
  List.concat
    [
      string__to_query (List.append path [ "RevisionTarget" ]) x.revision_target;
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let modify_cluster_message_to_query path (x : modify_cluster_message) =
  List.concat
    [
      (match x.extra_compute_for_automatic_optimization with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "ExtraComputeForAutomaticOptimization" ]) v);
      (match x.multi_a_z with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiAZ" ]) v);
      (match x.ip_address_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpAddressType" ]) v);
      (match x.master_password_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterPasswordSecretKmsKeyId" ]) v);
      (match x.manage_master_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterPassword" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.availability_zone_relocation with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AvailabilityZoneRelocation" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Encrypted" ]) v);
      (match x.maintenance_track_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MaintenanceTrackName" ]) v);
      (match x.enhanced_vpc_routing with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnhancedVpcRouting" ]) v);
      (match x.elastic_ip with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ElasticIp" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.new_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NewClusterIdentifier" ]) v);
      (match x.hsm_configuration_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HsmConfigurationIdentifier" ]) v);
      (match x.hsm_client_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HsmClientCertificateIdentifier" ]) v);
      (match x.allow_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AllowVersionUpgrade" ]) v);
      (match x.cluster_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterVersion" ]) v);
      (match x.preferred_maintenance_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredMaintenanceWindow" ]) v);
      (match x.manual_snapshot_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ManualSnapshotRetentionPeriod" ]) v);
      (match x.automated_snapshot_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "AutomatedSnapshotRetentionPeriod" ]) v);
      (match x.cluster_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterParameterGroupName" ]) v);
      (match x.master_user_password with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "MasterUserPassword" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.cluster_security_groups with
      | None -> []
      | Some v ->
          cluster_security_group_name_list_to_query (List.append path [ "ClusterSecurityGroups" ]) v);
      (match x.number_of_nodes with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "NumberOfNodes" ]) v);
      (match x.node_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NodeType" ]) v);
      (match x.cluster_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterType" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let authentication_profile_name_string_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let modify_authentication_profile_message_to_query path (x : modify_authentication_profile_message)
    =
  List.concat
    [
      string__to_query
        (List.append path [ "AuthenticationProfileContent" ])
        x.authentication_profile_content;
      authentication_profile_name_string_to_query
        (List.append path [ "AuthenticationProfileName" ])
        x.authentication_profile_name;
    ]

let modify_aqua_input_message_to_query path (x : modify_aqua_input_message) =
  List.concat
    [
      (match x.aqua_configuration_status with
      | None -> []
      | Some v ->
          aqua_configuration_status_to_query (List.append path [ "AquaConfigurationStatus" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let list_recommendations_message_to_query path (x : list_recommendations_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.namespace_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NamespaceArn" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let get_resource_policy_message_to_query path (x : get_resource_policy_message) =
  List.concat [ string__to_query (List.append path [ "ResourceArn" ]) x.resource_arn ]

let get_reserved_node_exchange_offerings_input_message_to_query path
    (x : get_reserved_node_exchange_offerings_input_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      string__to_query (List.append path [ "ReservedNodeId" ]) x.reserved_node_id;
    ]

let get_reserved_node_exchange_configuration_options_input_message_to_query path
    (x : get_reserved_node_exchange_configuration_options_input_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotIdentifier" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
      reserved_node_exchange_action_type_to_query (List.append path [ "ActionType" ]) x.action_type;
    ]

let cluster_identifier_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "ClusterIdentifier" string__to_query path xs

let get_identity_center_auth_token_request_to_query path
    (x : get_identity_center_auth_token_request) =
  List.concat [ cluster_identifier_list_to_query (List.append path [ "ClusterIds" ]) x.cluster_ids ]

let get_cluster_credentials_with_iam_message_to_query path
    (x : get_cluster_credentials_with_iam_message) =
  List.concat
    [
      (match x.custom_domain_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CustomDomainName" ]) v);
      (match x.duration_seconds with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "DurationSeconds" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
      (match x.db_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DbName" ]) v);
    ]

let db_group_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "DbGroup" string__to_query path xs

let get_cluster_credentials_message_to_query path (x : get_cluster_credentials_message) =
  List.concat
    [
      (match x.custom_domain_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CustomDomainName" ]) v);
      (match x.db_groups with
      | None -> []
      | Some v -> db_group_list_to_query (List.append path [ "DbGroups" ]) v);
      (match x.auto_create with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AutoCreate" ]) v);
      (match x.duration_seconds with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "DurationSeconds" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
      (match x.db_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DbName" ]) v);
      string__to_query (List.append path [ "DbUser" ]) x.db_user;
    ]

let failover_primary_compute_input_message_to_query path
    (x : failover_primary_compute_input_message) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let enable_snapshot_copy_message_to_query path (x : enable_snapshot_copy_message) =
  List.concat
    [
      (match x.manual_snapshot_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ManualSnapshotRetentionPeriod" ]) v);
      (match x.snapshot_copy_grant_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotCopyGrantName" ]) v);
      (match x.retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "RetentionPeriod" ]) v);
      string__to_query (List.append path [ "DestinationRegion" ]) x.destination_region;
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let log_destination_type_to_query path (x : log_destination_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with CLOUDWATCH -> "cloudwatch" | S3 -> "s3" | Unknown_value v -> v)

let log_type_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let enable_logging_message_to_query path (x : enable_logging_message) =
  List.concat
    [
      (match x.log_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "LogExports" ]) v);
      (match x.log_destination_type with
      | None -> []
      | Some v -> log_destination_type_to_query (List.append path [ "LogDestinationType" ]) v);
      (match x.s3_key_prefix with
      | None -> []
      | Some v -> s3_key_prefix_value_to_query (List.append path [ "S3KeyPrefix" ]) v);
      (match x.bucket_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "BucketName" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let disassociate_data_share_consumer_message_to_query path
    (x : disassociate_data_share_consumer_message) =
  List.concat
    [
      (match x.consumer_region with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ConsumerRegion" ]) v);
      (match x.consumer_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ConsumerArn" ]) v);
      (match x.disassociate_entire_account with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DisassociateEntireAccount" ]) v);
      string__to_query (List.append path [ "DataShareArn" ]) x.data_share_arn;
    ]

let disable_snapshot_copy_message_to_query path (x : disable_snapshot_copy_message) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let disable_logging_message_to_query path (x : disable_logging_message) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let describe_usage_limits_message_to_query path (x : describe_usage_limits_message) =
  List.concat
    [
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.feature_type with
      | None -> []
      | Some v -> usage_limit_feature_type_to_query (List.append path [ "FeatureType" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
      (match x.usage_limit_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "UsageLimitId" ]) v);
    ]

let describe_tags_message_to_query path (x : describe_tags_message) =
  List.concat
    [
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.resource_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceType" ]) v);
      (match x.resource_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceName" ]) v);
    ]

let describe_table_restore_status_message_to_query path (x : describe_table_restore_status_message)
    =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.table_restore_request_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TableRestoreRequestId" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let describe_snapshot_schedules_message_to_query path (x : describe_snapshot_schedules_message) =
  List.concat
    [
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.schedule_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ScheduleIdentifier" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let describe_snapshot_copy_grants_message_to_query path (x : describe_snapshot_copy_grants_message)
    =
  List.concat
    [
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.snapshot_copy_grant_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotCopyGrantName" ]) v);
    ]

let describe_scheduled_actions_message_to_query path (x : describe_scheduled_actions_message) =
  List.concat
    [
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> scheduled_action_filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.active with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Active" ]) v);
      (match x.end_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "StartTime" ]) v);
      (match x.target_action_type with
      | None -> []
      | Some v -> scheduled_action_type_values_to_query (List.append path [ "TargetActionType" ]) v);
      (match x.scheduled_action_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ScheduledActionName" ]) v);
    ]

let describe_resize_message_to_query path (x : describe_resize_message) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let describe_reserved_nodes_message_to_query path (x : describe_reserved_nodes_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.reserved_node_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReservedNodeId" ]) v);
    ]

let describe_reserved_node_offerings_message_to_query path
    (x : describe_reserved_node_offerings_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.reserved_node_offering_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReservedNodeOfferingId" ]) v);
    ]

let describe_reserved_node_exchange_status_input_message_to_query path
    (x : describe_reserved_node_exchange_status_input_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.reserved_node_exchange_request_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReservedNodeExchangeRequestId" ]) v);
      (match x.reserved_node_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReservedNodeId" ]) v);
    ]

let describe_redshift_idc_applications_message_to_query path
    (x : describe_redshift_idc_applications_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.redshift_idc_application_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RedshiftIdcApplicationArn" ]) v);
    ]

let describe_partners_input_message_to_query path (x : describe_partners_input_message) =
  List.concat
    [
      (match x.partner_name with
      | None -> []
      | Some v -> partner_integration_partner_name_to_query (List.append path [ "PartnerName" ]) v);
      (match x.database_name with
      | None -> []
      | Some v -> partner_integration_database_name_to_query (List.append path [ "DatabaseName" ]) v);
      partner_integration_cluster_identifier_to_query
        (List.append path [ "ClusterIdentifier" ])
        x.cluster_identifier;
      partner_integration_account_id_to_query (List.append path [ "AccountId" ]) x.account_id;
    ]

let describe_orderable_cluster_options_message_to_query path
    (x : describe_orderable_cluster_options_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.node_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NodeType" ]) v);
      (match x.cluster_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterVersion" ]) v);
    ]

let action_type_to_query path (x : action_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | RESIZE_CLUSTER -> "resize-cluster"
    | RECOMMEND_NODE_CONFIG -> "recommend-node-config"
    | RESTORE_CLUSTER -> "restore-cluster"
    | Unknown_value v -> v)

let node_configuration_options_filter_name_to_query path
    (x : node_configuration_options_filter_name) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | MODE -> "Mode"
    | ESTIMATED_DISK_UTILIZATION_PERCENT -> "EstimatedDiskUtilizationPercent"
    | NUM_NODES -> "NumberOfNodes"
    | NODE_TYPE -> "NodeType"
    | Unknown_value v -> v)

let operator_type_to_query path (x : operator_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | BETWEEN -> "between"
    | IN -> "in"
    | GE -> "ge"
    | LE -> "le"
    | GT -> "gt"
    | LT -> "lt"
    | EQ -> "eq"
    | Unknown_value v -> v)

let node_configuration_options_filter_to_query path (x : node_configuration_options_filter) =
  List.concat
    [
      (match x.values with
      | None -> []
      | Some v -> value_string_list_to_query (List.append path [ "Value" ]) v);
      (match x.operator with
      | None -> []
      | Some v -> operator_type_to_query (List.append path [ "Operator" ]) v);
      (match x.name with
      | None -> []
      | Some v -> node_configuration_options_filter_name_to_query (List.append path [ "Name" ]) v);
    ]

let node_configuration_options_filter_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "NodeConfigurationOptionsFilter"
    node_configuration_options_filter_to_query path xs

let describe_node_configuration_options_message_to_query path
    (x : describe_node_configuration_options_message) =
  List.concat
    [
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> node_configuration_options_filter_list_to_query (List.append path [ "Filter" ]) v);
      (match x.owner_account with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OwnerAccount" ]) v);
      (match x.snapshot_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotArn" ]) v);
      (match x.snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotIdentifier" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
      action_type_to_query (List.append path [ "ActionType" ]) x.action_type;
    ]

let describe_logging_status_message_to_query path (x : describe_logging_status_message) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let describe_integrations_filter_name_to_query path (x : describe_integrations_filter_name) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | STATUS -> "status"
    | SOURCE_TYPES -> "source-types"
    | SOURCE_ARN -> "source-arn"
    | INTEGRATION_ARN -> "integration-arn"
    | Unknown_value v -> v)

let describe_integrations_filter_value_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "Value" string__to_query path xs

let describe_integrations_filter_to_query path (x : describe_integrations_filter) =
  List.concat
    [
      describe_integrations_filter_value_list_to_query (List.append path [ "Values" ]) x.values;
      describe_integrations_filter_name_to_query (List.append path [ "Name" ]) x.name;
    ]

let describe_integrations_filter_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "DescribeIntegrationsFilter"
    describe_integrations_filter_to_query path xs

let describe_integrations_message_to_query path (x : describe_integrations_message) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> describe_integrations_filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.integration_arn with
      | None -> []
      | Some v -> integration_arn_to_query (List.append path [ "IntegrationArn" ]) v);
    ]

let inbound_integration_arn_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let describe_inbound_integrations_message_to_query path (x : describe_inbound_integrations_message)
    =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.target_arn with
      | None -> []
      | Some v -> target_arn_to_query (List.append path [ "TargetArn" ]) v);
      (match x.integration_arn with
      | None -> []
      | Some v -> inbound_integration_arn_to_query (List.append path [ "IntegrationArn" ]) v);
    ]

let describe_hsm_configurations_message_to_query path (x : describe_hsm_configurations_message) =
  List.concat
    [
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.hsm_configuration_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HsmConfigurationIdentifier" ]) v);
    ]

let describe_hsm_client_certificates_message_to_query path
    (x : describe_hsm_client_certificates_message) =
  List.concat
    [
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.hsm_client_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HsmClientCertificateIdentifier" ]) v);
    ]

let describe_event_subscriptions_message_to_query path (x : describe_event_subscriptions_message) =
  List.concat
    [
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.subscription_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SubscriptionName" ]) v);
    ]

let describe_events_message_to_query path (x : describe_events_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.duration with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Duration" ]) v);
      (match x.end_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "StartTime" ]) v);
      (match x.source_type with
      | None -> []
      | Some v -> source_type_to_query (List.append path [ "SourceType" ]) v);
      (match x.source_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceIdentifier" ]) v);
    ]

let describe_event_categories_message_to_query path (x : describe_event_categories_message) =
  List.concat
    [
      (match x.source_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceType" ]) v);
    ]

let describe_endpoint_authorization_message_to_query path
    (x : describe_endpoint_authorization_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.grantee with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Grantee" ]) v);
      (match x.account with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Account" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let describe_endpoint_access_message_to_query path (x : describe_endpoint_access_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.vpc_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "VpcId" ]) v);
      (match x.endpoint_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EndpointName" ]) v);
      (match x.resource_owner with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceOwner" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let describe_default_cluster_parameters_message_to_query path
    (x : describe_default_cluster_parameters_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      string__to_query (List.append path [ "ParameterGroupFamily" ]) x.parameter_group_family;
    ]

let data_share_status_for_producer_to_query path (x : data_share_status_for_producer) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | REJECTED -> "REJECTED"
    | DEAUTHORIZED -> "DEAUTHORIZED"
    | PENDING_AUTHORIZATION -> "PENDING_AUTHORIZATION"
    | AUTHORIZED -> "AUTHORIZED"
    | ACTIVE -> "ACTIVE"
    | Unknown_value v -> v)

let describe_data_shares_for_producer_message_to_query path
    (x : describe_data_shares_for_producer_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.status with
      | None -> []
      | Some v -> data_share_status_for_producer_to_query (List.append path [ "Status" ]) v);
      (match x.producer_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ProducerArn" ]) v);
    ]

let data_share_status_for_consumer_to_query path (x : data_share_status_for_consumer) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with AVAILABLE -> "AVAILABLE" | ACTIVE -> "ACTIVE" | Unknown_value v -> v)

let describe_data_shares_for_consumer_message_to_query path
    (x : describe_data_shares_for_consumer_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.status with
      | None -> []
      | Some v -> data_share_status_for_consumer_to_query (List.append path [ "Status" ]) v);
      (match x.consumer_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ConsumerArn" ]) v);
    ]

let describe_data_shares_message_to_query path (x : describe_data_shares_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.data_share_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DataShareArn" ]) v);
    ]

let describe_custom_domain_associations_message_to_query path
    (x : describe_custom_domain_associations_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.custom_domain_certificate_arn with
      | None -> []
      | Some v ->
          custom_domain_certificate_arn_string_to_query
            (List.append path [ "CustomDomainCertificateArn" ])
            v);
      (match x.custom_domain_name with
      | None -> []
      | Some v -> custom_domain_name_string_to_query (List.append path [ "CustomDomainName" ]) v);
    ]

let describe_cluster_versions_message_to_query path (x : describe_cluster_versions_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.cluster_parameter_group_family with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterParameterGroupFamily" ]) v);
      (match x.cluster_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterVersion" ]) v);
    ]

let describe_cluster_tracks_message_to_query path (x : describe_cluster_tracks_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.maintenance_track_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MaintenanceTrackName" ]) v);
    ]

let describe_cluster_subnet_groups_message_to_query path
    (x : describe_cluster_subnet_groups_message) =
  List.concat
    [
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.cluster_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterSubnetGroupName" ]) v);
    ]

let describe_cluster_snapshots_message_to_query path (x : describe_cluster_snapshots_message) =
  List.concat
    [
      (match x.sorting_entities with
      | None -> []
      | Some v -> snapshot_sorting_entity_list_to_query (List.append path [ "SortingEntities" ]) v);
      (match x.cluster_exists with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ClusterExists" ]) v);
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.owner_account with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OwnerAccount" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.end_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "StartTime" ]) v);
      (match x.snapshot_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotType" ]) v);
      (match x.snapshot_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotArn" ]) v);
      (match x.snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotIdentifier" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let describe_cluster_security_groups_message_to_query path
    (x : describe_cluster_security_groups_message) =
  List.concat
    [
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.cluster_security_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterSecurityGroupName" ]) v);
    ]

let describe_clusters_message_to_query path (x : describe_clusters_message) =
  List.concat
    [
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let describe_cluster_parameters_message_to_query path (x : describe_cluster_parameters_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.source with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Source" ]) v);
      string__to_query (List.append path [ "ParameterGroupName" ]) x.parameter_group_name;
    ]

let describe_cluster_parameter_groups_message_to_query path
    (x : describe_cluster_parameter_groups_message) =
  List.concat
    [
      (match x.tag_values with
      | None -> []
      | Some v -> tag_value_list_to_query (List.append path [ "TagValues" ]) v);
      (match x.tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "TagKeys" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ParameterGroupName" ]) v);
    ]

let describe_cluster_db_revisions_message_to_query path (x : describe_cluster_db_revisions_message)
    =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let describe_authentication_profiles_message_to_query path
    (x : describe_authentication_profiles_message) =
  List.concat
    [
      (match x.authentication_profile_name with
      | None -> []
      | Some v ->
          authentication_profile_name_string_to_query
            (List.append path [ "AuthenticationProfileName" ])
            v);
    ]

let attribute_name_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "AttributeName" string__to_query path xs

let describe_account_attributes_message_to_query path (x : describe_account_attributes_message) =
  List.concat
    [
      (match x.attribute_names with
      | None -> []
      | Some v -> attribute_name_list_to_query (List.append path [ "AttributeNames" ]) v);
    ]

let deregister_namespace_input_message_to_query path (x : deregister_namespace_input_message) =
  List.concat
    [
      consumer_identifier_list_to_query
        (List.append path [ "ConsumerIdentifiers" ])
        x.consumer_identifiers;
      namespace_identifier_union_to_query
        (List.append path [ "NamespaceIdentifier" ])
        x.namespace_identifier;
    ]

let delete_usage_limit_message_to_query path (x : delete_usage_limit_message) =
  List.concat [ string__to_query (List.append path [ "UsageLimitId" ]) x.usage_limit_id ]

let delete_tags_message_to_query path (x : delete_tags_message) =
  List.concat
    [
      tag_key_list_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      string__to_query (List.append path [ "ResourceName" ]) x.resource_name;
    ]

let delete_snapshot_schedule_message_to_query path (x : delete_snapshot_schedule_message) =
  List.concat [ string__to_query (List.append path [ "ScheduleIdentifier" ]) x.schedule_identifier ]

let delete_snapshot_copy_grant_message_to_query path (x : delete_snapshot_copy_grant_message) =
  List.concat
    [ string__to_query (List.append path [ "SnapshotCopyGrantName" ]) x.snapshot_copy_grant_name ]

let delete_scheduled_action_message_to_query path (x : delete_scheduled_action_message) =
  List.concat
    [ string__to_query (List.append path [ "ScheduledActionName" ]) x.scheduled_action_name ]

let delete_resource_policy_message_to_query path (x : delete_resource_policy_message) =
  List.concat [ string__to_query (List.append path [ "ResourceArn" ]) x.resource_arn ]

let delete_redshift_idc_application_message_to_query path
    (x : delete_redshift_idc_application_message) =
  List.concat
    [
      string__to_query
        (List.append path [ "RedshiftIdcApplicationArn" ])
        x.redshift_idc_application_arn;
    ]

let partner_integration_input_message_to_query path (x : partner_integration_input_message) =
  List.concat
    [
      partner_integration_partner_name_to_query (List.append path [ "PartnerName" ]) x.partner_name;
      partner_integration_database_name_to_query
        (List.append path [ "DatabaseName" ])
        x.database_name;
      partner_integration_cluster_identifier_to_query
        (List.append path [ "ClusterIdentifier" ])
        x.cluster_identifier;
      partner_integration_account_id_to_query (List.append path [ "AccountId" ]) x.account_id;
    ]

let delete_integration_message_to_query path (x : delete_integration_message) =
  List.concat [ integration_arn_to_query (List.append path [ "IntegrationArn" ]) x.integration_arn ]

let delete_hsm_configuration_message_to_query path (x : delete_hsm_configuration_message) =
  List.concat
    [
      string__to_query
        (List.append path [ "HsmConfigurationIdentifier" ])
        x.hsm_configuration_identifier;
    ]

let delete_hsm_client_certificate_message_to_query path (x : delete_hsm_client_certificate_message)
    =
  List.concat
    [
      string__to_query
        (List.append path [ "HsmClientCertificateIdentifier" ])
        x.hsm_client_certificate_identifier;
    ]

let delete_event_subscription_message_to_query path (x : delete_event_subscription_message) =
  List.concat [ string__to_query (List.append path [ "SubscriptionName" ]) x.subscription_name ]

let delete_endpoint_access_message_to_query path (x : delete_endpoint_access_message) =
  List.concat [ string__to_query (List.append path [ "EndpointName" ]) x.endpoint_name ]

let delete_custom_domain_association_message_to_query path
    (x : delete_custom_domain_association_message) =
  List.concat
    [
      custom_domain_name_string_to_query
        (List.append path [ "CustomDomainName" ])
        x.custom_domain_name;
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let delete_cluster_subnet_group_message_to_query path (x : delete_cluster_subnet_group_message) =
  List.concat
    [ string__to_query (List.append path [ "ClusterSubnetGroupName" ]) x.cluster_subnet_group_name ]

let delete_cluster_snapshot_message_to_query path (x : delete_cluster_snapshot_message) =
  List.concat
    [
      (match x.snapshot_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotClusterIdentifier" ]) v);
      string__to_query (List.append path [ "SnapshotIdentifier" ]) x.snapshot_identifier;
    ]

let delete_cluster_security_group_message_to_query path (x : delete_cluster_security_group_message)
    =
  List.concat
    [
      string__to_query
        (List.append path [ "ClusterSecurityGroupName" ])
        x.cluster_security_group_name;
    ]

let delete_cluster_parameter_group_message_to_query path
    (x : delete_cluster_parameter_group_message) =
  List.concat
    [ string__to_query (List.append path [ "ParameterGroupName" ]) x.parameter_group_name ]

let delete_cluster_message_to_query path (x : delete_cluster_message) =
  List.concat
    [
      (match x.final_cluster_snapshot_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "FinalClusterSnapshotRetentionPeriod" ]) v);
      (match x.final_cluster_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "FinalClusterSnapshotIdentifier" ]) v);
      (match x.skip_final_cluster_snapshot with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SkipFinalClusterSnapshot" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let delete_authentication_profile_message_to_query path (x : delete_authentication_profile_message)
    =
  List.concat
    [
      authentication_profile_name_string_to_query
        (List.append path [ "AuthenticationProfileName" ])
        x.authentication_profile_name;
    ]

let deauthorize_data_share_message_to_query path (x : deauthorize_data_share_message) =
  List.concat
    [
      string__to_query (List.append path [ "ConsumerIdentifier" ]) x.consumer_identifier;
      string__to_query (List.append path [ "DataShareArn" ]) x.data_share_arn;
    ]

let create_usage_limit_message_to_query path (x : create_usage_limit_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.breach_action with
      | None -> []
      | Some v -> usage_limit_breach_action_to_query (List.append path [ "BreachAction" ]) v);
      (match x.period with
      | None -> []
      | Some v -> usage_limit_period_to_query (List.append path [ "Period" ]) v);
      long_to_query (List.append path [ "Amount" ]) x.amount;
      usage_limit_limit_type_to_query (List.append path [ "LimitType" ]) x.limit_type;
      usage_limit_feature_type_to_query (List.append path [ "FeatureType" ]) x.feature_type;
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
    ]

let create_tags_message_to_query path (x : create_tags_message) =
  List.concat
    [
      tag_list_to_query (List.append path [ "Tags" ]) x.tags;
      string__to_query (List.append path [ "ResourceName" ]) x.resource_name;
    ]

let create_snapshot_schedule_message_to_query path (x : create_snapshot_schedule_message) =
  List.concat
    [
      (match x.next_invocations with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "NextInvocations" ]) v);
      (match x.dry_run with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DryRun" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.schedule_description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ScheduleDescription" ]) v);
      (match x.schedule_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ScheduleIdentifier" ]) v);
      (match x.schedule_definitions with
      | None -> []
      | Some v -> schedule_definition_list_to_query (List.append path [ "ScheduleDefinitions" ]) v);
    ]

let create_snapshot_copy_grant_message_to_query path (x : create_snapshot_copy_grant_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      string__to_query (List.append path [ "SnapshotCopyGrantName" ]) x.snapshot_copy_grant_name;
    ]

let create_scheduled_action_message_to_query path (x : create_scheduled_action_message) =
  List.concat
    [
      (match x.enable with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Enable" ]) v);
      (match x.end_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "EndTime" ]) v);
      (match x.start_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "StartTime" ]) v);
      (match x.scheduled_action_description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ScheduledActionDescription" ]) v);
      string__to_query (List.append path [ "IamRole" ]) x.iam_role;
      string__to_query (List.append path [ "Schedule" ]) x.schedule;
      scheduled_action_type_to_query (List.append path [ "TargetAction" ]) x.target_action;
      string__to_query (List.append path [ "ScheduledActionName" ]) x.scheduled_action_name;
    ]

let create_redshift_idc_application_message_to_query path
    (x : create_redshift_idc_application_message) =
  List.concat
    [
      (match x.sso_tag_keys with
      | None -> []
      | Some v -> tag_key_list_to_query (List.append path [ "SsoTagKeys" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.application_type with
      | None -> []
      | Some v -> application_type_to_query (List.append path [ "ApplicationType" ]) v);
      (match x.service_integrations with
      | None -> []
      | Some v -> service_integration_list_to_query (List.append path [ "ServiceIntegrations" ]) v);
      (match x.authorized_token_issuer_list with
      | None -> []
      | Some v ->
          authorized_token_issuer_list_to_query (List.append path [ "AuthorizedTokenIssuerList" ]) v);
      string__to_query (List.append path [ "IamRoleArn" ]) x.iam_role_arn;
      idc_display_name_string_to_query (List.append path [ "IdcDisplayName" ]) x.idc_display_name;
      (match x.identity_namespace with
      | None -> []
      | Some v -> identity_namespace_string_to_query (List.append path [ "IdentityNamespace" ]) v);
      redshift_idc_application_name_to_query
        (List.append path [ "RedshiftIdcApplicationName" ])
        x.redshift_idc_application_name;
      string__to_query (List.append path [ "IdcInstanceArn" ]) x.idc_instance_arn;
    ]

let create_integration_message_to_query path (x : create_integration_message) =
  List.concat
    [
      (match x.description with
      | None -> []
      | Some v -> integration_description_to_query (List.append path [ "Description" ]) v);
      (match x.additional_encryption_context with
      | None -> []
      | Some v ->
          encryption_context_map_to_query (List.append path [ "AdditionalEncryptionContext" ]) v);
      (match x.tag_list with
      | None -> []
      | Some v -> tag_list_to_query (List.append path [ "TagList" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KMSKeyId" ]) v);
      integration_name_to_query (List.append path [ "IntegrationName" ]) x.integration_name;
      target_arn_to_query (List.append path [ "TargetArn" ]) x.target_arn;
      source_arn_to_query (List.append path [ "SourceArn" ]) x.source_arn;
    ]

let create_hsm_configuration_message_to_query path (x : create_hsm_configuration_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query
        (List.append path [ "HsmServerPublicCertificate" ])
        x.hsm_server_public_certificate;
      string__to_query (List.append path [ "HsmPartitionPassword" ]) x.hsm_partition_password;
      string__to_query (List.append path [ "HsmPartitionName" ]) x.hsm_partition_name;
      string__to_query (List.append path [ "HsmIpAddress" ]) x.hsm_ip_address;
      string__to_query (List.append path [ "Description" ]) x.description;
      string__to_query
        (List.append path [ "HsmConfigurationIdentifier" ])
        x.hsm_configuration_identifier;
    ]

let create_hsm_client_certificate_message_to_query path (x : create_hsm_client_certificate_message)
    =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query
        (List.append path [ "HsmClientCertificateIdentifier" ])
        x.hsm_client_certificate_identifier;
    ]

let create_event_subscription_message_to_query path (x : create_event_subscription_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.enabled with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Enabled" ]) v);
      (match x.severity with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Severity" ]) v);
      (match x.event_categories with
      | None -> []
      | Some v -> event_categories_list_to_query (List.append path [ "EventCategories" ]) v);
      (match x.source_ids with
      | None -> []
      | Some v -> source_ids_list_to_query (List.append path [ "SourceIds" ]) v);
      (match x.source_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceType" ]) v);
      string__to_query (List.append path [ "SnsTopicArn" ]) x.sns_topic_arn;
      string__to_query (List.append path [ "SubscriptionName" ]) x.subscription_name;
    ]

let create_endpoint_access_message_to_query path (x : create_endpoint_access_message) =
  List.concat
    [
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      string__to_query (List.append path [ "SubnetGroupName" ]) x.subnet_group_name;
      string__to_query (List.append path [ "EndpointName" ]) x.endpoint_name;
      (match x.resource_owner with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceOwner" ]) v);
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let create_custom_domain_association_message_to_query path
    (x : create_custom_domain_association_message) =
  List.concat
    [
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
      custom_domain_certificate_arn_string_to_query
        (List.append path [ "CustomDomainCertificateArn" ])
        x.custom_domain_certificate_arn;
      custom_domain_name_string_to_query
        (List.append path [ "CustomDomainName" ])
        x.custom_domain_name;
    ]

let create_cluster_subnet_group_message_to_query path (x : create_cluster_subnet_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      subnet_identifier_list_to_query (List.append path [ "SubnetIds" ]) x.subnet_ids;
      string__to_query (List.append path [ "Description" ]) x.description;
      string__to_query (List.append path [ "ClusterSubnetGroupName" ]) x.cluster_subnet_group_name;
    ]

let create_cluster_snapshot_message_to_query path (x : create_cluster_snapshot_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.manual_snapshot_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ManualSnapshotRetentionPeriod" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
      string__to_query (List.append path [ "SnapshotIdentifier" ]) x.snapshot_identifier;
    ]

let create_cluster_security_group_message_to_query path (x : create_cluster_security_group_message)
    =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query (List.append path [ "Description" ]) x.description;
      string__to_query
        (List.append path [ "ClusterSecurityGroupName" ])
        x.cluster_security_group_name;
    ]

let create_cluster_parameter_group_message_to_query path
    (x : create_cluster_parameter_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query (List.append path [ "Description" ]) x.description;
      string__to_query (List.append path [ "ParameterGroupFamily" ]) x.parameter_group_family;
      string__to_query (List.append path [ "ParameterGroupName" ]) x.parameter_group_name;
    ]

let create_cluster_message_to_query path (x : create_cluster_message) =
  List.concat
    [
      (match x.extra_compute_for_automatic_optimization with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "ExtraComputeForAutomaticOptimization" ]) v);
      (match x.catalog_name with
      | None -> []
      | Some v -> catalog_name_string_to_query (List.append path [ "CatalogName" ]) v);
      (match x.redshift_idc_application_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RedshiftIdcApplicationArn" ]) v);
      (match x.multi_a_z with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiAZ" ]) v);
      (match x.ip_address_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "IpAddressType" ]) v);
      (match x.master_password_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterPasswordSecretKmsKeyId" ]) v);
      (match x.manage_master_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterPassword" ]) v);
      (match x.load_sample_data with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LoadSampleData" ]) v);
      (match x.default_iam_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DefaultIamRoleArn" ]) v);
      (match x.aqua_configuration_status with
      | None -> []
      | Some v ->
          aqua_configuration_status_to_query (List.append path [ "AquaConfigurationStatus" ]) v);
      (match x.availability_zone_relocation with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AvailabilityZoneRelocation" ]) v);
      (match x.snapshot_schedule_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotScheduleIdentifier" ]) v);
      (match x.maintenance_track_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MaintenanceTrackName" ]) v);
      (match x.iam_roles with
      | None -> []
      | Some v -> iam_role_arn_list_to_query (List.append path [ "IamRoles" ]) v);
      (match x.additional_info with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AdditionalInfo" ]) v);
      (match x.enhanced_vpc_routing with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnhancedVpcRouting" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.elastic_ip with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ElasticIp" ]) v);
      (match x.hsm_configuration_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HsmConfigurationIdentifier" ]) v);
      (match x.hsm_client_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "HsmClientCertificateIdentifier" ]) v);
      (match x.encrypted with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Encrypted" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.number_of_nodes with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "NumberOfNodes" ]) v);
      (match x.allow_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AllowVersionUpgrade" ]) v);
      (match x.cluster_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterVersion" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.manual_snapshot_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ManualSnapshotRetentionPeriod" ]) v);
      (match x.automated_snapshot_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "AutomatedSnapshotRetentionPeriod" ]) v);
      (match x.cluster_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterParameterGroupName" ]) v);
      (match x.preferred_maintenance_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredMaintenanceWindow" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.cluster_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterSubnetGroupName" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.cluster_security_groups with
      | None -> []
      | Some v ->
          cluster_security_group_name_list_to_query (List.append path [ "ClusterSecurityGroups" ]) v);
      (match x.master_user_password with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "MasterUserPassword" ]) v);
      string__to_query (List.append path [ "MasterUsername" ]) x.master_username;
      string__to_query (List.append path [ "NodeType" ]) x.node_type;
      (match x.cluster_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterType" ]) v);
      string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier;
      (match x.db_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBName" ]) v);
    ]

let create_authentication_profile_message_to_query path (x : create_authentication_profile_message)
    =
  List.concat
    [
      string__to_query
        (List.append path [ "AuthenticationProfileContent" ])
        x.authentication_profile_content;
      authentication_profile_name_string_to_query
        (List.append path [ "AuthenticationProfileName" ])
        x.authentication_profile_name;
    ]

let copy_cluster_snapshot_message_to_query path (x : copy_cluster_snapshot_message) =
  List.concat
    [
      (match x.manual_snapshot_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ManualSnapshotRetentionPeriod" ]) v);
      string__to_query
        (List.append path [ "TargetSnapshotIdentifier" ])
        x.target_snapshot_identifier;
      (match x.source_snapshot_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceSnapshotClusterIdentifier" ]) v);
      string__to_query
        (List.append path [ "SourceSnapshotIdentifier" ])
        x.source_snapshot_identifier;
    ]

let cancel_resize_message_to_query path (x : cancel_resize_message) =
  List.concat [ string__to_query (List.append path [ "ClusterIdentifier" ]) x.cluster_identifier ]

let batch_modify_cluster_snapshots_message_to_query path
    (x : batch_modify_cluster_snapshots_message) =
  List.concat
    [
      (match x.force with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "Force" ]) v);
      (match x.manual_snapshot_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ManualSnapshotRetentionPeriod" ]) v);
      snapshot_identifier_list_to_query
        (List.append path [ "SnapshotIdentifierList" ])
        x.snapshot_identifier_list;
    ]

let delete_cluster_snapshot_message_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "DeleteClusterSnapshotMessage"
    delete_cluster_snapshot_message_to_query path xs

let batch_delete_cluster_snapshots_request_to_query path
    (x : batch_delete_cluster_snapshots_request) =
  List.concat
    [
      delete_cluster_snapshot_message_list_to_query
        (List.append path [ "Identifiers" ])
        x.identifiers;
    ]

let authorize_snapshot_access_message_to_query path (x : authorize_snapshot_access_message) =
  List.concat
    [
      string__to_query
        (List.append path [ "AccountWithRestoreAccess" ])
        x.account_with_restore_access;
      (match x.snapshot_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotClusterIdentifier" ]) v);
      (match x.snapshot_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotArn" ]) v);
      (match x.snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotIdentifier" ]) v);
    ]

let authorize_endpoint_access_message_to_query path (x : authorize_endpoint_access_message) =
  List.concat
    [
      (match x.vpc_ids with
      | None -> []
      | Some v -> vpc_identifier_list_to_query (List.append path [ "VpcIds" ]) v);
      string__to_query (List.append path [ "Account" ]) x.account;
      (match x.cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ClusterIdentifier" ]) v);
    ]

let authorize_data_share_message_to_query path (x : authorize_data_share_message) =
  List.concat
    [
      (match x.allow_writes with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AllowWrites" ]) v);
      string__to_query (List.append path [ "ConsumerIdentifier" ]) x.consumer_identifier;
      string__to_query (List.append path [ "DataShareArn" ]) x.data_share_arn;
    ]

let authorize_cluster_security_group_ingress_message_to_query path
    (x : authorize_cluster_security_group_ingress_message) =
  List.concat
    [
      (match x.ec2_security_group_owner_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EC2SecurityGroupOwnerId" ]) v);
      (match x.ec2_security_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EC2SecurityGroupName" ]) v);
      (match x.cidri_p with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CIDRIP" ]) v);
      string__to_query
        (List.append path [ "ClusterSecurityGroupName" ])
        x.cluster_security_group_name;
    ]

let associate_data_share_consumer_message_to_query path (x : associate_data_share_consumer_message)
    =
  List.concat
    [
      (match x.allow_writes with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AllowWrites" ]) v);
      (match x.consumer_region with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ConsumerRegion" ]) v);
      (match x.consumer_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ConsumerArn" ]) v);
      (match x.associate_entire_account with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AssociateEntireAccount" ]) v);
      string__to_query (List.append path [ "DataShareArn" ]) x.data_share_arn;
    ]

let accept_reserved_node_exchange_input_message_to_query path
    (x : accept_reserved_node_exchange_input_message) =
  List.concat
    [
      string__to_query
        (List.append path [ "TargetReservedNodeOfferingId" ])
        x.target_reserved_node_offering_id;
      string__to_query (List.append path [ "ReservedNodeId" ]) x.reserved_node_id;
    ]
