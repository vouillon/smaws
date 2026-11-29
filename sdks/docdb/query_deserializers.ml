open Types

let unit_of_xml _ = ()
let string__of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let vpc_security_group_membership_of_xml i =
  let r_status = ref None in
  let r_vpc_security_group_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Status"; "VpcSecurityGroupId" ] (fun tag _ ->
      match tag with
      | "Status" ->
          r_status :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Status" (fun i _ -> string__of_xml i) ())
      | "VpcSecurityGroupId" ->
          r_vpc_security_group_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "VpcSecurityGroupId"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ status = ( ! ) r_status; vpc_security_group_id = ( ! ) r_vpc_security_group_id }
    : vpc_security_group_membership)

let vpc_security_group_membership_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "VpcSecurityGroupMembership"
    (fun i _ -> vpc_security_group_membership_of_xml i)
    ()

let boolean__of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.bool_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let upgrade_target_of_xml i =
  let r_is_major_version_upgrade = ref None in
  let r_auto_upgrade = ref None in
  let r_description = ref None in
  let r_engine_version = ref None in
  let r_engine = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "IsMajorVersionUpgrade"; "AutoUpgrade"; "Description"; "EngineVersion"; "Engine" ]
    (fun tag _ ->
      match tag with
      | "IsMajorVersionUpgrade" ->
          r_is_major_version_upgrade :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "IsMajorVersionUpgrade"
                 (fun i _ -> boolean__of_xml i)
                 ())
      | "AutoUpgrade" ->
          r_auto_upgrade :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AutoUpgrade" (fun i _ -> boolean__of_xml i) ())
      | "Description" ->
          r_description :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Description" (fun i _ -> string__of_xml i) ())
      | "EngineVersion" ->
          r_engine_version :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EngineVersion" (fun i _ -> string__of_xml i) ())
      | "Engine" ->
          r_engine :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Engine" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     is_major_version_upgrade = ( ! ) r_is_major_version_upgrade;
     auto_upgrade = ( ! ) r_auto_upgrade;
     description = ( ! ) r_description;
     engine_version = ( ! ) r_engine_version;
     engine = ( ! ) r_engine;
   }
    : upgrade_target)

let valid_upgrade_target_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "UpgradeTarget" (fun i _ -> upgrade_target_of_xml i) ()

let tag_of_xml i =
  let r_value = ref None in
  let r_key = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Value"; "Key" ] (fun tag _ ->
      match tag with
      | "Value" ->
          r_value :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Value" (fun i _ -> string__of_xml i) ())
      | "Key" ->
          r_key := Some (Smaws_Lib.Xml.Parse.Read.sequence i "Key" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ value = ( ! ) r_value; key = ( ! ) r_key } : tag)

let tag_list_of_xml i = Smaws_Lib.Xml.Parse.Read.sequences i "Tag" (fun i _ -> tag_of_xml i) ()

let tag_list_message_of_xml i =
  let r_tag_list = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "TagList" ] (fun tag _ ->
      match tag with
      | "TagList" ->
          r_tag_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TagList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "Tag" (fun i _ -> tag_of_xml i) ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ tag_list = ( ! ) r_tag_list } : tag_list_message)

let t_stamp_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.timestamp_iso_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let global_cluster_identifier_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let boolean_optional_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.bool_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let readers_arn_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ()

let global_cluster_member_synchronization_status_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with
   | "pending-resync" -> PENDING_RESYNC
   | "connected" -> CONNECTED
   | _ -> Unknown_value s
    : global_cluster_member_synchronization_status)

let global_cluster_member_of_xml i =
  let r_synchronization_status = ref None in
  let r_is_writer = ref None in
  let r_readers = ref None in
  let r_db_cluster_arn = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "SynchronizationStatus"; "IsWriter"; "Readers"; "DBClusterArn" ] (fun tag _ ->
      match tag with
      | "SynchronizationStatus" ->
          r_synchronization_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SynchronizationStatus"
                 (fun i _ -> global_cluster_member_synchronization_status_of_xml i)
                 ())
      | "IsWriter" ->
          r_is_writer :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "IsWriter" (fun i _ -> boolean__of_xml i) ())
      | "Readers" ->
          r_readers :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Readers"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ())
                 ())
      | "DBClusterArn" ->
          r_db_cluster_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterArn" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     synchronization_status = ( ! ) r_synchronization_status;
     is_writer = ( ! ) r_is_writer;
     readers = ( ! ) r_readers;
     db_cluster_arn = ( ! ) r_db_cluster_arn;
   }
    : global_cluster_member)

let global_cluster_member_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "GlobalClusterMember"
    (fun i _ -> global_cluster_member_of_xml i)
    ()

let failover_status_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with
   | "cancelling" -> CANCELLING
   | "failing-over" -> FAILING_OVER
   | "pending" -> PENDING
   | _ -> Unknown_value s
    : failover_status)

let failover_state_of_xml i =
  let r_is_data_loss_allowed = ref None in
  let r_to_db_cluster_arn = ref None in
  let r_from_db_cluster_arn = ref None in
  let r_status = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "IsDataLossAllowed"; "ToDbClusterArn"; "FromDbClusterArn"; "Status" ] (fun tag _ ->
      match tag with
      | "IsDataLossAllowed" ->
          r_is_data_loss_allowed :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "IsDataLossAllowed"
                 (fun i _ -> boolean__of_xml i)
                 ())
      | "ToDbClusterArn" ->
          r_to_db_cluster_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ToDbClusterArn"
                 (fun i _ -> string__of_xml i)
                 ())
      | "FromDbClusterArn" ->
          r_from_db_cluster_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FromDbClusterArn"
                 (fun i _ -> string__of_xml i)
                 ())
      | "Status" ->
          r_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Status"
                 (fun i _ -> failover_status_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     is_data_loss_allowed = ( ! ) r_is_data_loss_allowed;
     to_db_cluster_arn = ( ! ) r_to_db_cluster_arn;
     from_db_cluster_arn = ( ! ) r_from_db_cluster_arn;
     status = ( ! ) r_status;
   }
    : failover_state)

let global_cluster_of_xml i =
  let r_tag_list = ref None in
  let r_failover_state = ref None in
  let r_global_cluster_members = ref None in
  let r_deletion_protection = ref None in
  let r_storage_encrypted = ref None in
  let r_database_name = ref None in
  let r_engine_version = ref None in
  let r_engine = ref None in
  let r_status = ref None in
  let r_global_cluster_arn = ref None in
  let r_global_cluster_resource_id = ref None in
  let r_global_cluster_identifier = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "TagList";
      "FailoverState";
      "GlobalClusterMembers";
      "DeletionProtection";
      "StorageEncrypted";
      "DatabaseName";
      "EngineVersion";
      "Engine";
      "Status";
      "GlobalClusterArn";
      "GlobalClusterResourceId";
      "GlobalClusterIdentifier";
    ] (fun tag _ ->
      match tag with
      | "TagList" ->
          r_tag_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "TagList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "Tag" (fun i _ -> tag_of_xml i) ())
                 ())
      | "FailoverState" ->
          r_failover_state :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "FailoverState"
                 (fun i _ -> failover_state_of_xml i)
                 ())
      | "GlobalClusterMembers" ->
          r_global_cluster_members :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalClusterMembers"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "GlobalClusterMember"
                     (fun i _ -> global_cluster_member_of_xml i)
                     ())
                 ())
      | "DeletionProtection" ->
          r_deletion_protection :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DeletionProtection"
                 (fun i _ -> boolean_optional_of_xml i)
                 ())
      | "StorageEncrypted" ->
          r_storage_encrypted :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StorageEncrypted"
                 (fun i _ -> boolean_optional_of_xml i)
                 ())
      | "DatabaseName" ->
          r_database_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DatabaseName" (fun i _ -> string__of_xml i) ())
      | "EngineVersion" ->
          r_engine_version :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EngineVersion" (fun i _ -> string__of_xml i) ())
      | "Engine" ->
          r_engine :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Engine" (fun i _ -> string__of_xml i) ())
      | "Status" ->
          r_status :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Status" (fun i _ -> string__of_xml i) ())
      | "GlobalClusterArn" ->
          r_global_cluster_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalClusterArn"
                 (fun i _ -> string__of_xml i)
                 ())
      | "GlobalClusterResourceId" ->
          r_global_cluster_resource_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalClusterResourceId"
                 (fun i _ -> string__of_xml i)
                 ())
      | "GlobalClusterIdentifier" ->
          r_global_cluster_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalClusterIdentifier"
                 (fun i _ -> global_cluster_identifier_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     tag_list = ( ! ) r_tag_list;
     failover_state = ( ! ) r_failover_state;
     global_cluster_members = ( ! ) r_global_cluster_members;
     deletion_protection = ( ! ) r_deletion_protection;
     storage_encrypted = ( ! ) r_storage_encrypted;
     database_name = ( ! ) r_database_name;
     engine_version = ( ! ) r_engine_version;
     engine = ( ! ) r_engine;
     status = ( ! ) r_status;
     global_cluster_arn = ( ! ) r_global_cluster_arn;
     global_cluster_resource_id = ( ! ) r_global_cluster_resource_id;
     global_cluster_identifier = ( ! ) r_global_cluster_identifier;
   }
    : global_cluster)

let switchover_global_cluster_result_of_xml i =
  let r_global_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "GlobalCluster" ] (fun tag _ ->
      match tag with
      | "GlobalCluster" ->
          r_global_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalCluster"
                 (fun i _ -> global_cluster_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ global_cluster = ( ! ) r_global_cluster } : switchover_global_cluster_result)

let exception_message_of_xml i = Smaws_Lib.Xml.Parse.Read.data i

let invalid_global_cluster_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_global_cluster_state_fault)

let invalid_db_cluster_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_db_cluster_state_fault)

let global_cluster_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : global_cluster_not_found_fault)

let db_cluster_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_cluster_not_found_fault)

let subscription_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : subscription_not_found_fault)

let subscription_category_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : subscription_category_not_found_fault)

let subscription_already_exist_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : subscription_already_exist_fault)

let availability_zone_of_xml i =
  let r_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Name" ] (fun tag _ ->
      match tag with
      | "Name" ->
          r_name :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Name" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ name = ( ! ) r_name } : availability_zone)

let subnet_of_xml i =
  let r_subnet_status = ref None in
  let r_subnet_availability_zone = ref None in
  let r_subnet_identifier = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "SubnetStatus"; "SubnetAvailabilityZone"; "SubnetIdentifier" ] (fun tag _ ->
      match tag with
      | "SubnetStatus" ->
          r_subnet_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SubnetStatus" (fun i _ -> string__of_xml i) ())
      | "SubnetAvailabilityZone" ->
          r_subnet_availability_zone :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SubnetAvailabilityZone"
                 (fun i _ -> availability_zone_of_xml i)
                 ())
      | "SubnetIdentifier" ->
          r_subnet_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SubnetIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     subnet_status = ( ! ) r_subnet_status;
     subnet_availability_zone = ( ! ) r_subnet_availability_zone;
     subnet_identifier = ( ! ) r_subnet_identifier;
   }
    : subnet)

let subnet_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "Subnet" (fun i _ -> subnet_of_xml i) ()

let subnet_already_in_use_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : subnet_already_in_use)

let storage_type_not_supported_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : storage_type_not_supported_fault)

let storage_quota_exceeded_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : storage_quota_exceeded_fault)

let availability_zones_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "AvailabilityZone" (fun i _ -> string__of_xml i) ()

let integer_optional_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.int_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let read_replica_identifier_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "ReadReplicaIdentifier" (fun i _ -> string__of_xml i) ()

