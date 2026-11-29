open Types

let string__to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let vpc_security_group_id_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "VpcSecurityGroupId" string__to_query path xs

let integer_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let integer_optional_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let boolean__to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v

let engine_mode_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let boolean_optional_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.bool_field path v
let description_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let auth_user_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let auth_scheme_to_query path (x : auth_scheme) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with SECRETS -> "SECRETS" | Unknown_value v -> v)

let arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let iam_auth_mode_to_query path (x : iam_auth_mode) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | ENABLED -> "ENABLED"
    | REQUIRED -> "REQUIRED"
    | DISABLED -> "DISABLED"
    | Unknown_value v -> v)

let client_password_auth_type_to_query path (x : client_password_auth_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | SQL_SERVER_AUTHENTICATION -> "SQL_SERVER_AUTHENTICATION"
    | POSTGRES_MD5 -> "POSTGRES_MD5"
    | POSTGRES_SCRAM_SHA_256 -> "POSTGRES_SCRAM_SHA_256"
    | MYSQL_CACHING_SHA2_PASSWORD -> "MYSQL_CACHING_SHA2_PASSWORD"
    | MYSQL_NATIVE_PASSWORD -> "MYSQL_NATIVE_PASSWORD"
    | Unknown_value v -> v)

let user_auth_config_to_query path (x : user_auth_config) =
  List.concat
    [
      (match x.client_password_auth_type with
      | None -> []
      | Some v ->
          client_password_auth_type_to_query (List.append path [ "ClientPasswordAuthType" ]) v);
      (match x.iam_auth with
      | None -> []
      | Some v -> iam_auth_mode_to_query (List.append path [ "IAMAuth" ]) v);
      (match x.secret_arn with
      | None -> []
      | Some v -> arn_to_query (List.append path [ "SecretArn" ]) v);
      (match x.auth_scheme with
      | None -> []
      | Some v -> auth_scheme_to_query (List.append path [ "AuthScheme" ]) v);
      (match x.user_name with
      | None -> []
      | Some v -> auth_user_name_to_query (List.append path [ "UserName" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
    ]

let user_auth_config_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" user_auth_config_to_query path xs

let t_stamp_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.timestamp_iso_field path v
let sensitive_string_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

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

let target_storage_type_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let string_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let operator_sensitive_string_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let target_engine_version_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let target_db_parameter_group_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let target_db_instance_class_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let target_db_cluster_parameter_group_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let target_connection_network_type_to_query path (x : target_connection_network_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with IPV6 -> "IPV6" | IPV4 -> "IPV4" | Unknown_value v -> v)

let tag_specification_to_query path (x : tag_specification) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.resource_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceType" ]) v);
    ]

let tag_specification_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "item" tag_specification_to_query path xs

let switchover_timeout_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v

let log_type_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let processor_feature_to_query path (x : processor_feature) =
  List.concat
    [
      (match x.value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Value" ]) v);
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
    ]

let processor_feature_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "ProcessorFeature" processor_feature_to_query
    path xs

let automation_mode_to_query path (x : automation_mode) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with ALL_PAUSED -> "all-paused" | FULL -> "full" | Unknown_value v -> v)

let additional_storage_volume_to_query path (x : additional_storage_volume) =
  List.concat
    [
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.storage_throughput with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "StorageThroughput" ]) v);
      (match x.max_allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxAllocatedStorage" ]) v);
      (match x.iop_s with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "IOPS" ]) v);
      (match x.allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "AllocatedStorage" ]) v);
      string__to_query (List.append path [ "VolumeName" ]) x.volume_name;
    ]

let additional_storage_volumes_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" additional_storage_volume_to_query
    path xs

let replica_mode_to_query path (x : replica_mode) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | MOUNTED -> "mounted"
    | OPEN_READ_ONLY -> "open-read-only"
    | Unknown_value v -> v)

let database_insights_mode_to_query path (x : database_insights_mode) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with ADVANCED -> "advanced" | STANDARD -> "standard" | Unknown_value v -> v)

let activity_stream_mode_to_query path (x : activity_stream_mode) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with Async -> "async" | Sync -> "sync" | Unknown_value v -> v)

let switchover_read_replica_message_to_query path (x : switchover_read_replica_message) =
  List.concat
    [ string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier ]

let global_cluster_identifier_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let db_cluster_identifier_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let switchover_global_cluster_message_to_query path (x : switchover_global_cluster_message) =
  List.concat
    [
      db_cluster_identifier_to_query
        (List.append path [ "TargetDbClusterIdentifier" ])
        x.target_db_cluster_identifier;
      global_cluster_identifier_to_query
        (List.append path [ "GlobalClusterIdentifier" ])
        x.global_cluster_identifier;
    ]

let database_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let blue_green_deployment_identifier_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let blue_green_deployment_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let switchover_blue_green_deployment_request_to_query path
    (x : switchover_blue_green_deployment_request) =
  List.concat
    [
      (match x.switchover_timeout with
      | None -> []
      | Some v -> switchover_timeout_to_query (List.append path [ "SwitchoverTimeout" ]) v);
      blue_green_deployment_identifier_to_query
        (List.append path [ "BlueGreenDeploymentIdentifier" ])
        x.blue_green_deployment_identifier;
    ]

let subnet_identifier_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "SubnetIdentifier" string__to_query path xs

let string255_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let stop_db_instance_message_to_query path (x : stop_db_instance_message) =
  List.concat
    [
      (match x.db_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSnapshotIdentifier" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let stop_db_instance_automated_backups_replication_message_to_query path
    (x : stop_db_instance_automated_backups_replication_message) =
  List.concat
    [ string__to_query (List.append path [ "SourceDBInstanceArn" ]) x.source_db_instance_arn ]

let availability_zones_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "AvailabilityZone" string__to_query path xs

let long_optional_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.long_field path v

let rds_custom_cluster_configuration_to_query path (x : rds_custom_cluster_configuration) =
  List.concat
    [
      (match x.replica_mode with
      | None -> []
      | Some v -> replica_mode_to_query (List.append path [ "ReplicaMode" ]) v);
      (match x.transit_gateway_multicast_domain_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TransitGatewayMulticastDomainId" ]) v);
      (match x.interconnect_subnet_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "InterconnectSubnetId" ]) v);
    ]

let double_optional_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.float_field path v

let cluster_scalability_type_to_query path (x : cluster_scalability_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with LIMITLESS -> "limitless" | STANDARD -> "standard" | Unknown_value v -> v)

let stop_db_cluster_message_to_query path (x : stop_db_cluster_message) =
  List.concat
    [ string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier ]

let stop_activity_stream_request_to_query path (x : stop_activity_stream_request) =
  List.concat
    [
      (match x.apply_immediately with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ApplyImmediately" ]) v);
      string__to_query (List.append path [ "ResourceArn" ]) x.resource_arn;
    ]

let start_export_task_message_to_query path (x : start_export_task_message) =
  List.concat
    [
      (match x.export_only with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "ExportOnly" ]) v);
      (match x.s3_prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "S3Prefix" ]) v);
      string__to_query (List.append path [ "KmsKeyId" ]) x.kms_key_id;
      string__to_query (List.append path [ "IamRoleArn" ]) x.iam_role_arn;
      string__to_query (List.append path [ "S3BucketName" ]) x.s3_bucket_name;
      string__to_query (List.append path [ "SourceArn" ]) x.source_arn;
      string__to_query (List.append path [ "ExportTaskIdentifier" ]) x.export_task_identifier;
    ]

let export_source_type_to_query path (x : export_source_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with CLUSTER -> "CLUSTER" | SNAPSHOT -> "SNAPSHOT" | Unknown_value v -> v)

let start_db_instance_message_to_query path (x : start_db_instance_message) =
  List.concat
    [ string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier ]

let start_db_instance_automated_backups_replication_message_to_query path
    (x : start_db_instance_automated_backups_replication_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.pre_signed_url with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "PreSignedUrl" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.backup_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "BackupRetentionPeriod" ]) v);
      string__to_query (List.append path [ "SourceDBInstanceArn" ]) x.source_db_instance_arn;
    ]

let start_db_cluster_message_to_query path (x : start_db_cluster_message) =
  List.concat
    [ string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier ]

let start_activity_stream_request_to_query path (x : start_activity_stream_request) =
  List.concat
    [
      (match x.engine_native_audit_fields_included with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EngineNativeAuditFieldsIncluded" ]) v);
      (match x.apply_immediately with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ApplyImmediately" ]) v);
      string__to_query (List.append path [ "KmsKeyId" ]) x.kms_key_id;
      activity_stream_mode_to_query (List.append path [ "Mode" ]) x.mode;
      string__to_query (List.append path [ "ResourceArn" ]) x.resource_arn;
    ]

let source_type_to_query path (x : source_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Zero_etl -> "zero-etl"
    | Db_shard_group -> "db-shard-group"
    | Blue_green_deployment -> "blue-green-deployment"
    | Db_proxy -> "db-proxy"
    | Custom_engine_version -> "custom-engine-version"
    | Db_cluster_snapshot -> "db-cluster-snapshot"
    | Db_cluster -> "db-cluster"
    | Db_snapshot -> "db-snapshot"
    | Db_security_group -> "db-security-group"
    | Db_parameter_group -> "db-parameter-group"
    | Db_instance -> "db-instance"
    | Unknown_value v -> v)

let source_ids_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "SourceId" string__to_query path xs

let source_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let serverless_v2_scaling_configuration_to_query path (x : serverless_v2_scaling_configuration) =
  List.concat
    [
      (match x.seconds_until_auto_pause with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "SecondsUntilAutoPause" ]) v);
      (match x.max_capacity with
      | None -> []
      | Some v -> double_optional_to_query (List.append path [ "MaxCapacity" ]) v);
      (match x.min_capacity with
      | None -> []
      | Some v -> double_optional_to_query (List.append path [ "MinCapacity" ]) v);
    ]

