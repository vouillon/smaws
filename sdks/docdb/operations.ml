open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module AddSourceIdentifierToSubscription = struct
  let error_to_string = function
    | `SourceNotFoundFault _ -> "com.amazonaws.docdb#SourceNotFoundFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.docdb#SubscriptionNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "SourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:source_not_found_fault_of_xml
        with
        | Ok s -> `SourceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubscriptionNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subscription_not_found_fault_of_xml
        with
        | Ok s -> `SubscriptionNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : add_source_identifier_to_subscription_message) -> [])
      ~input_serializer:(fun (request : add_source_identifier_to_subscription_message) ->
        add_source_identifier_to_subscription_message_to_query [] request)
      ~action:"AddSourceIdentifierToSubscription"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:add_source_identifier_to_subscription_result_of_xml ~error_deserializer

  let request context (request : add_source_identifier_to_subscription_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_source_identifier_to_subscription_message) =
    Smaws_Lib.Direct.call context operation request
end

module AddTagsToResource = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.docdb#DBInstanceNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBSnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : add_tags_to_resource_message) -> [])
      ~input_serializer:(fun (request : add_tags_to_resource_message) ->
        add_tags_to_resource_message_to_query [] request)
      ~action:"AddTagsToResource" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : add_tags_to_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_to_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module ApplyPendingMaintenanceAction = struct
  let error_to_string = function
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.docdb#InvalidDBInstanceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.docdb#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ResourceNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_fault_of_xml
        with
        | Ok s -> `ResourceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : apply_pending_maintenance_action_message) -> [])
      ~input_serializer:(fun (request : apply_pending_maintenance_action_message) ->
        apply_pending_maintenance_action_message_to_query [] request)
      ~action:"ApplyPendingMaintenanceAction"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:apply_pending_maintenance_action_result_of_xml ~error_deserializer

  let request context (request : apply_pending_maintenance_action_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : apply_pending_maintenance_action_message) =
    Smaws_Lib.Direct.call context operation request
end

module CopyDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupAlreadyExistsFault _ ->
        "com.amazonaws.docdb#DBParameterGroupAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.docdb#DBParameterGroupNotFoundFault"
    | `DBParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.docdb#DBParameterGroupQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBParameterGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_already_exists_fault_of_xml
        with
        | Ok s -> `DBParameterGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBParameterGroupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBParameterGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : copy_db_cluster_parameter_group_message) -> [])
      ~input_serializer:(fun (request : copy_db_cluster_parameter_group_message) ->
        copy_db_cluster_parameter_group_message_to_query [] request)
      ~action:"CopyDBClusterParameterGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:copy_db_cluster_parameter_group_result_of_xml
      ~error_deserializer

  let request context (request : copy_db_cluster_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_db_cluster_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CopyDBClusterSnapshot = struct
  let error_to_string = function
    | `DBClusterSnapshotAlreadyExistsFault _ ->
        "com.amazonaws.docdb#DBClusterSnapshotAlreadyExistsFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBClusterSnapshotNotFoundFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.docdb#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.docdb#KMSKeyNotAccessibleFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.docdb#SnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterSnapshotAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `SnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : copy_db_cluster_snapshot_message) -> [])
      ~input_serializer:(fun (request : copy_db_cluster_snapshot_message) ->
        copy_db_cluster_snapshot_message_to_query [] request)
      ~action:"CopyDBClusterSnapshot" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:copy_db_cluster_snapshot_result_of_xml ~error_deserializer

  let request context (request : copy_db_cluster_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_db_cluster_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBCluster = struct
  let error_to_string = function
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.docdb#DBClusterAlreadyExistsFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.docdb#DBClusterParameterGroupNotFoundFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.docdb#DBClusterQuotaExceededFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.docdb#DBInstanceNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.docdb#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.docdb#DBSubnetGroupNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.docdb#GlobalClusterNotFoundFault"
    | `InsufficientStorageClusterCapacityFault _ ->
        "com.amazonaws.docdb#InsufficientStorageClusterCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.docdb#InvalidDBInstanceStateFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.docdb#InvalidDBSubnetGroupStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.docdb#InvalidGlobalClusterStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.docdb#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.docdb#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.docdb#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.docdb#NetworkTypeNotSupported"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.docdb#StorageQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_already_exists_fault_of_xml
        with
        | Ok s -> `DBClusterAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBClusterQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupDoesNotCoverEnoughAZs" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_does_not_cover_enough_a_zs_of_xml
        with
        | Ok s -> `DBSubnetGroupDoesNotCoverEnoughAZs s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "GlobalClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_not_found_fault_of_xml
        with
        | Ok s -> `GlobalClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientStorageClusterCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_storage_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientStorageClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSubnetGroupStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_subnet_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSubnetGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSubnet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_subnet_of_xml
        with
        | Ok s -> `InvalidSubnet s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NetworkTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:network_type_not_supported_of_xml
        with
        | Ok s -> `NetworkTypeNotSupported s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StorageQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_quota_exceeded_fault_of_xml
        with
        | Ok s -> `StorageQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_db_cluster_message) -> [])
      ~input_serializer:(fun (request : create_db_cluster_message) ->
        create_db_cluster_message_to_query [] request)
      ~action:"CreateDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:create_db_cluster_result_of_xml ~error_deserializer

  let request context (request : create_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupAlreadyExistsFault _ ->
        "com.amazonaws.docdb#DBParameterGroupAlreadyExistsFault"
    | `DBParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.docdb#DBParameterGroupQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBParameterGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_already_exists_fault_of_xml
        with
        | Ok s -> `DBParameterGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBParameterGroupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBParameterGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_db_cluster_parameter_group_message) -> [])
      ~input_serializer:(fun (request : create_db_cluster_parameter_group_message) ->
        create_db_cluster_parameter_group_message_to_query [] request)
      ~action:"CreateDBClusterParameterGroup"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:create_db_cluster_parameter_group_result_of_xml ~error_deserializer

  let request context (request : create_db_cluster_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_cluster_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBClusterSnapshot = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `DBClusterSnapshotAlreadyExistsFault _ ->
        "com.amazonaws.docdb#DBClusterSnapshotAlreadyExistsFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.docdb#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.docdb#SnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterSnapshotAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `SnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_db_cluster_snapshot_message) -> [])
      ~input_serializer:(fun (request : create_db_cluster_snapshot_message) ->
        create_db_cluster_snapshot_message_to_query [] request)
      ~action:"CreateDBClusterSnapshot" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_db_cluster_snapshot_result_of_xml ~error_deserializer

  let request context (request : create_db_cluster_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_cluster_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBInstance = struct
  let error_to_string = function
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.docdb#AuthorizationNotFoundFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.docdb#DBInstanceAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.docdb#DBParameterGroupNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.docdb#DBSecurityGroupNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.docdb#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.docdb#DBSubnetGroupNotFoundFault"
    | `InstanceQuotaExceededFault _ -> "com.amazonaws.docdb#InstanceQuotaExceededFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.docdb#InsufficientDBInstanceCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.docdb#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.docdb#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.docdb#KMSKeyNotAccessibleFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.docdb#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.docdb#StorageTypeNotSupportedFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_not_found_fault_of_xml
        with
        | Ok s -> `AuthorizationNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBInstanceAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_already_exists_fault_of_xml
        with
        | Ok s -> `DBInstanceAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_security_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupDoesNotCoverEnoughAZs" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_does_not_cover_enough_a_zs_of_xml
        with
        | Ok s -> `DBSubnetGroupDoesNotCoverEnoughAZs s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InstanceQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:instance_quota_exceeded_fault_of_xml
        with
        | Ok s -> `InstanceQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientDBInstanceCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_db_instance_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientDBInstanceCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSubnet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_subnet_of_xml
        with
        | Ok s -> `InvalidSubnet s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StorageQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_quota_exceeded_fault_of_xml
        with
        | Ok s -> `StorageQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StorageTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_type_not_supported_fault_of_xml
        with
        | Ok s -> `StorageTypeNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_db_instance_message) -> [])
      ~input_serializer:(fun (request : create_db_instance_message) ->
        create_db_instance_message_to_query [] request)
      ~action:"CreateDBInstance" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:create_db_instance_result_of_xml ~error_deserializer

  let request context (request : create_db_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBSubnetGroup = struct
  let error_to_string = function
    | `DBSubnetGroupAlreadyExistsFault _ -> "com.amazonaws.docdb#DBSubnetGroupAlreadyExistsFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.docdb#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupQuotaExceededFault _ -> "com.amazonaws.docdb#DBSubnetGroupQuotaExceededFault"
    | `DBSubnetQuotaExceededFault _ -> "com.amazonaws.docdb#DBSubnetQuotaExceededFault"
    | `InvalidSubnet _ -> "com.amazonaws.docdb#InvalidSubnet"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBSubnetGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_already_exists_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupDoesNotCoverEnoughAZs" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_does_not_cover_enough_a_zs_of_xml
        with
        | Ok s -> `DBSubnetGroupDoesNotCoverEnoughAZs s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBSubnetQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSubnet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_subnet_of_xml
        with
        | Ok s -> `InvalidSubnet s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_db_subnet_group_message) -> [])
      ~input_serializer:(fun (request : create_db_subnet_group_message) ->
        create_db_subnet_group_message_to_query [] request)
      ~action:"CreateDBSubnetGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_db_subnet_group_result_of_xml ~error_deserializer

  let request context (request : create_db_subnet_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_subnet_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateEventSubscription = struct
  let error_to_string = function
    | `EventSubscriptionQuotaExceededFault _ ->
        "com.amazonaws.docdb#EventSubscriptionQuotaExceededFault"
    | `SNSInvalidTopicFault _ -> "com.amazonaws.docdb#SNSInvalidTopicFault"
    | `SNSNoAuthorizationFault _ -> "com.amazonaws.docdb#SNSNoAuthorizationFault"
    | `SNSTopicArnNotFoundFault _ -> "com.amazonaws.docdb#SNSTopicArnNotFoundFault"
    | `SourceNotFoundFault _ -> "com.amazonaws.docdb#SourceNotFoundFault"
    | `SubscriptionAlreadyExistFault _ -> "com.amazonaws.docdb#SubscriptionAlreadyExistFault"
    | `SubscriptionCategoryNotFoundFault _ ->
        "com.amazonaws.docdb#SubscriptionCategoryNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "EventSubscriptionQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:event_subscription_quota_exceeded_fault_of_xml
        with
        | Ok s -> `EventSubscriptionQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SNSInvalidTopic" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:sns_invalid_topic_fault_of_xml
        with
        | Ok s -> `SNSInvalidTopicFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SNSNoAuthorization" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:sns_no_authorization_fault_of_xml
        with
        | Ok s -> `SNSNoAuthorizationFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SNSTopicArnNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:sns_topic_arn_not_found_fault_of_xml
        with
        | Ok s -> `SNSTopicArnNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:source_not_found_fault_of_xml
        with
        | Ok s -> `SourceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubscriptionAlreadyExist" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subscription_already_exist_fault_of_xml
        with
        | Ok s -> `SubscriptionAlreadyExistFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubscriptionCategoryNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subscription_category_not_found_fault_of_xml
        with
        | Ok s -> `SubscriptionCategoryNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_event_subscription_message) -> [])
      ~input_serializer:(fun (request : create_event_subscription_message) ->
        create_event_subscription_message_to_query [] request)
      ~action:"CreateEventSubscription" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_event_subscription_result_of_xml ~error_deserializer

  let request context (request : create_event_subscription_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_event_subscription_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGlobalCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `GlobalClusterAlreadyExistsFault _ -> "com.amazonaws.docdb#GlobalClusterAlreadyExistsFault"
    | `GlobalClusterQuotaExceededFault _ -> "com.amazonaws.docdb#GlobalClusterQuotaExceededFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "GlobalClusterAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_already_exists_fault_of_xml
        with
        | Ok s -> `GlobalClusterAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "GlobalClusterQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_quota_exceeded_fault_of_xml
        with
        | Ok s -> `GlobalClusterQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_global_cluster_message) -> [])
      ~input_serializer:(fun (request : create_global_cluster_message) ->
        create_global_cluster_message_to_query [] request)
      ~action:"CreateGlobalCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_global_cluster_result_of_xml ~error_deserializer

  let request context (request : create_global_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_global_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `DBClusterSnapshotAlreadyExistsFault _ ->
        "com.amazonaws.docdb#DBClusterSnapshotAlreadyExistsFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.docdb#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.docdb#SnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterSnapshotAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `SnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_cluster_message) -> [])
      ~input_serializer:(fun (request : delete_db_cluster_message) ->
        delete_db_cluster_message_to_query [] request)
      ~action:"DeleteDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:delete_db_cluster_result_of_xml ~error_deserializer

  let request context (request : delete_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.docdb#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ ->
        "com.amazonaws.docdb#InvalidDBParameterGroupStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBParameterGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_parameter_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBParameterGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_cluster_parameter_group_message) -> [])
      ~input_serializer:(fun (request : delete_db_cluster_parameter_group_message) ->
        delete_db_cluster_parameter_group_message_to_query [] request)
      ~action:"DeleteDBClusterParameterGroup"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_db_cluster_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_cluster_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBClusterSnapshot = struct
  let error_to_string = function
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBClusterSnapshotNotFoundFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.docdb#InvalidDBClusterSnapshotStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_cluster_snapshot_message) -> [])
      ~input_serializer:(fun (request : delete_db_cluster_snapshot_message) ->
        delete_db_cluster_snapshot_message_to_query [] request)
      ~action:"DeleteDBClusterSnapshot" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:delete_db_cluster_snapshot_result_of_xml ~error_deserializer

  let request context (request : delete_db_cluster_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_cluster_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBInstance = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.docdb#DBInstanceNotFoundFault"
    | `DBSnapshotAlreadyExistsFault _ -> "com.amazonaws.docdb#DBSnapshotAlreadyExistsFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.docdb#InvalidDBInstanceStateFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.docdb#SnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `DBSnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `SnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_instance_message) -> [])
      ~input_serializer:(fun (request : delete_db_instance_message) ->
        delete_db_instance_message_to_query [] request)
      ~action:"DeleteDBInstance" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:delete_db_instance_result_of_xml ~error_deserializer

  let request context (request : delete_db_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBSubnetGroup = struct
  let error_to_string = function
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.docdb#DBSubnetGroupNotFoundFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.docdb#InvalidDBSubnetGroupStateFault"
    | `InvalidDBSubnetStateFault _ -> "com.amazonaws.docdb#InvalidDBSubnetStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSubnetGroupStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_subnet_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSubnetGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSubnetStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_subnet_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSubnetStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_subnet_group_message) -> [])
      ~input_serializer:(fun (request : delete_db_subnet_group_message) ->
        delete_db_subnet_group_message_to_query [] request)
      ~action:"DeleteDBSubnetGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_db_subnet_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_subnet_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteEventSubscription = struct
  let error_to_string = function
    | `InvalidEventSubscriptionStateFault _ ->
        "com.amazonaws.docdb#InvalidEventSubscriptionStateFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.docdb#SubscriptionNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidEventSubscriptionState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_event_subscription_state_fault_of_xml
        with
        | Ok s -> `InvalidEventSubscriptionStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubscriptionNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subscription_not_found_fault_of_xml
        with
        | Ok s -> `SubscriptionNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_event_subscription_message) -> [])
      ~input_serializer:(fun (request : delete_event_subscription_message) ->
        delete_event_subscription_message_to_query [] request)
      ~action:"DeleteEventSubscription" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:delete_event_subscription_result_of_xml ~error_deserializer

  let request context (request : delete_event_subscription_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_event_subscription_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGlobalCluster = struct
  let error_to_string = function
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.docdb#GlobalClusterNotFoundFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.docdb#InvalidGlobalClusterStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_not_found_fault_of_xml
        with
        | Ok s -> `GlobalClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_global_cluster_message) -> [])
      ~input_serializer:(fun (request : delete_global_cluster_message) ->
        delete_global_cluster_message_to_query [] request)
      ~action:"DeleteGlobalCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:delete_global_cluster_result_of_xml ~error_deserializer

  let request context (request : delete_global_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_global_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCertificates = struct
  let error_to_string = function
    | `CertificateNotFoundFault _ -> "com.amazonaws.docdb#CertificateNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CertificateNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:certificate_not_found_fault_of_xml
        with
        | Ok s -> `CertificateNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_certificates_message) -> [])
      ~input_serializer:(fun (request : describe_certificates_message) ->
        describe_certificates_message_to_query [] request)
      ~action:"DescribeCertificates" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:certificate_message_of_xml ~error_deserializer

  let request context (request : describe_certificates_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_certificates_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_certificates_message) (output : certificate_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_certificates_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : certificate_message) =
    match output.certificates with Some items -> items | None -> []