let db_cluster_member_of_xml i =
  let r_promotion_tier = ref None in
  let r_db_cluster_parameter_group_status = ref None in
  let r_is_cluster_writer = ref None in
  let r_db_instance_identifier = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "PromotionTier"; "DBClusterParameterGroupStatus"; "IsClusterWriter"; "DBInstanceIdentifier" ]
    (fun tag _ ->
      match tag with
      | "PromotionTier" ->
          r_promotion_tier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PromotionTier"
                 (fun i _ -> integer_optional_of_xml i)
                 ())
      | "DBClusterParameterGroupStatus" ->
          r_db_cluster_parameter_group_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterParameterGroupStatus"
                 (fun i _ -> string__of_xml i)
                 ())
      | "IsClusterWriter" ->
          r_is_cluster_writer :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "IsClusterWriter"
                 (fun i _ -> boolean__of_xml i)
                 ())
      | "DBInstanceIdentifier" ->
          r_db_instance_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstanceIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     promotion_tier = ( ! ) r_promotion_tier;
     db_cluster_parameter_group_status = ( ! ) r_db_cluster_parameter_group_status;
     is_cluster_writer = ( ! ) r_is_cluster_writer;
     db_instance_identifier = ( ! ) r_db_instance_identifier;
   }
    : db_cluster_member)

let db_cluster_member_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "DBClusterMember" (fun i _ -> db_cluster_member_of_xml i) ()

let db_cluster_role_of_xml i =
  let r_status = ref None in
  let r_role_arn = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Status"; "RoleArn" ] (fun tag _ ->
      match tag with
      | "Status" ->
          r_status :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Status" (fun i _ -> string__of_xml i) ())
      | "RoleArn" ->
          r_role_arn :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "RoleArn" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ status = ( ! ) r_status; role_arn = ( ! ) r_role_arn } : db_cluster_role)

let db_cluster_roles_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "DBClusterRole" (fun i _ -> db_cluster_role_of_xml i) ()

let log_type_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ()

let double_optional_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.float_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let serverless_v2_scaling_configuration_info_of_xml i =
  let r_max_capacity = ref None in
  let r_min_capacity = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "MaxCapacity"; "MinCapacity" ] (fun tag _ ->
      match tag with
      | "MaxCapacity" ->
          r_max_capacity :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MaxCapacity"
                 (fun i _ -> double_optional_of_xml i)
                 ())
      | "MinCapacity" ->
          r_min_capacity :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MinCapacity"
                 (fun i _ -> double_optional_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ max_capacity = ( ! ) r_max_capacity; min_capacity = ( ! ) r_min_capacity }
    : serverless_v2_scaling_configuration_info)

let cluster_master_user_secret_of_xml i =
  let r_kms_key_id = ref None in
  let r_secret_status = ref None in
  let r_secret_arn = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "KmsKeyId"; "SecretStatus"; "SecretArn" ]
    (fun tag _ ->
      match tag with
      | "KmsKeyId" ->
          r_kms_key_id :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "KmsKeyId" (fun i _ -> string__of_xml i) ())
      | "SecretStatus" ->
          r_secret_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SecretStatus" (fun i _ -> string__of_xml i) ())
      | "SecretArn" ->
          r_secret_arn :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "SecretArn" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     kms_key_id = ( ! ) r_kms_key_id;
     secret_status = ( ! ) r_secret_status;
     secret_arn = ( ! ) r_secret_arn;
   }
    : cluster_master_user_secret)

let db_cluster_of_xml i =
  let r_network_type = ref None in
  let r_master_user_secret = ref None in
  let r_serverless_v2_scaling_configuration = ref None in
  let r_storage_type = ref None in
  let r_io_optimized_next_allowed_modification_time = ref None in
  let r_deletion_protection = ref None in
  let r_enabled_cloudwatch_logs_exports = ref None in
  let r_cluster_create_time = ref None in
  let r_clone_group_id = ref None in
  let r_associated_roles = ref None in
  let r_db_cluster_arn = ref None in
  let r_db_cluster_resource_id = ref None in
  let r_kms_key_id = ref None in
  let r_storage_encrypted = ref None in
  let r_hosted_zone_id = ref None in
  let r_vpc_security_groups = ref None in
  let r_db_cluster_members = ref None in
  let r_read_replica_identifiers = ref None in
  let r_replication_source_identifier = ref None in
  let r_preferred_maintenance_window = ref None in
  let r_preferred_backup_window = ref None in
  let r_master_username = ref None in
  let r_port = ref None in
  let r_latest_restorable_time = ref None in
  let r_engine_version = ref None in
  let r_engine = ref None in
  let r_multi_a_z = ref None in
  let r_reader_endpoint = ref None in
  let r_endpoint = ref None in
  let r_earliest_restorable_time = ref None in
  let r_percent_progress = ref None in
  let r_status = ref None in
  let r_db_subnet_group = ref None in
  let r_db_cluster_parameter_group = ref None in
  let r_db_cluster_identifier = ref None in
  let r_backup_retention_period = ref None in
  let r_availability_zones = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "NetworkType";
      "MasterUserSecret";
      "ServerlessV2ScalingConfiguration";
      "StorageType";
      "IOOptimizedNextAllowedModificationTime";
      "DeletionProtection";
      "EnabledCloudwatchLogsExports";
      "ClusterCreateTime";
      "CloneGroupId";
      "AssociatedRoles";
      "DBClusterArn";
      "DbClusterResourceId";
      "KmsKeyId";
      "StorageEncrypted";
      "HostedZoneId";
      "VpcSecurityGroups";
      "DBClusterMembers";
      "ReadReplicaIdentifiers";
      "ReplicationSourceIdentifier";
      "PreferredMaintenanceWindow";
      "PreferredBackupWindow";
      "MasterUsername";
      "Port";
      "LatestRestorableTime";
      "EngineVersion";
      "Engine";
      "MultiAZ";
      "ReaderEndpoint";
      "Endpoint";
      "EarliestRestorableTime";
      "PercentProgress";
      "Status";
      "DBSubnetGroup";
      "DBClusterParameterGroup";
      "DBClusterIdentifier";
      "BackupRetentionPeriod";
      "AvailabilityZones";
    ] (fun tag _ ->
      match tag with
      | "NetworkType" ->
          r_network_type :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "NetworkType" (fun i _ -> string__of_xml i) ())
      | "MasterUserSecret" ->
          r_master_user_secret :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MasterUserSecret"
                 (fun i _ -> cluster_master_user_secret_of_xml i)
                 ())
      | "ServerlessV2ScalingConfiguration" ->
          r_serverless_v2_scaling_configuration :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ServerlessV2ScalingConfiguration"
                 (fun i _ -> serverless_v2_scaling_configuration_info_of_xml i)
                 ())
      | "StorageType" ->
          r_storage_type :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StorageType" (fun i _ -> string__of_xml i) ())
      | "IOOptimizedNextAllowedModificationTime" ->
          r_io_optimized_next_allowed_modification_time :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "IOOptimizedNextAllowedModificationTime"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "DeletionProtection" ->
          r_deletion_protection :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DeletionProtection"
                 (fun i _ -> boolean__of_xml i)
                 ())
      | "EnabledCloudwatchLogsExports" ->
          r_enabled_cloudwatch_logs_exports :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EnabledCloudwatchLogsExports"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ())
                 ())
      | "ClusterCreateTime" ->
          r_cluster_create_time :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ClusterCreateTime"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "CloneGroupId" ->
          r_clone_group_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CloneGroupId" (fun i _ -> string__of_xml i) ())
      | "AssociatedRoles" ->
          r_associated_roles :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AssociatedRoles"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "DBClusterRole"
                     (fun i _ -> db_cluster_role_of_xml i)
                     ())
                 ())
      | "DBClusterArn" ->
          r_db_cluster_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterArn" (fun i _ -> string__of_xml i) ())
      | "DbClusterResourceId" ->
          r_db_cluster_resource_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DbClusterResourceId"
                 (fun i _ -> string__of_xml i)
                 ())
      | "KmsKeyId" ->
          r_kms_key_id :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "KmsKeyId" (fun i _ -> string__of_xml i) ())
      | "StorageEncrypted" ->
          r_storage_encrypted :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StorageEncrypted"
                 (fun i _ -> boolean__of_xml i)
                 ())
      | "HostedZoneId" ->
          r_hosted_zone_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "HostedZoneId" (fun i _ -> string__of_xml i) ())
      | "VpcSecurityGroups" ->
          r_vpc_security_groups :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "VpcSecurityGroups"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "VpcSecurityGroupMembership"
                     (fun i _ -> vpc_security_group_membership_of_xml i)
                     ())
                 ())
      | "DBClusterMembers" ->
          r_db_cluster_members :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterMembers"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "DBClusterMember"
                     (fun i _ -> db_cluster_member_of_xml i)
                     ())
                 ())
      | "ReadReplicaIdentifiers" ->
          r_read_replica_identifiers :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ReadReplicaIdentifiers"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "ReadReplicaIdentifier"
                     (fun i _ -> string__of_xml i)
                     ())
                 ())
      | "ReplicationSourceIdentifier" ->
          r_replication_source_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ReplicationSourceIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | "PreferredMaintenanceWindow" ->
          r_preferred_maintenance_window :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PreferredMaintenanceWindow"
                 (fun i _ -> string__of_xml i)
                 ())
      | "PreferredBackupWindow" ->
          r_preferred_backup_window :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PreferredBackupWindow"
                 (fun i _ -> string__of_xml i)
                 ())
      | "MasterUsername" ->
          r_master_username :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MasterUsername"
                 (fun i _ -> string__of_xml i)
                 ())
      | "Port" ->
          r_port :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Port" (fun i _ -> integer_optional_of_xml i) ())
      | "LatestRestorableTime" ->
          r_latest_restorable_time :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "LatestRestorableTime"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "EngineVersion" ->
          r_engine_version :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EngineVersion" (fun i _ -> string__of_xml i) ())
      | "Engine" ->
          r_engine :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Engine" (fun i _ -> string__of_xml i) ())
      | "MultiAZ" ->
          r_multi_a_z :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "MultiAZ" (fun i _ -> boolean__of_xml i) ())
      | "ReaderEndpoint" ->
          r_reader_endpoint :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ReaderEndpoint"
                 (fun i _ -> string__of_xml i)
                 ())
      | "Endpoint" ->
          r_endpoint :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Endpoint" (fun i _ -> string__of_xml i) ())
      | "EarliestRestorableTime" ->
          r_earliest_restorable_time :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EarliestRestorableTime"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "PercentProgress" ->
          r_percent_progress :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PercentProgress"
                 (fun i _ -> string__of_xml i)
                 ())
      | "Status" ->
          r_status :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Status" (fun i _ -> string__of_xml i) ())
      | "DBSubnetGroup" ->
          r_db_subnet_group :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBSubnetGroup" (fun i _ -> string__of_xml i) ())
      | "DBClusterParameterGroup" ->
          r_db_cluster_parameter_group :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterParameterGroup"
                 (fun i _ -> string__of_xml i)
                 ())
      | "DBClusterIdentifier" ->
          r_db_cluster_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | "BackupRetentionPeriod" ->
          r_backup_retention_period :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "BackupRetentionPeriod"
                 (fun i _ -> integer_optional_of_xml i)
                 ())
      | "AvailabilityZones" ->
          r_availability_zones :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AvailabilityZones"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "AvailabilityZone"
                     (fun i _ -> string__of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     network_type = ( ! ) r_network_type;
     master_user_secret = ( ! ) r_master_user_secret;
     serverless_v2_scaling_configuration = ( ! ) r_serverless_v2_scaling_configuration;
     storage_type = ( ! ) r_storage_type;
     io_optimized_next_allowed_modification_time =
       ( ! ) r_io_optimized_next_allowed_modification_time;
     deletion_protection = ( ! ) r_deletion_protection;
     enabled_cloudwatch_logs_exports = ( ! ) r_enabled_cloudwatch_logs_exports;
     cluster_create_time = ( ! ) r_cluster_create_time;
     clone_group_id = ( ! ) r_clone_group_id;
     associated_roles = ( ! ) r_associated_roles;
     db_cluster_arn = ( ! ) r_db_cluster_arn;
     db_cluster_resource_id = ( ! ) r_db_cluster_resource_id;
     kms_key_id = ( ! ) r_kms_key_id;
     storage_encrypted = ( ! ) r_storage_encrypted;
     hosted_zone_id = ( ! ) r_hosted_zone_id;
     vpc_security_groups = ( ! ) r_vpc_security_groups;
     db_cluster_members = ( ! ) r_db_cluster_members;
     read_replica_identifiers = ( ! ) r_read_replica_identifiers;
     replication_source_identifier = ( ! ) r_replication_source_identifier;
     preferred_maintenance_window = ( ! ) r_preferred_maintenance_window;
     preferred_backup_window = ( ! ) r_preferred_backup_window;
     master_username = ( ! ) r_master_username;
     port = ( ! ) r_port;
     latest_restorable_time = ( ! ) r_latest_restorable_time;
     engine_version = ( ! ) r_engine_version;
     engine = ( ! ) r_engine;
     multi_a_z = ( ! ) r_multi_a_z;
     reader_endpoint = ( ! ) r_reader_endpoint;
     endpoint = ( ! ) r_endpoint;
     earliest_restorable_time = ( ! ) r_earliest_restorable_time;
     percent_progress = ( ! ) r_percent_progress;
     status = ( ! ) r_status;
     db_subnet_group = ( ! ) r_db_subnet_group;
     db_cluster_parameter_group = ( ! ) r_db_cluster_parameter_group;
     db_cluster_identifier = ( ! ) r_db_cluster_identifier;
     backup_retention_period = ( ! ) r_backup_retention_period;
     availability_zones = ( ! ) r_availability_zones;
   }
    : db_cluster)