let scaling_configuration_to_query path (x : scaling_configuration) =
  List.concat
    [
      (match x.seconds_before_timeout with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "SecondsBeforeTimeout" ]) v);
      (match x.timeout_action with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TimeoutAction" ]) v);
      (match x.seconds_until_auto_pause with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "SecondsUntilAutoPause" ]) v);
      (match x.auto_pause with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AutoPause" ]) v);
      (match x.max_capacity with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxCapacity" ]) v);
      (match x.min_capacity with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MinCapacity" ]) v);
    ]

let revoke_db_security_group_ingress_message_to_query path
    (x : revoke_db_security_group_ingress_message) =
  List.concat
    [
      (match x.ec2_security_group_owner_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EC2SecurityGroupOwnerId" ]) v);
      (match x.ec2_security_group_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EC2SecurityGroupId" ]) v);
      (match x.ec2_security_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EC2SecurityGroupName" ]) v);
      (match x.cidri_p with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CIDRIP" ]) v);
      string__to_query (List.append path [ "DBSecurityGroupName" ]) x.db_security_group_name;
    ]

let restore_db_instance_to_point_in_time_message_to_query path
    (x : restore_db_instance_to_point_in_time_message) =
  List.concat
    [
      (match x.master_user_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserSecretKmsKeyId" ]) v);
      (match x.manage_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterUserPassword" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.additional_storage_volumes with
      | None -> []
      | Some v ->
          additional_storage_volumes_list_to_query
            (List.append path [ "AdditionalStorageVolumes" ])
            v);
      (match x.engine_lifecycle_support with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineLifecycleSupport" ]) v);
      (match x.ca_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CACertificateIdentifier" ]) v);
      (match x.dedicated_log_volume with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DedicatedLogVolume" ]) v);
      (match x.preferred_backup_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredBackupWindow" ]) v);
      (match x.backup_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "BackupRetentionPeriod" ]) v);
      (match x.allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "AllocatedStorage" ]) v);
      (match x.custom_iam_instance_profile with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CustomIamInstanceProfile" ]) v);
      (match x.backup_target with
      | None -> []
      | Some v -> string__to_query (List.append path [ "BackupTarget" ]) v);
      (match x.source_db_instance_automated_backups_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceDBInstanceAutomatedBackupsArn" ]) v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.enable_customer_owned_ip with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableCustomerOwnedIp" ]) v);
      (match x.max_allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxAllocatedStorage" ]) v);
      (match x.source_dbi_resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceDbiResourceId" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.db_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBParameterGroupName" ]) v);
      (match x.use_default_processor_features with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "UseDefaultProcessorFeatures" ]) v);
      (match x.processor_features with
      | None -> []
      | Some v -> processor_feature_list_to_query (List.append path [ "ProcessorFeatures" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.domain_dns_ips with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "DomainDnsIps" ]) v);
      (match x.domain_auth_secret_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainAuthSecretArn" ]) v);
      (match x.domain_ou with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainOu" ]) v);
      (match x.domain_fqdn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainFqdn" ]) v);
      (match x.domain_iam_role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainIAMRoleName" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Domain" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.tde_credential_password with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "TdeCredentialPassword" ]) v);
      (match x.tde_credential_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TdeCredentialArn" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.storage_throughput with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "StorageThroughput" ]) v);
      (match x.iops with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Iops" ]) v);
      (match x.engine with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Engine" ]) v);
      (match x.db_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBName" ]) v);
      (match x.license_model with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LicenseModel" ]) v);
      (match x.auto_minor_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AutoMinorVersionUpgrade" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.multi_a_z with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiAZ" ]) v);
      (match x.db_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSubnetGroupName" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.db_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceClass" ]) v);
      (match x.use_latest_restorable_time with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "UseLatestRestorableTime" ]) v);
      (match x.restore_time with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "RestoreTime" ]) v);
      string__to_query
        (List.append path [ "TargetDBInstanceIdentifier" ])
        x.target_db_instance_identifier;
      (match x.source_db_instance_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceDBInstanceIdentifier" ]) v);
    ]

let db_security_group_name_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "DBSecurityGroupName" string__to_query path
    xs

let restore_db_instance_from_s3_message_to_query path (x : restore_db_instance_from_s3_message) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.additional_storage_volumes with
      | None -> []
      | Some v ->
          additional_storage_volumes_list_to_query
            (List.append path [ "AdditionalStorageVolumes" ])
            v);
      (match x.engine_lifecycle_support with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineLifecycleSupport" ]) v);
      (match x.ca_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CACertificateIdentifier" ]) v);
      (match x.dedicated_log_volume with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DedicatedLogVolume" ]) v);
      (match x.master_user_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserSecretKmsKeyId" ]) v);
      (match x.manage_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterUserPassword" ]) v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.max_allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxAllocatedStorage" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.use_default_processor_features with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "UseDefaultProcessorFeatures" ]) v);
      (match x.processor_features with
      | None -> []
      | Some v -> processor_feature_list_to_query (List.append path [ "ProcessorFeatures" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.performance_insights_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "PerformanceInsightsRetentionPeriod" ]) v);
      (match x.performance_insights_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PerformanceInsightsKMSKeyId" ]) v);
      (match x.enable_performance_insights with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnablePerformanceInsights" ]) v);
      (match x.database_insights_mode with
      | None -> []
      | Some v -> database_insights_mode_to_query (List.append path [ "DatabaseInsightsMode" ]) v);
      string__to_query (List.append path [ "S3IngestionRoleArn" ]) x.s3_ingestion_role_arn;
      (match x.s3_prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "S3Prefix" ]) v);
      string__to_query (List.append path [ "S3BucketName" ]) x.s3_bucket_name;
      string__to_query (List.append path [ "SourceEngineVersion" ]) x.source_engine_version;
      string__to_query (List.append path [ "SourceEngine" ]) x.source_engine;
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.monitoring_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MonitoringRoleArn" ]) v);
      (match x.monitoring_interval with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MonitoringInterval" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.storage_encrypted with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "StorageEncrypted" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.storage_throughput with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "StorageThroughput" ]) v);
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
      | Some v -> sensitive_string_to_query (List.append path [ "MasterUserPassword" ]) v);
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

let restore_db_instance_from_db_snapshot_message_to_query path
    (x : restore_db_instance_from_db_snapshot_message) =
  List.concat
    [
      (match x.master_user_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserSecretKmsKeyId" ]) v);
      (match x.manage_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterUserPassword" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.additional_storage_volumes with
      | None -> []
      | Some v ->
          additional_storage_volumes_list_to_query
            (List.append path [ "AdditionalStorageVolumes" ])
            v);
      (match x.engine_lifecycle_support with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineLifecycleSupport" ]) v);
      (match x.ca_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CACertificateIdentifier" ]) v);
      (match x.dedicated_log_volume with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DedicatedLogVolume" ]) v);
      (match x.preferred_backup_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredBackupWindow" ]) v);
      (match x.backup_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "BackupRetentionPeriod" ]) v);
      (match x.db_cluster_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterSnapshotIdentifier" ]) v);
      (match x.allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "AllocatedStorage" ]) v);
      (match x.custom_iam_instance_profile with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CustomIamInstanceProfile" ]) v);
      (match x.backup_target with
      | None -> []
      | Some v -> string__to_query (List.append path [ "BackupTarget" ]) v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.enable_customer_owned_ip with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableCustomerOwnedIp" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.db_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBParameterGroupName" ]) v);
      (match x.use_default_processor_features with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "UseDefaultProcessorFeatures" ]) v);
      (match x.processor_features with
      | None -> []
      | Some v -> processor_feature_list_to_query (List.append path [ "ProcessorFeatures" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.domain_iam_role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainIAMRoleName" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.domain_dns_ips with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "DomainDnsIps" ]) v);
      (match x.domain_auth_secret_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainAuthSecretArn" ]) v);
      (match x.domain_ou with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainOu" ]) v);
      (match x.domain_fqdn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainFqdn" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Domain" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.tde_credential_password with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "TdeCredentialPassword" ]) v);
      (match x.tde_credential_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TdeCredentialArn" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.storage_throughput with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "StorageThroughput" ]) v);
      (match x.iops with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Iops" ]) v);
      (match x.engine with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Engine" ]) v);
      (match x.db_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBName" ]) v);
      (match x.license_model with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LicenseModel" ]) v);
      (match x.auto_minor_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AutoMinorVersionUpgrade" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.multi_a_z with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiAZ" ]) v);
      (match x.db_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSubnetGroupName" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.db_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceClass" ]) v);
      (match x.db_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSnapshotIdentifier" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let restore_db_cluster_to_point_in_time_message_to_query path
    (x : restore_db_cluster_to_point_in_time_message) =
  List.concat
    [
      (match x.enable_internet_access_gateway with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableInternetAccessGateway" ]) v);
      (match x.enable_vpc_networking with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableVPCNetworking" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.engine_lifecycle_support with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineLifecycleSupport" ]) v);
      (match x.preferred_backup_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredBackupWindow" ]) v);
      (match x.backup_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "BackupRetentionPeriod" ]) v);
      (match x.performance_insights_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "PerformanceInsightsRetentionPeriod" ]) v);
      (match x.performance_insights_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PerformanceInsightsKMSKeyId" ]) v);
      (match x.enable_performance_insights with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnablePerformanceInsights" ]) v);
      (match x.monitoring_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MonitoringRoleArn" ]) v);
      (match x.monitoring_interval with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MonitoringInterval" ]) v);
      (match x.rds_custom_cluster_configuration with
      | None -> []
      | Some v ->
          rds_custom_cluster_configuration_to_query
            (List.append path [ "RdsCustomClusterConfiguration" ])
            v);
      (match x.engine_mode with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineMode" ]) v);
      (match x.scaling_configuration with
      | None -> []
      | Some v -> scaling_configuration_to_query (List.append path [ "ScalingConfiguration" ]) v);
      (match x.serverless_v2_scaling_configuration with
      | None -> []
      | Some v ->
          serverless_v2_scaling_configuration_to_query
            (List.append path [ "ServerlessV2ScalingConfiguration" ])
            v);
      (match x.source_db_cluster_resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceDbClusterResourceId" ]) v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.iops with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Iops" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.db_cluster_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterInstanceClass" ]) v);
      (match x.domain_iam_role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainIAMRoleName" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Domain" ]) v);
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
      (match x.backtrack_window with
      | None -> []
      | Some v -> long_optional_to_query (List.append path [ "BacktrackWindow" ]) v);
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
      (match x.source_db_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceDBClusterIdentifier" ]) v);
      (match x.restore_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RestoreType" ]) v);
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]

let restore_db_cluster_from_snapshot_message_to_query path
    (x : restore_db_cluster_from_snapshot_message) =
  List.concat
    [
      (match x.enable_internet_access_gateway with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableInternetAccessGateway" ]) v);
      (match x.enable_vpc_networking with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableVPCNetworking" ]) v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.engine_lifecycle_support with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineLifecycleSupport" ]) v);
      (match x.preferred_backup_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredBackupWindow" ]) v);
      (match x.backup_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "BackupRetentionPeriod" ]) v);
      (match x.performance_insights_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "PerformanceInsightsRetentionPeriod" ]) v);
      (match x.performance_insights_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PerformanceInsightsKMSKeyId" ]) v);
      (match x.enable_performance_insights with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnablePerformanceInsights" ]) v);
      (match x.monitoring_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MonitoringRoleArn" ]) v);
      (match x.monitoring_interval with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MonitoringInterval" ]) v);
      (match x.rds_custom_cluster_configuration with
      | None -> []
      | Some v ->
          rds_custom_cluster_configuration_to_query
            (List.append path [ "RdsCustomClusterConfiguration" ])
            v);
      (match x.serverless_v2_scaling_configuration with
      | None -> []
      | Some v ->
          serverless_v2_scaling_configuration_to_query
            (List.append path [ "ServerlessV2ScalingConfiguration" ])
            v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.iops with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Iops" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.db_cluster_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterInstanceClass" ]) v);
      (match x.domain_iam_role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainIAMRoleName" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Domain" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.db_cluster_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterParameterGroupName" ]) v);
      (match x.scaling_configuration with
      | None -> []
      | Some v -> scaling_configuration_to_query (List.append path [ "ScalingConfiguration" ]) v);
      (match x.engine_mode with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineMode" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.backtrack_window with
      | None -> []
      | Some v -> long_optional_to_query (List.append path [ "BacktrackWindow" ]) v);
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

let restore_db_cluster_from_s3_message_to_query path (x : restore_db_cluster_from_s3_message) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.engine_lifecycle_support with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineLifecycleSupport" ]) v);
      (match x.master_user_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserSecretKmsKeyId" ]) v);
      (match x.manage_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterUserPassword" ]) v);
      (match x.serverless_v2_scaling_configuration with
      | None -> []
      | Some v ->
          serverless_v2_scaling_configuration_to_query
            (List.append path [ "ServerlessV2ScalingConfiguration" ])
            v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.domain_iam_role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainIAMRoleName" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Domain" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.backtrack_window with
      | None -> []
      | Some v -> long_optional_to_query (List.append path [ "BacktrackWindow" ]) v);
      string__to_query (List.append path [ "S3IngestionRoleArn" ]) x.s3_ingestion_role_arn;
      (match x.s3_prefix with
      | None -> []
      | Some v -> string__to_query (List.append path [ "S3Prefix" ]) v);
      string__to_query (List.append path [ "S3BucketName" ]) x.s3_bucket_name;
      string__to_query (List.append path [ "SourceEngineVersion" ]) x.source_engine_version;
      string__to_query (List.append path [ "SourceEngine" ]) x.source_engine;
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.storage_encrypted with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "StorageEncrypted" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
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
      | Some v -> sensitive_string_to_query (List.append path [ "MasterUserPassword" ]) v);
      string__to_query (List.append path [ "MasterUsername" ]) x.master_username;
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

let potentially_sensitive_parameter_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let apply_method_to_query path (x : apply_method) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Pending_reboot -> "pending-reboot"
    | Immediate -> "immediate"
    | Unknown_value v -> v)

let parameter_to_query path (x : parameter) =
  List.concat
    [
      (match x.supported_engine_modes with
      | None -> []
      | Some v -> engine_mode_list_to_query (List.append path [ "SupportedEngineModes" ]) v);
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
      | Some v ->
          potentially_sensitive_parameter_value_to_query (List.append path [ "ParameterValue" ]) v);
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

let remove_role_from_db_instance_message_to_query path (x : remove_role_from_db_instance_message) =
  List.concat
    [
      string__to_query (List.append path [ "FeatureName" ]) x.feature_name;
      string__to_query (List.append path [ "RoleArn" ]) x.role_arn;
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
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

let db_proxy_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let db_proxy_target_group_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let register_db_proxy_targets_request_to_query path (x : register_db_proxy_targets_request) =
  List.concat
    [
      (match x.db_cluster_identifiers with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "DBClusterIdentifiers" ]) v);
      (match x.db_instance_identifiers with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "DBInstanceIdentifiers" ]) v);
      (match x.target_group_name with
      | None -> []
      | Some v -> db_proxy_target_group_name_to_query (List.append path [ "TargetGroupName" ]) v);
      db_proxy_name_to_query (List.append path [ "DBProxyName" ]) x.db_proxy_name;
    ]

let recommended_action_update_to_query path (x : recommended_action_update) =
  List.concat
    [
      string__to_query (List.append path [ "Status" ]) x.status;
      string__to_query (List.append path [ "ActionId" ]) x.action_id;
    ]

let recommended_action_update_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" recommended_action_update_to_query
    path xs

let db_shard_group_identifier_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let reboot_db_shard_group_message_to_query path (x : reboot_db_shard_group_message) =
  List.concat
    [
      db_shard_group_identifier_to_query
        (List.append path [ "DBShardGroupIdentifier" ])
        x.db_shard_group_identifier;
    ]

let reboot_db_instance_message_to_query path (x : reboot_db_instance_message) =
  List.concat
    [
      (match x.force_failover with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ForceFailover" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let reboot_db_cluster_message_to_query path (x : reboot_db_cluster_message) =
  List.concat
    [ string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier ]

let purchase_reserved_db_instances_offering_message_to_query path
    (x : purchase_reserved_db_instances_offering_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.db_instance_count with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "DBInstanceCount" ]) v);
      (match x.reserved_db_instance_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReservedDBInstanceId" ]) v);
      string__to_query
        (List.append path [ "ReservedDBInstancesOfferingId" ])
        x.reserved_db_instances_offering_id;
    ]

let promote_read_replica_message_to_query path (x : promote_read_replica_message) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.preferred_backup_window with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PreferredBackupWindow" ]) v);
      (match x.backup_retention_period with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "BackupRetentionPeriod" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let promote_read_replica_db_cluster_message_to_query path
    (x : promote_read_replica_db_cluster_message) =
  List.concat
    [ string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier ]

let potentially_sensitive_option_setting_value_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let option_setting_to_query path (x : option_setting) =
  List.concat
    [
      (match x.is_collection with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "IsCollection" ]) v);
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
      (match x.description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Description" ]) v);
      (match x.default_value with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DefaultValue" ]) v);
      (match x.value with
      | None -> []
      | Some v ->
          potentially_sensitive_option_setting_value_to_query (List.append path [ "Value" ]) v);
      (match x.name with None -> [] | Some v -> string__to_query (List.append path [ "Name" ]) v);
    ]

let option_settings_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "OptionSetting" option_setting_to_query path
    xs

let option_names_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member" string__to_query path xs

let option_configuration_to_query path (x : option_configuration) =
  List.concat
    [
      (match x.option_settings with
      | None -> []
      | Some v -> option_settings_list_to_query (List.append path [ "OptionSettings" ]) v);
      (match x.vpc_security_group_memberships with
      | None -> []
      | Some v ->
          vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupMemberships" ]) v);
      (match x.db_security_group_memberships with
      | None -> []
      | Some v ->
          db_security_group_name_list_to_query (List.append path [ "DBSecurityGroupMemberships" ]) v);
      (match x.option_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionVersion" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      string__to_query (List.append path [ "OptionName" ]) x.option_name;
    ]

let option_configuration_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "OptionConfiguration"
    option_configuration_to_query path xs

let modify_tenant_database_message_to_query path (x : modify_tenant_database_message) =
  List.concat
    [
      (match x.master_user_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserSecretKmsKeyId" ]) v);
      (match x.rotate_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "RotateMasterUserPassword" ]) v);
      (match x.manage_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterUserPassword" ]) v);
      (match x.new_tenant_db_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NewTenantDBName" ]) v);
      (match x.master_user_password with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "MasterUserPassword" ]) v);
      string__to_query (List.append path [ "TenantDBName" ]) x.tenant_db_name;
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let modify_option_group_message_to_query path (x : modify_option_group_message) =
  List.concat
    [
      (match x.apply_immediately with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "ApplyImmediately" ]) v);
      (match x.options_to_remove with
      | None -> []
      | Some v -> option_names_list_to_query (List.append path [ "OptionsToRemove" ]) v);
      (match x.options_to_include with
      | None -> []
      | Some v -> option_configuration_list_to_query (List.append path [ "OptionsToInclude" ]) v);
      string__to_query (List.append path [ "OptionGroupName" ]) x.option_group_name;
    ]

let integration_identifier_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let integration_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v
let data_filter_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let integration_description_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let modify_integration_message_to_query path (x : modify_integration_message) =
  List.concat
    [
      (match x.description with
      | None -> []
      | Some v -> integration_description_to_query (List.append path [ "Description" ]) v);
      (match x.data_filter with
      | None -> []
      | Some v -> data_filter_to_query (List.append path [ "DataFilter" ]) v);
      (match x.integration_name with
      | None -> []
      | Some v -> integration_name_to_query (List.append path [ "IntegrationName" ]) v);
      integration_identifier_to_query
        (List.append path [ "IntegrationIdentifier" ])
        x.integration_identifier;
    ]

let encryption_context_map_to_query path pairs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.map_to_query "key" "value" string__to_query
    string__to_query path pairs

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

let modify_db_snapshot_message_to_query path (x : modify_db_snapshot_message) =
  List.concat
    [
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineVersion" ]) v);
      string__to_query (List.append path [ "DBSnapshotIdentifier" ]) x.db_snapshot_identifier;
    ]

let attribute_value_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "AttributeValue" string__to_query path xs

let modify_db_snapshot_attribute_message_to_query path (x : modify_db_snapshot_attribute_message) =
  List.concat
    [
      (match x.values_to_remove with
      | None -> []
      | Some v -> attribute_value_list_to_query (List.append path [ "ValuesToRemove" ]) v);
      (match x.values_to_add with
      | None -> []
      | Some v -> attribute_value_list_to_query (List.append path [ "ValuesToAdd" ]) v);
      string__to_query (List.append path [ "AttributeName" ]) x.attribute_name;
      string__to_query (List.append path [ "DBSnapshotIdentifier" ]) x.db_snapshot_identifier;
    ]

let modify_db_shard_group_message_to_query path (x : modify_db_shard_group_message) =
  List.concat
    [
      (match x.compute_redundancy with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ComputeRedundancy" ]) v);
      (match x.min_ac_u with
      | None -> []
      | Some v -> double_optional_to_query (List.append path [ "MinACU" ]) v);
      (match x.max_ac_u with
      | None -> []
      | Some v -> double_optional_to_query (List.append path [ "MaxACU" ]) v);
      db_shard_group_identifier_to_query
        (List.append path [ "DBShardGroupIdentifier" ])
        x.db_shard_group_identifier;
    ]

let modify_db_recommendation_message_to_query path (x : modify_db_recommendation_message) =
  List.concat
    [
      (match x.recommended_action_updates with
      | None -> []
      | Some v ->
          recommended_action_update_list_to_query
            (List.append path [ "RecommendedActionUpdates" ])
            v);
      (match x.status with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Status" ]) v);
      (match x.locale with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Locale" ]) v);
      string__to_query (List.append path [ "RecommendationId" ]) x.recommendation_id;
    ]

let connection_pool_configuration_to_query path (x : connection_pool_configuration) =
  List.concat
    [
      (match x.init_query with
      | None -> []
      | Some v -> operator_sensitive_string_to_query (List.append path [ "InitQuery" ]) v);
      (match x.session_pinning_filters with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "SessionPinningFilters" ]) v);
      (match x.connection_borrow_timeout with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ConnectionBorrowTimeout" ]) v);
      (match x.max_idle_connections_percent with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxIdleConnectionsPercent" ]) v);
      (match x.max_connections_percent with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxConnectionsPercent" ]) v);
    ]

let modify_db_proxy_target_group_request_to_query path (x : modify_db_proxy_target_group_request) =
  List.concat
    [
      (match x.new_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NewName" ]) v);
      (match x.connection_pool_config with
      | None -> []
      | Some v ->
          connection_pool_configuration_to_query (List.append path [ "ConnectionPoolConfig" ]) v);
      db_proxy_name_to_query (List.append path [ "DBProxyName" ]) x.db_proxy_name;
      db_proxy_target_group_name_to_query
        (List.append path [ "TargetGroupName" ])
        x.target_group_name;
    ]

let endpoint_network_type_to_query path (x : endpoint_network_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with DUAL -> "DUAL" | IPV6 -> "IPV6" | IPV4 -> "IPV4" | Unknown_value v -> v)

let default_auth_scheme_to_query path (x : default_auth_scheme) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with NONE -> "NONE" | IAM_AUTH -> "IAM_AUTH" | Unknown_value v -> v)

let modify_db_proxy_request_to_query path (x : modify_db_proxy_request) =
  List.concat
    [
      (match x.security_groups with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "SecurityGroups" ]) v);
      (match x.role_arn with
      | None -> []
      | Some v -> arn_to_query (List.append path [ "RoleArn" ]) v);
      (match x.debug_logging with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DebugLogging" ]) v);
      (match x.idle_client_timeout with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "IdleClientTimeout" ]) v);
      (match x.require_tl_s with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "RequireTLS" ]) v);
      (match x.auth with
      | None -> []
      | Some v -> user_auth_config_list_to_query (List.append path [ "Auth" ]) v);
      (match x.default_auth_scheme with
      | None -> []
      | Some v -> default_auth_scheme_to_query (List.append path [ "DefaultAuthScheme" ]) v);
      (match x.new_db_proxy_name with
      | None -> []
      | Some v -> db_proxy_name_to_query (List.append path [ "NewDBProxyName" ]) v);
      db_proxy_name_to_query (List.append path [ "DBProxyName" ]) x.db_proxy_name;
    ]

let db_proxy_endpoint_target_role_to_query path (x : db_proxy_endpoint_target_role) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with READ_ONLY -> "READ_ONLY" | READ_WRITE -> "READ_WRITE" | Unknown_value v -> v)

let db_proxy_endpoint_name_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let modify_db_proxy_endpoint_request_to_query path (x : modify_db_proxy_endpoint_request) =
  List.concat
    [
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.new_db_proxy_endpoint_name with
      | None -> []
      | Some v -> db_proxy_endpoint_name_to_query (List.append path [ "NewDBProxyEndpointName" ]) v);
      db_proxy_endpoint_name_to_query
        (List.append path [ "DBProxyEndpointName" ])
        x.db_proxy_endpoint_name;
    ]

let modify_db_parameter_group_message_to_query path (x : modify_db_parameter_group_message) =
  List.concat
    [
      parameters_list_to_query (List.append path [ "Parameters" ]) x.parameters;
      string__to_query (List.append path [ "DBParameterGroupName" ]) x.db_parameter_group_name;
    ]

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

let aws_backup_recovery_point_arn_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let modify_additional_storage_volume_to_query path (x : modify_additional_storage_volume) =
  List.concat
    [
      (match x.set_for_delete with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "SetForDelete" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.storage_throughput with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "StorageThroughput" ]) v);
      (match x.max_allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxAllocatedStorage" ]) v);
      (match x.iop_s with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "IOPS" ]) v);
      (match x.allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "AllocatedStorage" ]) v);
      string__to_query (List.append path [ "VolumeName" ]) x.volume_name;
    ]