end

module DescribeDBClusterParameterGroups = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.docdb#DBParameterGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_cluster_parameter_groups_message) -> [])
      ~input_serializer:(fun (request : describe_db_cluster_parameter_groups_message) ->
        describe_db_cluster_parameter_groups_message_to_query [] request)
      ~action:"DescribeDBClusterParameterGroups"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_cluster_parameter_groups_message_of_xml ~error_deserializer

  let request context (request : describe_db_cluster_parameter_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_cluster_parameter_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_cluster_parameter_groups_message)
          (output : db_cluster_parameter_groups_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_cluster_parameter_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_cluster_parameter_groups_message) =
    match output.db_cluster_parameter_groups with Some items -> items | None -> []
end

module DescribeDBClusterParameters = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.docdb#DBParameterGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_cluster_parameters_message) -> [])
      ~input_serializer:(fun (request : describe_db_cluster_parameters_message) ->
        describe_db_cluster_parameters_message_to_query [] request)
      ~action:"DescribeDBClusterParameters" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_cluster_parameter_group_details_of_xml ~error_deserializer

  let request context (request : describe_db_cluster_parameters_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_cluster_parameters_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_cluster_parameters_message)
          (output : db_cluster_parameter_group_details)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_cluster_parameters_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_cluster_parameter_group_details) =
    match output.parameters with Some items -> items | None -> []