let stop_db_cluster_result_of_xml i =
  let r_db_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBCluster" ] (fun tag _ ->
      match tag with
      | "DBCluster" ->
          r_db_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBCluster" (fun i _ -> db_cluster_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster = ( ! ) r_db_cluster } : stop_db_cluster_result)

let invalid_db_instance_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_db_instance_state_fault)

let start_db_cluster_result_of_xml i =
  let r_db_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBCluster" ] (fun tag _ ->
      match tag with
      | "DBCluster" ->
          r_db_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBCluster" (fun i _ -> db_cluster_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster = ( ! ) r_db_cluster } : start_db_cluster_result)

let source_type_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with
   | "db-cluster-snapshot" -> Db_cluster_snapshot
   | "db-cluster" -> Db_cluster
   | "db-snapshot" -> Db_snapshot
   | "db-security-group" -> Db_security_group
   | "db-parameter-group" -> Db_parameter_group
   | "db-instance" -> Db_instance
   | _ -> Unknown_value s
    : source_type)

let source_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : source_not_found_fault)

let source_ids_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "SourceId" (fun i _ -> string__of_xml i) ()

let snapshot_quota_exceeded_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : snapshot_quota_exceeded_fault)

let shared_snapshot_quota_exceeded_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : shared_snapshot_quota_exceeded_fault)

let serverless_v2_features_support_of_xml i =
  let r_max_capacity = ref None in
  let r_min_capacity = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "MaxCapacity"; "MinCapacity" ] (fun tag _ ->
      match tag with
      | "MaxCapacity" ->
          r_max_capacity :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MaxCapacity"
                 (fun i _ -> double_optional_of_xml i)
                 ())
      | "MinCapacity" ->
          r_min_capacity :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MinCapacity"
                 (fun i _ -> double_optional_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ max_capacity = ( ! ) r_max_capacity; min_capacity = ( ! ) r_min_capacity }
    : serverless_v2_features_support)

let sns_topic_arn_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : sns_topic_arn_not_found_fault)

let sns_no_authorization_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : sns_no_authorization_fault)

let sns_invalid_topic_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : sns_invalid_topic_fault)

let restore_db_cluster_to_point_in_time_result_of_xml i =
  let r_db_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBCluster" ] (fun tag _ ->
      match tag with
      | "DBCluster" ->
          r_db_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBCluster" (fun i _ -> db_cluster_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster = ( ! ) r_db_cluster } : restore_db_cluster_to_point_in_time_result)

let network_type_not_supported_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : network_type_not_supported)

let kms_key_not_accessible_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : kms_key_not_accessible_fault)

let invalid_vpc_network_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_vpc_network_state_fault)

let invalid_subnet_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_subnet)

let invalid_restore_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_restore_fault)

let invalid_db_snapshot_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_db_snapshot_state_fault)

let invalid_db_cluster_snapshot_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_db_cluster_snapshot_state_fault)

let insufficient_storage_cluster_capacity_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : insufficient_storage_cluster_capacity_fault)

let insufficient_db_cluster_capacity_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : insufficient_db_cluster_capacity_fault)

let db_subnet_group_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_subnet_group_not_found_fault)

let db_cluster_snapshot_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_cluster_snapshot_not_found_fault)

let db_cluster_quota_exceeded_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_cluster_quota_exceeded_fault)

let db_cluster_already_exists_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_cluster_already_exists_fault)

let restore_db_cluster_from_snapshot_result_of_xml i =
  let r_db_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBCluster" ] (fun tag _ ->
      match tag with
      | "DBCluster" ->
          r_db_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBCluster" (fun i _ -> db_cluster_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster = ( ! ) r_db_cluster } : restore_db_cluster_from_snapshot_result)

let db_snapshot_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_snapshot_not_found_fault)

let pending_maintenance_action_of_xml i =
  let r_description = ref None in
  let r_current_apply_date = ref None in
  let r_opt_in_status = ref None in
  let r_forced_apply_date = ref None in
  let r_auto_applied_after_date = ref None in
  let r_action = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "Description";
      "CurrentApplyDate";
      "OptInStatus";
      "ForcedApplyDate";
      "AutoAppliedAfterDate";
      "Action";
    ] (fun tag _ ->
      match tag with
      | "Description" ->
          r_description :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Description" (fun i _ -> string__of_xml i) ())
      | "CurrentApplyDate" ->
          r_current_apply_date :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CurrentApplyDate"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "OptInStatus" ->
          r_opt_in_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "OptInStatus" (fun i _ -> string__of_xml i) ())
      | "ForcedApplyDate" ->
          r_forced_apply_date :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ForcedApplyDate"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "AutoAppliedAfterDate" ->
          r_auto_applied_after_date :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AutoAppliedAfterDate"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "Action" ->
          r_action :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Action" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     description = ( ! ) r_description;
     current_apply_date = ( ! ) r_current_apply_date;
     opt_in_status = ( ! ) r_opt_in_status;
     forced_apply_date = ( ! ) r_forced_apply_date;
     auto_applied_after_date = ( ! ) r_auto_applied_after_date;
     action = ( ! ) r_action;
   }
    : pending_maintenance_action)

let pending_maintenance_action_details_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "PendingMaintenanceAction"
    (fun i _ -> pending_maintenance_action_of_xml i)
    ()

let resource_pending_maintenance_actions_of_xml i =
  let r_pending_maintenance_action_details = ref None in
  let r_resource_identifier = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "PendingMaintenanceActionDetails"; "ResourceIdentifier" ] (fun tag _ ->
      match tag with
      | "PendingMaintenanceActionDetails" ->
          r_pending_maintenance_action_details :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PendingMaintenanceActionDetails"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "PendingMaintenanceAction"
                     (fun i _ -> pending_maintenance_action_of_xml i)
                     ())
                 ())
      | "ResourceIdentifier" ->
          r_resource_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ResourceIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     pending_maintenance_action_details = ( ! ) r_pending_maintenance_action_details;
     resource_identifier = ( ! ) r_resource_identifier;
   }
    : resource_pending_maintenance_actions)

let resource_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : resource_not_found_fault)

let apply_method_of_xml i =
  let s = Smaws_Lib.Xml.Parse.Read.data i in
  (match s with
   | "pending-reboot" -> Pending_reboot
   | "immediate" -> Immediate
   | _ -> Unknown_value s
    : apply_method)

let parameter_of_xml i =
  let r_apply_method = ref None in
  let r_minimum_engine_version = ref None in
  let r_is_modifiable = ref None in
  let r_allowed_values = ref None in
  let r_data_type = ref None in
  let r_apply_type = ref None in
  let r_source = ref None in
  let r_description = ref None in
  let r_parameter_value = ref None in
  let r_parameter_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "ApplyMethod";
      "MinimumEngineVersion";
      "IsModifiable";
      "AllowedValues";
      "DataType";
      "ApplyType";
      "Source";
      "Description";
      "ParameterValue";
      "ParameterName";
    ] (fun tag _ ->
      match tag with
      | "ApplyMethod" ->
          r_apply_method :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ApplyMethod"
                 (fun i _ -> apply_method_of_xml i)
                 ())
      | "MinimumEngineVersion" ->
          r_minimum_engine_version :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MinimumEngineVersion"
                 (fun i _ -> string__of_xml i)
                 ())
      | "IsModifiable" ->
          r_is_modifiable :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "IsModifiable" (fun i _ -> boolean__of_xml i) ())
      | "AllowedValues" ->
          r_allowed_values :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AllowedValues" (fun i _ -> string__of_xml i) ())
      | "DataType" ->
          r_data_type :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "DataType" (fun i _ -> string__of_xml i) ())
      | "ApplyType" ->
          r_apply_type :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "ApplyType" (fun i _ -> string__of_xml i) ())
      | "Source" ->
          r_source :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Source" (fun i _ -> string__of_xml i) ())
      | "Description" ->
          r_description :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Description" (fun i _ -> string__of_xml i) ())
      | "ParameterValue" ->
          r_parameter_value :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ParameterValue"
                 (fun i _ -> string__of_xml i)
                 ())
      | "ParameterName" ->
          r_parameter_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ParameterName" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     apply_method = ( ! ) r_apply_method;
     minimum_engine_version = ( ! ) r_minimum_engine_version;
     is_modifiable = ( ! ) r_is_modifiable;
     allowed_values = ( ! ) r_allowed_values;
     data_type = ( ! ) r_data_type;
     apply_type = ( ! ) r_apply_type;
     source = ( ! ) r_source;
     description = ( ! ) r_description;
     parameter_value = ( ! ) r_parameter_value;
     parameter_name = ( ! ) r_parameter_name;
   }
    : parameter)

let parameters_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "Parameter" (fun i _ -> parameter_of_xml i) ()

let invalid_db_parameter_group_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_db_parameter_group_state_fault)

let db_parameter_group_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_parameter_group_not_found_fault)

let db_cluster_parameter_group_name_message_of_xml i =
  let r_db_cluster_parameter_group_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusterParameterGroupName" ] (fun tag _ ->
      match tag with
      | "DBClusterParameterGroupName" ->
          r_db_cluster_parameter_group_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterParameterGroupName"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster_parameter_group_name = ( ! ) r_db_cluster_parameter_group_name }
    : db_cluster_parameter_group_name_message)

let db_instance_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_instance_not_found_fault)

let event_categories_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "EventCategory" (fun i _ -> string__of_xml i) ()