let modify_additional_storage_volumes_list_to_query path xs =
  Smaws_Lib.Protocols.AwsQuery.Serialize.list_to_query "member"
    modify_additional_storage_volume_to_query path xs

let master_user_authentication_type_to_query path (x : master_user_authentication_type) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with IAM_DB_AUTH -> "iam-db-auth" | PASSWORD -> "password" | Unknown_value v -> v)

let modify_db_instance_message_to_query path (x : modify_db_instance_message) =
  List.concat
    [
      (match x.master_user_authentication_type with
      | None -> []
      | Some v ->
          master_user_authentication_type_to_query
            (List.append path [ "MasterUserAuthenticationType" ])
            v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.additional_storage_volumes with
      | None -> []
      | Some v ->
          modify_additional_storage_volumes_list_to_query
            (List.append path [ "AdditionalStorageVolumes" ])
            v);
      (match x.engine with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Engine" ]) v);
      (match x.dedicated_log_volume with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DedicatedLogVolume" ]) v);
      (match x.multi_tenant with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiTenant" ]) v);
      (match x.master_user_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserSecretKmsKeyId" ]) v);
      (match x.rotate_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "RotateMasterUserPassword" ]) v);
      (match x.manage_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterUserPassword" ]) v);
      (match x.aws_backup_recovery_point_arn with
      | None -> []
      | Some v ->
          aws_backup_recovery_point_arn_to_query
            (List.append path [ "AwsBackupRecoveryPointArn" ])
            v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.enable_customer_owned_ip with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableCustomerOwnedIp" ]) v);
      (match x.resume_full_automation_mode_minutes with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "ResumeFullAutomationModeMinutes" ]) v);
      (match x.automation_mode with
      | None -> []
      | Some v -> automation_mode_to_query (List.append path [ "AutomationMode" ]) v);
      (match x.replica_mode with
      | None -> []
      | Some v -> replica_mode_to_query (List.append path [ "ReplicaMode" ]) v);
      (match x.certificate_rotation_restart with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CertificateRotationRestart" ]) v);
      (match x.max_allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxAllocatedStorage" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.use_default_processor_features with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "UseDefaultProcessorFeatures" ]) v);
      (match x.processor_features with
      | None -> []
      | Some v -> processor_feature_list_to_query (List.append path [ "ProcessorFeatures" ]) v);
      (match x.cloudwatch_logs_export_configuration with
      | None -> []
      | Some v ->
          cloudwatch_logs_export_configuration_to_query
            (List.append path [ "CloudwatchLogsExportConfiguration" ])
            v);
      (match x.performance_insights_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "PerformanceInsightsRetentionPeriod" ]) v);
      (match x.performance_insights_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PerformanceInsightsKMSKeyId" ]) v);
      (match x.enable_performance_insights with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnablePerformanceInsights" ]) v);
      (match x.database_insights_mode with
      | None -> []
      | Some v -> database_insights_mode_to_query (List.append path [ "DatabaseInsightsMode" ]) v);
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
      (match x.disable_domain with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DisableDomain" ]) v);
      (match x.domain_dns_ips with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "DomainDnsIps" ]) v);
      (match x.domain_auth_secret_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainAuthSecretArn" ]) v);
      (match x.domain_ou with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainOu" ]) v);
      (match x.domain_fqdn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainFqdn" ]) v);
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
      (match x.storage_throughput with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "StorageThroughput" ]) v);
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
      | Some v -> sensitive_string_to_query (List.append path [ "MasterUserPassword" ]) v);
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
      (match x.master_user_authentication_type with
      | None -> []
      | Some v ->
          master_user_authentication_type_to_query
            (List.append path [ "MasterUserAuthenticationType" ])
            v);
      (match x.ca_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CACertificateIdentifier" ]) v);
      (match x.enable_limitless_database with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableLimitlessDatabase" ]) v);
      (match x.aws_backup_recovery_point_arn with
      | None -> []
      | Some v ->
          aws_backup_recovery_point_arn_to_query
            (List.append path [ "AwsBackupRecoveryPointArn" ])
            v);
      (match x.allow_engine_mode_change with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "AllowEngineModeChange" ]) v);
      (match x.engine_mode with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineMode" ]) v);
      (match x.master_user_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserSecretKmsKeyId" ]) v);
      (match x.enable_local_write_forwarding with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableLocalWriteForwarding" ]) v);
      (match x.rotate_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "RotateMasterUserPassword" ]) v);
      (match x.manage_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterUserPassword" ]) v);
      (match x.performance_insights_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "PerformanceInsightsRetentionPeriod" ]) v);
      (match x.performance_insights_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PerformanceInsightsKMSKeyId" ]) v);
      (match x.enable_performance_insights with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnablePerformanceInsights" ]) v);
      (match x.database_insights_mode with
      | None -> []
      | Some v -> database_insights_mode_to_query (List.append path [ "DatabaseInsightsMode" ]) v);
      (match x.monitoring_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MonitoringRoleArn" ]) v);
      (match x.monitoring_interval with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MonitoringInterval" ]) v);
      (match x.serverless_v2_scaling_configuration with
      | None -> []
      | Some v ->
          serverless_v2_scaling_configuration_to_query
            (List.append path [ "ServerlessV2ScalingConfiguration" ])
            v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.auto_minor_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AutoMinorVersionUpgrade" ]) v);
      (match x.iops with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Iops" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "AllocatedStorage" ]) v);
      (match x.db_cluster_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterInstanceClass" ]) v);
      (match x.enable_global_write_forwarding with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableGlobalWriteForwarding" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.enable_http_endpoint with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableHttpEndpoint" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.scaling_configuration with
      | None -> []
      | Some v -> scaling_configuration_to_query (List.append path [ "ScalingConfiguration" ]) v);
      (match x.domain_iam_role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainIAMRoleName" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Domain" ]) v);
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
      (match x.backtrack_window with
      | None -> []
      | Some v -> long_optional_to_query (List.append path [ "BacktrackWindow" ]) v);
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
      | Some v -> sensitive_string_to_query (List.append path [ "MasterUserPassword" ]) v);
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

let custom_engine_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let custom_engine_version_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let custom_engine_version_status_to_query path (x : custom_engine_version_status) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | Inactive_except_restore -> "inactive-except-restore"
    | Inactive -> "inactive"
    | Available -> "available"
    | Unknown_value v -> v)

let modify_custom_db_engine_version_message_to_query path
    (x : modify_custom_db_engine_version_message) =
  List.concat
    [
      (match x.status with
      | None -> []
      | Some v -> custom_engine_version_status_to_query (List.append path [ "Status" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      custom_engine_version_to_query (List.append path [ "EngineVersion" ]) x.engine_version;
      custom_engine_name_to_query (List.append path [ "Engine" ]) x.engine;
    ]

let custom_db_engine_version_manifest_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let modify_current_db_cluster_capacity_message_to_query path
    (x : modify_current_db_cluster_capacity_message) =
  List.concat
    [
      (match x.timeout_action with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TimeoutAction" ]) v);
      (match x.seconds_before_timeout with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "SecondsBeforeTimeout" ]) v);
      (match x.capacity with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Capacity" ]) v);
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]

let modify_certificates_message_to_query path (x : modify_certificates_message) =
  List.concat
    [
      (match x.remove_customer_override with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "RemoveCustomerOverride" ]) v);
      (match x.certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CertificateIdentifier" ]) v);
    ]

let audit_policy_state_to_query path (x : audit_policy_state) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | UNLOCKED_POLICY -> "unlocked"
    | LOCKED_POLICY -> "locked"
    | Unknown_value v -> v)

let modify_activity_stream_request_to_query path (x : modify_activity_stream_request) =
  List.concat
    [
      (match x.audit_policy_state with
      | None -> []
      | Some v -> audit_policy_state_to_query (List.append path [ "AuditPolicyState" ]) v);
      (match x.resource_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ResourceArn" ]) v);
    ]

let max_records_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.int_field path v
let marker_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let major_engine_version_to_query path v =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let long_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.long_field path v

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

let kms_key_id_or_arn_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let failover_global_cluster_message_to_query path (x : failover_global_cluster_message) =
  List.concat
    [
      (match x.switchover with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Switchover" ]) v);
      (match x.allow_data_loss with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AllowDataLoss" ]) v);
      db_cluster_identifier_to_query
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
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]

let engine_family_to_query path (x : engine_family) =
  Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path
    (match x with
    | SQLSERVER -> "SQLSERVER"
    | POSTGRESQL -> "POSTGRESQL"
    | MYSQL -> "MYSQL"
    | Unknown_value v -> v)

let engine_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let enable_http_endpoint_request_to_query path (x : enable_http_endpoint_request) =
  List.concat [ string__to_query (List.append path [ "ResourceArn" ]) x.resource_arn ]

let download_db_log_file_portion_message_to_query path (x : download_db_log_file_portion_message) =
  List.concat
    [
      (match x.number_of_lines with
      | None -> []
      | Some v -> integer_to_query (List.append path [ "NumberOfLines" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      string__to_query (List.append path [ "LogFileName" ]) x.log_file_name;
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let disable_http_endpoint_request_to_query path (x : disable_http_endpoint_request) =
  List.concat [ string__to_query (List.append path [ "ResourceArn" ]) x.resource_arn ]

let describe_valid_db_instance_modifications_message_to_query path
    (x : describe_valid_db_instance_modifications_message) =
  List.concat
    [ string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier ]

let describe_tenant_databases_message_to_query path (x : describe_tenant_databases_message) =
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
      (match x.tenant_db_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TenantDBName" ]) v);
      (match x.db_instance_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceIdentifier" ]) v);
    ]

let describe_source_regions_message_to_query path (x : describe_source_regions_message) =
  List.concat
    [
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.region_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "RegionName" ]) v);
    ]

let describe_serverless_v2_platform_versions_message_to_query path
    (x : describe_serverless_v2_platform_versions_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.include_all with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "IncludeAll" ]) v);
      (match x.default_only with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DefaultOnly" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.engine with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Engine" ]) v);
      (match x.serverless_v2_platform_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ServerlessV2PlatformVersion" ]) v);
    ]

let describe_reserved_db_instances_offerings_message_to_query path
    (x : describe_reserved_db_instances_offerings_message) =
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
      (match x.multi_a_z with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiAZ" ]) v);
      (match x.offering_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OfferingType" ]) v);
      (match x.product_description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ProductDescription" ]) v);
      (match x.duration with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Duration" ]) v);
      (match x.db_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceClass" ]) v);
      (match x.reserved_db_instances_offering_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReservedDBInstancesOfferingId" ]) v);
    ]

let describe_reserved_db_instances_message_to_query path
    (x : describe_reserved_db_instances_message) =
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
      (match x.lease_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "LeaseId" ]) v);
      (match x.multi_a_z with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiAZ" ]) v);
      (match x.offering_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OfferingType" ]) v);
      (match x.product_description with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ProductDescription" ]) v);
      (match x.duration with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Duration" ]) v);
      (match x.db_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceClass" ]) v);
      (match x.reserved_db_instances_offering_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReservedDBInstancesOfferingId" ]) v);
      (match x.reserved_db_instance_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ReservedDBInstanceId" ]) v);
    ]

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
      (match x.availability_zone_group with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZoneGroup" ]) v);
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

let describe_option_groups_message_to_query path (x : describe_option_groups_message) =
  List.concat
    [
      (match x.major_engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MajorEngineVersion" ]) v);
      (match x.engine_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineName" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
    ]

let describe_option_group_options_message_to_query path (x : describe_option_group_options_message)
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
      (match x.major_engine_version with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MajorEngineVersion" ]) v);
      string__to_query (List.append path [ "EngineName" ]) x.engine_name;
    ]

let describe_integrations_message_to_query path (x : describe_integrations_message) =
  List.concat
    [
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.integration_identifier with
      | None -> []
      | Some v -> integration_identifier_to_query (List.append path [ "IntegrationIdentifier" ]) v);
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
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.global_cluster_identifier with
      | None -> []
      | Some v ->
          global_cluster_identifier_to_query (List.append path [ "GlobalClusterIdentifier" ]) v);
    ]

let describe_export_tasks_message_to_query path (x : describe_export_tasks_message) =
  List.concat
    [
      (match x.source_type with
      | None -> []
      | Some v -> export_source_type_to_query (List.append path [ "SourceType" ]) v);
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.source_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceArn" ]) v);
      (match x.export_task_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "ExportTaskIdentifier" ]) v);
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

let describe_db_snapshots_message_to_query path (x : describe_db_snapshots_message) =
  List.concat
    [
      (match x.dbi_resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DbiResourceId" ]) v);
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
      (match x.db_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSnapshotIdentifier" ]) v);
      (match x.db_instance_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceIdentifier" ]) v);
    ]

let describe_db_snapshot_tenant_databases_message_to_query path
    (x : describe_db_snapshot_tenant_databases_message) =
  List.concat
    [
      (match x.dbi_resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DbiResourceId" ]) v);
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
      (match x.db_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSnapshotIdentifier" ]) v);
      (match x.db_instance_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceIdentifier" ]) v);
    ]

let describe_db_snapshot_attributes_message_to_query path
    (x : describe_db_snapshot_attributes_message) =
  List.concat
    [ string__to_query (List.append path [ "DBSnapshotIdentifier" ]) x.db_snapshot_identifier ]

let describe_db_shard_groups_message_to_query path (x : describe_db_shard_groups_message) =
  List.concat
    [
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.db_shard_group_identifier with
      | None -> []
      | Some v ->
          db_shard_group_identifier_to_query (List.append path [ "DBShardGroupIdentifier" ]) v);
    ]

let describe_db_security_groups_message_to_query path (x : describe_db_security_groups_message) =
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
      (match x.db_security_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSecurityGroupName" ]) v);
    ]

let describe_db_recommendations_message_to_query path (x : describe_db_recommendations_message) =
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
      (match x.locale with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Locale" ]) v);
      (match x.last_updated_before with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "LastUpdatedBefore" ]) v);
      (match x.last_updated_after with
      | None -> []
      | Some v -> t_stamp_to_query (List.append path [ "LastUpdatedAfter" ]) v);
    ]

let describe_db_proxy_targets_request_to_query path (x : describe_db_proxy_targets_request) =
  List.concat
    [
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.target_group_name with
      | None -> []
      | Some v -> db_proxy_target_group_name_to_query (List.append path [ "TargetGroupName" ]) v);
      db_proxy_name_to_query (List.append path [ "DBProxyName" ]) x.db_proxy_name;
    ]

let describe_db_proxy_target_groups_request_to_query path
    (x : describe_db_proxy_target_groups_request) =
  List.concat
    [
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.target_group_name with
      | None -> []
      | Some v -> db_proxy_target_group_name_to_query (List.append path [ "TargetGroupName" ]) v);
      db_proxy_name_to_query (List.append path [ "DBProxyName" ]) x.db_proxy_name;
    ]

let describe_db_proxy_endpoints_request_to_query path (x : describe_db_proxy_endpoints_request) =
  List.concat
    [
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.db_proxy_endpoint_name with
      | None -> []
      | Some v -> db_proxy_endpoint_name_to_query (List.append path [ "DBProxyEndpointName" ]) v);
      (match x.db_proxy_name with
      | None -> []
      | Some v -> db_proxy_name_to_query (List.append path [ "DBProxyName" ]) v);
    ]

let describe_db_proxies_request_to_query path (x : describe_db_proxies_request) =
  List.concat
    [
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.db_proxy_name with
      | None -> []
      | Some v -> db_proxy_name_to_query (List.append path [ "DBProxyName" ]) v);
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

let describe_db_major_engine_versions_request_to_query path
    (x : describe_db_major_engine_versions_request) =
  List.concat
    [
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> marker_to_query (List.append path [ "Marker" ]) v);
      (match x.major_engine_version with
      | None -> []
      | Some v -> major_engine_version_to_query (List.append path [ "MajorEngineVersion" ]) v);
      (match x.engine with
      | None -> []
      | Some v -> engine_to_query (List.append path [ "Engine" ]) v);
    ]

let describe_db_log_files_message_to_query path (x : describe_db_log_files_message) =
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
      (match x.file_size with
      | None -> []
      | Some v -> long_to_query (List.append path [ "FileSize" ]) v);
      (match x.file_last_written with
      | None -> []
      | Some v -> long_to_query (List.append path [ "FileLastWritten" ]) v);
      (match x.filename_contains with
      | None -> []
      | Some v -> string__to_query (List.append path [ "FilenameContains" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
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

let describe_db_instance_automated_backups_message_to_query path
    (x : describe_db_instance_automated_backups_message) =
  List.concat
    [
      (match x.db_instance_automated_backups_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceAutomatedBackupsArn" ]) v);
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
      (match x.dbi_resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DbiResourceId" ]) v);
    ]

let describe_db_engine_versions_message_to_query path (x : describe_db_engine_versions_message) =
  List.concat
    [
      (match x.include_all with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "IncludeAll" ]) v);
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
      (match x.db_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterIdentifier" ]) v);
    ]

let describe_db_cluster_snapshots_message_to_query path (x : describe_db_cluster_snapshots_message)
    =
  List.concat
    [
      (match x.db_cluster_resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DbClusterResourceId" ]) v);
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

let describe_db_cluster_backtracks_message_to_query path
    (x : describe_db_cluster_backtracks_message) =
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
      (match x.backtrack_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "BacktrackIdentifier" ]) v);
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]

let describe_db_cluster_automated_backups_message_to_query path
    (x : describe_db_cluster_automated_backups_message) =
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
      (match x.db_cluster_resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DbClusterResourceId" ]) v);
    ]

let describe_certificates_message_to_query path (x : describe_certificates_message) =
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
      (match x.certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CertificateIdentifier" ]) v);
    ]

let describe_blue_green_deployments_request_to_query path
    (x : describe_blue_green_deployments_request) =
  List.concat
    [
      (match x.max_records with
      | None -> []
      | Some v -> max_records_to_query (List.append path [ "MaxRecords" ]) v);
      (match x.marker with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Marker" ]) v);
      (match x.filters with
      | None -> []
      | Some v -> filter_list_to_query (List.append path [ "Filters" ]) v);
      (match x.blue_green_deployment_identifier with
      | None -> []
      | Some v ->
          blue_green_deployment_identifier_to_query
            (List.append path [ "BlueGreenDeploymentIdentifier" ])
            v);
    ]

let describe_account_attributes_message_to_query path _x = []

let deregister_db_proxy_targets_request_to_query path (x : deregister_db_proxy_targets_request) =
  List.concat
    [
      (match x.db_cluster_identifiers with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "DBClusterIdentifiers" ]) v);
      (match x.db_instance_identifiers with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "DBInstanceIdentifiers" ]) v);
      (match x.target_group_name with
      | None -> []
      | Some v -> db_proxy_target_group_name_to_query (List.append path [ "TargetGroupName" ]) v);
      db_proxy_name_to_query (List.append path [ "DBProxyName" ]) x.db_proxy_name;
    ]

let delete_tenant_database_message_to_query path (x : delete_tenant_database_message) =
  List.concat
    [
      (match x.final_db_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "FinalDBSnapshotIdentifier" ]) v);
      (match x.skip_final_snapshot with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SkipFinalSnapshot" ]) v);
      string__to_query (List.append path [ "TenantDBName" ]) x.tenant_db_name;
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let delete_option_group_message_to_query path (x : delete_option_group_message) =
  List.concat [ string__to_query (List.append path [ "OptionGroupName" ]) x.option_group_name ]

let delete_integration_message_to_query path (x : delete_integration_message) =
  List.concat
    [
      integration_identifier_to_query
        (List.append path [ "IntegrationIdentifier" ])
        x.integration_identifier;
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

let delete_db_snapshot_message_to_query path (x : delete_db_snapshot_message) =
  List.concat
    [ string__to_query (List.append path [ "DBSnapshotIdentifier" ]) x.db_snapshot_identifier ]

let delete_db_shard_group_message_to_query path (x : delete_db_shard_group_message) =
  List.concat
    [
      db_shard_group_identifier_to_query
        (List.append path [ "DBShardGroupIdentifier" ])
        x.db_shard_group_identifier;
    ]

let delete_db_security_group_message_to_query path (x : delete_db_security_group_message) =
  List.concat
    [ string__to_query (List.append path [ "DBSecurityGroupName" ]) x.db_security_group_name ]

let delete_db_proxy_request_to_query path (x : delete_db_proxy_request) =
  List.concat [ db_proxy_name_to_query (List.append path [ "DBProxyName" ]) x.db_proxy_name ]

let delete_db_proxy_endpoint_request_to_query path (x : delete_db_proxy_endpoint_request) =
  List.concat
    [
      db_proxy_endpoint_name_to_query
        (List.append path [ "DBProxyEndpointName" ])
        x.db_proxy_endpoint_name;
    ]

let delete_db_parameter_group_message_to_query path (x : delete_db_parameter_group_message) =
  List.concat
    [ string__to_query (List.append path [ "DBParameterGroupName" ]) x.db_parameter_group_name ]

let delete_db_instance_message_to_query path (x : delete_db_instance_message) =
  List.concat
    [
      (match x.delete_automated_backups with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeleteAutomatedBackups" ]) v);
      (match x.final_db_snapshot_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "FinalDBSnapshotIdentifier" ]) v);
      (match x.skip_final_snapshot with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "SkipFinalSnapshot" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let delete_db_instance_automated_backup_message_to_query path
    (x : delete_db_instance_automated_backup_message) =
  List.concat
    [
      (match x.db_instance_automated_backups_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceAutomatedBackupsArn" ]) v);
      (match x.dbi_resource_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DbiResourceId" ]) v);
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
      (match x.delete_automated_backups with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeleteAutomatedBackups" ]) v);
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

let delete_db_cluster_automated_backup_message_to_query path
    (x : delete_db_cluster_automated_backup_message) =
  List.concat
    [ string__to_query (List.append path [ "DbClusterResourceId" ]) x.db_cluster_resource_id ]

let delete_custom_db_engine_version_message_to_query path
    (x : delete_custom_db_engine_version_message) =
  List.concat
    [
      custom_engine_version_to_query (List.append path [ "EngineVersion" ]) x.engine_version;
      custom_engine_name_to_query (List.append path [ "Engine" ]) x.engine;
    ]

let delete_blue_green_deployment_request_to_query path (x : delete_blue_green_deployment_request) =
  List.concat
    [
      (match x.delete_target with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeleteTarget" ]) v);
      blue_green_deployment_identifier_to_query
        (List.append path [ "BlueGreenDeploymentIdentifier" ])
        x.blue_green_deployment_identifier;
    ]

let create_tenant_database_message_to_query path (x : create_tenant_database_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.master_user_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserSecretKmsKeyId" ]) v);
      (match x.manage_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterUserPassword" ]) v);
      (match x.nchar_character_set_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NcharCharacterSetName" ]) v);
      (match x.character_set_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CharacterSetName" ]) v);
      (match x.master_user_password with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "MasterUserPassword" ]) v);
      string__to_query (List.append path [ "MasterUsername" ]) x.master_username;
      string__to_query (List.append path [ "TenantDBName" ]) x.tenant_db_name;
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let create_option_group_message_to_query path (x : create_option_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query (List.append path [ "OptionGroupDescription" ]) x.option_group_description;
      string__to_query (List.append path [ "MajorEngineVersion" ]) x.major_engine_version;
      string__to_query (List.append path [ "EngineName" ]) x.engine_name;
      string__to_query (List.append path [ "OptionGroupName" ]) x.option_group_name;
    ]

let create_integration_message_to_query path (x : create_integration_message) =
  List.concat
    [
      (match x.description with
      | None -> []
      | Some v -> integration_description_to_query (List.append path [ "Description" ]) v);
      (match x.data_filter with
      | None -> []
      | Some v -> data_filter_to_query (List.append path [ "DataFilter" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.additional_encryption_context with
      | None -> []
      | Some v ->
          encryption_context_map_to_query (List.append path [ "AdditionalEncryptionContext" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KMSKeyId" ]) v);
      integration_name_to_query (List.append path [ "IntegrationName" ]) x.integration_name;
      arn_to_query (List.append path [ "TargetArn" ]) x.target_arn;
      source_arn_to_query (List.append path [ "SourceArn" ]) x.source_arn;
    ]

let create_global_cluster_message_to_query path (x : create_global_cluster_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.storage_encrypted with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "StorageEncrypted" ]) v);
      (match x.database_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DatabaseName" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.engine_lifecycle_support with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineLifecycleSupport" ]) v);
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

let create_db_snapshot_message_to_query path (x : create_db_snapshot_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
      string__to_query (List.append path [ "DBSnapshotIdentifier" ]) x.db_snapshot_identifier;
    ]

let create_db_shard_group_message_to_query path (x : create_db_shard_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.min_ac_u with
      | None -> []
      | Some v -> double_optional_to_query (List.append path [ "MinACU" ]) v);
      double_optional_to_query (List.append path [ "MaxACU" ]) x.max_ac_u;
      (match x.compute_redundancy with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "ComputeRedundancy" ]) v);
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
      string__to_query (List.append path [ "DBShardGroupIdentifier" ]) x.db_shard_group_identifier;
    ]

let create_db_security_group_message_to_query path (x : create_db_security_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query
        (List.append path [ "DBSecurityGroupDescription" ])
        x.db_security_group_description;
      string__to_query (List.append path [ "DBSecurityGroupName" ]) x.db_security_group_name;
    ]

let create_db_proxy_request_to_query path (x : create_db_proxy_request) =
  List.concat
    [
      (match x.target_connection_network_type with
      | None -> []
      | Some v ->
          target_connection_network_type_to_query
            (List.append path [ "TargetConnectionNetworkType" ])
            v);
      (match x.endpoint_network_type with
      | None -> []
      | Some v -> endpoint_network_type_to_query (List.append path [ "EndpointNetworkType" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.debug_logging with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "DebugLogging" ]) v);
      (match x.idle_client_timeout with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "IdleClientTimeout" ]) v);
      (match x.require_tl_s with
      | None -> []
      | Some v -> boolean__to_query (List.append path [ "RequireTLS" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      string_list_to_query (List.append path [ "VpcSubnetIds" ]) x.vpc_subnet_ids;
      arn_to_query (List.append path [ "RoleArn" ]) x.role_arn;
      (match x.auth with
      | None -> []
      | Some v -> user_auth_config_list_to_query (List.append path [ "Auth" ]) v);
      (match x.default_auth_scheme with
      | None -> []
      | Some v -> default_auth_scheme_to_query (List.append path [ "DefaultAuthScheme" ]) v);
      engine_family_to_query (List.append path [ "EngineFamily" ]) x.engine_family;
      db_proxy_name_to_query (List.append path [ "DBProxyName" ]) x.db_proxy_name;
    ]

let create_db_proxy_endpoint_request_to_query path (x : create_db_proxy_endpoint_request) =
  List.concat
    [
      (match x.endpoint_network_type with
      | None -> []
      | Some v -> endpoint_network_type_to_query (List.append path [ "EndpointNetworkType" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.target_role with
      | None -> []
      | Some v -> db_proxy_endpoint_target_role_to_query (List.append path [ "TargetRole" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      string_list_to_query (List.append path [ "VpcSubnetIds" ]) x.vpc_subnet_ids;
      db_proxy_endpoint_name_to_query
        (List.append path [ "DBProxyEndpointName" ])
        x.db_proxy_endpoint_name;
      db_proxy_name_to_query (List.append path [ "DBProxyName" ]) x.db_proxy_name;
    ]

let create_db_parameter_group_message_to_query path (x : create_db_parameter_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query (List.append path [ "Description" ]) x.description;
      string__to_query (List.append path [ "DBParameterGroupFamily" ]) x.db_parameter_group_family;
      string__to_query (List.append path [ "DBParameterGroupName" ]) x.db_parameter_group_name;
    ]

let create_db_instance_read_replica_message_to_query path
    (x : create_db_instance_read_replica_message) =
  List.concat
    [
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.additional_storage_volumes with
      | None -> []
      | Some v ->
          additional_storage_volumes_list_to_query
            (List.append path [ "AdditionalStorageVolumes" ])
            v);
      (match x.ca_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CACertificateIdentifier" ]) v);
      (match x.upgrade_storage_config with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "UpgradeStorageConfig" ]) v);
      (match x.dedicated_log_volume with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DedicatedLogVolume" ]) v);
      (match x.source_db_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceDBClusterIdentifier" ]) v);
      (match x.allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "AllocatedStorage" ]) v);
      (match x.custom_iam_instance_profile with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CustomIamInstanceProfile" ]) v);
      (match x.backup_target with
      | None -> []
      | Some v -> string__to_query (List.append path [ "BackupTarget" ]) v);
      (match x.max_allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxAllocatedStorage" ]) v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.enable_customer_owned_ip with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableCustomerOwnedIp" ]) v);
      (match x.replica_mode with
      | None -> []
      | Some v -> replica_mode_to_query (List.append path [ "ReplicaMode" ]) v);
      (match x.domain_dns_ips with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "DomainDnsIps" ]) v);
      (match x.domain_auth_secret_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainAuthSecretArn" ]) v);
      (match x.domain_ou with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainOu" ]) v);
      (match x.domain_fqdn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainFqdn" ]) v);
      (match x.domain_iam_role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainIAMRoleName" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Domain" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.use_default_processor_features with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "UseDefaultProcessorFeatures" ]) v);
      (match x.processor_features with
      | None -> []
      | Some v -> processor_feature_list_to_query (List.append path [ "ProcessorFeatures" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.performance_insights_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "PerformanceInsightsRetentionPeriod" ]) v);
      (match x.performance_insights_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PerformanceInsightsKMSKeyId" ]) v);
      (match x.enable_performance_insights with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnablePerformanceInsights" ]) v);
      (match x.database_insights_mode with
      | None -> []
      | Some v -> database_insights_mode_to_query (List.append path [ "DatabaseInsightsMode" ]) v);
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.pre_signed_url with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "PreSignedUrl" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      (match x.monitoring_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MonitoringRoleArn" ]) v);
      (match x.monitoring_interval with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MonitoringInterval" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.vpc_security_group_ids with
      | None -> []
      | Some v -> vpc_security_group_id_list_to_query (List.append path [ "VpcSecurityGroupIds" ]) v);
      (match x.db_subnet_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSubnetGroupName" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.db_parameter_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBParameterGroupName" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.storage_throughput with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "StorageThroughput" ]) v);
      (match x.iops with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Iops" ]) v);
      (match x.auto_minor_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AutoMinorVersionUpgrade" ]) v);
      (match x.multi_a_z with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiAZ" ]) v);
      (match x.port with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Port" ]) v);
      (match x.availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "AvailabilityZone" ]) v);
      (match x.db_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBInstanceClass" ]) v);
      (match x.source_db_instance_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SourceDBInstanceIdentifier" ]) v);
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
    ]

let create_db_instance_message_to_query path (x : create_db_instance_message) =
  List.concat
    [
      (match x.master_user_authentication_type with
      | None -> []
      | Some v ->
          master_user_authentication_type_to_query
            (List.append path [ "MasterUserAuthenticationType" ])
            v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.additional_storage_volumes with
      | None -> []
      | Some v ->
          additional_storage_volumes_list_to_query
            (List.append path [ "AdditionalStorageVolumes" ])
            v);
      (match x.engine_lifecycle_support with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineLifecycleSupport" ]) v);
      (match x.dedicated_log_volume with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DedicatedLogVolume" ]) v);
      (match x.multi_tenant with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "MultiTenant" ]) v);
      (match x.master_user_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserSecretKmsKeyId" ]) v);
      (match x.manage_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterUserPassword" ]) v);
      (match x.ca_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CACertificateIdentifier" ]) v);
      (match x.db_system_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSystemId" ]) v);
      (match x.custom_iam_instance_profile with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CustomIamInstanceProfile" ]) v);
      (match x.backup_target with
      | None -> []
      | Some v -> string__to_query (List.append path [ "BackupTarget" ]) v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.enable_customer_owned_ip with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableCustomerOwnedIp" ]) v);
      (match x.max_allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MaxAllocatedStorage" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.processor_features with
      | None -> []
      | Some v -> processor_feature_list_to_query (List.append path [ "ProcessorFeatures" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.performance_insights_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "PerformanceInsightsRetentionPeriod" ]) v);
      (match x.performance_insights_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PerformanceInsightsKMSKeyId" ]) v);
      (match x.enable_performance_insights with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnablePerformanceInsights" ]) v);
      (match x.database_insights_mode with
      | None -> []
      | Some v -> database_insights_mode_to_query (List.append path [ "DatabaseInsightsMode" ]) v);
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
      (match x.domain_dns_ips with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "DomainDnsIps" ]) v);
      (match x.domain_auth_secret_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainAuthSecretArn" ]) v);
      (match x.domain_ou with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainOu" ]) v);
      (match x.domain_fqdn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainFqdn" ]) v);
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
      (match x.db_cluster_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterIdentifier" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.nchar_character_set_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NcharCharacterSetName" ]) v);
      (match x.character_set_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CharacterSetName" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.storage_throughput with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "StorageThroughput" ]) v);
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
      | Some v -> sensitive_string_to_query (List.append path [ "MasterUserPassword" ]) v);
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
      (match x.with_express_configuration with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "WithExpressConfiguration" ]) v);
      (match x.master_user_authentication_type with
      | None -> []
      | Some v ->
          master_user_authentication_type_to_query
            (List.append path [ "MasterUserAuthenticationType" ])
            v);
      (match x.tag_specifications with
      | None -> []
      | Some v -> tag_specification_list_to_query (List.append path [ "TagSpecifications" ]) v);
      (match x.engine_lifecycle_support with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineLifecycleSupport" ]) v);
      (match x.ca_certificate_identifier with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CACertificateIdentifier" ]) v);
      (match x.master_user_secret_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MasterUserSecretKmsKeyId" ]) v);
      (match x.enable_local_write_forwarding with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableLocalWriteForwarding" ]) v);
      (match x.manage_master_user_password with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "ManageMasterUserPassword" ]) v);
      (match x.db_system_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBSystemId" ]) v);
      (match x.cluster_scalability_type with
      | None -> []
      | Some v ->
          cluster_scalability_type_to_query (List.append path [ "ClusterScalabilityType" ]) v);
      (match x.enable_limitless_database with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableLimitlessDatabase" ]) v);
      (match x.performance_insights_retention_period with
      | None -> []
      | Some v ->
          integer_optional_to_query (List.append path [ "PerformanceInsightsRetentionPeriod" ]) v);
      (match x.performance_insights_kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "PerformanceInsightsKMSKeyId" ]) v);
      (match x.enable_performance_insights with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnablePerformanceInsights" ]) v);
      (match x.database_insights_mode with
      | None -> []
      | Some v -> database_insights_mode_to_query (List.append path [ "DatabaseInsightsMode" ]) v);
      (match x.monitoring_role_arn with
      | None -> []
      | Some v -> string__to_query (List.append path [ "MonitoringRoleArn" ]) v);
      (match x.monitoring_interval with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "MonitoringInterval" ]) v);
      (match x.serverless_v2_scaling_configuration with
      | None -> []
      | Some v ->
          serverless_v2_scaling_configuration_to_query
            (List.append path [ "ServerlessV2ScalingConfiguration" ])
            v);
      (match x.network_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "NetworkType" ]) v);
      (match x.enable_global_write_forwarding with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableGlobalWriteForwarding" ]) v);
      (match x.domain_iam_role_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DomainIAMRoleName" ]) v);
      (match x.domain with
      | None -> []
      | Some v -> string__to_query (List.append path [ "Domain" ]) v);
      (match x.copy_tags_to_snapshot with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTagsToSnapshot" ]) v);
      (match x.enable_http_endpoint with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "EnableHttpEndpoint" ]) v);
      (match x.global_cluster_identifier with
      | None -> []
      | Some v ->
          global_cluster_identifier_to_query (List.append path [ "GlobalClusterIdentifier" ]) v);
      (match x.deletion_protection with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "DeletionProtection" ]) v);
      (match x.auto_minor_version_upgrade with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "AutoMinorVersionUpgrade" ]) v);
      (match x.publicly_accessible with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "PubliclyAccessible" ]) v);
      (match x.iops with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "Iops" ]) v);
      (match x.storage_type with
      | None -> []
      | Some v -> string__to_query (List.append path [ "StorageType" ]) v);
      (match x.allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "AllocatedStorage" ]) v);
      (match x.db_cluster_instance_class with
      | None -> []
      | Some v -> string__to_query (List.append path [ "DBClusterInstanceClass" ]) v);
      (match x.rds_custom_cluster_configuration with
      | None -> []
      | Some v ->
          rds_custom_cluster_configuration_to_query
            (List.append path [ "RdsCustomClusterConfiguration" ])
            v);
      (match x.scaling_configuration with
      | None -> []
      | Some v -> scaling_configuration_to_query (List.append path [ "ScalingConfiguration" ]) v);
      (match x.engine_mode with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EngineMode" ]) v);
      (match x.enable_cloudwatch_logs_exports with
      | None -> []
      | Some v -> log_type_list_to_query (List.append path [ "EnableCloudwatchLogsExports" ]) v);
      (match x.backtrack_window with
      | None -> []
      | Some v -> long_optional_to_query (List.append path [ "BacktrackWindow" ]) v);
      (match x.enable_iam_database_authentication with
      | None -> []
      | Some v ->
          boolean_optional_to_query (List.append path [ "EnableIAMDatabaseAuthentication" ]) v);
      (match x.pre_signed_url with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "PreSignedUrl" ]) v);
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
      | Some v -> sensitive_string_to_query (List.append path [ "MasterUserPassword" ]) v);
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

let bucket_name_to_query path v = Smaws_Lib.Protocols.AwsQuery.Serialize.string_field path v

let create_custom_db_engine_version_message_to_query path
    (x : create_custom_db_engine_version_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.manifest with
      | None -> []
      | Some v -> custom_db_engine_version_manifest_to_query (List.append path [ "Manifest" ]) v);
      (match x.description with
      | None -> []
      | Some v -> description_to_query (List.append path [ "Description" ]) v);
      (match x.use_aws_provided_latest_image with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "UseAwsProvidedLatestImage" ]) v);
      (match x.source_custom_db_engine_version_identifier with
      | None -> []
      | Some v ->
          string255_to_query (List.append path [ "SourceCustomDbEngineVersionIdentifier" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> kms_key_id_or_arn_to_query (List.append path [ "KMSKeyId" ]) v);
      (match x.image_id with
      | None -> []
      | Some v -> string255_to_query (List.append path [ "ImageId" ]) v);
      (match x.database_installation_files with
      | None -> []
      | Some v -> string_list_to_query (List.append path [ "DatabaseInstallationFiles" ]) v);
      (match x.database_installation_files_s3_prefix with
      | None -> []
      | Some v -> string255_to_query (List.append path [ "DatabaseInstallationFilesS3Prefix" ]) v);
      (match x.database_installation_files_s3_bucket_name with
      | None -> []
      | Some v ->
          bucket_name_to_query (List.append path [ "DatabaseInstallationFilesS3BucketName" ]) v);
      custom_engine_version_to_query (List.append path [ "EngineVersion" ]) x.engine_version;
      custom_engine_name_to_query (List.append path [ "Engine" ]) x.engine;
    ]

let create_blue_green_deployment_request_to_query path (x : create_blue_green_deployment_request) =
  List.concat
    [
      (match x.target_storage_throughput with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "TargetStorageThroughput" ]) v);
      (match x.target_allocated_storage with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "TargetAllocatedStorage" ]) v);
      (match x.target_storage_type with
      | None -> []
      | Some v -> target_storage_type_to_query (List.append path [ "TargetStorageType" ]) v);
      (match x.target_iops with
      | None -> []
      | Some v -> integer_optional_to_query (List.append path [ "TargetIops" ]) v);
      (match x.upgrade_target_storage_config with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "UpgradeTargetStorageConfig" ]) v);
      (match x.target_db_instance_class with
      | None -> []
      | Some v -> target_db_instance_class_to_query (List.append path [ "TargetDBInstanceClass" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.target_db_cluster_parameter_group_name with
      | None -> []
      | Some v ->
          target_db_cluster_parameter_group_name_to_query
            (List.append path [ "TargetDBClusterParameterGroupName" ])
            v);
      (match x.target_db_parameter_group_name with
      | None -> []
      | Some v ->
          target_db_parameter_group_name_to_query
            (List.append path [ "TargetDBParameterGroupName" ])
            v);
      (match x.target_engine_version with
      | None -> []
      | Some v -> target_engine_version_to_query (List.append path [ "TargetEngineVersion" ]) v);
      database_arn_to_query (List.append path [ "Source" ]) x.source;
      blue_green_deployment_name_to_query
        (List.append path [ "BlueGreenDeploymentName" ])
        x.blue_green_deployment_name;
    ]

let copy_option_group_message_to_query path (x : copy_option_group_message) =
  List.concat
    [
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      string__to_query
        (List.append path [ "TargetOptionGroupDescription" ])
        x.target_option_group_description;
      string__to_query
        (List.append path [ "TargetOptionGroupIdentifier" ])
        x.target_option_group_identifier;
      string__to_query
        (List.append path [ "SourceOptionGroupIdentifier" ])
        x.source_option_group_identifier;
    ]

let copy_db_snapshot_message_to_query path (x : copy_db_snapshot_message) =
  List.concat
    [
      (match x.snapshot_availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotAvailabilityZone" ]) v);
      (match x.copy_option_group with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyOptionGroup" ]) v);
      (match x.snapshot_target with
      | None -> []
      | Some v -> string__to_query (List.append path [ "SnapshotTarget" ]) v);
      (match x.target_custom_availability_zone with
      | None -> []
      | Some v -> string__to_query (List.append path [ "TargetCustomAvailabilityZone" ]) v);
      (match x.option_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "OptionGroupName" ]) v);
      (match x.pre_signed_url with
      | None -> []
      | Some v -> sensitive_string_to_query (List.append path [ "PreSignedUrl" ]) v);
      (match x.copy_tags with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "CopyTags" ]) v);
      (match x.tags with None -> [] | Some v -> tag_list_to_query (List.append path [ "Tags" ]) v);
      (match x.kms_key_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "KmsKeyId" ]) v);
      string__to_query
        (List.append path [ "TargetDBSnapshotIdentifier" ])
        x.target_db_snapshot_identifier;
      string__to_query
        (List.append path [ "SourceDBSnapshotIdentifier" ])
        x.source_db_snapshot_identifier;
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
      | Some v -> sensitive_string_to_query (List.append path [ "PreSignedUrl" ]) v);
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

let cancel_export_task_message_to_query path (x : cancel_export_task_message) =
  List.concat
    [ string__to_query (List.append path [ "ExportTaskIdentifier" ]) x.export_task_identifier ]

let backtrack_db_cluster_message_to_query path (x : backtrack_db_cluster_message) =
  List.concat
    [
      (match x.use_earliest_time_on_point_in_time_unavailable with
      | None -> []
      | Some v ->
          boolean_optional_to_query
            (List.append path [ "UseEarliestTimeOnPointInTimeUnavailable" ])
            v);
      (match x.force with
      | None -> []
      | Some v -> boolean_optional_to_query (List.append path [ "Force" ]) v);
      t_stamp_to_query (List.append path [ "BacktrackTo" ]) x.backtrack_to;
      string__to_query (List.append path [ "DBClusterIdentifier" ]) x.db_cluster_identifier;
    ]

let authorize_db_security_group_ingress_message_to_query path
    (x : authorize_db_security_group_ingress_message) =
  List.concat
    [
      (match x.ec2_security_group_owner_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EC2SecurityGroupOwnerId" ]) v);
      (match x.ec2_security_group_id with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EC2SecurityGroupId" ]) v);
      (match x.ec2_security_group_name with
      | None -> []
      | Some v -> string__to_query (List.append path [ "EC2SecurityGroupName" ]) v);
      (match x.cidri_p with
      | None -> []
      | Some v -> string__to_query (List.append path [ "CIDRIP" ]) v);
      string__to_query (List.append path [ "DBSecurityGroupName" ]) x.db_security_group_name;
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

let add_role_to_db_instance_message_to_query path (x : add_role_to_db_instance_message) =
  List.concat
    [
      string__to_query (List.append path [ "FeatureName" ]) x.feature_name;
      string__to_query (List.append path [ "RoleArn" ]) x.role_arn;
      string__to_query (List.append path [ "DBInstanceIdentifier" ]) x.db_instance_identifier;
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
