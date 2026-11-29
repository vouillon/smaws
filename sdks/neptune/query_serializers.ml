open Types

let string__to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let vpc_security_group_id_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "VpcSecurityGroupId" string__to_query path xs

let boolean__to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v
let boolean_optional_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v
let integer_optional_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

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

let t_stamp_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.timestamp_iso_field path v

let global_cluster_identifier_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let switchover_global_cluster_message_to_query path (x : switchover_global_cluster_message) =
  List.concat
    [
      string__to_query
        (List.append path [ "TargetDbClusterIdentifier" ])
        x.target_db_cluster_identifier;
      global_cluster_identifier_to_query
        (List.append path [ "GlobalClusterIdentifier" ])
        x.global_cluster_identifier;
    ]

let subnet_identifier_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "SubnetIdentifier" string__to_query path xs

let string_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let availability_zones_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "AvailabilityZone" string__to_query path xs

let log_type_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let double_optional_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.float_field path v

let stop_db_cluster_message_to_query path (x : stop_db_cluster_message) =
  List.concat
    [ string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier ]

let start_db_cluster_message_to_query path (x : start_db_cluster_message) =
  List.concat
    [ string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier ]

let source_type_to_query path (x : source_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Db_cluster_snapshot -> "db-cluster-snapshot"
    | Db_cluster -> "db-cluster"
    | Db_snapshot -> "db-snapshot"
    | Db_security_group -> "db-security-group"
    | Db_parameter_group -> "db-parameter-group"
    | Db_instance -> "db-instance"
    | Unknown_value v -> v)

let source_ids_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "SourceId" string__to_query path xs

let serverless_v2_scaling_configuration_to_query path (x : serverless_v2_scaling_configuration) =
  List.concat
    [
      (match x.max_capacity with
      | None -> []
      | Some v -> double_optional_to_query (List.append path [ "MaxCapacity" ]) v);
      (match x.min_capacity with
      | None -> []
      | Some v -> double_optional_to_query (List.append path [ "MinCapacity" ]) v);
    ]

let sensitive_string_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let restore_db_cluster_to_point_in_time_message_to_query path
    (x : restore_db_cluster_to_point_in_time_message) =
  List.concat
    [
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.serverless_v2_scaling_configuration with
      | None -> []
      | Some v ->
          serverless_v2_scaling_configuration_to_query
            (List.append path [ "ServerlessV2ScalingConfiguration" ])
            v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.db_cluster_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterParameterGroupName" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.db_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSubnetGroupName" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.use_latest_restorable_time with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "UseLatestRestorableTime" ]) v);
      (match x.restore_to_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "RestoreToTime" ]) v);
      string__to_query
        (List.append path [ "SourceDBClusterIdentifier" ])
        x.source_db_cluster_identifier;
      (match x.restore_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RestoreType" ]) v);
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]

let restore_db_cluster_from_snapshot_message_to_query path
    (x : restore_db_cluster_from_snapshot_message) =
  List.concat
    [
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.serverless_v2_scaling_configuration with
      | None -> []
      | Some v ->
          serverless_v2_scaling_configuration_to_query
            (List.append path [ "ServerlessV2ScalingConfiguration" ])
            v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.db_cluster_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterParameterGroupName" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.database_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DatabaseName" ]) v);
      (match x.db_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSubnetGroupName" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineVersion" ]) v);
      string__to_query (List.append path [ "Engine" ]) x.engine;
      string__to_query (List.append path [ "SnapshotIdentifier" ]) x.snapshot_identifier;
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
      (match x.availability_zones with
      | None -> []
      | Some v -> availability_zones_to_query (List.append path [ "AvailabilityZones" ]) v);
    ]

let apply_method_to_query path (x : apply_method) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Pending_reboot -> "pending-reboot"
    | Immediate -> "immediate"
    | Unknown_value v -> v)