let event_subscription_of_xml i =
  let r_event_subscription_arn = ref None in
  let r_enabled = ref None in
  let r_event_categories_list = ref None in
  let r_source_ids_list = ref None in
  let r_source_type = ref None in
  let r_subscription_creation_time = ref None in
  let r_status = ref None in
  let r_sns_topic_arn = ref None in
  let r_cust_subscription_id = ref None in
  let r_customer_aws_id = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "EventSubscriptionArn";
      "Enabled";
      "EventCategoriesList";
      "SourceIdsList";
      "SourceType";
      "SubscriptionCreationTime";
      "Status";
      "SnsTopicArn";
      "CustSubscriptionId";
      "CustomerAwsId";
    ] (fun tag _ ->
      match tag with
      | "EventSubscriptionArn" ->
          r_event_subscription_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventSubscriptionArn"
                 (fun i _ -> string__of_xml i)
                 ())
      | "Enabled" ->
          r_enabled :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Enabled" (fun i _ -> boolean__of_xml i) ())
      | "EventCategoriesList" ->
          r_event_categories_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventCategoriesList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "EventCategory"
                     (fun i _ -> string__of_xml i)
                     ())
                 ())
      | "SourceIdsList" ->
          r_source_ids_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SourceIdsList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "SourceId" (fun i _ -> string__of_xml i) ())
                 ())
      | "SourceType" ->
          r_source_type :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "SourceType" (fun i _ -> string__of_xml i) ())
      | "SubscriptionCreationTime" ->
          r_subscription_creation_time :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SubscriptionCreationTime"
                 (fun i _ -> string__of_xml i)
                 ())
      | "Status" ->
          r_status :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Status" (fun i _ -> string__of_xml i) ())
      | "SnsTopicArn" ->
          r_sns_topic_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SnsTopicArn" (fun i _ -> string__of_xml i) ())
      | "CustSubscriptionId" ->
          r_cust_subscription_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CustSubscriptionId"
                 (fun i _ -> string__of_xml i)
                 ())
      | "CustomerAwsId" ->
          r_customer_aws_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CustomerAwsId" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     event_subscription_arn = ( ! ) r_event_subscription_arn;
     enabled = ( ! ) r_enabled;
     event_categories_list = ( ! ) r_event_categories_list;
     source_ids_list = ( ! ) r_source_ids_list;
     source_type = ( ! ) r_source_type;
     subscription_creation_time = ( ! ) r_subscription_creation_time;
     status = ( ! ) r_status;
     sns_topic_arn = ( ! ) r_sns_topic_arn;
     cust_subscription_id = ( ! ) r_cust_subscription_id;
     customer_aws_id = ( ! ) r_customer_aws_id;
   }
    : event_subscription)

let remove_source_identifier_from_subscription_result_of_xml i =
  let r_event_subscription = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "EventSubscription" ] (fun tag _ ->
      match tag with
      | "EventSubscription" ->
          r_event_subscription :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventSubscription"
                 (fun i _ -> event_subscription_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ event_subscription = ( ! ) r_event_subscription }
    : remove_source_identifier_from_subscription_result)

let remove_from_global_cluster_result_of_xml i =
  let r_global_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "GlobalCluster" ] (fun tag _ ->
      match tag with
      | "GlobalCluster" ->
          r_global_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalCluster"
                 (fun i _ -> global_cluster_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ global_cluster = ( ! ) r_global_cluster } : remove_from_global_cluster_result)

let integer_of_xml i =
  Smaws_Lib.Protocols.AwsQuery.Deserialize.int_of_string (Smaws_Lib.Xml.Parse.Read.data i)

let endpoint_of_xml i =
  let r_hosted_zone_id = ref None in
  let r_port = ref None in
  let r_address = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "HostedZoneId"; "Port"; "Address" ] (fun tag _ ->
      match tag with
      | "HostedZoneId" ->
          r_hosted_zone_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "HostedZoneId" (fun i _ -> string__of_xml i) ())
      | "Port" ->
          r_port :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Port" (fun i _ -> integer_of_xml i) ())
      | "Address" ->
          r_address :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Address" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ hosted_zone_id = ( ! ) r_hosted_zone_id; port = ( ! ) r_port; address = ( ! ) r_address }
    : endpoint)

let network_type_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ()

let db_subnet_group_of_xml i =
  let r_supported_network_types = ref None in
  let r_db_subnet_group_arn = ref None in
  let r_subnets = ref None in
  let r_subnet_group_status = ref None in
  let r_vpc_id = ref None in
  let r_db_subnet_group_description = ref None in
  let r_db_subnet_group_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "SupportedNetworkTypes";
      "DBSubnetGroupArn";
      "Subnets";
      "SubnetGroupStatus";
      "VpcId";
      "DBSubnetGroupDescription";
      "DBSubnetGroupName";
    ] (fun tag _ ->
      match tag with
      | "SupportedNetworkTypes" ->
          r_supported_network_types :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SupportedNetworkTypes"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ())
                 ())
      | "DBSubnetGroupArn" ->
          r_db_subnet_group_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBSubnetGroupArn"
                 (fun i _ -> string__of_xml i)
                 ())
      | "Subnets" ->
          r_subnets :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Subnets"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "Subnet" (fun i _ -> subnet_of_xml i) ())
                 ())
      | "SubnetGroupStatus" ->
          r_subnet_group_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SubnetGroupStatus"
                 (fun i _ -> string__of_xml i)
                 ())
      | "VpcId" ->
          r_vpc_id :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "VpcId" (fun i _ -> string__of_xml i) ())
      | "DBSubnetGroupDescription" ->
          r_db_subnet_group_description :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBSubnetGroupDescription"
                 (fun i _ -> string__of_xml i)
                 ())
      | "DBSubnetGroupName" ->
          r_db_subnet_group_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBSubnetGroupName"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     supported_network_types = ( ! ) r_supported_network_types;
     db_subnet_group_arn = ( ! ) r_db_subnet_group_arn;
     subnets = ( ! ) r_subnets;
     subnet_group_status = ( ! ) r_subnet_group_status;
     vpc_id = ( ! ) r_vpc_id;
     db_subnet_group_description = ( ! ) r_db_subnet_group_description;
     db_subnet_group_name = ( ! ) r_db_subnet_group_name;
   }
    : db_subnet_group)

let pending_cloudwatch_logs_exports_of_xml i =
  let r_log_types_to_disable = ref None in
  let r_log_types_to_enable = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "LogTypesToDisable"; "LogTypesToEnable" ]
    (fun tag _ ->
      match tag with
      | "LogTypesToDisable" ->
          r_log_types_to_disable :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "LogTypesToDisable"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ())
                 ())
      | "LogTypesToEnable" ->
          r_log_types_to_enable :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "LogTypesToEnable"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     log_types_to_disable = ( ! ) r_log_types_to_disable;
     log_types_to_enable = ( ! ) r_log_types_to_enable;
   }
    : pending_cloudwatch_logs_exports)

let pending_modified_values_of_xml i =
  let r_pending_cloudwatch_logs_exports = ref None in
  let r_db_subnet_group_name = ref None in
  let r_ca_certificate_identifier = ref None in
  let r_storage_type = ref None in
  let r_db_instance_identifier = ref None in
  let r_iops = ref None in
  let r_license_model = ref None in
  let r_engine_version = ref None in
  let r_multi_a_z = ref None in
  let r_backup_retention_period = ref None in
  let r_port = ref None in
  let r_master_user_password = ref None in
  let r_allocated_storage = ref None in
  let r_db_instance_class = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "PendingCloudwatchLogsExports";
      "DBSubnetGroupName";
      "CACertificateIdentifier";
      "StorageType";
      "DBInstanceIdentifier";
      "Iops";
      "LicenseModel";
      "EngineVersion";
      "MultiAZ";
      "BackupRetentionPeriod";
      "Port";
      "MasterUserPassword";
      "AllocatedStorage";
      "DBInstanceClass";
    ] (fun tag _ ->
      match tag with
      | "PendingCloudwatchLogsExports" ->
          r_pending_cloudwatch_logs_exports :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PendingCloudwatchLogsExports"
                 (fun i _ -> pending_cloudwatch_logs_exports_of_xml i)
                 ())
      | "DBSubnetGroupName" ->
          r_db_subnet_group_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBSubnetGroupName"
                 (fun i _ -> string__of_xml i)
                 ())
      | "CACertificateIdentifier" ->
          r_ca_certificate_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CACertificateIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | "StorageType" ->
          r_storage_type :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StorageType" (fun i _ -> string__of_xml i) ())
      | "DBInstanceIdentifier" ->
          r_db_instance_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstanceIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | "Iops" ->
          r_iops :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Iops" (fun i _ -> integer_optional_of_xml i) ())
      | "LicenseModel" ->
          r_license_model :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "LicenseModel" (fun i _ -> string__of_xml i) ())
      | "EngineVersion" ->
          r_engine_version :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EngineVersion" (fun i _ -> string__of_xml i) ())
      | "MultiAZ" ->
          r_multi_a_z :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MultiAZ"
                 (fun i _ -> boolean_optional_of_xml i)
                 ())
      | "BackupRetentionPeriod" ->
          r_backup_retention_period :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "BackupRetentionPeriod"
                 (fun i _ -> integer_optional_of_xml i)
                 ())
      | "Port" ->
          r_port :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Port" (fun i _ -> integer_optional_of_xml i) ())
      | "MasterUserPassword" ->
          r_master_user_password :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MasterUserPassword"
                 (fun i _ -> string__of_xml i)
                 ())
      | "AllocatedStorage" ->
          r_allocated_storage :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AllocatedStorage"
                 (fun i _ -> integer_optional_of_xml i)
                 ())
      | "DBInstanceClass" ->
          r_db_instance_class :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstanceClass"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     pending_cloudwatch_logs_exports = ( ! ) r_pending_cloudwatch_logs_exports;
     db_subnet_group_name = ( ! ) r_db_subnet_group_name;
     ca_certificate_identifier = ( ! ) r_ca_certificate_identifier;
     storage_type = ( ! ) r_storage_type;
     db_instance_identifier = ( ! ) r_db_instance_identifier;
     iops = ( ! ) r_iops;
     license_model = ( ! ) r_license_model;
     engine_version = ( ! ) r_engine_version;
     multi_a_z = ( ! ) r_multi_a_z;
     backup_retention_period = ( ! ) r_backup_retention_period;
     port = ( ! ) r_port;
     master_user_password = ( ! ) r_master_user_password;
     allocated_storage = ( ! ) r_allocated_storage;
     db_instance_class = ( ! ) r_db_instance_class;
   }
    : pending_modified_values)

let db_instance_status_info_of_xml i =
  let r_message = ref None in
  let r_status = ref None in
  let r_normal = ref None in
  let r_status_type = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Message"; "Status"; "Normal"; "StatusType" ]
    (fun tag _ ->
      match tag with
      | "Message" ->
          r_message :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Message" (fun i _ -> string__of_xml i) ())
      | "Status" ->
          r_status :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Status" (fun i _ -> string__of_xml i) ())
      | "Normal" ->
          r_normal :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Normal" (fun i _ -> boolean__of_xml i) ())
      | "StatusType" ->
          r_status_type :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "StatusType" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     message = ( ! ) r_message;
     status = ( ! ) r_status;
     normal = ( ! ) r_normal;
     status_type = ( ! ) r_status_type;
   }
    : db_instance_status_info)

let db_instance_status_info_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "DBInstanceStatusInfo"
    (fun i _ -> db_instance_status_info_of_xml i)
    ()

let certificate_details_of_xml i =
  let r_valid_till = ref None in
  let r_ca_identifier = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "ValidTill"; "CAIdentifier" ] (fun tag _ ->
      match tag with
      | "ValidTill" ->
          r_valid_till :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "ValidTill" (fun i _ -> t_stamp_of_xml i) ())
      | "CAIdentifier" ->
          r_ca_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CAIdentifier" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ valid_till = ( ! ) r_valid_till; ca_identifier = ( ! ) r_ca_identifier } : certificate_details)