end

module DescribeDBClusterSnapshotAttributes = struct
  let error_to_string = function
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBClusterSnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_cluster_snapshot_attributes_message) -> [])
      ~input_serializer:(fun (request : describe_db_cluster_snapshot_attributes_message) ->
        describe_db_cluster_snapshot_attributes_message_to_query [] request)
      ~action:"DescribeDBClusterSnapshotAttributes"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:describe_db_cluster_snapshot_attributes_result_of_xml ~error_deserializer

  let request context (request : describe_db_cluster_snapshot_attributes_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_cluster_snapshot_attributes_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDBClusterSnapshots = struct
  let error_to_string = function
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBClusterSnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_cluster_snapshots_message) -> [])
      ~input_serializer:(fun (request : describe_db_cluster_snapshots_message) ->
        describe_db_cluster_snapshots_message_to_query [] request)
      ~action:"DescribeDBClusterSnapshots" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_cluster_snapshot_message_of_xml ~error_deserializer

  let request context (request : describe_db_cluster_snapshots_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_cluster_snapshots_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_cluster_snapshots_message)
          (output : db_cluster_snapshot_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_cluster_snapshots_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_cluster_snapshot_message) =
    match output.db_cluster_snapshots with Some items -> items | None -> []
end

module DescribeDBClusters = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_clusters_message) -> [])
      ~input_serializer:(fun (request : describe_db_clusters_message) ->
        describe_db_clusters_message_to_query [] request)
      ~action:"DescribeDBClusters" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_cluster_message_of_xml ~error_deserializer

  let request context (request : describe_db_clusters_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_clusters_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_clusters_message) (output : db_cluster_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_clusters_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_cluster_message) =
    match output.db_clusters with Some items -> items | None -> []
end

module DescribeDBEngineVersions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_engine_versions_message) -> [])
      ~input_serializer:(fun (request : describe_db_engine_versions_message) ->
        describe_db_engine_versions_message_to_query [] request)
      ~action:"DescribeDBEngineVersions" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_engine_version_message_of_xml ~error_deserializer

  let request context (request : describe_db_engine_versions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_engine_versions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_engine_versions_message) (output : db_engine_version_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_engine_versions_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_engine_version_message) =
    match output.db_engine_versions with Some items -> items | None -> []
end

module DescribeDBInstances = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.docdb#DBInstanceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_instances_message) -> [])
      ~input_serializer:(fun (request : describe_db_instances_message) ->
        describe_db_instances_message_to_query [] request)
      ~action:"DescribeDBInstances" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_instance_message_of_xml ~error_deserializer

  let request context (request : describe_db_instances_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_instances_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_instances_message) (output : db_instance_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_instances_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_instance_message) =
    match output.db_instances with Some items -> items | None -> []
end

module DescribeDBSubnetGroups = struct
  let error_to_string = function
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.docdb#DBSubnetGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_subnet_groups_message) -> [])
      ~input_serializer:(fun (request : describe_db_subnet_groups_message) ->
        describe_db_subnet_groups_message_to_query [] request)
      ~action:"DescribeDBSubnetGroups" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_subnet_group_message_of_xml ~error_deserializer

  let request context (request : describe_db_subnet_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_subnet_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_subnet_groups_message) (output : db_subnet_group_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_subnet_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_subnet_group_message) =
    match output.db_subnet_groups with Some items -> items | None -> []
end

module DescribeEngineDefaultClusterParameters = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_engine_default_cluster_parameters_message) -> [])
      ~input_serializer:(fun (request : describe_engine_default_cluster_parameters_message) ->
        describe_engine_default_cluster_parameters_message_to_query [] request)
      ~action:"DescribeEngineDefaultClusterParameters"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:describe_engine_default_cluster_parameters_result_of_xml
      ~error_deserializer

  let request context (request : describe_engine_default_cluster_parameters_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_engine_default_cluster_parameters_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEventCategories = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_event_categories_message) -> [])
      ~input_serializer:(fun (request : describe_event_categories_message) ->
        describe_event_categories_message_to_query [] request)
      ~action:"DescribeEventCategories" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:event_categories_message_of_xml ~error_deserializer

  let request context (request : describe_event_categories_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_categories_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeEventSubscriptions = struct
  let error_to_string = function
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.docdb#SubscriptionNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "SubscriptionNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subscription_not_found_fault_of_xml
        with
        | Ok s -> `SubscriptionNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_event_subscriptions_message) -> [])
      ~input_serializer:(fun (request : describe_event_subscriptions_message) ->
        describe_event_subscriptions_message_to_query [] request)
      ~action:"DescribeEventSubscriptions" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:event_subscriptions_message_of_xml ~error_deserializer

  let request context (request : describe_event_subscriptions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_event_subscriptions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_event_subscriptions_message)
          (output : event_subscriptions_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_event_subscriptions_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : event_subscriptions_message) =
    match output.event_subscriptions_list with Some items -> items | None -> []
end

module DescribeEvents = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_events_message) -> [])
      ~input_serializer:(fun (request : describe_events_message) ->
        describe_events_message_to_query [] request)
      ~action:"DescribeEvents" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:events_message_of_xml ~error_deserializer

  let request context (request : describe_events_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_events_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_events_message) (output : events_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_events_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : events_message) = match output.events with Some items -> items | None -> []
end

module DescribeGlobalClusters = struct
  let error_to_string = function
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.docdb#GlobalClusterNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_not_found_fault_of_xml
        with
        | Ok s -> `GlobalClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_global_clusters_message) -> [])
      ~input_serializer:(fun (request : describe_global_clusters_message) ->
        describe_global_clusters_message_to_query [] request)
      ~action:"DescribeGlobalClusters" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:global_clusters_message_of_xml ~error_deserializer

  let request context (request : describe_global_clusters_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_global_clusters_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_global_clusters_message) (output : global_clusters_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_global_clusters_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : global_clusters_message) =
    match output.global_clusters with Some items -> items | None -> []
end

