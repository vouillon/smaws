open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module AddRoleToDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBClusterRoleAlreadyExistsFault _ -> "com.amazonaws.neptune#DBClusterRoleAlreadyExistsFault"
    | `DBClusterRoleQuotaExceededFault _ -> "com.amazonaws.neptune#DBClusterRoleQuotaExceededFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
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
    | "DBClusterRoleAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_role_already_exists_fault_of_xml
        with
        | Ok s -> `DBClusterRoleAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterRoleQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_role_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBClusterRoleQuotaExceededFault s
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
      ~endpoint_params:(fun (_ : add_role_to_db_cluster_message) -> [])
      ~input_serializer:(fun (request : add_role_to_db_cluster_message) ->
        add_role_to_db_cluster_message_to_query [] request)
      ~action:"AddRoleToDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : add_role_to_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_role_to_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module AddSourceIdentifierToSubscription = struct
  let error_to_string = function
    | `SourceNotFoundFault _ -> "com.amazonaws.neptune#SourceNotFoundFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.neptune#SubscriptionNotFoundFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBSnapshotNotFoundFault"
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
    | `ResourceNotFoundFault _ -> "com.amazonaws.neptune#ResourceNotFoundFault"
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
        "com.amazonaws.neptune#DBParameterGroupAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
    | `DBParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.neptune#DBParameterGroupQuotaExceededFault"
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
        "com.amazonaws.neptune#DBClusterSnapshotAlreadyExistsFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBClusterSnapshotNotFoundFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.neptune#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.neptune#KMSKeyNotAccessibleFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.neptune#SnapshotQuotaExceededFault"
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

module CopyDBParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupAlreadyExistsFault _ ->
        "com.amazonaws.neptune#DBParameterGroupAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
    | `DBParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.neptune#DBParameterGroupQuotaExceededFault"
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
      ~endpoint_params:(fun (_ : copy_db_parameter_group_message) -> [])
      ~input_serializer:(fun (request : copy_db_parameter_group_message) ->
        copy_db_parameter_group_message_to_query [] request)
      ~action:"CopyDBParameterGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:copy_db_parameter_group_result_of_xml ~error_deserializer

  let request context (request : copy_db_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_db_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBCluster = struct
  let error_to_string = function
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.neptune#DBClusterAlreadyExistsFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.neptune#DBClusterParameterGroupNotFoundFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.neptune#DBClusterQuotaExceededFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.neptune#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.neptune#DBSubnetGroupNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.neptune#GlobalClusterNotFoundFault"
    | `InsufficientStorageClusterCapacityFault _ ->
        "com.amazonaws.neptune#InsufficientStorageClusterCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.neptune#InvalidDBSubnetGroupStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.neptune#InvalidGlobalClusterStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.neptune#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.neptune#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.neptune#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupportedFault _ -> "com.amazonaws.neptune#NetworkTypeNotSupportedFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.neptune#StorageQuotaExceededFault"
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
            ~structParser:network_type_not_supported_fault_of_xml
        with
        | Ok s -> `NetworkTypeNotSupportedFault s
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

module CreateDBClusterEndpoint = struct
  let error_to_string = function
    | `DBClusterEndpointAlreadyExistsFault _ ->
        "com.amazonaws.neptune#DBClusterEndpointAlreadyExistsFault"
    | `DBClusterEndpointQuotaExceededFault _ ->
        "com.amazonaws.neptune#DBClusterEndpointQuotaExceededFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterEndpointAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_endpoint_already_exists_fault_of_xml
        with
        | Ok s -> `DBClusterEndpointAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterEndpointQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_endpoint_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBClusterEndpointQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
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
      ~endpoint_params:(fun (_ : create_db_cluster_endpoint_message) -> [])
      ~input_serializer:(fun (request : create_db_cluster_endpoint_message) ->
        create_db_cluster_endpoint_message_to_query [] request)
      ~action:"CreateDBClusterEndpoint" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_db_cluster_endpoint_output_of_xml ~error_deserializer

  let request context (request : create_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupAlreadyExistsFault _ ->
        "com.amazonaws.neptune#DBParameterGroupAlreadyExistsFault"
    | `DBParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.neptune#DBParameterGroupQuotaExceededFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBClusterSnapshotAlreadyExistsFault _ ->
        "com.amazonaws.neptune#DBClusterSnapshotAlreadyExistsFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.neptune#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.neptune#SnapshotQuotaExceededFault"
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
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.neptune#AuthorizationNotFoundFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.neptune#DBInstanceAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.neptune#DBSecurityGroupNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.neptune#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.neptune#DBSubnetGroupNotFoundFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.neptune#DomainNotFoundFault"
    | `InstanceQuotaExceededFault _ -> "com.amazonaws.neptune#InstanceQuotaExceededFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.neptune#InsufficientDBInstanceCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.neptune#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.neptune#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.neptune#KMSKeyNotAccessibleFault"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.neptune#OptionGroupNotFoundFault"
    | `ProvisionedIopsNotAvailableInAZFault _ ->
        "com.amazonaws.neptune#ProvisionedIopsNotAvailableInAZFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.neptune#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.neptune#StorageTypeNotSupportedFault"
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
    | "DomainNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:domain_not_found_fault_of_xml
        with
        | Ok s -> `DomainNotFoundFault s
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
    | "OptionGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_not_found_fault_of_xml
        with
        | Ok s -> `OptionGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ProvisionedIopsNotAvailableInAZFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:provisioned_iops_not_available_in_az_fault_of_xml
        with
        | Ok s -> `ProvisionedIopsNotAvailableInAZFault s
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

module CreateDBParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupAlreadyExistsFault _ ->
        "com.amazonaws.neptune#DBParameterGroupAlreadyExistsFault"
    | `DBParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.neptune#DBParameterGroupQuotaExceededFault"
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
      ~endpoint_params:(fun (_ : create_db_parameter_group_message) -> [])
      ~input_serializer:(fun (request : create_db_parameter_group_message) ->
        create_db_parameter_group_message_to_query [] request)
      ~action:"CreateDBParameterGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_db_parameter_group_result_of_xml ~error_deserializer

  let request context (request : create_db_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBSubnetGroup = struct
  let error_to_string = function
    | `DBSubnetGroupAlreadyExistsFault _ -> "com.amazonaws.neptune#DBSubnetGroupAlreadyExistsFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.neptune#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupQuotaExceededFault _ -> "com.amazonaws.neptune#DBSubnetGroupQuotaExceededFault"
    | `DBSubnetQuotaExceededFault _ -> "com.amazonaws.neptune#DBSubnetQuotaExceededFault"
    | `InvalidSubnet _ -> "com.amazonaws.neptune#InvalidSubnet"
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
        "com.amazonaws.neptune#EventSubscriptionQuotaExceededFault"
    | `SNSInvalidTopicFault _ -> "com.amazonaws.neptune#SNSInvalidTopicFault"
    | `SNSNoAuthorizationFault _ -> "com.amazonaws.neptune#SNSNoAuthorizationFault"
    | `SNSTopicArnNotFoundFault _ -> "com.amazonaws.neptune#SNSTopicArnNotFoundFault"
    | `SourceNotFoundFault _ -> "com.amazonaws.neptune#SourceNotFoundFault"
    | `SubscriptionAlreadyExistFault _ -> "com.amazonaws.neptune#SubscriptionAlreadyExistFault"
    | `SubscriptionCategoryNotFoundFault _ ->
        "com.amazonaws.neptune#SubscriptionCategoryNotFoundFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `GlobalClusterAlreadyExistsFault _ -> "com.amazonaws.neptune#GlobalClusterAlreadyExistsFault"
    | `GlobalClusterQuotaExceededFault _ -> "com.amazonaws.neptune#GlobalClusterQuotaExceededFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBClusterSnapshotAlreadyExistsFault _ ->
        "com.amazonaws.neptune#DBClusterSnapshotAlreadyExistsFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.neptune#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.neptune#SnapshotQuotaExceededFault"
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

module DeleteDBClusterEndpoint = struct
  let error_to_string = function
    | `DBClusterEndpointNotFoundFault _ -> "com.amazonaws.neptune#DBClusterEndpointNotFoundFault"
    | `InvalidDBClusterEndpointStateFault _ ->
        "com.amazonaws.neptune#InvalidDBClusterEndpointStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterEndpointNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_endpoint_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterEndpointNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterEndpointStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_endpoint_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterEndpointStateFault s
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
      ~endpoint_params:(fun (_ : delete_db_cluster_endpoint_message) -> [])
      ~input_serializer:(fun (request : delete_db_cluster_endpoint_message) ->
        delete_db_cluster_endpoint_message_to_query [] request)
      ~action:"DeleteDBClusterEndpoint" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:delete_db_cluster_endpoint_output_of_xml ~error_deserializer

  let request context (request : delete_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ ->
        "com.amazonaws.neptune#InvalidDBParameterGroupStateFault"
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
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBClusterSnapshotNotFoundFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.neptune#InvalidDBClusterSnapshotStateFault"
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
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
    | `DBSnapshotAlreadyExistsFault _ -> "com.amazonaws.neptune#DBSnapshotAlreadyExistsFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.neptune#SnapshotQuotaExceededFault"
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

module DeleteDBParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ ->
        "com.amazonaws.neptune#InvalidDBParameterGroupStateFault"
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
      ~endpoint_params:(fun (_ : delete_db_parameter_group_message) -> [])
      ~input_serializer:(fun (request : delete_db_parameter_group_message) ->
        delete_db_parameter_group_message_to_query [] request)
      ~action:"DeleteDBParameterGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_db_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBSubnetGroup = struct
  let error_to_string = function
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.neptune#DBSubnetGroupNotFoundFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.neptune#InvalidDBSubnetGroupStateFault"
    | `InvalidDBSubnetStateFault _ -> "com.amazonaws.neptune#InvalidDBSubnetStateFault"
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
        "com.amazonaws.neptune#InvalidEventSubscriptionStateFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.neptune#SubscriptionNotFoundFault"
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
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.neptune#GlobalClusterNotFoundFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.neptune#InvalidGlobalClusterStateFault"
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

module DescribeDBClusterEndpoints = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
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
      ~endpoint_params:(fun (_ : describe_db_cluster_endpoints_message) -> [])
      ~input_serializer:(fun (request : describe_db_cluster_endpoints_message) ->
        describe_db_cluster_endpoints_message_to_query [] request)
      ~action:"DescribeDBClusterEndpoints" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_cluster_endpoint_message_of_xml ~error_deserializer

  let request context (request : describe_db_cluster_endpoints_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_cluster_endpoints_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_cluster_endpoints_message)
          (output : db_cluster_endpoint_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_cluster_endpoints_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_cluster_endpoint_message) =
    match output.db_cluster_endpoints with Some items -> items | None -> []
end

module DescribeDBClusterParameterGroups = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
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
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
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
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBClusterSnapshotNotFoundFault"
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
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBClusterSnapshotNotFoundFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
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
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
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

module DescribeDBParameterGroups = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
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
      ~endpoint_params:(fun (_ : describe_db_parameter_groups_message) -> [])
      ~input_serializer:(fun (request : describe_db_parameter_groups_message) ->
        describe_db_parameter_groups_message_to_query [] request)
      ~action:"DescribeDBParameterGroups" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_parameter_groups_message_of_xml ~error_deserializer

  let request context (request : describe_db_parameter_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_parameter_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_parameter_groups_message)
          (output : db_parameter_groups_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_parameter_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_parameter_groups_message) =
    match output.db_parameter_groups with Some items -> items | None -> []
end

module DescribeDBParameters = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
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
      ~endpoint_params:(fun (_ : describe_db_parameters_message) -> [])
      ~input_serializer:(fun (request : describe_db_parameters_message) ->
        describe_db_parameters_message_to_query [] request)
      ~action:"DescribeDBParameters" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_parameter_group_details_of_xml ~error_deserializer

  let request context (request : describe_db_parameters_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_parameters_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_parameters_message) (output : db_parameter_group_details) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_parameters_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_parameter_group_details) =
    match output.parameters with Some items -> items | None -> []
end

module DescribeDBSubnetGroups = struct
  let error_to_string = function
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.neptune#DBSubnetGroupNotFoundFault"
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

module DescribeEngineDefaultParameters = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_engine_default_parameters_message) -> [])
      ~input_serializer:(fun (request : describe_engine_default_parameters_message) ->
        describe_engine_default_parameters_message_to_query [] request)
      ~action:"DescribeEngineDefaultParameters"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:describe_engine_default_parameters_result_of_xml ~error_deserializer

  let request context (request : describe_engine_default_parameters_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_engine_default_parameters_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_engine_default_parameters_message)
          (output : describe_engine_default_parameters_result)
        ->
          match
            match output.engine_defaults with
            | Some (v1 : engine_defaults) -> v1.marker
            | None -> None
          with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_engine_default_parameters_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_engine_default_parameters_result) =
    match
      match output.engine_defaults with
      | Some (v1 : engine_defaults) -> v1.parameters
      | None -> None
    with
    | Some items -> items
    | None -> []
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
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.neptune#SubscriptionNotFoundFault"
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
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.neptune#GlobalClusterNotFoundFault"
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
    | `ResourceNotFoundFault _ -> "com.amazonaws.neptune#ResourceNotFoundFault"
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

module DescribeValidDBInstanceModifications = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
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
      ~endpoint_params:(fun (_ : describe_valid_db_instance_modifications_message) -> [])
      ~input_serializer:(fun (request : describe_valid_db_instance_modifications_message) ->
        describe_valid_db_instance_modifications_message_to_query [] request)
      ~action:"DescribeValidDBInstanceModifications"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:describe_valid_db_instance_modifications_result_of_xml
      ~error_deserializer

  let request context (request : describe_valid_db_instance_modifications_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_valid_db_instance_modifications_message) =
    Smaws_Lib.Direct.call context operation request
end

module FailoverDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.neptune#GlobalClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.neptune#InvalidGlobalClusterStateFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBSnapshotNotFoundFault"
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
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.neptune#DBClusterAlreadyExistsFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.neptune#DBClusterParameterGroupNotFoundFault"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.neptune#DBSubnetGroupNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
    | `InvalidDBSecurityGroupStateFault _ ->
        "com.amazonaws.neptune#InvalidDBSecurityGroupStateFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.neptune#InvalidDBSubnetGroupStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.neptune#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.neptune#InvalidVPCNetworkStateFault"
    | `NetworkTypeNotSupportedFault _ -> "com.amazonaws.neptune#NetworkTypeNotSupportedFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.neptune#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.neptune#StorageTypeNotSupportedFault"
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
            ~structParser:network_type_not_supported_fault_of_xml
        with
        | Ok s -> `NetworkTypeNotSupportedFault s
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

module ModifyDBClusterEndpoint = struct
  let error_to_string = function
    | `DBClusterEndpointNotFoundFault _ -> "com.amazonaws.neptune#DBClusterEndpointNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
    | `InvalidDBClusterEndpointStateFault _ ->
        "com.amazonaws.neptune#InvalidDBClusterEndpointStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterEndpointNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_endpoint_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterEndpointNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterEndpointStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_endpoint_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterEndpointStateFault s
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
      ~endpoint_params:(fun (_ : modify_db_cluster_endpoint_message) -> [])
      ~input_serializer:(fun (request : modify_db_cluster_endpoint_message) ->
        modify_db_cluster_endpoint_message_to_query [] request)
      ~action:"ModifyDBClusterEndpoint" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:modify_db_cluster_endpoint_output_of_xml ~error_deserializer

  let request context (request : modify_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ ->
        "com.amazonaws.neptune#InvalidDBParameterGroupStateFault"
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
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBClusterSnapshotNotFoundFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.neptune#InvalidDBClusterSnapshotStateFault"
    | `SharedSnapshotQuotaExceededFault _ ->
        "com.amazonaws.neptune#SharedSnapshotQuotaExceededFault"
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
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.neptune#AuthorizationNotFoundFault"
    | `CertificateNotFoundFault _ -> "com.amazonaws.neptune#CertificateNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.neptune#DBInstanceAlreadyExistsFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.neptune#DBSecurityGroupNotFoundFault"
    | `DBUpgradeDependencyFailureFault _ -> "com.amazonaws.neptune#DBUpgradeDependencyFailureFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.neptune#DomainNotFoundFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.neptune#InsufficientDBInstanceCapacityFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
    | `InvalidDBSecurityGroupStateFault _ ->
        "com.amazonaws.neptune#InvalidDBSecurityGroupStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.neptune#InvalidVPCNetworkStateFault"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.neptune#OptionGroupNotFoundFault"
    | `ProvisionedIopsNotAvailableInAZFault _ ->
        "com.amazonaws.neptune#ProvisionedIopsNotAvailableInAZFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.neptune#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.neptune#StorageTypeNotSupportedFault"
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
    | "DomainNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:domain_not_found_fault_of_xml
        with
        | Ok s -> `DomainNotFoundFault s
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
    | "OptionGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_not_found_fault_of_xml
        with
        | Ok s -> `OptionGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ProvisionedIopsNotAvailableInAZFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:provisioned_iops_not_available_in_az_fault_of_xml
        with
        | Ok s -> `ProvisionedIopsNotAvailableInAZFault s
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

module ModifyDBParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ ->
        "com.amazonaws.neptune#InvalidDBParameterGroupStateFault"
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
      ~endpoint_params:(fun (_ : modify_db_parameter_group_message) -> [])
      ~input_serializer:(fun (request : modify_db_parameter_group_message) ->
        modify_db_parameter_group_message_to_query [] request)
      ~action:"ModifyDBParameterGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_parameter_group_name_message_of_xml ~error_deserializer

  let request context (request : modify_db_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBSubnetGroup = struct
  let error_to_string = function
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.neptune#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.neptune#DBSubnetGroupNotFoundFault"
    | `DBSubnetQuotaExceededFault _ -> "com.amazonaws.neptune#DBSubnetQuotaExceededFault"
    | `InvalidSubnet _ -> "com.amazonaws.neptune#InvalidSubnet"
    | `SubnetAlreadyInUse _ -> "com.amazonaws.neptune#SubnetAlreadyInUse"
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
        "com.amazonaws.neptune#EventSubscriptionQuotaExceededFault"
    | `SNSInvalidTopicFault _ -> "com.amazonaws.neptune#SNSInvalidTopicFault"
    | `SNSNoAuthorizationFault _ -> "com.amazonaws.neptune#SNSNoAuthorizationFault"
    | `SNSTopicArnNotFoundFault _ -> "com.amazonaws.neptune#SNSTopicArnNotFoundFault"
    | `SubscriptionCategoryNotFoundFault _ ->
        "com.amazonaws.neptune#SubscriptionCategoryNotFoundFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.neptune#SubscriptionNotFoundFault"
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
    | `GlobalClusterAlreadyExistsFault _ -> "com.amazonaws.neptune#GlobalClusterAlreadyExistsFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.neptune#GlobalClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.neptune#InvalidGlobalClusterStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalClusterAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_already_exists_fault_of_xml
        with
        | Ok s -> `GlobalClusterAlreadyExistsFault s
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
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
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

module PromoteReadReplicaDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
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
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : promote_read_replica_db_cluster_message) -> [])
      ~input_serializer:(fun (request : promote_read_replica_db_cluster_message) ->
        promote_read_replica_db_cluster_message_to_query [] request)
      ~action:"PromoteReadReplicaDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:promote_read_replica_db_cluster_result_of_xml
      ~error_deserializer

  let request context (request : promote_read_replica_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : promote_read_replica_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module RebootDBInstance = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.neptune#GlobalClusterNotFoundFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.neptune#InvalidGlobalClusterStateFault"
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

module RemoveRoleFromDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBClusterRoleNotFoundFault _ -> "com.amazonaws.neptune#DBClusterRoleNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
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
    | "DBClusterRoleNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_role_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterRoleNotFoundFault s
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
      ~endpoint_params:(fun (_ : remove_role_from_db_cluster_message) -> [])
      ~input_serializer:(fun (request : remove_role_from_db_cluster_message) ->
        remove_role_from_db_cluster_message_to_query [] request)
      ~action:"RemoveRoleFromDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : remove_role_from_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_role_from_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveSourceIdentifierFromSubscription = struct
  let error_to_string = function
    | `SourceNotFoundFault _ -> "com.amazonaws.neptune#SourceNotFoundFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.neptune#SubscriptionNotFoundFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.neptune#DBInstanceNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBSnapshotNotFoundFault"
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
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ ->
        "com.amazonaws.neptune#InvalidDBParameterGroupStateFault"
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

module ResetDBParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.neptune#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ ->
        "com.amazonaws.neptune#InvalidDBParameterGroupStateFault"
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
      ~endpoint_params:(fun (_ : reset_db_parameter_group_message) -> [])
      ~input_serializer:(fun (request : reset_db_parameter_group_message) ->
        reset_db_parameter_group_message_to_query [] request)
      ~action:"ResetDBParameterGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_parameter_group_name_message_of_xml ~error_deserializer

  let request context (request : reset_db_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_db_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreDBClusterFromSnapshot = struct
  let error_to_string = function
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.neptune#DBClusterAlreadyExistsFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.neptune#DBClusterParameterGroupNotFoundFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.neptune#DBClusterQuotaExceededFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBClusterSnapshotNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBSnapshotNotFoundFault"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.neptune#DBSubnetGroupNotFoundFault"
    | `InsufficientDBClusterCapacityFault _ ->
        "com.amazonaws.neptune#InsufficientDBClusterCapacityFault"
    | `InsufficientStorageClusterCapacityFault _ ->
        "com.amazonaws.neptune#InsufficientStorageClusterCapacityFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.neptune#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.neptune#InvalidDBSnapshotStateFault"
    | `InvalidRestoreFault _ -> "com.amazonaws.neptune#InvalidRestoreFault"
    | `InvalidSubnet _ -> "com.amazonaws.neptune#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.neptune#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.neptune#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupportedFault _ -> "com.amazonaws.neptune#NetworkTypeNotSupportedFault"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.neptune#OptionGroupNotFoundFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.neptune#StorageQuotaExceededFault"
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
            ~structParser:network_type_not_supported_fault_of_xml
        with
        | Ok s -> `NetworkTypeNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OptionGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_not_found_fault_of_xml
        with
        | Ok s -> `OptionGroupNotFoundFault s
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
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.neptune#DBClusterAlreadyExistsFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.neptune#DBClusterParameterGroupNotFoundFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.neptune#DBClusterQuotaExceededFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.neptune#DBClusterSnapshotNotFoundFault"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.neptune#DBSubnetGroupNotFoundFault"
    | `InsufficientDBClusterCapacityFault _ ->
        "com.amazonaws.neptune#InsufficientDBClusterCapacityFault"
    | `InsufficientStorageClusterCapacityFault _ ->
        "com.amazonaws.neptune#InsufficientStorageClusterCapacityFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.neptune#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.neptune#InvalidDBSnapshotStateFault"
    | `InvalidRestoreFault _ -> "com.amazonaws.neptune#InvalidRestoreFault"
    | `InvalidSubnet _ -> "com.amazonaws.neptune#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.neptune#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.neptune#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupportedFault _ -> "com.amazonaws.neptune#NetworkTypeNotSupportedFault"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.neptune#OptionGroupNotFoundFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.neptune#StorageQuotaExceededFault"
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
            ~structParser:network_type_not_supported_fault_of_xml
        with
        | Ok s -> `NetworkTypeNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OptionGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_not_found_fault_of_xml
        with
        | Ok s -> `OptionGroupNotFoundFault s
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.neptune#InvalidDBInstanceStateFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.neptune#DBClusterNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.neptune#GlobalClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.neptune#InvalidDBClusterStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.neptune#InvalidGlobalClusterStateFault"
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
        ( "NetworkType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.network_type
        );
        ( "DeletionProtection",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.deletion_protection );
        ( "EnabledCloudwatchLogsExports",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_type_list v)
            x.enabled_cloudwatch_logs_exports );
        ( "PerformanceInsightsKMSKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.performance_insights_kms_key_id );
        ( "PerformanceInsightsEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.performance_insights_enabled );
        ( "IAMDatabaseAuthenticationEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.iam_database_authentication_enabled );
        ( "Timezone",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.timezone );
        ( "DBInstanceArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_arn );
        ( "PromotionTier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.promotion_tier );
        ( "MonitoringRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.monitoring_role_arn );
        ( "EnhancedMonitoringResourceArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.enhanced_monitoring_resource_arn );
        ( "MonitoringInterval",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.monitoring_interval );
        ( "CopyTagsToSnapshot",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.copy_tags_to_snapshot );
        ( "DomainMemberships",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_domain_membership_list v)
            x.domain_memberships );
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
        ( "DbInstancePort",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.db_instance_port );
        ( "TdeCredentialArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.tde_credential_arn );
        ( "StorageType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.storage_type
        );
        ( "StatusInfos",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_instance_status_info_list v)
            x.status_infos );
        ( "PubliclyAccessible",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.publicly_accessible );
        ( "SecondaryAvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.secondary_availability_zone );
        ( "CharacterSetName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.character_set_name );
        ( "OptionGroupMemberships",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_option_group_membership_list v)
            x.option_group_memberships );
        ( "Iops",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.iops );
        ( "LicenseModel",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.license_model
        );
        ( "ReadReplicaDBClusterIdentifiers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_read_replica_db_cluster_identifier_list v)
            x.read_replica_db_cluster_identifiers );
        ( "ReadReplicaDBInstanceIdentifiers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_read_replica_db_instance_identifier_list v)
            x.read_replica_db_instance_identifiers );
        ( "ReadReplicaSourceDBInstanceIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.read_replica_source_db_instance_identifier );
        ( "AutoMinorVersionUpgrade",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.auto_minor_version_upgrade );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "MultiAZ",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.multi_a_z );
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
        ( "DBParameterGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_parameter_group_status_list v)
            x.db_parameter_groups );
        ( "VpcSecurityGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vpc_security_group_membership_list v)
            x.vpc_security_groups );
        ( "DBSecurityGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_security_group_membership_list v)
            x.db_security_groups );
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
        ( "AllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.allocated_storage );
        ("Endpoint", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_endpoint v) x.endpoint);
        ( "DBName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.db_name );
        ( "MasterUsername",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.master_username );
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

  and jmespath_of_log_type_list (x : log_type_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_domain_membership_list (x : domain_membership_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_domain_membership v) x)

  and jmespath_of_domain_membership (x : domain_membership) =
    Smaws_Lib.Jmespath.Object
      [
        ( "IAMRoleName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.iam_role_name
        );
        ("FQDN", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.fqd_n);
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "Domain",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.domain );
      ]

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

  and jmespath_of_option_group_membership_list (x : option_group_membership_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_option_group_membership v) x)

  and jmespath_of_option_group_membership (x : option_group_membership) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "OptionGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.option_group_name );
      ]

  and jmespath_of_read_replica_db_cluster_identifier_list
      (x : read_replica_db_cluster_identifier_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_read_replica_db_instance_identifier_list
      (x : read_replica_db_instance_identifier_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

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
            (fun v -> jmespath_of_string_list v)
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

  and jmespath_of_string_list (x : string_list) =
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

  and jmespath_of_db_parameter_group_status_list (x : db_parameter_group_status_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_parameter_group_status v) x)

  and jmespath_of_db_parameter_group_status (x : db_parameter_group_status) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ParameterApplyStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.parameter_apply_status );
        ( "DBParameterGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_parameter_group_name );
      ]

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

  and jmespath_of_db_security_group_membership_list (x : db_security_group_membership_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_security_group_membership v) x)

  and jmespath_of_db_security_group_membership (x : db_security_group_membership) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "DBSecurityGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_security_group_name );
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