let db_instance_of_xml i =
  let r_performance_insights_kms_key_id = ref None in
  let r_performance_insights_enabled = ref None in
  let r_certificate_details = ref None in
  let r_enabled_cloudwatch_logs_exports = ref None in
  let r_db_instance_arn = ref None in
  let r_promotion_tier = ref None in
  let r_copy_tags_to_snapshot = ref None in
  let r_ca_certificate_identifier = ref None in
  let r_dbi_resource_id = ref None in
  let r_kms_key_id = ref None in
  let r_storage_encrypted = ref None in
  let r_db_cluster_identifier = ref None in
  let r_status_infos = ref None in
  let r_publicly_accessible = ref None in
  let r_auto_minor_version_upgrade = ref None in
  let r_engine_version = ref None in
  let r_latest_restorable_time = ref None in
  let r_pending_modified_values = ref None in
  let r_preferred_maintenance_window = ref None in
  let r_db_subnet_group = ref None in
  let r_availability_zone = ref None in
  let r_vpc_security_groups = ref None in
  let r_backup_retention_period = ref None in
  let r_preferred_backup_window = ref None in
  let r_instance_create_time = ref None in
  let r_endpoint = ref None in
  let r_db_instance_status = ref None in
  let r_engine = ref None in
  let r_db_instance_class = ref None in
  let r_db_instance_identifier = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "PerformanceInsightsKMSKeyId";
      "PerformanceInsightsEnabled";
      "CertificateDetails";
      "EnabledCloudwatchLogsExports";
      "DBInstanceArn";
      "PromotionTier";
      "CopyTagsToSnapshot";
      "CACertificateIdentifier";
      "DbiResourceId";
      "KmsKeyId";
      "StorageEncrypted";
      "DBClusterIdentifier";
      "StatusInfos";
      "PubliclyAccessible";
      "AutoMinorVersionUpgrade";
      "EngineVersion";
      "LatestRestorableTime";
      "PendingModifiedValues";
      "PreferredMaintenanceWindow";
      "DBSubnetGroup";
      "AvailabilityZone";
      "VpcSecurityGroups";
      "BackupRetentionPeriod";
      "PreferredBackupWindow";
      "InstanceCreateTime";
      "Endpoint";
      "DBInstanceStatus";
      "Engine";
      "DBInstanceClass";
      "DBInstanceIdentifier";
    ] (fun tag _ ->
      match tag with
      | "PerformanceInsightsKMSKeyId" ->
          r_performance_insights_kms_key_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PerformanceInsightsKMSKeyId"
                 (fun i _ -> string__of_xml i)
                 ())
      | "PerformanceInsightsEnabled" ->
          r_performance_insights_enabled :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PerformanceInsightsEnabled"
                 (fun i _ -> boolean_optional_of_xml i)
                 ())
      | "CertificateDetails" ->
          r_certificate_details :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CertificateDetails"
                 (fun i _ -> certificate_details_of_xml i)
                 ())
      | "EnabledCloudwatchLogsExports" ->
          r_enabled_cloudwatch_logs_exports :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EnabledCloudwatchLogsExports"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ())
                 ())
      | "DBInstanceArn" ->
          r_db_instance_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstanceArn" (fun i _ -> string__of_xml i) ())
      | "PromotionTier" ->
          r_promotion_tier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PromotionTier"
                 (fun i _ -> integer_optional_of_xml i)
                 ())
      | "CopyTagsToSnapshot" ->
          r_copy_tags_to_snapshot :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CopyTagsToSnapshot"
                 (fun i _ -> boolean_optional_of_xml i)
                 ())
      | "CACertificateIdentifier" ->
          r_ca_certificate_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CACertificateIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | "DbiResourceId" ->
          r_dbi_resource_id :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DbiResourceId" (fun i _ -> string__of_xml i) ())
      | "KmsKeyId" ->
          r_kms_key_id :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "KmsKeyId" (fun i _ -> string__of_xml i) ())
      | "StorageEncrypted" ->
          r_storage_encrypted :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StorageEncrypted"
                 (fun i _ -> boolean__of_xml i)
                 ())
      | "DBClusterIdentifier" ->
          r_db_cluster_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | "StatusInfos" ->
          r_status_infos :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StatusInfos"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "DBInstanceStatusInfo"
                     (fun i _ -> db_instance_status_info_of_xml i)
                     ())
                 ())
      | "PubliclyAccessible" ->
          r_publicly_accessible :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PubliclyAccessible"
                 (fun i _ -> boolean__of_xml i)
                 ())
      | "AutoMinorVersionUpgrade" ->
          r_auto_minor_version_upgrade :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AutoMinorVersionUpgrade"
                 (fun i _ -> boolean__of_xml i)
                 ())
      | "EngineVersion" ->
          r_engine_version :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EngineVersion" (fun i _ -> string__of_xml i) ())
      | "LatestRestorableTime" ->
          r_latest_restorable_time :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "LatestRestorableTime"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "PendingModifiedValues" ->
          r_pending_modified_values :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PendingModifiedValues"
                 (fun i _ -> pending_modified_values_of_xml i)
                 ())
      | "PreferredMaintenanceWindow" ->
          r_preferred_maintenance_window :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PreferredMaintenanceWindow"
                 (fun i _ -> string__of_xml i)
                 ())
      | "DBSubnetGroup" ->
          r_db_subnet_group :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBSubnetGroup"
                 (fun i _ -> db_subnet_group_of_xml i)
                 ())
      | "AvailabilityZone" ->
          r_availability_zone :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AvailabilityZone"
                 (fun i _ -> string__of_xml i)
                 ())
      | "VpcSecurityGroups" ->
          r_vpc_security_groups :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "VpcSecurityGroups"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "VpcSecurityGroupMembership"
                     (fun i _ -> vpc_security_group_membership_of_xml i)
                     ())
                 ())
      | "BackupRetentionPeriod" ->
          r_backup_retention_period :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "BackupRetentionPeriod"
                 (fun i _ -> integer_of_xml i)
                 ())
      | "PreferredBackupWindow" ->
          r_preferred_backup_window :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PreferredBackupWindow"
                 (fun i _ -> string__of_xml i)
                 ())
      | "InstanceCreateTime" ->
          r_instance_create_time :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "InstanceCreateTime"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "Endpoint" ->
          r_endpoint :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Endpoint" (fun i _ -> endpoint_of_xml i) ())
      | "DBInstanceStatus" ->
          r_db_instance_status :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstanceStatus"
                 (fun i _ -> string__of_xml i)
                 ())
      | "Engine" ->
          r_engine :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Engine" (fun i _ -> string__of_xml i) ())
      | "DBInstanceClass" ->
          r_db_instance_class :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstanceClass"
                 (fun i _ -> string__of_xml i)
                 ())
      | "DBInstanceIdentifier" ->
          r_db_instance_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstanceIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     performance_insights_kms_key_id = ( ! ) r_performance_insights_kms_key_id;
     performance_insights_enabled = ( ! ) r_performance_insights_enabled;
     certificate_details = ( ! ) r_certificate_details;
     enabled_cloudwatch_logs_exports = ( ! ) r_enabled_cloudwatch_logs_exports;
     db_instance_arn = ( ! ) r_db_instance_arn;
     promotion_tier = ( ! ) r_promotion_tier;
     copy_tags_to_snapshot = ( ! ) r_copy_tags_to_snapshot;
     ca_certificate_identifier = ( ! ) r_ca_certificate_identifier;
     dbi_resource_id = ( ! ) r_dbi_resource_id;
     kms_key_id = ( ! ) r_kms_key_id;
     storage_encrypted = ( ! ) r_storage_encrypted;
     db_cluster_identifier = ( ! ) r_db_cluster_identifier;
     status_infos = ( ! ) r_status_infos;
     publicly_accessible = ( ! ) r_publicly_accessible;
     auto_minor_version_upgrade = ( ! ) r_auto_minor_version_upgrade;
     engine_version = ( ! ) r_engine_version;
     latest_restorable_time = ( ! ) r_latest_restorable_time;
     pending_modified_values = ( ! ) r_pending_modified_values;
     preferred_maintenance_window = ( ! ) r_preferred_maintenance_window;
     db_subnet_group = ( ! ) r_db_subnet_group;
     availability_zone = ( ! ) r_availability_zone;
     vpc_security_groups = ( ! ) r_vpc_security_groups;
     backup_retention_period = ( ! ) r_backup_retention_period;
     preferred_backup_window = ( ! ) r_preferred_backup_window;
     instance_create_time = ( ! ) r_instance_create_time;
     endpoint = ( ! ) r_endpoint;
     db_instance_status = ( ! ) r_db_instance_status;
     engine = ( ! ) r_engine;
     db_instance_class = ( ! ) r_db_instance_class;
     db_instance_identifier = ( ! ) r_db_instance_identifier;
   }
    : db_instance)

let reboot_db_instance_result_of_xml i =
  let r_db_instance = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBInstance" ] (fun tag _ ->
      match tag with
      | "DBInstance" ->
          r_db_instance :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstance"
                 (fun i _ -> db_instance_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_instance = ( ! ) r_db_instance } : reboot_db_instance_result)

let pending_maintenance_actions_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "ResourcePendingMaintenanceActions"
    (fun i _ -> resource_pending_maintenance_actions_of_xml i)
    ()

let pending_maintenance_actions_message_of_xml i =
  let r_marker = ref None in
  let r_pending_maintenance_actions = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Marker"; "PendingMaintenanceActions" ]
    (fun tag _ ->
      match tag with
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | "PendingMaintenanceActions" ->
          r_pending_maintenance_actions :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PendingMaintenanceActions"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "ResourcePendingMaintenanceActions"
                     (fun i _ -> resource_pending_maintenance_actions_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ marker = ( ! ) r_marker; pending_maintenance_actions = ( ! ) r_pending_maintenance_actions }
    : pending_maintenance_actions_message)

let availability_zone_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "AvailabilityZone" (fun i _ -> availability_zone_of_xml i) ()

let orderable_db_instance_option_of_xml i =
  let r_storage_type = ref None in
  let r_vpc = ref None in
  let r_availability_zones = ref None in
  let r_license_model = ref None in
  let r_db_instance_class = ref None in
  let r_engine_version = ref None in
  let r_engine = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "StorageType";
      "Vpc";
      "AvailabilityZones";
      "LicenseModel";
      "DBInstanceClass";
      "EngineVersion";
      "Engine";
    ] (fun tag _ ->
      match tag with
      | "StorageType" ->
          r_storage_type :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StorageType" (fun i _ -> string__of_xml i) ())
      | "Vpc" ->
          r_vpc :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Vpc" (fun i _ -> boolean__of_xml i) ())
      | "AvailabilityZones" ->
          r_availability_zones :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AvailabilityZones"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "AvailabilityZone"
                     (fun i _ -> availability_zone_of_xml i)
                     ())
                 ())
      | "LicenseModel" ->
          r_license_model :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "LicenseModel" (fun i _ -> string__of_xml i) ())
      | "DBInstanceClass" ->
          r_db_instance_class :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstanceClass"
                 (fun i _ -> string__of_xml i)
                 ())
      | "EngineVersion" ->
          r_engine_version :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EngineVersion" (fun i _ -> string__of_xml i) ())
      | "Engine" ->
          r_engine :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Engine" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     storage_type = ( ! ) r_storage_type;
     vpc = ( ! ) r_vpc;
     availability_zones = ( ! ) r_availability_zones;
     license_model = ( ! ) r_license_model;
     db_instance_class = ( ! ) r_db_instance_class;
     engine_version = ( ! ) r_engine_version;
     engine = ( ! ) r_engine;
   }
    : orderable_db_instance_option)

let orderable_db_instance_options_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "OrderableDBInstanceOption"
    (fun i _ -> orderable_db_instance_option_of_xml i)
    ()