module DescribeOrderableDBInstanceOptions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_orderable_db_instance_options_message) -> [])
      ~input_serializer:(fun (request : describe_orderable_db_instance_options_message) ->
        describe_orderable_db_instance_options_message_to_query [] request)
      ~action:"DescribeOrderableDBInstanceOptions"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:orderable_db_instance_options_message_of_xml ~error_deserializer

  let request context (request : describe_orderable_db_instance_options_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_orderable_db_instance_options_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_orderable_db_instance_options_message)
          (output : orderable_db_instance_options_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_orderable_db_instance_options_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : orderable_db_instance_options_message) =
    match output.orderable_db_instance_options with Some items -> items | None -> []
end

module DescribePendingMaintenanceActions = struct
  let error_to_string = function
    | `ResourceNotFoundFault _ -> "com.amazonaws.docdb#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ResourceNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:resource_not_found_fault_of_xml
        with
        | Ok s -> `ResourceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_pending_maintenance_actions_message) -> [])
      ~input_serializer:(fun (request : describe_pending_maintenance_actions_message) ->
        describe_pending_maintenance_actions_message_to_query [] request)
      ~action:"DescribePendingMaintenanceActions"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:pending_maintenance_actions_message_of_xml ~error_deserializer

  let request context (request : describe_pending_maintenance_actions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_pending_maintenance_actions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_pending_maintenance_actions_message)
          (output : pending_maintenance_actions_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_pending_maintenance_actions_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : pending_maintenance_actions_message) =
    match output.pending_maintenance_actions with Some items -> items | None -> []
end

module FailoverDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.docdb#InvalidDBInstanceStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : failover_db_cluster_message) -> [])
      ~input_serializer:(fun (request : failover_db_cluster_message) ->
        failover_db_cluster_message_to_query [] request)
      ~action:"FailoverDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:failover_db_cluster_result_of_xml ~error_deserializer

  let request context (request : failover_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : failover_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module FailoverGlobalCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.docdb#GlobalClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.docdb#InvalidGlobalClusterStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "GlobalClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_not_found_fault_of_xml
        with
        | Ok s -> `GlobalClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : failover_global_cluster_message) -> [])
      ~input_serializer:(fun (request : failover_global_cluster_message) ->
        failover_global_cluster_message_to_query [] request)
      ~action:"FailoverGlobalCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:failover_global_cluster_result_of_xml ~error_deserializer

  let request context (request : failover_global_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : failover_global_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.docdb#DBInstanceNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBSnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_message) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_message) ->
        list_tags_for_resource_message_to_query [] request)
      ~action:"ListTagsForResource" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:tag_list_message_of_xml ~error_deserializer

  let request context (request : list_tags_for_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBCluster = struct
  let error_to_string = function
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.docdb#DBClusterAlreadyExistsFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.docdb#DBClusterParameterGroupNotFoundFault"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.docdb#DBSubnetGroupNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.docdb#InvalidDBInstanceStateFault"
    | `InvalidDBSecurityGroupStateFault _ -> "com.amazonaws.docdb#InvalidDBSecurityGroupStateFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.docdb#InvalidDBSubnetGroupStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.docdb#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.docdb#InvalidVPCNetworkStateFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.docdb#NetworkTypeNotSupported"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.docdb#StorageQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_already_exists_fault_of_xml
        with
        | Ok s -> `DBClusterAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSecurityGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_security_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSecurityGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSubnetGroupStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_subnet_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSubnetGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSubnet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_subnet_of_xml
        with
        | Ok s -> `InvalidSubnet s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NetworkTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:network_type_not_supported_of_xml
        with
        | Ok s -> `NetworkTypeNotSupported s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StorageQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_quota_exceeded_fault_of_xml
        with
        | Ok s -> `StorageQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_db_cluster_message) -> [])
      ~input_serializer:(fun (request : modify_db_cluster_message) ->
        modify_db_cluster_message_to_query [] request)
      ~action:"ModifyDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:modify_db_cluster_result_of_xml ~error_deserializer

  let request context (request : modify_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.docdb#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ ->
        "com.amazonaws.docdb#InvalidDBParameterGroupStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBParameterGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_parameter_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBParameterGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_db_cluster_parameter_group_message) -> [])
      ~input_serializer:(fun (request : modify_db_cluster_parameter_group_message) ->
        modify_db_cluster_parameter_group_message_to_query [] request)
      ~action:"ModifyDBClusterParameterGroup"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_cluster_parameter_group_name_message_of_xml ~error_deserializer

  let request context (request : modify_db_cluster_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_cluster_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBClusterSnapshotAttribute = struct
  let error_to_string = function
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBClusterSnapshotNotFoundFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.docdb#InvalidDBClusterSnapshotStateFault"
    | `SharedSnapshotQuotaExceededFault _ -> "com.amazonaws.docdb#SharedSnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SharedSnapshotQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:shared_snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `SharedSnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_db_cluster_snapshot_attribute_message) -> [])
      ~input_serializer:(fun (request : modify_db_cluster_snapshot_attribute_message) ->
        modify_db_cluster_snapshot_attribute_message_to_query [] request)
      ~action:"ModifyDBClusterSnapshotAttribute"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:modify_db_cluster_snapshot_attribute_result_of_xml ~error_deserializer

  let request context (request : modify_db_cluster_snapshot_attribute_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_cluster_snapshot_attribute_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBInstance = struct
  let error_to_string = function
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.docdb#AuthorizationNotFoundFault"
    | `CertificateNotFoundFault _ -> "com.amazonaws.docdb#CertificateNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.docdb#DBInstanceAlreadyExistsFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.docdb#DBInstanceNotFoundFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.docdb#DBParameterGroupNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.docdb#DBSecurityGroupNotFoundFault"
    | `DBUpgradeDependencyFailureFault _ -> "com.amazonaws.docdb#DBUpgradeDependencyFailureFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.docdb#InsufficientDBInstanceCapacityFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.docdb#InvalidDBInstanceStateFault"
    | `InvalidDBSecurityGroupStateFault _ -> "com.amazonaws.docdb#InvalidDBSecurityGroupStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.docdb#InvalidVPCNetworkStateFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.docdb#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.docdb#StorageTypeNotSupportedFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_not_found_fault_of_xml
        with
        | Ok s -> `AuthorizationNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CertificateNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:certificate_not_found_fault_of_xml
        with
        | Ok s -> `CertificateNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBInstanceAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_already_exists_fault_of_xml
        with
        | Ok s -> `DBInstanceAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_security_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBUpgradeDependencyFailure" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_upgrade_dependency_failure_fault_of_xml
        with
        | Ok s -> `DBUpgradeDependencyFailureFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientDBInstanceCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_db_instance_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientDBInstanceCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSecurityGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_security_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSecurityGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StorageQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_quota_exceeded_fault_of_xml
        with
        | Ok s -> `StorageQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StorageTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_type_not_supported_fault_of_xml
        with
        | Ok s -> `StorageTypeNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_db_instance_message) -> [])
      ~input_serializer:(fun (request : modify_db_instance_message) ->
        modify_db_instance_message_to_query [] request)
      ~action:"ModifyDBInstance" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:modify_db_instance_result_of_xml ~error_deserializer

  let request context (request : modify_db_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBSubnetGroup = struct
  let error_to_string = function
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.docdb#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.docdb#DBSubnetGroupNotFoundFault"
    | `DBSubnetQuotaExceededFault _ -> "com.amazonaws.docdb#DBSubnetQuotaExceededFault"
    | `InvalidSubnet _ -> "com.amazonaws.docdb#InvalidSubnet"
    | `SubnetAlreadyInUse _ -> "com.amazonaws.docdb#SubnetAlreadyInUse"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBSubnetGroupDoesNotCoverEnoughAZs" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_does_not_cover_enough_a_zs_of_xml
        with
        | Ok s -> `DBSubnetGroupDoesNotCoverEnoughAZs s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBSubnetQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSubnet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_subnet_of_xml
        with
        | Ok s -> `InvalidSubnet s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubnetAlreadyInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subnet_already_in_use_of_xml
        with
        | Ok s -> `SubnetAlreadyInUse s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_db_subnet_group_message) -> [])
      ~input_serializer:(fun (request : modify_db_subnet_group_message) ->
        modify_db_subnet_group_message_to_query [] request)
      ~action:"ModifyDBSubnetGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:modify_db_subnet_group_result_of_xml ~error_deserializer

  let request context (request : modify_db_subnet_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_subnet_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyEventSubscription = struct
  let error_to_string = function
    | `EventSubscriptionQuotaExceededFault _ ->
        "com.amazonaws.docdb#EventSubscriptionQuotaExceededFault"
    | `SNSInvalidTopicFault _ -> "com.amazonaws.docdb#SNSInvalidTopicFault"
    | `SNSNoAuthorizationFault _ -> "com.amazonaws.docdb#SNSNoAuthorizationFault"
    | `SNSTopicArnNotFoundFault _ -> "com.amazonaws.docdb#SNSTopicArnNotFoundFault"
    | `SubscriptionCategoryNotFoundFault _ ->
        "com.amazonaws.docdb#SubscriptionCategoryNotFoundFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.docdb#SubscriptionNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "EventSubscriptionQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:event_subscription_quota_exceeded_fault_of_xml
        with
        | Ok s -> `EventSubscriptionQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SNSInvalidTopic" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:sns_invalid_topic_fault_of_xml
        with
        | Ok s -> `SNSInvalidTopicFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SNSNoAuthorization" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:sns_no_authorization_fault_of_xml
        with
        | Ok s -> `SNSNoAuthorizationFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SNSTopicArnNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:sns_topic_arn_not_found_fault_of_xml
        with
        | Ok s -> `SNSTopicArnNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubscriptionCategoryNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subscription_category_not_found_fault_of_xml
        with
        | Ok s -> `SubscriptionCategoryNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubscriptionNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subscription_not_found_fault_of_xml
        with
        | Ok s -> `SubscriptionNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_event_subscription_message) -> [])
      ~input_serializer:(fun (request : modify_event_subscription_message) ->
        modify_event_subscription_message_to_query [] request)
      ~action:"ModifyEventSubscription" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:modify_event_subscription_result_of_xml ~error_deserializer

  let request context (request : modify_event_subscription_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_event_subscription_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyGlobalCluster = struct
  let error_to_string = function
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.docdb#GlobalClusterNotFoundFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.docdb#InvalidGlobalClusterStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_not_found_fault_of_xml
        with
        | Ok s -> `GlobalClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_global_cluster_message) -> [])
      ~input_serializer:(fun (request : modify_global_cluster_message) ->
        modify_global_cluster_message_to_query [] request)
      ~action:"ModifyGlobalCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:modify_global_cluster_result_of_xml ~error_deserializer

  let request context (request : modify_global_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_global_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module RebootDBInstance = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.docdb#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.docdb#InvalidDBInstanceStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : reboot_db_instance_message) -> [])
      ~input_serializer:(fun (request : reboot_db_instance_message) ->
        reboot_db_instance_message_to_query [] request)
      ~action:"RebootDBInstance" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:reboot_db_instance_result_of_xml ~error_deserializer

  let request context (request : reboot_db_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_db_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveFromGlobalCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.docdb#GlobalClusterNotFoundFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.docdb#InvalidGlobalClusterStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "GlobalClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_not_found_fault_of_xml
        with
        | Ok s -> `GlobalClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_from_global_cluster_message) -> [])
      ~input_serializer:(fun (request : remove_from_global_cluster_message) ->
        remove_from_global_cluster_message_to_query [] request)
      ~action:"RemoveFromGlobalCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:remove_from_global_cluster_result_of_xml ~error_deserializer

  let request context (request : remove_from_global_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_from_global_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveSourceIdentifierFromSubscription = struct
  let error_to_string = function
    | `SourceNotFoundFault _ -> "com.amazonaws.docdb#SourceNotFoundFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.docdb#SubscriptionNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "SourceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:source_not_found_fault_of_xml
        with
        | Ok s -> `SourceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubscriptionNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subscription_not_found_fault_of_xml
        with
        | Ok s -> `SubscriptionNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_source_identifier_from_subscription_message) -> [])
      ~input_serializer:(fun (request : remove_source_identifier_from_subscription_message) ->
        remove_source_identifier_from_subscription_message_to_query [] request)
      ~action:"RemoveSourceIdentifierFromSubscription"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:remove_source_identifier_from_subscription_result_of_xml
      ~error_deserializer

  let request context (request : remove_source_identifier_from_subscription_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_source_identifier_from_subscription_message) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTagsFromResource = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.docdb#DBInstanceNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBSnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_tags_from_resource_message) -> [])
      ~input_serializer:(fun (request : remove_tags_from_resource_message) ->
        remove_tags_from_resource_message_to_query [] request)
      ~action:"RemoveTagsFromResource" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : remove_tags_from_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_from_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module ResetDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.docdb#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ ->
        "com.amazonaws.docdb#InvalidDBParameterGroupStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBParameterGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_parameter_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBParameterGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : reset_db_cluster_parameter_group_message) -> [])
      ~input_serializer:(fun (request : reset_db_cluster_parameter_group_message) ->
        reset_db_cluster_parameter_group_message_to_query [] request)
      ~action:"ResetDBClusterParameterGroup"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_cluster_parameter_group_name_message_of_xml ~error_deserializer

  let request context (request : reset_db_cluster_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_db_cluster_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreDBClusterFromSnapshot = struct
  let error_to_string = function
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.docdb#DBClusterAlreadyExistsFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.docdb#DBClusterQuotaExceededFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBClusterSnapshotNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBSnapshotNotFoundFault"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.docdb#DBSubnetGroupNotFoundFault"
    | `InsufficientDBClusterCapacityFault _ ->
        "com.amazonaws.docdb#InsufficientDBClusterCapacityFault"
    | `InsufficientStorageClusterCapacityFault _ ->
        "com.amazonaws.docdb#InsufficientStorageClusterCapacityFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.docdb#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.docdb#InvalidDBSnapshotStateFault"
    | `InvalidRestoreFault _ -> "com.amazonaws.docdb#InvalidRestoreFault"
    | `InvalidSubnet _ -> "com.amazonaws.docdb#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.docdb#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.docdb#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.docdb#NetworkTypeNotSupported"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.docdb#StorageQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_already_exists_fault_of_xml
        with
        | Ok s -> `DBClusterAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBClusterQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientDBClusterCapacityFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_db_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientDBClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientStorageClusterCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_storage_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientStorageClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSnapshotState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidRestoreFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_restore_fault_of_xml
        with
        | Ok s -> `InvalidRestoreFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSubnet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_subnet_of_xml
        with
        | Ok s -> `InvalidSubnet s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NetworkTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:network_type_not_supported_of_xml
        with
        | Ok s -> `NetworkTypeNotSupported s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StorageQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_quota_exceeded_fault_of_xml
        with
        | Ok s -> `StorageQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : restore_db_cluster_from_snapshot_message) -> [])
      ~input_serializer:(fun (request : restore_db_cluster_from_snapshot_message) ->
        restore_db_cluster_from_snapshot_message_to_query [] request)
      ~action:"RestoreDBClusterFromSnapshot"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:restore_db_cluster_from_snapshot_result_of_xml ~error_deserializer

  let request context (request : restore_db_cluster_from_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_db_cluster_from_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreDBClusterToPointInTime = struct
  let error_to_string = function
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.docdb#DBClusterAlreadyExistsFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.docdb#DBClusterQuotaExceededFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.docdb#DBClusterSnapshotNotFoundFault"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.docdb#DBSubnetGroupNotFoundFault"
    | `InsufficientDBClusterCapacityFault _ ->
        "com.amazonaws.docdb#InsufficientDBClusterCapacityFault"
    | `InsufficientStorageClusterCapacityFault _ ->
        "com.amazonaws.docdb#InsufficientStorageClusterCapacityFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.docdb#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.docdb#InvalidDBSnapshotStateFault"
    | `InvalidRestoreFault _ -> "com.amazonaws.docdb#InvalidRestoreFault"
    | `InvalidSubnet _ -> "com.amazonaws.docdb#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.docdb#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.docdb#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.docdb#NetworkTypeNotSupported"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.docdb#StorageQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_already_exists_fault_of_xml
        with
        | Ok s -> `DBClusterAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBClusterQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientDBClusterCapacityFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_db_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientDBClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientStorageClusterCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_storage_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientStorageClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSnapshotState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidRestoreFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_restore_fault_of_xml
        with
        | Ok s -> `InvalidRestoreFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSubnet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_subnet_of_xml
        with
        | Ok s -> `InvalidSubnet s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NetworkTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:network_type_not_supported_of_xml
        with
        | Ok s -> `NetworkTypeNotSupported s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StorageQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_quota_exceeded_fault_of_xml
        with
        | Ok s -> `StorageQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : restore_db_cluster_to_point_in_time_message) -> [])
      ~input_serializer:(fun (request : restore_db_cluster_to_point_in_time_message) ->
        restore_db_cluster_to_point_in_time_message_to_query [] request)
      ~action:"RestoreDBClusterToPointInTime"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:restore_db_cluster_to_point_in_time_result_of_xml ~error_deserializer

  let request context (request : restore_db_cluster_to_point_in_time_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_db_cluster_to_point_in_time_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.docdb#InvalidDBInstanceStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : start_db_cluster_message) -> [])
      ~input_serializer:(fun (request : start_db_cluster_message) ->
        start_db_cluster_message_to_query [] request)
      ~action:"StartDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:start_db_cluster_result_of_xml ~error_deserializer

  let request context (request : start_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module StopDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.docdb#InvalidDBInstanceStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : stop_db_cluster_message) -> [])
      ~input_serializer:(fun (request : stop_db_cluster_message) ->
        stop_db_cluster_message_to_query [] request)
      ~action:"StopDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:stop_db_cluster_result_of_xml ~error_deserializer

  let request context (request : stop_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module SwitchoverGlobalCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.docdb#DBClusterNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.docdb#GlobalClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.docdb#InvalidDBClusterStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.docdb#InvalidGlobalClusterStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "GlobalClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_not_found_fault_of_xml
        with
        | Ok s -> `GlobalClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : switchover_global_cluster_message) -> [])
      ~input_serializer:(fun (request : switchover_global_cluster_message) ->
        switchover_global_cluster_message_to_query [] request)
      ~action:"SwitchoverGlobalCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:switchover_global_cluster_result_of_xml ~error_deserializer

  let request context (request : switchover_global_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : switchover_global_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_db_instance_message (x : db_instance_message) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DBInstances",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_instance_list v)
            x.db_instances );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_db_instance_list (x : db_instance_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_instance v) x)

  and jmespath_of_db_instance (x : db_instance) =
    Smaws_Lib.Jmespath.Object
      [
        ( "PerformanceInsightsKMSKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.performance_insights_kms_key_id );
        ( "PerformanceInsightsEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.performance_insights_enabled );
        ( "CertificateDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_certificate_details v)
            x.certificate_details );
        ( "EnabledCloudwatchLogsExports",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_type_list v)
            x.enabled_cloudwatch_logs_exports );
        ( "DBInstanceArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_arn );
        ( "PromotionTier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.promotion_tier );
        ( "CopyTagsToSnapshot",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.copy_tags_to_snapshot );
        ( "CACertificateIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ca_certificate_identifier );
        ( "DbiResourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.dbi_resource_id );
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "StorageEncrypted",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.storage_encrypted );
        ( "DBClusterIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_identifier );
        ( "StatusInfos",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_instance_status_info_list v)
            x.status_infos );
        ( "PubliclyAccessible",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.publicly_accessible );
        ( "AutoMinorVersionUpgrade",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.auto_minor_version_upgrade );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "LatestRestorableTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.latest_restorable_time );
        ( "PendingModifiedValues",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_pending_modified_values v)
            x.pending_modified_values );
        ( "PreferredMaintenanceWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_maintenance_window );
        ( "DBSubnetGroup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_subnet_group v)
            x.db_subnet_group );
        ( "AvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.availability_zone );
        ( "VpcSecurityGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vpc_security_group_membership_list v)
            x.vpc_security_groups );
        ( "BackupRetentionPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.backup_retention_period );
        ( "PreferredBackupWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_backup_window );
        ( "InstanceCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.instance_create_time );
        ("Endpoint", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_endpoint v) x.endpoint);
        ( "DBInstanceStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_status );
        ( "Engine",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine );
        ( "DBInstanceClass",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_class );
        ( "DBInstanceIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_identifier );
      ]

  and jmespath_of_certificate_details (x : certificate_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ValidTill",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.valid_till );
        ( "CAIdentifier",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.ca_identifier
        );
      ]

  and jmespath_of_log_type_list (x : log_type_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_db_instance_status_info_list (x : db_instance_status_info_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_instance_status_info v) x)

  and jmespath_of_db_instance_status_info (x : db_instance_status_info) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ("Normal", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.normal);
        ( "StatusType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status_type );
      ]

  and jmespath_of_pending_modified_values (x : pending_modified_values) =
    Smaws_Lib.Jmespath.Object
      [
        ( "PendingCloudwatchLogsExports",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_pending_cloudwatch_logs_exports v)
            x.pending_cloudwatch_logs_exports );
        ( "DBSubnetGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_subnet_group_name );
        ( "CACertificateIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.ca_certificate_identifier );
        ( "StorageType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.storage_type
        );
        ( "DBInstanceIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_identifier );
        ( "Iops",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.iops );
        ( "LicenseModel",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.license_model
        );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "MultiAZ",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.multi_a_z );
        ( "BackupRetentionPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.backup_retention_period );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "MasterUserPassword",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.master_user_password );
        ( "AllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.allocated_storage );
        ( "DBInstanceClass",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_class );
      ]

  and jmespath_of_pending_cloudwatch_logs_exports (x : pending_cloudwatch_logs_exports) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LogTypesToDisable",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_type_list v)
            x.log_types_to_disable );
        ( "LogTypesToEnable",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_type_list v)
            x.log_types_to_enable );
      ]

  and jmespath_of_db_subnet_group (x : db_subnet_group) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SupportedNetworkTypes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_network_type_list v)
            x.supported_network_types );
        ( "DBSubnetGroupArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_subnet_group_arn );
        ( "Subnets",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_subnet_list v) x.subnets );
        ( "SubnetGroupStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.subnet_group_status );
        ("VpcId", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.vpc_id);
        ( "DBSubnetGroupDescription",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_subnet_group_description );
        ( "DBSubnetGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_subnet_group_name );
      ]

  and jmespath_of_network_type_list (x : network_type_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_subnet_list (x : subnet_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_subnet v) x)

  and jmespath_of_subnet (x : subnet) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SubnetStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.subnet_status
        );
        ( "SubnetAvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_availability_zone v)
            x.subnet_availability_zone );
        ( "SubnetIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.subnet_identifier );
      ]

  and jmespath_of_availability_zone (x : availability_zone) =
    Smaws_Lib.Jmespath.Object
      [ ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name) ]

  and jmespath_of_vpc_security_group_membership_list (x : vpc_security_group_membership_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_vpc_security_group_membership v) x)

  and jmespath_of_vpc_security_group_membership (x : vpc_security_group_membership) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "VpcSecurityGroupId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.vpc_security_group_id );
      ]

  and jmespath_of_endpoint (x : endpoint) =
    Smaws_Lib.Jmespath.Object
      [
        ( "HostedZoneId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.hosted_zone_id
        );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Address",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.address );
      ]

  let db_instance_available =
    {
      Smaws_Lib.Waiter.name = "DBInstanceAvailable";
      operation = DescribeDBInstances.operation;
      to_jmespath = jmespath_of_db_instance_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "deleting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "incompatible-restore";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "incompatible-parameters";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_db_instance_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait db_instance_available input

  let db_instance_deleted =
    {
      Smaws_Lib.Waiter.name = "DBInstanceDeleted";
      operation = DescribeDBInstances.operation;
      to_jmespath = jmespath_of_db_instance_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "DBInstanceNotFound";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "creating";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "modifying";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "rebooting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBInstances[].DBInstanceStatus";
                  expected = "resetting-master-credentials";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 120.;
    }

  let wait_until_db_instance_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait db_instance_deleted input
end