let parameter_to_query path (x : parameter) =
  List.concat
    [
      (match x.apply_method with
      | None -> []
      | Some v -> apply_method_to_query (List.append path [ "ApplyMethod" ]) v);
      (match x.minimum_engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MinimumEngineVersion" ]) v);
      (match x.is_modifiable with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IsModifiable" ]) v);
      (match x.allowed_values with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AllowedValues" ]) v);
      (match x.data_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DataType" ]) v);
      (match x.apply_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ApplyType" ]) v);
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

let reset_db_parameter_group_message_to_query path (x : reset_db_parameter_group_message) =
  List.concat
    [
      (match x.parameters with
      | None -> []
      | Some v -> parameters_list_to_query (List.append path [ "Parameters" ]) v);
      (match x.reset_all_parameters with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ResetAllParameters" ]) v);
      string__to_query (List.append path [ "DBParameterGroupName" ]) x.db_parameter_group_name;
    ]

let reset_db_cluster_parameter_group_message_to_query path
    (x : reset_db_cluster_parameter_group_message) =
  List.concat
    [
      (match x.parameters with
      | None -> []
      | Some v -> parameters_list_to_query (List.append path [ "Parameters" ]) v);
      (match x.reset_all_parameters with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ResetAllParameters" ]) v);
      string__to_query
        (List.append path [ "DBClusterParameterGroupName" ])
        x.db_cluster_parameter_group_name;
    ]

let key_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let remove_tags_from_resource_message_to_query path (x : remove_tags_from_resource_message) =
  List.concat
    [
      key_list_to_query (List.append path [ "TagKeys" ]) x.tag_keys;
      string__to_query (List.append path [ "ResourceName" ]) x.resource_name;
    ]

let event_categories_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "EventCategory" string__to_query path xs

let remove_source_identifier_from_subscription_message_to_query path
    (x : remove_source_identifier_from_subscription_message) =
  List.concat
    [
      string__to_query (List.append path [ "SourceIdentifier" ]) x.source_identifier;
      string__to_query (List.append path [ "SubscriptionName" ]) x.subscription_name;
    ]

let remove_role_from_db_cluster_message_to_query path (x : remove_role_from_db_cluster_message) =
  List.concat
    [
      (match x.feature_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "FeatureName" ]) v);
      string__to_query (List.append path [ "RoleArn" ]) x.role_arn;
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]

let remove_from_global_cluster_message_to_query path (x : remove_from_global_cluster_message) =
  List.concat
    [
      string__to_query (List.append path [ "DbClusterIdentifier" ]) x.db_cluster_identifier;
      global_cluster_identifier_to_query
        (List.append path [ "GlobalClusterIdentifier" ])
        x.global_cluster_identifier;
    ]

let reboot_db_instance_message_to_query path (x : reboot_db_instance_message) =
  List.concat
    [
      (match x.force_failover with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ForceFailover" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let promote_read_replica_db_cluster_message_to_query path
    (x : promote_read_replica_db_cluster_message) =
  List.concat
    [ string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier ]

let modify_global_cluster_message_to_query path (x : modify_global_cluster_message) =
  List.concat
    [
      (match x.allow_major_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AllowMajorVersionUpgrade" ]) v);
      (match x.engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineVersion" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.new_global_cluster_identifier with
      | None -> []
      | Some v ->
          global_cluster_identifier_to_query (List.append path [ "NewGlobalClusterIdentifier" ]) v);
      global_cluster_identifier_to_query
        (List.append path [ "GlobalClusterIdentifier" ])
        x.global_cluster_identifier;
    ]

let modify_event_subscription_message_to_query path (x : modify_event_subscription_message) =
  List.concat
    [
      (match x.enabled with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Enabled" ]) v);
      (match x.event_categories with
      | None -> []
      | Some v -> event_categories_list_to_query (List.append path [ "EventCategories" ]) v);
      (match x.source_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceType" ]) v);
      (match x.sns_topic_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnsTopicArn" ]) v);
      string__to_query (List.append path [ "SubscriptionName" ]) x.subscription_name;
    ]

let modify_db_subnet_group_message_to_query path (x : modify_db_subnet_group_message) =
  List.concat
    [
      subnet_identifier_list_to_query (List.append path [ "SubnetIds" ]) x.subnet_ids;
      (match x.db_subnet_group_description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSubnetGroupDescription" ]) v);
      string__to_query (List.append path [ "DBSubnetGroupName" ]) x.db_subnet_group_name;
    ]

let modify_db_parameter_group_message_to_query path (x : modify_db_parameter_group_message) =
  List.concat
    [
      parameters_list_to_query (List.append path [ "Parameters" ]) x.parameters;
      string__to_query (List.append path [ "DBParameterGroupName" ]) x.db_parameter_group_name;
    ]

let db_security_group_name_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "DBSecurityGroupName" string__to_query path
    xs

let cloudwatch_logs_export_configuration_to_query path (x : cloudwatch_logs_export_configuration) =
  List.concat
    [
      (match x.disable_log_types with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "DisableLogTypes" ]) v);
      (match x.enable_log_types with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableLogTypes" ]) v);
    ]

let modify_db_instance_message_to_query path (x : modify_db_instance_message) =
  List.concat
    [
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.cloudwatch_logs_export_configuration with
      | None -> []
      | Some v ->
          cloudwatch_logs_export_configuration_to_query
            (List.append path [ "CloudwatchLogsExportConfiguration" ])
            v);
      (match x.performance_insights_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PerformanceInsightsKMSKeyId" ]) v);
      (match x.enable_performance_insights with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnablePerformanceInsights" ]) v);
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.promotion_tier with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "PromotionTier" ]) v);
      (match x.domain_iam_role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainIAMRoleName" ]) v);
      (match x.monitoring_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MonitoringRoleArn" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.db_port_number with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "DBPortNumber" ]) v);
      (match x.monitoring_interval with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MonitoringInterval" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Domain" ]) v);
      (match x.ca_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CACertificateIdentifier" ]) v);
      (match x.tde_credential_password with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "TdeCredentialPassword" ]) v);
      (match x.tde_credential_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TdeCredentialArn" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.new_db_instance_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NewDBInstanceIdentifier" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.iops with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Iops" ]) v);
      (match x.license_model with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LicenseModel" ]) v);
      (match x.auto_minor_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AutoMinorVersionUpgrade" ]) v);
      (match x.allow_major_version_upgrade with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AllowMajorVersionUpgrade" ]) v);
      (match x.engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineVersion" ]) v);
      (match x.multi_a_z with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiAZ" ]) v);
      (match x.preferred_maintenance_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredMaintenanceWindow" ]) v);
      (match x.preferred_backup_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredBackupWindow" ]) v);
      (match x.backup_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "BackupRetentionPeriod" ]) v);
      (match x.db_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBParameterGroupName" ]) v);
      (match x.master_user_password with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserPassword" ]) v);
      (match x.apply_immediately with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ApplyImmediately" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.db_security_groups with
      | None -> []
      | Some v -> db_security_group_name_list_to_query (List.append path [ "DBSecurityGroups" ]) v);
      (match x.db_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSubnetGroupName" ]) v);
      (match x.db_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceClass" ]) v);
      (match x.allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "AllocatedStorage" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let attribute_value_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "AttributeValue" string__to_query path xs

let modify_db_cluster_snapshot_attribute_message_to_query path
    (x : modify_db_cluster_snapshot_attribute_message) =
  List.concat
    [
      (match x.values_to_remove with
      | None -> []
      | Some v -> attribute_value_list_to_query (List.append path [ "ValuesToRemove" ]) v);
      (match x.values_to_add with
      | None -> []
      | Some v -> attribute_value_list_to_query (List.append path [ "ValuesToAdd" ]) v);
      string__to_query (List.append path [ "AttributeName" ]) x.attribute_name;
      string__to_query
        (List.append path [ "DBClusterSnapshotIdentifier" ])
        x.db_cluster_snapshot_identifier;
    ]

let modify_db_cluster_parameter_group_message_to_query path
    (x : modify_db_cluster_parameter_group_message) =
  List.concat
    [
      parameters_list_to_query (List.append path [ "Parameters" ]) x.parameters;
      string__to_query
        (List.append path [ "DBClusterParameterGroupName" ])
        x.db_cluster_parameter_group_name;
    ]

let modify_db_cluster_message_to_query path (x : modify_db_cluster_message) =
  List.concat
    [
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.serverless_v2_scaling_configuration with
      | None -> []
      | Some v ->
          serverless_v2_scaling_configuration_to_query
            (List.append path [ "ServerlessV2ScalingConfiguration" ])
            v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.db_instance_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceParameterGroupName" ]) v);
      (match x.allow_major_version_upgrade with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AllowMajorVersionUpgrade" ]) v);
      (match x.engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineVersion" ]) v);
      (match x.cloudwatch_logs_export_configuration with
      | None -> []
      | Some v ->
          cloudwatch_logs_export_configuration_to_query
            (List.append path [ "CloudwatchLogsExportConfiguration" ])
            v);
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.preferred_maintenance_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredMaintenanceWindow" ]) v);
      (match x.preferred_backup_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredBackupWindow" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.master_user_password with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserPassword" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.db_cluster_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterParameterGroupName" ]) v);
      (match x.backup_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "BackupRetentionPeriod" ]) v);
      (match x.apply_immediately with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ApplyImmediately" ]) v);
      (match x.new_db_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NewDBClusterIdentifier" ]) v);
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]

let modify_db_cluster_endpoint_message_to_query path (x : modify_db_cluster_endpoint_message) =
  List.concat
    [
      (match x.excluded_members with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "ExcludedMembers" ]) v);
      (match x.static_members with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "StaticMembers" ]) v);
      (match x.endpoint_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EndpointType" ]) v);
      string__to_query
        (List.append path [ "DBClusterEndpointIdentifier" ])
        x.db_cluster_endpoint_identifier;
    ]

let filter_value_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "Value" string__to_query path xs

let filter_to_query path (x : filter) =
  List.concat
    [
      filter_value_list_to_query (List.append path [ "Values" ]) x.values;
      string__to_query (List.append path [ "Name" ]) x.name;
    ]

let filter_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "Filter" filter_to_query path xs

let list_tags_for_resource_message_to_query path (x : list_tags_for_resource_message) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      string__to_query (List.append path [ "ResourceName" ]) x.resource_name;
    ]

let failover_global_cluster_message_to_query path (x : failover_global_cluster_message) =
  List.concat
    [
      (match x.switchover with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Switchover" ]) v);
      (match x.allow_data_loss with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AllowDataLoss" ]) v);
      string__to_query
        (List.append path [ "TargetDbClusterIdentifier" ])
        x.target_db_cluster_identifier;
      global_cluster_identifier_to_query
        (List.append path [ "GlobalClusterIdentifier" ])
        x.global_cluster_identifier;
    ]

let failover_db_cluster_message_to_query path (x : failover_db_cluster_message) =
  List.concat
    [
      (match x.target_db_instance_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TargetDBInstanceIdentifier" ]) v);
      (match x.db_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterIdentifier" ]) v);
    ]

let describe_valid_db_instance_modifications_message_to_query path
    (x : describe_valid_db_instance_modifications_message) =
  List.concat
    [ string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier ]

let describe_pending_maintenance_actions_message_to_query path
    (x : describe_pending_maintenance_actions_message) =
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
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.resource_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceIdentifier" ]) v);
    ]

let describe_orderable_db_instance_options_message_to_query path
    (x : describe_orderable_db_instance_options_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.vpc with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Vpc" ]) v);
      (match x.license_model with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LicenseModel" ]) v);
      (match x.db_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceClass" ]) v);
      (match x.engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineVersion" ]) v);
      string__to_query (List.append path [ "Engine" ]) x.engine;
    ]

let describe_global_clusters_message_to_query path (x : describe_global_clusters_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.global_cluster_identifier with
      | None -> []
      | Some v ->
          global_cluster_identifier_to_query (List.append path [ "GlobalClusterIdentifier" ]) v);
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
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.event_categories with
      | None -> []
      | Some v -> event_categories_list_to_query (List.append path [ "EventCategories" ]) v);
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

let describe_event_subscriptions_message_to_query path (x : describe_event_subscriptions_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.subscription_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SubscriptionName" ]) v);
    ]

let describe_event_categories_message_to_query path (x : describe_event_categories_message) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.source_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceType" ]) v);
    ]

let describe_engine_default_parameters_message_to_query path
    (x : describe_engine_default_parameters_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      string__to_query (List.append path [ "DBParameterGroupFamily" ]) x.db_parameter_group_family;
    ]

let describe_engine_default_cluster_parameters_message_to_query path
    (x : describe_engine_default_cluster_parameters_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      string__to_query (List.append path [ "DBParameterGroupFamily" ]) x.db_parameter_group_family;
    ]

let describe_db_subnet_groups_message_to_query path (x : describe_db_subnet_groups_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.db_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSubnetGroupName" ]) v);
    ]

let describe_db_parameters_message_to_query path (x : describe_db_parameters_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.source with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Source" ]) v);
      string__to_query (List.append path [ "DBParameterGroupName" ]) x.db_parameter_group_name;
    ]

let describe_db_parameter_groups_message_to_query path (x : describe_db_parameter_groups_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.db_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBParameterGroupName" ]) v);
    ]

let describe_db_instances_message_to_query path (x : describe_db_instances_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.db_instance_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceIdentifier" ]) v);
    ]

let describe_db_engine_versions_message_to_query path (x : describe_db_engine_versions_message) =
  List.concat
    [
      (match x.list_supported_timezones with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ListSupportedTimezones" ]) v);
      (match x.list_supported_character_sets with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ListSupportedCharacterSets" ]) v);
      (match x.default_only with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DefaultOnly" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.db_parameter_group_family with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBParameterGroupFamily" ]) v);
      (match x.engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineVersion" ]) v);
      (match x.engine with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Engine" ]) v);
    ]

let describe_db_clusters_message_to_query path (x : describe_db_clusters_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.db_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterIdentifier" ]) v);
    ]

let describe_db_cluster_snapshots_message_to_query path (x : describe_db_cluster_snapshots_message)
    =
  List.concat
    [
      (match x.include_public with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludePublic" ]) v);
      (match x.include_shared with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IncludeShared" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.snapshot_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotType" ]) v);
      (match x.db_cluster_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterSnapshotIdentifier" ]) v);
      (match x.db_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterIdentifier" ]) v);
    ]

let describe_db_cluster_snapshot_attributes_message_to_query path
    (x : describe_db_cluster_snapshot_attributes_message) =
  List.concat
    [
      string__to_query
        (List.append path [ "DBClusterSnapshotIdentifier" ])
        x.db_cluster_snapshot_identifier;
    ]

let describe_db_cluster_parameters_message_to_query path
    (x : describe_db_cluster_parameters_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.source with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Source" ]) v);
      string__to_query
        (List.append path [ "DBClusterParameterGroupName" ])
        x.db_cluster_parameter_group_name;
    ]

let describe_db_cluster_parameter_groups_message_to_query path
    (x : describe_db_cluster_parameter_groups_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.db_cluster_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterParameterGroupName" ]) v);
    ]

let describe_db_cluster_endpoints_message_to_query path (x : describe_db_cluster_endpoints_message)
    =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.db_cluster_endpoint_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterEndpointIdentifier" ]) v);
      (match x.db_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterIdentifier" ]) v);
    ]

let delete_global_cluster_message_to_query path (x : delete_global_cluster_message) =
  List.concat
    [
      global_cluster_identifier_to_query
        (List.append path [ "GlobalClusterIdentifier" ])
        x.global_cluster_identifier;
    ]

let delete_event_subscription_message_to_query path (x : delete_event_subscription_message) =
  List.concat [ string__to_query (List.append path [ "SubscriptionName" ]) x.subscription_name ]

let delete_db_subnet_group_message_to_query path (x : delete_db_subnet_group_message) =
  List.concat [ string__to_query (List.append path [ "DBSubnetGroupName" ]) x.db_subnet_group_name ]

let delete_db_parameter_group_message_to_query path (x : delete_db_parameter_group_message) =
  List.concat
    [ string__to_query (List.append path [ "DBParameterGroupName" ]) x.db_parameter_group_name ]

let delete_db_instance_message_to_query path (x : delete_db_instance_message) =
  List.concat
    [
      (match x.final_db_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "FinalDBSnapshotIdentifier" ]) v);
      (match x.skip_final_snapshot with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SkipFinalSnapshot" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let delete_db_cluster_snapshot_message_to_query path (x : delete_db_cluster_snapshot_message) =
  List.concat
    [
      string__to_query
        (List.append path [ "DBClusterSnapshotIdentifier" ])
        x.db_cluster_snapshot_identifier;
    ]

let delete_db_cluster_parameter_group_message_to_query path
    (x : delete_db_cluster_parameter_group_message) =
  List.concat
    [
      string__to_query
        (List.append path [ "DBClusterParameterGroupName" ])
        x.db_cluster_parameter_group_name;
    ]

let delete_db_cluster_message_to_query path (x : delete_db_cluster_message) =
  List.concat
    [
      (match x.final_db_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "FinalDBSnapshotIdentifier" ]) v);
      (match x.skip_final_snapshot with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SkipFinalSnapshot" ]) v);
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]

let delete_db_cluster_endpoint_message_to_query path (x : delete_db_cluster_endpoint_message) =
  List.concat
    [
      string__to_query
        (List.append path [ "DBClusterEndpointIdentifier" ])
        x.db_cluster_endpoint_identifier;
    ]

let create_global_cluster_message_to_query path (x : create_global_cluster_message) =
  List.concat
    [
      (match x.storage_encrypted with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "StorageEncrypted" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.database_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DatabaseName" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineVersion" ]) v);
      (match x.engine with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Engine" ]) v);
      (match x.source_db_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceDBClusterIdentifier" ]) v);
      global_cluster_identifier_to_query
        (List.append path [ "GlobalClusterIdentifier" ])
        x.global_cluster_identifier;
    ]

let create_event_subscription_message_to_query path (x : create_event_subscription_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.enabled with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Enabled" ]) v);
      (match x.source_ids with
      | None -> []
      | Some v -> source_ids_list_to_query (List.append path [ "SourceIds" ]) v);
      (match x.event_categories with
      | None -> []
      | Some v -> event_categories_list_to_query (List.append path [ "EventCategories" ]) v);
      (match x.source_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceType" ]) v);
      string__to_query (List.append path [ "SnsTopicArn" ]) x.sns_topic_arn;
      string__to_query (List.append path [ "SubscriptionName" ]) x.subscription_name;
    ]

let create_db_subnet_group_message_to_query path (x : create_db_subnet_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      subnet_identifier_list_to_query (List.append path [ "SubnetIds" ]) x.subnet_ids;
      string__to_query
        (List.append path [ "DBSubnetGroupDescription" ])
        x.db_subnet_group_description;
      string__to_query (List.append path [ "DBSubnetGroupName" ]) x.db_subnet_group_name;
    ]

let create_db_parameter_group_message_to_query path (x : create_db_parameter_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query (List.append path [ "Description" ]) x.description;
      string__to_query (List.append path [ "DBParameterGroupFamily" ]) x.db_parameter_group_family;
      string__to_query (List.append path [ "DBParameterGroupName" ]) x.db_parameter_group_name;
    ]

let create_db_instance_message_to_query path (x : create_db_instance_message) =
  List.concat
    [
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.performance_insights_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PerformanceInsightsKMSKeyId" ]) v);
      (match x.enable_performance_insights with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnablePerformanceInsights" ]) v);
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.timezone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Timezone" ]) v);
      (match x.promotion_tier with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "PromotionTier" ]) v);
      (match x.domain_iam_role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainIAMRoleName" ]) v);
      (match x.monitoring_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MonitoringRoleArn" ]) v);
      (match x.monitoring_interval with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MonitoringInterval" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Domain" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.storage_encrypted with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "StorageEncrypted" ]) v);
      (match x.tde_credential_password with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "TdeCredentialPassword" ]) v);
      (match x.tde_credential_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TdeCredentialArn" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.character_set_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CharacterSetName" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.iops with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Iops" ]) v);
      (match x.license_model with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LicenseModel" ]) v);
      (match x.auto_minor_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AutoMinorVersionUpgrade" ]) v);
      (match x.engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineVersion" ]) v);
      (match x.multi_a_z with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiAZ" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.preferred_backup_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredBackupWindow" ]) v);
      (match x.backup_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "BackupRetentionPeriod" ]) v);
      (match x.db_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBParameterGroupName" ]) v);
      (match x.preferred_maintenance_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredMaintenanceWindow" ]) v);
      (match x.db_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSubnetGroupName" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.db_security_groups with
      | None -> []
      | Some v -> db_security_group_name_list_to_query (List.append path [ "DBSecurityGroups" ]) v);
      (match x.master_user_password with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserPassword" ]) v);
      (match x.master_username with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUsername" ]) v);
      string__to_query (List.append path [ "Engine" ]) x.engine;
      string__to_query (List.append path [ "DBInstanceClass" ]) x.db_instance_class;
      (match x.allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "AllocatedStorage" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
      (match x.db_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBName" ]) v);
    ]

let create_db_cluster_snapshot_message_to_query path (x : create_db_cluster_snapshot_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
      string__to_query
        (List.append path [ "DBClusterSnapshotIdentifier" ])
        x.db_cluster_snapshot_identifier;
    ]

let create_db_cluster_parameter_group_message_to_query path
    (x : create_db_cluster_parameter_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query (List.append path [ "Description" ]) x.description;
      string__to_query (List.append path [ "DBParameterGroupFamily" ]) x.db_parameter_group_family;
      string__to_query
        (List.append path [ "DBClusterParameterGroupName" ])
        x.db_cluster_parameter_group_name;
    ]

let create_db_cluster_message_to_query path (x : create_db_cluster_message) =
  List.concat
    [
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.global_cluster_identifier with
      | None -> []
      | Some v ->
          global_cluster_identifier_to_query (List.append path [ "GlobalClusterIdentifier" ]) v);
      (match x.serverless_v2_scaling_configuration with
      | None -> []
      | Some v ->
          serverless_v2_scaling_configuration_to_query
            (List.append path [ "ServerlessV2ScalingConfiguration" ])
            v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.pre_signed_url with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreSignedUrl" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.storage_encrypted with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "StorageEncrypted" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.replication_source_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReplicationSourceIdentifier" ]) v);
      (match x.preferred_maintenance_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredMaintenanceWindow" ]) v);
      (match x.preferred_backup_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredBackupWindow" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.master_user_password with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserPassword" ]) v);
      (match x.master_username with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUsername" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineVersion" ]) v);
      string__to_query (List.append path [ "Engine" ]) x.engine;
      (match x.db_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSubnetGroupName" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.db_cluster_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterParameterGroupName" ]) v);
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
      (match x.database_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DatabaseName" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.character_set_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CharacterSetName" ]) v);
      (match x.backup_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "BackupRetentionPeriod" ]) v);
      (match x.availability_zones with
      | None -> []
      | Some v -> availability_zones_to_query (List.append path [ "AvailabilityZones" ]) v);
    ]

let create_db_cluster_endpoint_message_to_query path (x : create_db_cluster_endpoint_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.excluded_members with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "ExcludedMembers" ]) v);
      (match x.static_members with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "StaticMembers" ]) v);
      string__to_query (List.append path [ "EndpointType" ]) x.endpoint_type;
      string__to_query
        (List.append path [ "DBClusterEndpointIdentifier" ])
        x.db_cluster_endpoint_identifier;
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]

let copy_db_parameter_group_message_to_query path (x : copy_db_parameter_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query
        (List.append path [ "TargetDBParameterGroupDescription" ])
        x.target_db_parameter_group_description;
      string__to_query
        (List.append path [ "TargetDBParameterGroupIdentifier" ])
        x.target_db_parameter_group_identifier;
      string__to_query
        (List.append path [ "SourceDBParameterGroupIdentifier" ])
        x.source_db_parameter_group_identifier;
    ]

let copy_db_cluster_snapshot_message_to_query path (x : copy_db_cluster_snapshot_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.copy_tags with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTags" ]) v);
      (match x.pre_signed_url with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreSignedUrl" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      string__to_query
        (List.append path [ "TargetDBClusterSnapshotIdentifier" ])
        x.target_db_cluster_snapshot_identifier;
      string__to_query
        (List.append path [ "SourceDBClusterSnapshotIdentifier" ])
        x.source_db_cluster_snapshot_identifier;
    ]

let copy_db_cluster_parameter_group_message_to_query path
    (x : copy_db_cluster_parameter_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query
        (List.append path [ "TargetDBClusterParameterGroupDescription" ])
        x.target_db_cluster_parameter_group_description;
      string__to_query
        (List.append path [ "TargetDBClusterParameterGroupIdentifier" ])
        x.target_db_cluster_parameter_group_identifier;
      string__to_query
        (List.append path [ "SourceDBClusterParameterGroupIdentifier" ])
        x.source_db_cluster_parameter_group_identifier;
    ]

let apply_pending_maintenance_action_message_to_query path
    (x : apply_pending_maintenance_action_message) =
  List.concat
    [
      string__to_query (List.append path [ "OptInType" ]) x.opt_in_type;
      string__to_query (List.append path [ "ApplyAction" ]) x.apply_action;
      string__to_query (List.append path [ "ResourceIdentifier" ]) x.resource_identifier;
    ]

let add_tags_to_resource_message_to_query path (x : add_tags_to_resource_message) =
  List.concat
    [
      tag_list_to_query (List.append path [ "Tags" ]) x.tags;
      string__to_query (List.append path [ "ResourceName" ]) x.resource_name;
    ]

let add_source_identifier_to_subscription_message_to_query path
    (x : add_source_identifier_to_subscription_message) =
  List.concat
    [
      string__to_query (List.append path [ "SourceIdentifier" ]) x.source_identifier;
      string__to_query (List.append path [ "SubscriptionName" ]) x.subscription_name;
    ]

let add_role_to_db_cluster_message_to_query path (x : add_role_to_db_cluster_message) =
  List.concat
    [
      (match x.feature_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "FeatureName" ]) v);
      string__to_query (List.append path [ "RoleArn" ]) x.role_arn;
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]