let orderable_db_instance_options_message_of_xml i =
  let r_marker = ref None in
  let r_orderable_db_instance_options = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Marker"; "OrderableDBInstanceOptions" ]
    (fun tag _ ->
      match tag with
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | "OrderableDBInstanceOptions" ->
          r_orderable_db_instance_options :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "OrderableDBInstanceOptions"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "OrderableDBInstanceOption"
                     (fun i _ -> orderable_db_instance_option_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     marker = ( ! ) r_marker;
     orderable_db_instance_options = ( ! ) r_orderable_db_instance_options;
   }
    : orderable_db_instance_options_message)

let modify_global_cluster_result_of_xml i =
  let r_global_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "GlobalCluster" ] (fun tag _ ->
      match tag with
      | "GlobalCluster" ->
          r_global_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalCluster"
                 (fun i _ -> global_cluster_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ global_cluster = ( ! ) r_global_cluster } : modify_global_cluster_result)

let modify_event_subscription_result_of_xml i =
  let r_event_subscription = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "EventSubscription" ] (fun tag _ ->
      match tag with
      | "EventSubscription" ->
          r_event_subscription :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventSubscription"
                 (fun i _ -> event_subscription_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ event_subscription = ( ! ) r_event_subscription } : modify_event_subscription_result)

let event_subscription_quota_exceeded_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : event_subscription_quota_exceeded_fault)

let modify_db_subnet_group_result_of_xml i =
  let r_db_subnet_group = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBSubnetGroup" ] (fun tag _ ->
      match tag with
      | "DBSubnetGroup" ->
          r_db_subnet_group :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBSubnetGroup"
                 (fun i _ -> db_subnet_group_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_subnet_group = ( ! ) r_db_subnet_group } : modify_db_subnet_group_result)

let db_subnet_quota_exceeded_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_subnet_quota_exceeded_fault)

let db_subnet_group_does_not_cover_enough_a_zs_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_subnet_group_does_not_cover_enough_a_zs)

let modify_db_instance_result_of_xml i =
  let r_db_instance = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBInstance" ] (fun tag _ ->
      match tag with
      | "DBInstance" ->
          r_db_instance :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstance"
                 (fun i _ -> db_instance_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_instance = ( ! ) r_db_instance } : modify_db_instance_result)

let invalid_db_security_group_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_db_security_group_state_fault)

let insufficient_db_instance_capacity_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : insufficient_db_instance_capacity_fault)

let db_upgrade_dependency_failure_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_upgrade_dependency_failure_fault)

let db_security_group_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_security_group_not_found_fault)

let db_instance_already_exists_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_instance_already_exists_fault)

let certificate_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : certificate_not_found_fault)

let authorization_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : authorization_not_found_fault)

let attribute_value_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "AttributeValue" (fun i _ -> string__of_xml i) ()

let db_cluster_snapshot_attribute_of_xml i =
  let r_attribute_values = ref None in
  let r_attribute_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "AttributeValues"; "AttributeName" ] (fun tag _ ->
      match tag with
      | "AttributeValues" ->
          r_attribute_values :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AttributeValues"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "AttributeValue"
                     (fun i _ -> string__of_xml i)
                     ())
                 ())
      | "AttributeName" ->
          r_attribute_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AttributeName" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ attribute_values = ( ! ) r_attribute_values; attribute_name = ( ! ) r_attribute_name }
    : db_cluster_snapshot_attribute)

let db_cluster_snapshot_attribute_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "DBClusterSnapshotAttribute"
    (fun i _ -> db_cluster_snapshot_attribute_of_xml i)
    ()

let db_cluster_snapshot_attributes_result_of_xml i =
  let r_db_cluster_snapshot_attributes = ref None in
  let r_db_cluster_snapshot_identifier = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "DBClusterSnapshotAttributes"; "DBClusterSnapshotIdentifier" ] (fun tag _ ->
      match tag with
      | "DBClusterSnapshotAttributes" ->
          r_db_cluster_snapshot_attributes :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterSnapshotAttributes"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "DBClusterSnapshotAttribute"
                     (fun i _ -> db_cluster_snapshot_attribute_of_xml i)
                     ())
                 ())
      | "DBClusterSnapshotIdentifier" ->
          r_db_cluster_snapshot_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterSnapshotIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     db_cluster_snapshot_attributes = ( ! ) r_db_cluster_snapshot_attributes;
     db_cluster_snapshot_identifier = ( ! ) r_db_cluster_snapshot_identifier;
   }
    : db_cluster_snapshot_attributes_result)

let modify_db_cluster_snapshot_attribute_result_of_xml i =
  let r_db_cluster_snapshot_attributes_result = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusterSnapshotAttributesResult" ] (fun tag _ ->
      match tag with
      | "DBClusterSnapshotAttributesResult" ->
          r_db_cluster_snapshot_attributes_result :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterSnapshotAttributesResult"
                 (fun i _ -> db_cluster_snapshot_attributes_result_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster_snapshot_attributes_result = ( ! ) r_db_cluster_snapshot_attributes_result }
    : modify_db_cluster_snapshot_attribute_result)

let modify_db_cluster_result_of_xml i =
  let r_db_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBCluster" ] (fun tag _ ->
      match tag with
      | "DBCluster" ->
          r_db_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBCluster" (fun i _ -> db_cluster_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster = ( ! ) r_db_cluster } : modify_db_cluster_result)

let invalid_db_subnet_group_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_db_subnet_group_state_fault)

let db_cluster_parameter_group_not_found_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_cluster_parameter_group_not_found_fault)

let invalid_event_subscription_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_event_subscription_state_fault)

let invalid_db_subnet_state_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : invalid_db_subnet_state_fault)

let instance_quota_exceeded_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : instance_quota_exceeded_fault)

let global_cluster_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "GlobalClusterMember" (fun i _ -> global_cluster_of_xml i) ()

let global_clusters_message_of_xml i =
  let r_global_clusters = ref None in
  let r_marker = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "GlobalClusters"; "Marker" ] (fun tag _ ->
      match tag with
      | "GlobalClusters" ->
          r_global_clusters :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalClusters"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "GlobalClusterMember"
                     (fun i _ -> global_cluster_of_xml i)
                     ())
                 ())
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ global_clusters = ( ! ) r_global_clusters; marker = ( ! ) r_marker } : global_clusters_message)

let global_cluster_quota_exceeded_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : global_cluster_quota_exceeded_fault)

let global_cluster_already_exists_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : global_cluster_already_exists_fault)

let failover_global_cluster_result_of_xml i =
  let r_global_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "GlobalCluster" ] (fun tag _ ->
      match tag with
      | "GlobalCluster" ->
          r_global_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalCluster"
                 (fun i _ -> global_cluster_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ global_cluster = ( ! ) r_global_cluster } : failover_global_cluster_result)

let failover_db_cluster_result_of_xml i =
  let r_db_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBCluster" ] (fun tag _ ->
      match tag with
      | "DBCluster" ->
          r_db_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBCluster" (fun i _ -> db_cluster_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster = ( ! ) r_db_cluster } : failover_db_cluster_result)

let event_of_xml i =
  let r_source_arn = ref None in
  let r_date = ref None in
  let r_event_categories = ref None in
  let r_message = ref None in
  let r_source_type = ref None in
  let r_source_identifier = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [ "SourceArn"; "Date"; "EventCategories"; "Message"; "SourceType"; "SourceIdentifier" ]
    (fun tag _ ->
      match tag with
      | "SourceArn" ->
          r_source_arn :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "SourceArn" (fun i _ -> string__of_xml i) ())
      | "Date" ->
          r_date :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Date" (fun i _ -> t_stamp_of_xml i) ())
      | "EventCategories" ->
          r_event_categories :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventCategories"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "EventCategory"
                     (fun i _ -> string__of_xml i)
                     ())
                 ())
      | "Message" ->
          r_message :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Message" (fun i _ -> string__of_xml i) ())
      | "SourceType" ->
          r_source_type :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SourceType"
                 (fun i _ -> source_type_of_xml i)
                 ())
      | "SourceIdentifier" ->
          r_source_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SourceIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     source_arn = ( ! ) r_source_arn;
     date = ( ! ) r_date;
     event_categories = ( ! ) r_event_categories;
     message = ( ! ) r_message;
     source_type = ( ! ) r_source_type;
     source_identifier = ( ! ) r_source_identifier;
   }
    : event)

let event_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "Event" (fun i _ -> event_of_xml i) ()

let events_message_of_xml i =
  let r_events = ref None in
  let r_marker = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Events"; "Marker" ] (fun tag _ ->
      match tag with
      | "Events" ->
          r_events :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Events"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "Event" (fun i _ -> event_of_xml i) ())
                 ())
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ events = ( ! ) r_events; marker = ( ! ) r_marker } : events_message)

let event_subscriptions_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "EventSubscription"
    (fun i _ -> event_subscription_of_xml i)
    ()

let event_subscriptions_message_of_xml i =
  let r_event_subscriptions_list = ref None in
  let r_marker = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "EventSubscriptionsList"; "Marker" ] (fun tag _ ->
      match tag with
      | "EventSubscriptionsList" ->
          r_event_subscriptions_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventSubscriptionsList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "EventSubscription"
                     (fun i _ -> event_subscription_of_xml i)
                     ())
                 ())
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ event_subscriptions_list = ( ! ) r_event_subscriptions_list; marker = ( ! ) r_marker }
    : event_subscriptions_message)

let event_categories_map_of_xml i =
  let r_event_categories = ref None in
  let r_source_type = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "EventCategories"; "SourceType" ] (fun tag _ ->
      match tag with
      | "EventCategories" ->
          r_event_categories :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventCategories"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "EventCategory"
                     (fun i _ -> string__of_xml i)
                     ())
                 ())
      | "SourceType" ->
          r_source_type :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "SourceType" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ event_categories = ( ! ) r_event_categories; source_type = ( ! ) r_source_type }
    : event_categories_map)

let event_categories_map_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "EventCategoriesMap"
    (fun i _ -> event_categories_map_of_xml i)
    ()

let event_categories_message_of_xml i =
  let r_event_categories_map_list = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "EventCategoriesMapList" ] (fun tag _ ->
      match tag with
      | "EventCategoriesMapList" ->
          r_event_categories_map_list :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventCategoriesMapList"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "EventCategoriesMap"
                     (fun i _ -> event_categories_map_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ event_categories_map_list = ( ! ) r_event_categories_map_list } : event_categories_message)

let engine_defaults_of_xml i =
  let r_parameters = ref None in
  let r_marker = ref None in
  let r_db_parameter_group_family = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Parameters"; "Marker"; "DBParameterGroupFamily" ]
    (fun tag _ ->
      match tag with
      | "Parameters" ->
          r_parameters :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Parameters"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "Parameter"
                     (fun i _ -> parameter_of_xml i)
                     ())
                 ())
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | "DBParameterGroupFamily" ->
          r_db_parameter_group_family :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBParameterGroupFamily"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     parameters = ( ! ) r_parameters;
     marker = ( ! ) r_marker;
     db_parameter_group_family = ( ! ) r_db_parameter_group_family;
   }
    : engine_defaults)

let describe_engine_default_cluster_parameters_result_of_xml i =
  let r_engine_defaults = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "EngineDefaults" ] (fun tag _ ->
      match tag with
      | "EngineDefaults" ->
          r_engine_defaults :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EngineDefaults"
                 (fun i _ -> engine_defaults_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ engine_defaults = ( ! ) r_engine_defaults }
    : describe_engine_default_cluster_parameters_result)

let db_subnet_groups_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "DBSubnetGroup" (fun i _ -> db_subnet_group_of_xml i) ()

let db_subnet_group_message_of_xml i =
  let r_db_subnet_groups = ref None in
  let r_marker = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBSubnetGroups"; "Marker" ] (fun tag _ ->
      match tag with
      | "DBSubnetGroups" ->
          r_db_subnet_groups :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBSubnetGroups"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "DBSubnetGroup"
                     (fun i _ -> db_subnet_group_of_xml i)
                     ())
                 ())
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_subnet_groups = ( ! ) r_db_subnet_groups; marker = ( ! ) r_marker }
    : db_subnet_group_message)

let db_instance_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "DBInstance" (fun i _ -> db_instance_of_xml i) ()

let db_instance_message_of_xml i =
  let r_db_instances = ref None in
  let r_marker = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBInstances"; "Marker" ] (fun tag _ ->
      match tag with
      | "DBInstances" ->
          r_db_instances :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstances"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "DBInstance"
                     (fun i _ -> db_instance_of_xml i)
                     ())
                 ())
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_instances = ( ! ) r_db_instances; marker = ( ! ) r_marker } : db_instance_message)

let ca_certificate_identifiers_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ()

let db_engine_version_of_xml i =
  let r_serverless_v2_features_support = ref None in
  let r_supports_certificate_rotation_without_restart = ref None in
  let r_supported_ca_certificate_identifiers = ref None in
  let r_supports_log_exports_to_cloudwatch_logs = ref None in
  let r_exportable_log_types = ref None in
  let r_valid_upgrade_target = ref None in
  let r_db_engine_version_description = ref None in
  let r_db_engine_description = ref None in
  let r_db_parameter_group_family = ref None in
  let r_engine_version = ref None in
  let r_engine = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "ServerlessV2FeaturesSupport";
      "SupportsCertificateRotationWithoutRestart";
      "SupportedCACertificateIdentifiers";
      "SupportsLogExportsToCloudwatchLogs";
      "ExportableLogTypes";
      "ValidUpgradeTarget";
      "DBEngineVersionDescription";
      "DBEngineDescription";
      "DBParameterGroupFamily";
      "EngineVersion";
      "Engine";
    ] (fun tag _ ->
      match tag with
      | "ServerlessV2FeaturesSupport" ->
          r_serverless_v2_features_support :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ServerlessV2FeaturesSupport"
                 (fun i _ -> serverless_v2_features_support_of_xml i)
                 ())
      | "SupportsCertificateRotationWithoutRestart" ->
          r_supports_certificate_rotation_without_restart :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SupportsCertificateRotationWithoutRestart"
                 (fun i _ -> boolean_optional_of_xml i)
                 ())
      | "SupportedCACertificateIdentifiers" ->
          r_supported_ca_certificate_identifiers :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SupportedCACertificateIdentifiers"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ())
                 ())
      | "SupportsLogExportsToCloudwatchLogs" ->
          r_supports_log_exports_to_cloudwatch_logs :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SupportsLogExportsToCloudwatchLogs"
                 (fun i _ -> boolean__of_xml i)
                 ())
      | "ExportableLogTypes" ->
          r_exportable_log_types :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ExportableLogTypes"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "member" (fun i _ -> string__of_xml i) ())
                 ())
      | "ValidUpgradeTarget" ->
          r_valid_upgrade_target :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ValidUpgradeTarget"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "UpgradeTarget"
                     (fun i _ -> upgrade_target_of_xml i)
                     ())
                 ())
      | "DBEngineVersionDescription" ->
          r_db_engine_version_description :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBEngineVersionDescription"
                 (fun i _ -> string__of_xml i)
                 ())
      | "DBEngineDescription" ->
          r_db_engine_description :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBEngineDescription"
                 (fun i _ -> string__of_xml i)
                 ())
      | "DBParameterGroupFamily" ->
          r_db_parameter_group_family :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBParameterGroupFamily"
                 (fun i _ -> string__of_xml i)
                 ())
      | "EngineVersion" ->
          r_engine_version :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EngineVersion" (fun i _ -> string__of_xml i) ())
      | "Engine" ->
          r_engine :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Engine" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     serverless_v2_features_support = ( ! ) r_serverless_v2_features_support;
     supports_certificate_rotation_without_restart =
       ( ! ) r_supports_certificate_rotation_without_restart;
     supported_ca_certificate_identifiers = ( ! ) r_supported_ca_certificate_identifiers;
     supports_log_exports_to_cloudwatch_logs = ( ! ) r_supports_log_exports_to_cloudwatch_logs;
     exportable_log_types = ( ! ) r_exportable_log_types;
     valid_upgrade_target = ( ! ) r_valid_upgrade_target;
     db_engine_version_description = ( ! ) r_db_engine_version_description;
     db_engine_description = ( ! ) r_db_engine_description;
     db_parameter_group_family = ( ! ) r_db_parameter_group_family;
     engine_version = ( ! ) r_engine_version;
     engine = ( ! ) r_engine;
   }
    : db_engine_version)

let db_engine_version_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "DBEngineVersion" (fun i _ -> db_engine_version_of_xml i) ()

let db_engine_version_message_of_xml i =
  let r_db_engine_versions = ref None in
  let r_marker = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBEngineVersions"; "Marker" ] (fun tag _ ->
      match tag with
      | "DBEngineVersions" ->
          r_db_engine_versions :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBEngineVersions"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "DBEngineVersion"
                     (fun i _ -> db_engine_version_of_xml i)
                     ())
                 ())
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_engine_versions = ( ! ) r_db_engine_versions; marker = ( ! ) r_marker }
    : db_engine_version_message)

let db_cluster_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "DBCluster" (fun i _ -> db_cluster_of_xml i) ()

let db_cluster_message_of_xml i =
  let r_db_clusters = ref None in
  let r_marker = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusters"; "Marker" ] (fun tag _ ->
      match tag with
      | "DBClusters" ->
          r_db_clusters :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusters"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "DBCluster"
                     (fun i _ -> db_cluster_of_xml i)
                     ())
                 ())
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_clusters = ( ! ) r_db_clusters; marker = ( ! ) r_marker } : db_cluster_message)

let db_cluster_snapshot_of_xml i =
  let r_storage_type = ref None in
  let r_source_db_cluster_snapshot_arn = ref None in
  let r_db_cluster_snapshot_arn = ref None in
  let r_kms_key_id = ref None in
  let r_storage_encrypted = ref None in
  let r_percent_progress = ref None in
  let r_snapshot_type = ref None in
  let r_engine_version = ref None in
  let r_master_username = ref None in
  let r_cluster_create_time = ref None in
  let r_vpc_id = ref None in
  let r_port = ref None in
  let r_status = ref None in
  let r_engine = ref None in
  let r_snapshot_create_time = ref None in
  let r_db_cluster_identifier = ref None in
  let r_db_cluster_snapshot_identifier = ref None in
  let r_availability_zones = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "StorageType";
      "SourceDBClusterSnapshotArn";
      "DBClusterSnapshotArn";
      "KmsKeyId";
      "StorageEncrypted";
      "PercentProgress";
      "SnapshotType";
      "EngineVersion";
      "MasterUsername";
      "ClusterCreateTime";
      "VpcId";
      "Port";
      "Status";
      "Engine";
      "SnapshotCreateTime";
      "DBClusterIdentifier";
      "DBClusterSnapshotIdentifier";
      "AvailabilityZones";
    ] (fun tag _ ->
      match tag with
      | "StorageType" ->
          r_storage_type :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StorageType" (fun i _ -> string__of_xml i) ())
      | "SourceDBClusterSnapshotArn" ->
          r_source_db_cluster_snapshot_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SourceDBClusterSnapshotArn"
                 (fun i _ -> string__of_xml i)
                 ())
      | "DBClusterSnapshotArn" ->
          r_db_cluster_snapshot_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterSnapshotArn"
                 (fun i _ -> string__of_xml i)
                 ())
      | "KmsKeyId" ->
          r_kms_key_id :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "KmsKeyId" (fun i _ -> string__of_xml i) ())
      | "StorageEncrypted" ->
          r_storage_encrypted :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "StorageEncrypted"
                 (fun i _ -> boolean__of_xml i)
                 ())
      | "PercentProgress" ->
          r_percent_progress :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "PercentProgress"
                 (fun i _ -> integer_of_xml i)
                 ())
      | "SnapshotType" ->
          r_snapshot_type :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SnapshotType" (fun i _ -> string__of_xml i) ())
      | "EngineVersion" ->
          r_engine_version :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EngineVersion" (fun i _ -> string__of_xml i) ())
      | "MasterUsername" ->
          r_master_username :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "MasterUsername"
                 (fun i _ -> string__of_xml i)
                 ())
      | "ClusterCreateTime" ->
          r_cluster_create_time :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ClusterCreateTime"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "VpcId" ->
          r_vpc_id :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "VpcId" (fun i _ -> string__of_xml i) ())
      | "Port" ->
          r_port :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Port" (fun i _ -> integer_of_xml i) ())
      | "Status" ->
          r_status :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Status" (fun i _ -> string__of_xml i) ())
      | "Engine" ->
          r_engine :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Engine" (fun i _ -> string__of_xml i) ())
      | "SnapshotCreateTime" ->
          r_snapshot_create_time :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "SnapshotCreateTime"
                 (fun i _ -> t_stamp_of_xml i)
                 ())
      | "DBClusterIdentifier" ->
          r_db_cluster_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | "DBClusterSnapshotIdentifier" ->
          r_db_cluster_snapshot_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterSnapshotIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | "AvailabilityZones" ->
          r_availability_zones :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "AvailabilityZones"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "AvailabilityZone"
                     (fun i _ -> string__of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     storage_type = ( ! ) r_storage_type;
     source_db_cluster_snapshot_arn = ( ! ) r_source_db_cluster_snapshot_arn;
     db_cluster_snapshot_arn = ( ! ) r_db_cluster_snapshot_arn;
     kms_key_id = ( ! ) r_kms_key_id;
     storage_encrypted = ( ! ) r_storage_encrypted;
     percent_progress = ( ! ) r_percent_progress;
     snapshot_type = ( ! ) r_snapshot_type;
     engine_version = ( ! ) r_engine_version;
     master_username = ( ! ) r_master_username;
     cluster_create_time = ( ! ) r_cluster_create_time;
     vpc_id = ( ! ) r_vpc_id;
     port = ( ! ) r_port;
     status = ( ! ) r_status;
     engine = ( ! ) r_engine;
     snapshot_create_time = ( ! ) r_snapshot_create_time;
     db_cluster_identifier = ( ! ) r_db_cluster_identifier;
     db_cluster_snapshot_identifier = ( ! ) r_db_cluster_snapshot_identifier;
     availability_zones = ( ! ) r_availability_zones;
   }
    : db_cluster_snapshot)

let db_cluster_snapshot_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "DBClusterSnapshot"
    (fun i _ -> db_cluster_snapshot_of_xml i)
    ()

let db_cluster_snapshot_message_of_xml i =
  let r_db_cluster_snapshots = ref None in
  let r_marker = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusterSnapshots"; "Marker" ] (fun tag _ ->
      match tag with
      | "DBClusterSnapshots" ->
          r_db_cluster_snapshots :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterSnapshots"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "DBClusterSnapshot"
                     (fun i _ -> db_cluster_snapshot_of_xml i)
                     ())
                 ())
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster_snapshots = ( ! ) r_db_cluster_snapshots; marker = ( ! ) r_marker }
    : db_cluster_snapshot_message)

let describe_db_cluster_snapshot_attributes_result_of_xml i =
  let r_db_cluster_snapshot_attributes_result = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusterSnapshotAttributesResult" ] (fun tag _ ->
      match tag with
      | "DBClusterSnapshotAttributesResult" ->
          r_db_cluster_snapshot_attributes_result :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterSnapshotAttributesResult"
                 (fun i _ -> db_cluster_snapshot_attributes_result_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster_snapshot_attributes_result = ( ! ) r_db_cluster_snapshot_attributes_result }
    : describe_db_cluster_snapshot_attributes_result)

let db_cluster_parameter_group_details_of_xml i =
  let r_marker = ref None in
  let r_parameters = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Marker"; "Parameters" ] (fun tag _ ->
      match tag with
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | "Parameters" ->
          r_parameters :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Parameters"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "Parameter"
                     (fun i _ -> parameter_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ marker = ( ! ) r_marker; parameters = ( ! ) r_parameters }
    : db_cluster_parameter_group_details)

let db_cluster_parameter_group_of_xml i =
  let r_db_cluster_parameter_group_arn = ref None in
  let r_description = ref None in
  let r_db_parameter_group_family = ref None in
  let r_db_cluster_parameter_group_name = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "DBClusterParameterGroupArn";
      "Description";
      "DBParameterGroupFamily";
      "DBClusterParameterGroupName";
    ] (fun tag _ ->
      match tag with
      | "DBClusterParameterGroupArn" ->
          r_db_cluster_parameter_group_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterParameterGroupArn"
                 (fun i _ -> string__of_xml i)
                 ())
      | "Description" ->
          r_description :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Description" (fun i _ -> string__of_xml i) ())
      | "DBParameterGroupFamily" ->
          r_db_parameter_group_family :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBParameterGroupFamily"
                 (fun i _ -> string__of_xml i)
                 ())
      | "DBClusterParameterGroupName" ->
          r_db_cluster_parameter_group_name :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterParameterGroupName"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     db_cluster_parameter_group_arn = ( ! ) r_db_cluster_parameter_group_arn;
     description = ( ! ) r_description;
     db_parameter_group_family = ( ! ) r_db_parameter_group_family;
     db_cluster_parameter_group_name = ( ! ) r_db_cluster_parameter_group_name;
   }
    : db_cluster_parameter_group)

let db_cluster_parameter_group_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "DBClusterParameterGroup"
    (fun i _ -> db_cluster_parameter_group_of_xml i)
    ()

let db_cluster_parameter_groups_message_of_xml i =
  let r_db_cluster_parameter_groups = ref None in
  let r_marker = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusterParameterGroups"; "Marker" ]
    (fun tag _ ->
      match tag with
      | "DBClusterParameterGroups" ->
          r_db_cluster_parameter_groups :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterParameterGroups"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "DBClusterParameterGroup"
                     (fun i _ -> db_cluster_parameter_group_of_xml i)
                     ())
                 ())
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster_parameter_groups = ( ! ) r_db_cluster_parameter_groups; marker = ( ! ) r_marker }
    : db_cluster_parameter_groups_message)

let certificate_of_xml i =
  let r_certificate_arn = ref None in
  let r_valid_till = ref None in
  let r_valid_from = ref None in
  let r_thumbprint = ref None in
  let r_certificate_type = ref None in
  let r_certificate_identifier = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i
    [
      "CertificateArn";
      "ValidTill";
      "ValidFrom";
      "Thumbprint";
      "CertificateType";
      "CertificateIdentifier";
    ] (fun tag _ ->
      match tag with
      | "CertificateArn" ->
          r_certificate_arn :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CertificateArn"
                 (fun i _ -> string__of_xml i)
                 ())
      | "ValidTill" ->
          r_valid_till :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "ValidTill" (fun i _ -> t_stamp_of_xml i) ())
      | "ValidFrom" ->
          r_valid_from :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "ValidFrom" (fun i _ -> t_stamp_of_xml i) ())
      | "Thumbprint" ->
          r_thumbprint :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Thumbprint" (fun i _ -> string__of_xml i) ())
      | "CertificateType" ->
          r_certificate_type :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CertificateType"
                 (fun i _ -> string__of_xml i)
                 ())
      | "CertificateIdentifier" ->
          r_certificate_identifier :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "CertificateIdentifier"
                 (fun i _ -> string__of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({
     certificate_arn = ( ! ) r_certificate_arn;
     valid_till = ( ! ) r_valid_till;
     valid_from = ( ! ) r_valid_from;
     thumbprint = ( ! ) r_thumbprint;
     certificate_type = ( ! ) r_certificate_type;
     certificate_identifier = ( ! ) r_certificate_identifier;
   }
    : certificate)

let certificate_list_of_xml i =
  Smaws_Lib.Xml.Parse.Read.sequences i "Certificate" (fun i _ -> certificate_of_xml i) ()

let certificate_message_of_xml i =
  let r_marker = ref None in
  let r_certificates = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "Marker"; "Certificates" ] (fun tag _ ->
      match tag with
      | "Marker" ->
          r_marker :=
            Some (Smaws_Lib.Xml.Parse.Read.sequence i "Marker" (fun i _ -> string__of_xml i) ())
      | "Certificates" ->
          r_certificates :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "Certificates"
                 (fun i _ ->
                   Smaws_Lib.Xml.Parse.Read.sequences i "Certificate"
                     (fun i _ -> certificate_of_xml i)
                     ())
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ marker = ( ! ) r_marker; certificates = ( ! ) r_certificates } : certificate_message)

let delete_global_cluster_result_of_xml i =
  let r_global_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "GlobalCluster" ] (fun tag _ ->
      match tag with
      | "GlobalCluster" ->
          r_global_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalCluster"
                 (fun i _ -> global_cluster_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ global_cluster = ( ! ) r_global_cluster } : delete_global_cluster_result)

let delete_event_subscription_result_of_xml i =
  let r_event_subscription = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "EventSubscription" ] (fun tag _ ->
      match tag with
      | "EventSubscription" ->
          r_event_subscription :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventSubscription"
                 (fun i _ -> event_subscription_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ event_subscription = ( ! ) r_event_subscription } : delete_event_subscription_result)

let delete_db_instance_result_of_xml i =
  let r_db_instance = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBInstance" ] (fun tag _ ->
      match tag with
      | "DBInstance" ->
          r_db_instance :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstance"
                 (fun i _ -> db_instance_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_instance = ( ! ) r_db_instance } : delete_db_instance_result)

let db_snapshot_already_exists_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_snapshot_already_exists_fault)

let delete_db_cluster_snapshot_result_of_xml i =
  let r_db_cluster_snapshot = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusterSnapshot" ] (fun tag _ ->
      match tag with
      | "DBClusterSnapshot" ->
          r_db_cluster_snapshot :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterSnapshot"
                 (fun i _ -> db_cluster_snapshot_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster_snapshot = ( ! ) r_db_cluster_snapshot } : delete_db_cluster_snapshot_result)

let delete_db_cluster_result_of_xml i =
  let r_db_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBCluster" ] (fun tag _ ->
      match tag with
      | "DBCluster" ->
          r_db_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBCluster" (fun i _ -> db_cluster_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster = ( ! ) r_db_cluster } : delete_db_cluster_result)

let db_cluster_snapshot_already_exists_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_cluster_snapshot_already_exists_fault)

let db_subnet_group_quota_exceeded_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_subnet_group_quota_exceeded_fault)

let db_subnet_group_already_exists_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_subnet_group_already_exists_fault)

let db_parameter_group_quota_exceeded_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_parameter_group_quota_exceeded_fault)

let db_parameter_group_already_exists_fault_of_xml i =
  let r_message = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "message" ] (fun tag _ ->
      match tag with
      | "message" ->
          r_message :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "message"
                 (fun i _ -> exception_message_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ message = ( ! ) r_message } : db_parameter_group_already_exists_fault)

let create_global_cluster_result_of_xml i =
  let r_global_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "GlobalCluster" ] (fun tag _ ->
      match tag with
      | "GlobalCluster" ->
          r_global_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "GlobalCluster"
                 (fun i _ -> global_cluster_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ global_cluster = ( ! ) r_global_cluster } : create_global_cluster_result)

let create_event_subscription_result_of_xml i =
  let r_event_subscription = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "EventSubscription" ] (fun tag _ ->
      match tag with
      | "EventSubscription" ->
          r_event_subscription :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventSubscription"
                 (fun i _ -> event_subscription_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ event_subscription = ( ! ) r_event_subscription } : create_event_subscription_result)

let create_db_subnet_group_result_of_xml i =
  let r_db_subnet_group = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBSubnetGroup" ] (fun tag _ ->
      match tag with
      | "DBSubnetGroup" ->
          r_db_subnet_group :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBSubnetGroup"
                 (fun i _ -> db_subnet_group_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_subnet_group = ( ! ) r_db_subnet_group } : create_db_subnet_group_result)

let create_db_instance_result_of_xml i =
  let r_db_instance = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBInstance" ] (fun tag _ ->
      match tag with
      | "DBInstance" ->
          r_db_instance :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBInstance"
                 (fun i _ -> db_instance_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_instance = ( ! ) r_db_instance } : create_db_instance_result)

let create_db_cluster_snapshot_result_of_xml i =
  let r_db_cluster_snapshot = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusterSnapshot" ] (fun tag _ ->
      match tag with
      | "DBClusterSnapshot" ->
          r_db_cluster_snapshot :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterSnapshot"
                 (fun i _ -> db_cluster_snapshot_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster_snapshot = ( ! ) r_db_cluster_snapshot } : create_db_cluster_snapshot_result)

let create_db_cluster_result_of_xml i =
  let r_db_cluster = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBCluster" ] (fun tag _ ->
      match tag with
      | "DBCluster" ->
          r_db_cluster :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBCluster" (fun i _ -> db_cluster_of_xml i) ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster = ( ! ) r_db_cluster } : create_db_cluster_result)

let create_db_cluster_parameter_group_result_of_xml i =
  let r_db_cluster_parameter_group = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusterParameterGroup" ] (fun tag _ ->
      match tag with
      | "DBClusterParameterGroup" ->
          r_db_cluster_parameter_group :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterParameterGroup"
                 (fun i _ -> db_cluster_parameter_group_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster_parameter_group = ( ! ) r_db_cluster_parameter_group }
    : create_db_cluster_parameter_group_result)

let copy_db_cluster_snapshot_result_of_xml i =
  let r_db_cluster_snapshot = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusterSnapshot" ] (fun tag _ ->
      match tag with
      | "DBClusterSnapshot" ->
          r_db_cluster_snapshot :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterSnapshot"
                 (fun i _ -> db_cluster_snapshot_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster_snapshot = ( ! ) r_db_cluster_snapshot } : copy_db_cluster_snapshot_result)

let copy_db_cluster_parameter_group_result_of_xml i =
  let r_db_cluster_parameter_group = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "DBClusterParameterGroup" ] (fun tag _ ->
      match tag with
      | "DBClusterParameterGroup" ->
          r_db_cluster_parameter_group :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "DBClusterParameterGroup"
                 (fun i _ -> db_cluster_parameter_group_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ db_cluster_parameter_group = ( ! ) r_db_cluster_parameter_group }
    : copy_db_cluster_parameter_group_result)

let apply_pending_maintenance_action_result_of_xml i =
  let r_resource_pending_maintenance_actions = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "ResourcePendingMaintenanceActions" ] (fun tag _ ->
      match tag with
      | "ResourcePendingMaintenanceActions" ->
          r_resource_pending_maintenance_actions :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "ResourcePendingMaintenanceActions"
                 (fun i _ -> resource_pending_maintenance_actions_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ resource_pending_maintenance_actions = ( ! ) r_resource_pending_maintenance_actions }
    : apply_pending_maintenance_action_result)

let add_source_identifier_to_subscription_result_of_xml i =
  let r_event_subscription = ref None in
  Smaws_Lib.Xml.Parse.Structure.scanSequence i [ "EventSubscription" ] (fun tag _ ->
      match tag with
      | "EventSubscription" ->
          r_event_subscription :=
            Some
              (Smaws_Lib.Xml.Parse.Read.sequence i "EventSubscription"
                 (fun i _ -> event_subscription_of_xml i)
                 ())
      | _ -> Smaws_Lib.Xml.Parse.Read.skip_element i);
  ({ event_subscription = ( ! ) r_event_subscription }
    : add_source_identifier_to_subscription_result)
