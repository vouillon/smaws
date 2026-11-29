open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module AddRoleToDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBClusterRoleAlreadyExistsFault _ -> "com.amazonaws.rds#DBClusterRoleAlreadyExistsFault"
    | `DBClusterRoleQuotaExceededFault _ -> "com.amazonaws.rds#DBClusterRoleQuotaExceededFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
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

module AddRoleToDBInstance = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBInstanceRoleAlreadyExistsFault _ -> "com.amazonaws.rds#DBInstanceRoleAlreadyExistsFault"
    | `DBInstanceRoleQuotaExceededFault _ -> "com.amazonaws.rds#DBInstanceRoleQuotaExceededFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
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
    | "DBInstanceRoleAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_role_already_exists_fault_of_xml
        with
        | Ok s -> `DBInstanceRoleAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBInstanceRoleQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_role_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBInstanceRoleQuotaExceededFault s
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
      ~endpoint_params:(fun (_ : add_role_to_db_instance_message) -> [])
      ~input_serializer:(fun (request : add_role_to_db_instance_message) ->
        add_role_to_db_instance_message_to_query [] request)
      ~action:"AddRoleToDBInstance" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : add_role_to_db_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_role_to_db_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module AddSourceIdentifierToSubscription = struct
  let error_to_string = function
    | `SourceNotFoundFault _ -> "com.amazonaws.rds#SourceNotFoundFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.rds#SubscriptionNotFoundFault"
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
    | `BlueGreenDeploymentNotFoundFault _ -> "com.amazonaws.rds#BlueGreenDeploymentNotFoundFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBProxyEndpointNotFoundFault _ -> "com.amazonaws.rds#DBProxyEndpointNotFoundFault"
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `DBProxyTargetGroupNotFoundFault _ -> "com.amazonaws.rds#DBProxyTargetGroupNotFoundFault"
    | `DBShardGroupNotFoundFault _ -> "com.amazonaws.rds#DBShardGroupNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | `DBSnapshotTenantDatabaseNotFoundFault _ ->
        "com.amazonaws.rds#DBSnapshotTenantDatabaseNotFoundFault"
    | `IntegrationNotFoundFault _ -> "com.amazonaws.rds#IntegrationNotFoundFault"
    | `InvalidDBClusterEndpointStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterEndpointStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `TenantDatabaseNotFoundFault _ -> "com.amazonaws.rds#TenantDatabaseNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "BlueGreenDeploymentNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:blue_green_deployment_not_found_fault_of_xml
        with
        | Ok s -> `BlueGreenDeploymentNotFoundFault s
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
    | "DBProxyEndpointNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_endpoint_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyEndpointNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_group_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyTargetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBShardGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_shard_group_not_found_fault_of_xml
        with
        | Ok s -> `DBShardGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotTenantDatabaseNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_tenant_database_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotTenantDatabaseNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IntegrationNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_not_found_fault_of_xml
        with
        | Ok s -> `IntegrationNotFoundFault s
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
    | "TenantDatabaseNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_not_found_fault_of_xml
        with
        | Ok s -> `TenantDatabaseNotFoundFault s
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
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.rds#ResourceNotFoundFault"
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

module AuthorizeDBSecurityGroupIngress = struct
  let error_to_string = function
    | `AuthorizationAlreadyExistsFault _ -> "com.amazonaws.rds#AuthorizationAlreadyExistsFault"
    | `AuthorizationQuotaExceededFault _ -> "com.amazonaws.rds#AuthorizationQuotaExceededFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.rds#DBSecurityGroupNotFoundFault"
    | `InvalidDBSecurityGroupStateFault _ -> "com.amazonaws.rds#InvalidDBSecurityGroupStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "AuthorizationAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_already_exists_fault_of_xml
        with
        | Ok s -> `AuthorizationAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "AuthorizationQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:authorization_quota_exceeded_fault_of_xml
        with
        | Ok s -> `AuthorizationQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_security_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSecurityGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_security_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSecurityGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : authorize_db_security_group_ingress_message) -> [])
      ~input_serializer:(fun (request : authorize_db_security_group_ingress_message) ->
        authorize_db_security_group_ingress_message_to_query [] request)
      ~action:"AuthorizeDBSecurityGroupIngress"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:authorize_db_security_group_ingress_result_of_xml ~error_deserializer

  let request context (request : authorize_db_security_group_ingress_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : authorize_db_security_group_ingress_message) =
    Smaws_Lib.Direct.call context operation request
end

module BacktrackDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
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
      ~endpoint_params:(fun (_ : backtrack_db_cluster_message) -> [])
      ~input_serializer:(fun (request : backtrack_db_cluster_message) ->
        backtrack_db_cluster_message_to_query [] request)
      ~action:"BacktrackDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_cluster_backtrack_of_xml ~error_deserializer

  let request context (request : backtrack_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : backtrack_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module CancelExportTask = struct
  let error_to_string = function
    | `ExportTaskNotFoundFault _ -> "com.amazonaws.rds#ExportTaskNotFoundFault"
    | `InvalidExportTaskStateFault _ -> "com.amazonaws.rds#InvalidExportTaskStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ExportTaskNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:export_task_not_found_fault_of_xml
        with
        | Ok s -> `ExportTaskNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidExportTaskStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_export_task_state_fault_of_xml
        with
        | Ok s -> `InvalidExportTaskStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : cancel_export_task_message) -> [])
      ~input_serializer:(fun (request : cancel_export_task_message) ->
        cancel_export_task_message_to_query [] request)
      ~action:"CancelExportTask" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:export_task_of_xml ~error_deserializer

  let request context (request : cancel_export_task_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : cancel_export_task_message) =
    Smaws_Lib.Direct.call context operation request
end

module CopyDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupAlreadyExistsFault _ ->
        "com.amazonaws.rds#DBParameterGroupAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `DBParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.rds#DBParameterGroupQuotaExceededFault"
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
        "com.amazonaws.rds#DBClusterSnapshotAlreadyExistsFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBClusterSnapshotNotFoundFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.rds#SnapshotQuotaExceededFault"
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
        "com.amazonaws.rds#DBParameterGroupAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `DBParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.rds#DBParameterGroupQuotaExceededFault"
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

module CopyDBSnapshot = struct
  let error_to_string = function
    | `CustomAvailabilityZoneNotFoundFault _ ->
        "com.amazonaws.rds#CustomAvailabilityZoneNotFoundFault"
    | `DBSnapshotAlreadyExistsFault _ -> "com.amazonaws.rds#DBSnapshotAlreadyExistsFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.rds#InvalidDBSnapshotStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.rds#SnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CustomAvailabilityZoneNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:custom_availability_zone_not_found_fault_of_xml
        with
        | Ok s -> `CustomAvailabilityZoneNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `DBSnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSnapshotState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSnapshotStateFault s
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
      ~endpoint_params:(fun (_ : copy_db_snapshot_message) -> [])
      ~input_serializer:(fun (request : copy_db_snapshot_message) ->
        copy_db_snapshot_message_to_query [] request)
      ~action:"CopyDBSnapshot" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:copy_db_snapshot_result_of_xml ~error_deserializer

  let request context (request : copy_db_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_db_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module CopyOptionGroup = struct
  let error_to_string = function
    | `OptionGroupAlreadyExistsFault _ -> "com.amazonaws.rds#OptionGroupAlreadyExistsFault"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `OptionGroupQuotaExceededFault _ -> "com.amazonaws.rds#OptionGroupQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "OptionGroupAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_already_exists_fault_of_xml
        with
        | Ok s -> `OptionGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OptionGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_not_found_fault_of_xml
        with
        | Ok s -> `OptionGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OptionGroupQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `OptionGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : copy_option_group_message) -> [])
      ~input_serializer:(fun (request : copy_option_group_message) ->
        copy_option_group_message_to_query [] request)
      ~action:"CopyOptionGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:copy_option_group_result_of_xml ~error_deserializer

  let request context (request : copy_option_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_option_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateBlueGreenDeployment = struct
  let error_to_string = function
    | `BlueGreenDeploymentAlreadyExistsFault _ ->
        "com.amazonaws.rds#BlueGreenDeploymentAlreadyExistsFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.rds#DBClusterParameterGroupNotFoundFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.rds#DBClusterQuotaExceededFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `InstanceQuotaExceededFault _ -> "com.amazonaws.rds#InstanceQuotaExceededFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `SourceClusterNotSupportedFault _ -> "com.amazonaws.rds#SourceClusterNotSupportedFault"
    | `SourceDatabaseNotSupportedFault _ -> "com.amazonaws.rds#SourceDatabaseNotSupportedFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "BlueGreenDeploymentAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:blue_green_deployment_already_exists_fault_of_xml
        with
        | Ok s -> `BlueGreenDeploymentAlreadyExistsFault s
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
    | "DBParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `DBParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InstanceQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:instance_quota_exceeded_fault_of_xml
        with
        | Ok s -> `InstanceQuotaExceededFault s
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
    | "SourceClusterNotSupportedFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:source_cluster_not_supported_fault_of_xml
        with
        | Ok s -> `SourceClusterNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SourceDatabaseNotSupportedFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:source_database_not_supported_fault_of_xml
        with
        | Ok s -> `SourceDatabaseNotSupportedFault s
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
      ~endpoint_params:(fun (_ : create_blue_green_deployment_request) -> [])
      ~input_serializer:(fun (request : create_blue_green_deployment_request) ->
        create_blue_green_deployment_request_to_query [] request)
      ~action:"CreateBlueGreenDeployment" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_blue_green_deployment_response_of_xml ~error_deserializer

  let request context (request : create_blue_green_deployment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_blue_green_deployment_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCustomDBEngineVersion = struct
  let error_to_string = function
    | `CreateCustomDBEngineVersionFault _ -> "com.amazonaws.rds#CreateCustomDBEngineVersionFault"
    | `CustomDBEngineVersionAlreadyExistsFault _ ->
        "com.amazonaws.rds#CustomDBEngineVersionAlreadyExistsFault"
    | `CustomDBEngineVersionNotFoundFault _ ->
        "com.amazonaws.rds#CustomDBEngineVersionNotFoundFault"
    | `CustomDBEngineVersionQuotaExceededFault _ ->
        "com.amazonaws.rds#CustomDBEngineVersionQuotaExceededFault"
    | `Ec2ImagePropertiesNotSupportedFault _ ->
        "com.amazonaws.rds#Ec2ImagePropertiesNotSupportedFault"
    | `InvalidCustomDBEngineVersionStateFault _ ->
        "com.amazonaws.rds#InvalidCustomDBEngineVersionStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CreateCustomDBEngineVersionFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:create_custom_db_engine_version_fault_of_xml
        with
        | Ok s -> `CreateCustomDBEngineVersionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CustomDBEngineVersionAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:custom_db_engine_version_already_exists_fault_of_xml
        with
        | Ok s -> `CustomDBEngineVersionAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CustomDBEngineVersionNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:custom_db_engine_version_not_found_fault_of_xml
        with
        | Ok s -> `CustomDBEngineVersionNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CustomDBEngineVersionQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:custom_db_engine_version_quota_exceeded_fault_of_xml
        with
        | Ok s -> `CustomDBEngineVersionQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "Ec2ImagePropertiesNotSupportedFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:ec2_image_properties_not_supported_fault_of_xml
        with
        | Ok s -> `Ec2ImagePropertiesNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCustomDBEngineVersionStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_custom_db_engine_version_state_fault_of_xml
        with
        | Ok s -> `InvalidCustomDBEngineVersionStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_custom_db_engine_version_message) -> [])
      ~input_serializer:(fun (request : create_custom_db_engine_version_message) ->
        create_custom_db_engine_version_message_to_query [] request)
      ~action:"CreateCustomDBEngineVersion" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_engine_version_of_xml ~error_deserializer

  let request context (request : create_custom_db_engine_version_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_custom_db_engine_version_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBCluster = struct
  let error_to_string = function
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.rds#DBClusterAlreadyExistsFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.rds#DBClusterParameterGroupNotFoundFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.rds#DBClusterQuotaExceededFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.rds#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.rds#DomainNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.rds#GlobalClusterNotFoundFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBInstanceCapacityFault"
    | `InsufficientStorageClusterCapacityFault _ ->
        "com.amazonaws.rds#InsufficientStorageClusterCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidDBSubnetGroupFault _ -> "com.amazonaws.rds#InvalidDBSubnetGroupFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.rds#InvalidDBSubnetGroupStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.rds#InvalidGlobalClusterStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "DomainNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:domain_not_found_fault_of_xml
        with
        | Ok s -> `DomainNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "GlobalClusterNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_cluster_not_found_fault_of_xml
        with
        | Ok s -> `GlobalClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientDBInstanceCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_db_instance_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientDBInstanceCapacityFault s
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
    | "InvalidDBSubnetGroupFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_subnet_group_fault_of_xml
        with
        | Ok s -> `InvalidDBSubnetGroupFault s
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
    | "StorageTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_type_not_supported_fault_of_xml
        with
        | Ok s -> `StorageTypeNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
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
        "com.amazonaws.rds#DBClusterEndpointAlreadyExistsFault"
    | `DBClusterEndpointQuotaExceededFault _ ->
        "com.amazonaws.rds#DBClusterEndpointQuotaExceededFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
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
      ~service ~output_deserializer:db_cluster_endpoint_of_xml ~error_deserializer

  let request context (request : create_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupAlreadyExistsFault _ ->
        "com.amazonaws.rds#DBParameterGroupAlreadyExistsFault"
    | `DBParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.rds#DBParameterGroupQuotaExceededFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBClusterSnapshotAlreadyExistsFault _ ->
        "com.amazonaws.rds#DBClusterSnapshotAlreadyExistsFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.rds#SnapshotQuotaExceededFault"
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
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.rds#AuthorizationNotFoundFault"
    | `BackupPolicyNotFoundFault _ -> "com.amazonaws.rds#BackupPolicyNotFoundFault"
    | `CertificateNotFoundFault _ -> "com.amazonaws.rds#CertificateNotFoundFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.rds#DBInstanceAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.rds#DBSecurityGroupNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.rds#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.rds#DomainNotFoundFault"
    | `InstanceQuotaExceededFault _ -> "com.amazonaws.rds#InstanceQuotaExceededFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBInstanceCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `ProvisionedIopsNotAvailableInAZFault _ ->
        "com.amazonaws.rds#ProvisionedIopsNotAvailableInAZFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | `TenantDatabaseQuotaExceededFault _ -> "com.amazonaws.rds#TenantDatabaseQuotaExceededFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "BackupPolicyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:backup_policy_not_found_fault_of_xml
        with
        | Ok s -> `BackupPolicyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CertificateNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:certificate_not_found_fault_of_xml
        with
        | Ok s -> `CertificateNotFoundFault s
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
    | "NetworkTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:network_type_not_supported_of_xml
        with
        | Ok s -> `NetworkTypeNotSupported s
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
    | "TenantDatabaseQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_quota_exceeded_fault_of_xml
        with
        | Ok s -> `TenantDatabaseQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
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

module CreateDBInstanceReadReplica = struct
  let error_to_string = function
    | `CertificateNotFoundFault _ -> "com.amazonaws.rds#CertificateNotFoundFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.rds#DBInstanceAlreadyExistsFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.rds#DBSecurityGroupNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.rds#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotAllowedFault _ -> "com.amazonaws.rds#DBSubnetGroupNotAllowedFault"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.rds#DomainNotFoundFault"
    | `InstanceQuotaExceededFault _ -> "com.amazonaws.rds#InstanceQuotaExceededFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBInstanceCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidDBSubnetGroupFault _ -> "com.amazonaws.rds#InvalidDBSubnetGroupFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `ProvisionedIopsNotAvailableInAZFault _ ->
        "com.amazonaws.rds#ProvisionedIopsNotAvailableInAZFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | `TenantDatabaseQuotaExceededFault _ -> "com.amazonaws.rds#TenantDatabaseQuotaExceededFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "DBSubnetGroupDoesNotCoverEnoughAZs" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_does_not_cover_enough_a_zs_of_xml
        with
        | Ok s -> `DBSubnetGroupDoesNotCoverEnoughAZs s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSubnetGroupNotAllowedFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_subnet_group_not_allowed_fault_of_xml
        with
        | Ok s -> `DBSubnetGroupNotAllowedFault s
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
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSubnetGroupFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_subnet_group_fault_of_xml
        with
        | Ok s -> `InvalidDBSubnetGroupFault s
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
    | "TenantDatabaseQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_quota_exceeded_fault_of_xml
        with
        | Ok s -> `TenantDatabaseQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_db_instance_read_replica_message) -> [])
      ~input_serializer:(fun (request : create_db_instance_read_replica_message) ->
        create_db_instance_read_replica_message_to_query [] request)
      ~action:"CreateDBInstanceReadReplica" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_db_instance_read_replica_result_of_xml
      ~error_deserializer

  let request context (request : create_db_instance_read_replica_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_instance_read_replica_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupAlreadyExistsFault _ ->
        "com.amazonaws.rds#DBParameterGroupAlreadyExistsFault"
    | `DBParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.rds#DBParameterGroupQuotaExceededFault"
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

module CreateDBProxy = struct
  let error_to_string = function
    | `DBProxyAlreadyExistsFault _ -> "com.amazonaws.rds#DBProxyAlreadyExistsFault"
    | `DBProxyQuotaExceededFault _ -> "com.amazonaws.rds#DBProxyQuotaExceededFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_already_exists_fault_of_xml
        with
        | Ok s -> `DBProxyAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBProxyQuotaExceededFault s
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
      ~endpoint_params:(fun (_ : create_db_proxy_request) -> [])
      ~input_serializer:(fun (request : create_db_proxy_request) ->
        create_db_proxy_request_to_query [] request)
      ~action:"CreateDBProxy" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:create_db_proxy_response_of_xml ~error_deserializer

  let request context (request : create_db_proxy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_proxy_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBProxyEndpoint = struct
  let error_to_string = function
    | `DBProxyEndpointAlreadyExistsFault _ -> "com.amazonaws.rds#DBProxyEndpointAlreadyExistsFault"
    | `DBProxyEndpointQuotaExceededFault _ -> "com.amazonaws.rds#DBProxyEndpointQuotaExceededFault"
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `InvalidDBProxyStateFault _ -> "com.amazonaws.rds#InvalidDBProxyStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyEndpointAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_endpoint_already_exists_fault_of_xml
        with
        | Ok s -> `DBProxyEndpointAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyEndpointQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_endpoint_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBProxyEndpointQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBProxyStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyStateFault s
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
      ~endpoint_params:(fun (_ : create_db_proxy_endpoint_request) -> [])
      ~input_serializer:(fun (request : create_db_proxy_endpoint_request) ->
        create_db_proxy_endpoint_request_to_query [] request)
      ~action:"CreateDBProxyEndpoint" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_db_proxy_endpoint_response_of_xml ~error_deserializer

  let request context (request : create_db_proxy_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_proxy_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBSecurityGroup = struct
  let error_to_string = function
    | `DBSecurityGroupAlreadyExistsFault _ -> "com.amazonaws.rds#DBSecurityGroupAlreadyExistsFault"
    | `DBSecurityGroupNotSupportedFault _ -> "com.amazonaws.rds#DBSecurityGroupNotSupportedFault"
    | `DBSecurityGroupQuotaExceededFault _ -> "com.amazonaws.rds#DBSecurityGroupQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBSecurityGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_security_group_already_exists_fault_of_xml
        with
        | Ok s -> `DBSecurityGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSecurityGroupNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_security_group_not_supported_fault_of_xml
        with
        | Ok s -> `DBSecurityGroupNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "QuotaExceeded.DBSecurityGroup" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_security_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBSecurityGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_db_security_group_message) -> [])
      ~input_serializer:(fun (request : create_db_security_group_message) ->
        create_db_security_group_message_to_query [] request)
      ~action:"CreateDBSecurityGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_db_security_group_result_of_xml ~error_deserializer

  let request context (request : create_db_security_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_security_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBShardGroup = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBShardGroupAlreadyExistsFault _ -> "com.amazonaws.rds#DBShardGroupAlreadyExistsFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `MaxDBShardGroupLimitReached _ -> "com.amazonaws.rds#MaxDBShardGroupLimitReached"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `UnsupportedDBEngineVersionFault _ -> "com.amazonaws.rds#UnsupportedDBEngineVersionFault"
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
    | "DBShardGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_shard_group_already_exists_fault_of_xml
        with
        | Ok s -> `DBShardGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "MaxDBShardGroupLimitReached" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:max_db_shard_group_limit_reached_of_xml
        with
        | Ok s -> `MaxDBShardGroupLimitReached s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NetworkTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:network_type_not_supported_of_xml
        with
        | Ok s -> `NetworkTypeNotSupported s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UnsupportedDBEngineVersion" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:unsupported_db_engine_version_fault_of_xml
        with
        | Ok s -> `UnsupportedDBEngineVersionFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_db_shard_group_message) -> [])
      ~input_serializer:(fun (request : create_db_shard_group_message) ->
        create_db_shard_group_message_to_query [] request)
      ~action:"CreateDBShardGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_shard_group_of_xml ~error_deserializer

  let request context (request : create_db_shard_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_shard_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBSnapshot = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBSnapshotAlreadyExistsFault _ -> "com.amazonaws.rds#DBSnapshotAlreadyExistsFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.rds#SnapshotQuotaExceededFault"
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
      ~endpoint_params:(fun (_ : create_db_snapshot_message) -> [])
      ~input_serializer:(fun (request : create_db_snapshot_message) ->
        create_db_snapshot_message_to_query [] request)
      ~action:"CreateDBSnapshot" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:create_db_snapshot_result_of_xml ~error_deserializer

  let request context (request : create_db_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_db_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateDBSubnetGroup = struct
  let error_to_string = function
    | `DBSubnetGroupAlreadyExistsFault _ -> "com.amazonaws.rds#DBSubnetGroupAlreadyExistsFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.rds#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupQuotaExceededFault _ -> "com.amazonaws.rds#DBSubnetGroupQuotaExceededFault"
    | `DBSubnetQuotaExceededFault _ -> "com.amazonaws.rds#DBSubnetQuotaExceededFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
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
        "com.amazonaws.rds#EventSubscriptionQuotaExceededFault"
    | `SNSInvalidTopicFault _ -> "com.amazonaws.rds#SNSInvalidTopicFault"
    | `SNSNoAuthorizationFault _ -> "com.amazonaws.rds#SNSNoAuthorizationFault"
    | `SNSTopicArnNotFoundFault _ -> "com.amazonaws.rds#SNSTopicArnNotFoundFault"
    | `SourceNotFoundFault _ -> "com.amazonaws.rds#SourceNotFoundFault"
    | `SubscriptionAlreadyExistFault _ -> "com.amazonaws.rds#SubscriptionAlreadyExistFault"
    | `SubscriptionCategoryNotFoundFault _ -> "com.amazonaws.rds#SubscriptionCategoryNotFoundFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `GlobalClusterAlreadyExistsFault _ -> "com.amazonaws.rds#GlobalClusterAlreadyExistsFault"
    | `GlobalClusterQuotaExceededFault _ -> "com.amazonaws.rds#GlobalClusterQuotaExceededFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBShardGroupStateFault _ -> "com.amazonaws.rds#InvalidDBShardGroupStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.rds#ResourceNotFoundFault"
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
    | "InvalidDBShardGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_shard_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBShardGroupStateFault s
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

module CreateIntegration = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `IntegrationAlreadyExistsFault _ -> "com.amazonaws.rds#IntegrationAlreadyExistsFault"
    | `IntegrationConflictOperationFault _ -> "com.amazonaws.rds#IntegrationConflictOperationFault"
    | `IntegrationQuotaExceededFault _ -> "com.amazonaws.rds#IntegrationQuotaExceededFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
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
    | "IntegrationAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_already_exists_fault_of_xml
        with
        | Ok s -> `IntegrationAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IntegrationConflictOperationFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_conflict_operation_fault_of_xml
        with
        | Ok s -> `IntegrationConflictOperationFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IntegrationQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_quota_exceeded_fault_of_xml
        with
        | Ok s -> `IntegrationQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_integration_message) -> [])
      ~input_serializer:(fun (request : create_integration_message) ->
        create_integration_message_to_query [] request)
      ~action:"CreateIntegration" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:integration_of_xml ~error_deserializer

  let request context (request : create_integration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_integration_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOptionGroup = struct
  let error_to_string = function
    | `OptionGroupAlreadyExistsFault _ -> "com.amazonaws.rds#OptionGroupAlreadyExistsFault"
    | `OptionGroupQuotaExceededFault _ -> "com.amazonaws.rds#OptionGroupQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "OptionGroupAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_already_exists_fault_of_xml
        with
        | Ok s -> `OptionGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OptionGroupQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `OptionGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_option_group_message) -> [])
      ~input_serializer:(fun (request : create_option_group_message) ->
        create_option_group_message_to_query [] request)
      ~action:"CreateOptionGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:create_option_group_result_of_xml ~error_deserializer

  let request context (request : create_option_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_option_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateTenantDatabase = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `TenantDatabaseAlreadyExistsFault _ -> "com.amazonaws.rds#TenantDatabaseAlreadyExistsFault"
    | `TenantDatabaseQuotaExceededFault _ -> "com.amazonaws.rds#TenantDatabaseQuotaExceededFault"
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
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TenantDatabaseAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_already_exists_fault_of_xml
        with
        | Ok s -> `TenantDatabaseAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TenantDatabaseQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_quota_exceeded_fault_of_xml
        with
        | Ok s -> `TenantDatabaseQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_tenant_database_message) -> [])
      ~input_serializer:(fun (request : create_tenant_database_message) ->
        create_tenant_database_message_to_query [] request)
      ~action:"CreateTenantDatabase" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:create_tenant_database_result_of_xml ~error_deserializer

  let request context (request : create_tenant_database_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_tenant_database_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteBlueGreenDeployment = struct
  let error_to_string = function
    | `BlueGreenDeploymentNotFoundFault _ -> "com.amazonaws.rds#BlueGreenDeploymentNotFoundFault"
    | `InvalidBlueGreenDeploymentStateFault _ ->
        "com.amazonaws.rds#InvalidBlueGreenDeploymentStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "BlueGreenDeploymentNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:blue_green_deployment_not_found_fault_of_xml
        with
        | Ok s -> `BlueGreenDeploymentNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidBlueGreenDeploymentStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_blue_green_deployment_state_fault_of_xml
        with
        | Ok s -> `InvalidBlueGreenDeploymentStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_blue_green_deployment_request) -> [])
      ~input_serializer:(fun (request : delete_blue_green_deployment_request) ->
        delete_blue_green_deployment_request_to_query [] request)
      ~action:"DeleteBlueGreenDeployment" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:delete_blue_green_deployment_response_of_xml ~error_deserializer

  let request context (request : delete_blue_green_deployment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_blue_green_deployment_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCustomDBEngineVersion = struct
  let error_to_string = function
    | `CustomDBEngineVersionNotFoundFault _ ->
        "com.amazonaws.rds#CustomDBEngineVersionNotFoundFault"
    | `InvalidCustomDBEngineVersionStateFault _ ->
        "com.amazonaws.rds#InvalidCustomDBEngineVersionStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CustomDBEngineVersionNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:custom_db_engine_version_not_found_fault_of_xml
        with
        | Ok s -> `CustomDBEngineVersionNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCustomDBEngineVersionStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_custom_db_engine_version_state_fault_of_xml
        with
        | Ok s -> `InvalidCustomDBEngineVersionStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_custom_db_engine_version_message) -> [])
      ~input_serializer:(fun (request : delete_custom_db_engine_version_message) ->
        delete_custom_db_engine_version_message_to_query [] request)
      ~action:"DeleteCustomDBEngineVersion" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_engine_version_of_xml ~error_deserializer

  let request context (request : delete_custom_db_engine_version_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_custom_db_engine_version_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBCluster = struct
  let error_to_string = function
    | `DBClusterAutomatedBackupQuotaExceededFault _ ->
        "com.amazonaws.rds#DBClusterAutomatedBackupQuotaExceededFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBClusterSnapshotAlreadyExistsFault _ ->
        "com.amazonaws.rds#DBClusterSnapshotAlreadyExistsFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.rds#InvalidGlobalClusterStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.rds#SnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterAutomatedBackupQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_automated_backup_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBClusterAutomatedBackupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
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
    | "InvalidGlobalClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalClusterStateFault s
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

module DeleteDBClusterAutomatedBackup = struct
  let error_to_string = function
    | `DBClusterAutomatedBackupNotFoundFault _ ->
        "com.amazonaws.rds#DBClusterAutomatedBackupNotFoundFault"
    | `InvalidDBClusterAutomatedBackupStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterAutomatedBackupStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterAutomatedBackupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_automated_backup_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterAutomatedBackupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterAutomatedBackupStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_automated_backup_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterAutomatedBackupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_cluster_automated_backup_message) -> [])
      ~input_serializer:(fun (request : delete_db_cluster_automated_backup_message) ->
        delete_db_cluster_automated_backup_message_to_query [] request)
      ~action:"DeleteDBClusterAutomatedBackup"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:delete_db_cluster_automated_backup_result_of_xml ~error_deserializer

  let request context (request : delete_db_cluster_automated_backup_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_cluster_automated_backup_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBClusterEndpoint = struct
  let error_to_string = function
    | `DBClusterEndpointNotFoundFault _ -> "com.amazonaws.rds#DBClusterEndpointNotFoundFault"
    | `InvalidDBClusterEndpointStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterEndpointStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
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
      ~service ~output_deserializer:db_cluster_endpoint_of_xml ~error_deserializer

  let request context (request : delete_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ -> "com.amazonaws.rds#InvalidDBParameterGroupStateFault"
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
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBClusterSnapshotNotFoundFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterSnapshotStateFault"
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
    | `DBInstanceAutomatedBackupQuotaExceededFault _ ->
        "com.amazonaws.rds#DBInstanceAutomatedBackupQuotaExceededFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBSnapshotAlreadyExistsFault _ -> "com.amazonaws.rds#DBSnapshotAlreadyExistsFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.rds#SnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBInstanceAutomatedBackupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_automated_backup_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBInstanceAutomatedBackupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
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

module DeleteDBInstanceAutomatedBackup = struct
  let error_to_string = function
    | `DBInstanceAutomatedBackupNotFoundFault _ ->
        "com.amazonaws.rds#DBInstanceAutomatedBackupNotFoundFault"
    | `InvalidDBInstanceAutomatedBackupStateFault _ ->
        "com.amazonaws.rds#InvalidDBInstanceAutomatedBackupStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBInstanceAutomatedBackupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_automated_backup_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceAutomatedBackupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceAutomatedBackupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_automated_backup_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceAutomatedBackupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_instance_automated_backup_message) -> [])
      ~input_serializer:(fun (request : delete_db_instance_automated_backup_message) ->
        delete_db_instance_automated_backup_message_to_query [] request)
      ~action:"DeleteDBInstanceAutomatedBackup"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:delete_db_instance_automated_backup_result_of_xml ~error_deserializer

  let request context (request : delete_db_instance_automated_backup_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_instance_automated_backup_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ -> "com.amazonaws.rds#InvalidDBParameterGroupStateFault"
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

module DeleteDBProxy = struct
  let error_to_string = function
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `InvalidDBProxyStateFault _ -> "com.amazonaws.rds#InvalidDBProxyStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBProxyStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_proxy_request) -> [])
      ~input_serializer:(fun (request : delete_db_proxy_request) ->
        delete_db_proxy_request_to_query [] request)
      ~action:"DeleteDBProxy" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:delete_db_proxy_response_of_xml ~error_deserializer

  let request context (request : delete_db_proxy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_proxy_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBProxyEndpoint = struct
  let error_to_string = function
    | `DBProxyEndpointNotFoundFault _ -> "com.amazonaws.rds#DBProxyEndpointNotFoundFault"
    | `InvalidDBProxyEndpointStateFault _ -> "com.amazonaws.rds#InvalidDBProxyEndpointStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyEndpointNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_endpoint_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyEndpointNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBProxyEndpointStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_endpoint_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyEndpointStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_proxy_endpoint_request) -> [])
      ~input_serializer:(fun (request : delete_db_proxy_endpoint_request) ->
        delete_db_proxy_endpoint_request_to_query [] request)
      ~action:"DeleteDBProxyEndpoint" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:delete_db_proxy_endpoint_response_of_xml ~error_deserializer

  let request context (request : delete_db_proxy_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_proxy_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBSecurityGroup = struct
  let error_to_string = function
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.rds#DBSecurityGroupNotFoundFault"
    | `InvalidDBSecurityGroupStateFault _ -> "com.amazonaws.rds#InvalidDBSecurityGroupStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_security_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSecurityGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_security_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSecurityGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_security_group_message) -> [])
      ~input_serializer:(fun (request : delete_db_security_group_message) ->
        delete_db_security_group_message_to_query [] request)
      ~action:"DeleteDBSecurityGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : delete_db_security_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_security_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBShardGroup = struct
  let error_to_string = function
    | `DBShardGroupNotFoundFault _ -> "com.amazonaws.rds#DBShardGroupNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBShardGroupStateFault _ -> "com.amazonaws.rds#InvalidDBShardGroupStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBShardGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_shard_group_not_found_fault_of_xml
        with
        | Ok s -> `DBShardGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBClusterStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBShardGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_shard_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBShardGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_shard_group_message) -> [])
      ~input_serializer:(fun (request : delete_db_shard_group_message) ->
        delete_db_shard_group_message_to_query [] request)
      ~action:"DeleteDBShardGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_shard_group_of_xml ~error_deserializer

  let request context (request : delete_db_shard_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_shard_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBSnapshot = struct
  let error_to_string = function
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.rds#InvalidDBSnapshotStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSnapshotState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_db_snapshot_message) -> [])
      ~input_serializer:(fun (request : delete_db_snapshot_message) ->
        delete_db_snapshot_message_to_query [] request)
      ~action:"DeleteDBSnapshot" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:delete_db_snapshot_result_of_xml ~error_deserializer

  let request context (request : delete_db_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_db_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteDBSubnetGroup = struct
  let error_to_string = function
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.rds#InvalidDBSubnetGroupStateFault"
    | `InvalidDBSubnetStateFault _ -> "com.amazonaws.rds#InvalidDBSubnetStateFault"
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
        "com.amazonaws.rds#InvalidEventSubscriptionStateFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.rds#SubscriptionNotFoundFault"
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
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.rds#GlobalClusterNotFoundFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.rds#InvalidGlobalClusterStateFault"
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

module DeleteIntegration = struct
  let error_to_string = function
    | `IntegrationConflictOperationFault _ -> "com.amazonaws.rds#IntegrationConflictOperationFault"
    | `IntegrationNotFoundFault _ -> "com.amazonaws.rds#IntegrationNotFoundFault"
    | `InvalidIntegrationStateFault _ -> "com.amazonaws.rds#InvalidIntegrationStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "IntegrationConflictOperationFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_conflict_operation_fault_of_xml
        with
        | Ok s -> `IntegrationConflictOperationFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IntegrationNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_not_found_fault_of_xml
        with
        | Ok s -> `IntegrationNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidIntegrationStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_integration_state_fault_of_xml
        with
        | Ok s -> `InvalidIntegrationStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_integration_message) -> [])
      ~input_serializer:(fun (request : delete_integration_message) ->
        delete_integration_message_to_query [] request)
      ~action:"DeleteIntegration" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:integration_of_xml ~error_deserializer

  let request context (request : delete_integration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_integration_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOptionGroup = struct
  let error_to_string = function
    | `InvalidOptionGroupStateFault _ -> "com.amazonaws.rds#InvalidOptionGroupStateFault"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOptionGroupStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_option_group_state_fault_of_xml
        with
        | Ok s -> `InvalidOptionGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OptionGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_not_found_fault_of_xml
        with
        | Ok s -> `OptionGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_option_group_message) -> [])
      ~input_serializer:(fun (request : delete_option_group_message) ->
        delete_option_group_message_to_query [] request)
      ~action:"DeleteOptionGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_option_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_option_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteTenantDatabase = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBSnapshotAlreadyExistsFault _ -> "com.amazonaws.rds#DBSnapshotAlreadyExistsFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `TenantDatabaseNotFoundFault _ -> "com.amazonaws.rds#TenantDatabaseNotFoundFault"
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
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TenantDatabaseNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_not_found_fault_of_xml
        with
        | Ok s -> `TenantDatabaseNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_tenant_database_message) -> [])
      ~input_serializer:(fun (request : delete_tenant_database_message) ->
        delete_tenant_database_message_to_query [] request)
      ~action:"DeleteTenantDatabase" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:delete_tenant_database_result_of_xml ~error_deserializer

  let request context (request : delete_tenant_database_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_tenant_database_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeregisterDBProxyTargets = struct
  let error_to_string = function
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `DBProxyTargetGroupNotFoundFault _ -> "com.amazonaws.rds#DBProxyTargetGroupNotFoundFault"
    | `DBProxyTargetNotFoundFault _ -> "com.amazonaws.rds#DBProxyTargetNotFoundFault"
    | `InvalidDBProxyStateFault _ -> "com.amazonaws.rds#InvalidDBProxyStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_group_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyTargetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyTargetNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBProxyStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : deregister_db_proxy_targets_request) -> [])
      ~input_serializer:(fun (request : deregister_db_proxy_targets_request) ->
        deregister_db_proxy_targets_request_to_query [] request)
      ~action:"DeregisterDBProxyTargets" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:deregister_db_proxy_targets_response_of_xml ~error_deserializer

  let request context (request : deregister_db_proxy_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : deregister_db_proxy_targets_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeAccountAttributes = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_account_attributes_message) -> [])
      ~input_serializer:(fun (request : describe_account_attributes_message) ->
        describe_account_attributes_message_to_query [] request)
      ~action:"DescribeAccountAttributes" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:account_attributes_message_of_xml ~error_deserializer

  let request context (request : describe_account_attributes_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_account_attributes_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeBlueGreenDeployments = struct
  let error_to_string = function
    | `BlueGreenDeploymentNotFoundFault _ -> "com.amazonaws.rds#BlueGreenDeploymentNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "BlueGreenDeploymentNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:blue_green_deployment_not_found_fault_of_xml
        with
        | Ok s -> `BlueGreenDeploymentNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_blue_green_deployments_request) -> [])
      ~input_serializer:(fun (request : describe_blue_green_deployments_request) ->
        describe_blue_green_deployments_request_to_query [] request)
      ~action:"DescribeBlueGreenDeployments"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:describe_blue_green_deployments_response_of_xml ~error_deserializer

  let request context (request : describe_blue_green_deployments_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_blue_green_deployments_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_blue_green_deployments_request)
          (output : describe_blue_green_deployments_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_blue_green_deployments_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_blue_green_deployments_response) =
    match output.blue_green_deployments with Some items -> items | None -> []
end

module DescribeCertificates = struct
  let error_to_string = function
    | `CertificateNotFoundFault _ -> "com.amazonaws.rds#CertificateNotFoundFault"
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

module DescribeDBClusterAutomatedBackups = struct
  let error_to_string = function
    | `DBClusterAutomatedBackupNotFoundFault _ ->
        "com.amazonaws.rds#DBClusterAutomatedBackupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterAutomatedBackupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_automated_backup_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterAutomatedBackupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_cluster_automated_backups_message) -> [])
      ~input_serializer:(fun (request : describe_db_cluster_automated_backups_message) ->
        describe_db_cluster_automated_backups_message_to_query [] request)
      ~action:"DescribeDBClusterAutomatedBackups"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_cluster_automated_backup_message_of_xml ~error_deserializer

  let request context (request : describe_db_cluster_automated_backups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_cluster_automated_backups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_cluster_automated_backups_message)
          (output : db_cluster_automated_backup_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_cluster_automated_backups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_cluster_automated_backup_message) =
    match output.db_cluster_automated_backups with Some items -> items | None -> []
end

module DescribeDBClusterBacktracks = struct
  let error_to_string = function
    | `DBClusterBacktrackNotFoundFault _ -> "com.amazonaws.rds#DBClusterBacktrackNotFoundFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBClusterBacktrackNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_backtrack_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterBacktrackNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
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
      ~endpoint_params:(fun (_ : describe_db_cluster_backtracks_message) -> [])
      ~input_serializer:(fun (request : describe_db_cluster_backtracks_message) ->
        describe_db_cluster_backtracks_message_to_query [] request)
      ~action:"DescribeDBClusterBacktracks" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_cluster_backtrack_message_of_xml ~error_deserializer

  let request context (request : describe_db_cluster_backtracks_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_cluster_backtracks_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_cluster_backtracks_message)
          (output : db_cluster_backtrack_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_cluster_backtracks_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_cluster_backtrack_message) =
    match output.db_cluster_backtracks with Some items -> items | None -> []
end

module DescribeDBClusterEndpoints = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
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
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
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
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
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
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBClusterSnapshotNotFoundFault"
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
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBClusterSnapshotNotFoundFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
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

module DescribeDBInstanceAutomatedBackups = struct
  let error_to_string = function
    | `DBInstanceAutomatedBackupNotFoundFault _ ->
        "com.amazonaws.rds#DBInstanceAutomatedBackupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBInstanceAutomatedBackupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_automated_backup_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceAutomatedBackupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_instance_automated_backups_message) -> [])
      ~input_serializer:(fun (request : describe_db_instance_automated_backups_message) ->
        describe_db_instance_automated_backups_message_to_query [] request)
      ~action:"DescribeDBInstanceAutomatedBackups"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_instance_automated_backup_message_of_xml ~error_deserializer

  let request context (request : describe_db_instance_automated_backups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_instance_automated_backups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_instance_automated_backups_message)
          (output : db_instance_automated_backup_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_instance_automated_backups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_instance_automated_backup_message) =
    match output.db_instance_automated_backups with Some items -> items | None -> []
end

module DescribeDBInstances = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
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

module DescribeDBLogFiles = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBInstanceNotReadyFault _ -> "com.amazonaws.rds#DBInstanceNotReadyFault"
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
    | "DBInstanceNotReady" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_ready_fault_of_xml
        with
        | Ok s -> `DBInstanceNotReadyFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_log_files_message) -> [])
      ~input_serializer:(fun (request : describe_db_log_files_message) ->
        describe_db_log_files_message_to_query [] request)
      ~action:"DescribeDBLogFiles" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:describe_db_log_files_response_of_xml ~error_deserializer

  let request context (request : describe_db_log_files_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_log_files_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_log_files_message) (output : describe_db_log_files_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_log_files_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_db_log_files_response) =
    match output.describe_db_log_files with Some items -> items | None -> []
end

module DescribeDBMajorEngineVersions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_major_engine_versions_request) -> [])
      ~input_serializer:(fun (request : describe_db_major_engine_versions_request) ->
        describe_db_major_engine_versions_request_to_query [] request)
      ~action:"DescribeDBMajorEngineVersions"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:describe_db_major_engine_versions_response_of_xml ~error_deserializer

  let request context (request : describe_db_major_engine_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_major_engine_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_major_engine_versions_request)
          (output : describe_db_major_engine_versions_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_major_engine_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_db_major_engine_versions_response) =
    match output.db_major_engine_versions with Some items -> items | None -> []
end

module DescribeDBParameterGroups = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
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
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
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

module DescribeDBProxies = struct
  let error_to_string = function
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_proxies_request) -> [])
      ~input_serializer:(fun (request : describe_db_proxies_request) ->
        describe_db_proxies_request_to_query [] request)
      ~action:"DescribeDBProxies" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:describe_db_proxies_response_of_xml ~error_deserializer

  let request context (request : describe_db_proxies_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_proxies_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_proxies_request) (output : describe_db_proxies_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_proxies_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_db_proxies_response) =
    match output.db_proxies with Some items -> items | None -> []
end

module DescribeDBProxyEndpoints = struct
  let error_to_string = function
    | `DBProxyEndpointNotFoundFault _ -> "com.amazonaws.rds#DBProxyEndpointNotFoundFault"
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyEndpointNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_endpoint_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyEndpointNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_proxy_endpoints_request) -> [])
      ~input_serializer:(fun (request : describe_db_proxy_endpoints_request) ->
        describe_db_proxy_endpoints_request_to_query [] request)
      ~action:"DescribeDBProxyEndpoints" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:describe_db_proxy_endpoints_response_of_xml ~error_deserializer

  let request context (request : describe_db_proxy_endpoints_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_proxy_endpoints_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_proxy_endpoints_request)
          (output : describe_db_proxy_endpoints_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_proxy_endpoints_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_db_proxy_endpoints_response) =
    match output.db_proxy_endpoints with Some items -> items | None -> []
end

module DescribeDBProxyTargetGroups = struct
  let error_to_string = function
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `DBProxyTargetGroupNotFoundFault _ -> "com.amazonaws.rds#DBProxyTargetGroupNotFoundFault"
    | `InvalidDBProxyStateFault _ -> "com.amazonaws.rds#InvalidDBProxyStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_group_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyTargetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBProxyStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_proxy_target_groups_request) -> [])
      ~input_serializer:(fun (request : describe_db_proxy_target_groups_request) ->
        describe_db_proxy_target_groups_request_to_query [] request)
      ~action:"DescribeDBProxyTargetGroups" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:describe_db_proxy_target_groups_response_of_xml
      ~error_deserializer

  let request context (request : describe_db_proxy_target_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_proxy_target_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_proxy_target_groups_request)
          (output : describe_db_proxy_target_groups_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_proxy_target_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_db_proxy_target_groups_response) =
    match output.target_groups with Some items -> items | None -> []
end

module DescribeDBProxyTargets = struct
  let error_to_string = function
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `DBProxyTargetGroupNotFoundFault _ -> "com.amazonaws.rds#DBProxyTargetGroupNotFoundFault"
    | `DBProxyTargetNotFoundFault _ -> "com.amazonaws.rds#DBProxyTargetNotFoundFault"
    | `InvalidDBProxyStateFault _ -> "com.amazonaws.rds#InvalidDBProxyStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_group_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyTargetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyTargetNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBProxyStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_proxy_targets_request) -> [])
      ~input_serializer:(fun (request : describe_db_proxy_targets_request) ->
        describe_db_proxy_targets_request_to_query [] request)
      ~action:"DescribeDBProxyTargets" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:describe_db_proxy_targets_response_of_xml ~error_deserializer

  let request context (request : describe_db_proxy_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_proxy_targets_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_proxy_targets_request)
          (output : describe_db_proxy_targets_response)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_proxy_targets_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_db_proxy_targets_response) =
    match output.targets with Some items -> items | None -> []
end

module DescribeDBRecommendations = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_recommendations_message) -> [])
      ~input_serializer:(fun (request : describe_db_recommendations_message) ->
        describe_db_recommendations_message_to_query [] request)
      ~action:"DescribeDBRecommendations" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_recommendations_message_of_xml ~error_deserializer

  let request context (request : describe_db_recommendations_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_recommendations_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_recommendations_message) (output : db_recommendations_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_recommendations_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_recommendations_message) =
    match output.db_recommendations with Some items -> items | None -> []
end

module DescribeDBSecurityGroups = struct
  let error_to_string = function
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.rds#DBSecurityGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_security_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_security_groups_message) -> [])
      ~input_serializer:(fun (request : describe_db_security_groups_message) ->
        describe_db_security_groups_message_to_query [] request)
      ~action:"DescribeDBSecurityGroups" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_security_group_message_of_xml ~error_deserializer

  let request context (request : describe_db_security_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_security_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_security_groups_message) (output : db_security_group_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_security_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_security_group_message) =
    match output.db_security_groups with Some items -> items | None -> []
end

module DescribeDBShardGroups = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBShardGroupNotFoundFault _ -> "com.amazonaws.rds#DBShardGroupNotFoundFault"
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
    | "DBShardGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_shard_group_not_found_fault_of_xml
        with
        | Ok s -> `DBShardGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_db_shard_groups_message) -> [])
      ~input_serializer:(fun (request : describe_db_shard_groups_message) ->
        describe_db_shard_groups_message_to_query [] request)
      ~action:"DescribeDBShardGroups" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:describe_db_shard_groups_response_of_xml ~error_deserializer

  let request context (request : describe_db_shard_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_shard_groups_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDBSnapshotAttributes = struct
  let error_to_string = function
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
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
      ~endpoint_params:(fun (_ : describe_db_snapshot_attributes_message) -> [])
      ~input_serializer:(fun (request : describe_db_snapshot_attributes_message) ->
        describe_db_snapshot_attributes_message_to_query [] request)
      ~action:"DescribeDBSnapshotAttributes"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:describe_db_snapshot_attributes_result_of_xml ~error_deserializer

  let request context (request : describe_db_snapshot_attributes_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_snapshot_attributes_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeDBSnapshotTenantDatabases = struct
  let error_to_string = function
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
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
      ~endpoint_params:(fun (_ : describe_db_snapshot_tenant_databases_message) -> [])
      ~input_serializer:(fun (request : describe_db_snapshot_tenant_databases_message) ->
        describe_db_snapshot_tenant_databases_message_to_query [] request)
      ~action:"DescribeDBSnapshotTenantDatabases"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_snapshot_tenant_databases_message_of_xml ~error_deserializer

  let request context (request : describe_db_snapshot_tenant_databases_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_snapshot_tenant_databases_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_snapshot_tenant_databases_message)
          (output : db_snapshot_tenant_databases_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_snapshot_tenant_databases_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_snapshot_tenant_databases_message) =
    match output.db_snapshot_tenant_databases with Some items -> items | None -> []
end

module DescribeDBSnapshots = struct
  let error_to_string = function
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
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
      ~endpoint_params:(fun (_ : describe_db_snapshots_message) -> [])
      ~input_serializer:(fun (request : describe_db_snapshots_message) ->
        describe_db_snapshots_message_to_query [] request)
      ~action:"DescribeDBSnapshots" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_snapshot_message_of_xml ~error_deserializer

  let request context (request : describe_db_snapshots_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_db_snapshots_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_db_snapshots_message) (output : db_snapshot_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_db_snapshots_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : db_snapshot_message) =
    match output.db_snapshots with Some items -> items | None -> []
end

module DescribeDBSubnetGroups = struct
  let error_to_string = function
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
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

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_engine_default_cluster_parameters_message)
          (output : describe_engine_default_cluster_parameters_result)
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

  let pages context (input : describe_engine_default_cluster_parameters_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_engine_default_cluster_parameters_result) =
    match
      match output.engine_defaults with
      | Some (v1 : engine_defaults) -> v1.parameters
      | None -> None
    with
    | Some items -> items
    | None -> []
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
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.rds#SubscriptionNotFoundFault"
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

module DescribeExportTasks = struct
  let error_to_string = function
    | `ExportTaskNotFoundFault _ -> "com.amazonaws.rds#ExportTaskNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ExportTaskNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:export_task_not_found_fault_of_xml
        with
        | Ok s -> `ExportTaskNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_export_tasks_message) -> [])
      ~input_serializer:(fun (request : describe_export_tasks_message) ->
        describe_export_tasks_message_to_query [] request)
      ~action:"DescribeExportTasks" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:export_tasks_message_of_xml ~error_deserializer

  let request context (request : describe_export_tasks_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_export_tasks_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_export_tasks_message) (output : export_tasks_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_export_tasks_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : export_tasks_message) =
    match output.export_tasks with Some items -> items | None -> []
end

module DescribeGlobalClusters = struct
  let error_to_string = function
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.rds#GlobalClusterNotFoundFault"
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

module DescribeIntegrations = struct
  let error_to_string = function
    | `IntegrationNotFoundFault _ -> "com.amazonaws.rds#IntegrationNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "IntegrationNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_not_found_fault_of_xml
        with
        | Ok s -> `IntegrationNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_integrations_message) -> [])
      ~input_serializer:(fun (request : describe_integrations_message) ->
        describe_integrations_message_to_query [] request)
      ~action:"DescribeIntegrations" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:describe_integrations_response_of_xml ~error_deserializer

  let request context (request : describe_integrations_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_integrations_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_integrations_message) (output : describe_integrations_response) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_integrations_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_integrations_response) =
    match output.integrations with Some items -> items | None -> []
end

module DescribeOptionGroupOptions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_option_group_options_message) -> [])
      ~input_serializer:(fun (request : describe_option_group_options_message) ->
        describe_option_group_options_message_to_query [] request)
      ~action:"DescribeOptionGroupOptions" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:option_group_options_message_of_xml ~error_deserializer

  let request context (request : describe_option_group_options_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_option_group_options_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_option_group_options_message)
          (output : option_group_options_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_option_group_options_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : option_group_options_message) =
    match output.option_group_options with Some items -> items | None -> []
end

module DescribeOptionGroups = struct
  let error_to_string = function
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "OptionGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_not_found_fault_of_xml
        with
        | Ok s -> `OptionGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_option_groups_message) -> [])
      ~input_serializer:(fun (request : describe_option_groups_message) ->
        describe_option_groups_message_to_query [] request)
      ~action:"DescribeOptionGroups" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:option_groups_of_xml ~error_deserializer

  let request context (request : describe_option_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_option_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_option_groups_message) (output : option_groups) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_option_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : option_groups) =
    match output.option_groups_list with Some items -> items | None -> []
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
    | `ResourceNotFoundFault _ -> "com.amazonaws.rds#ResourceNotFoundFault"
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

module DescribeReservedDBInstances = struct
  let error_to_string = function
    | `ReservedDBInstanceNotFoundFault _ -> "com.amazonaws.rds#ReservedDBInstanceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ReservedDBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_db_instance_not_found_fault_of_xml
        with
        | Ok s -> `ReservedDBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_reserved_db_instances_message) -> [])
      ~input_serializer:(fun (request : describe_reserved_db_instances_message) ->
        describe_reserved_db_instances_message_to_query [] request)
      ~action:"DescribeReservedDBInstances" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:reserved_db_instance_message_of_xml ~error_deserializer

  let request context (request : describe_reserved_db_instances_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_db_instances_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_reserved_db_instances_message)
          (output : reserved_db_instance_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_reserved_db_instances_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : reserved_db_instance_message) =
    match output.reserved_db_instances with Some items -> items | None -> []
end

module DescribeReservedDBInstancesOfferings = struct
  let error_to_string = function
    | `ReservedDBInstancesOfferingNotFoundFault _ ->
        "com.amazonaws.rds#ReservedDBInstancesOfferingNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ReservedDBInstancesOfferingNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_db_instances_offering_not_found_fault_of_xml
        with
        | Ok s -> `ReservedDBInstancesOfferingNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_reserved_db_instances_offerings_message) -> [])
      ~input_serializer:(fun (request : describe_reserved_db_instances_offerings_message) ->
        describe_reserved_db_instances_offerings_message_to_query [] request)
      ~action:"DescribeReservedDBInstancesOfferings"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:reserved_db_instances_offering_message_of_xml ~error_deserializer

  let request context (request : describe_reserved_db_instances_offerings_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_db_instances_offerings_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_reserved_db_instances_offerings_message)
          (output : reserved_db_instances_offering_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_reserved_db_instances_offerings_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : reserved_db_instances_offering_message) =
    match output.reserved_db_instances_offerings with Some items -> items | None -> []
end

module DescribeServerlessV2PlatformVersions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_serverless_v2_platform_versions_message) -> [])
      ~input_serializer:(fun (request : describe_serverless_v2_platform_versions_message) ->
        describe_serverless_v2_platform_versions_message_to_query [] request)
      ~action:"DescribeServerlessV2PlatformVersions"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:serverless_v2_platform_versions_message_of_xml ~error_deserializer

  let request context (request : describe_serverless_v2_platform_versions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_serverless_v2_platform_versions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_serverless_v2_platform_versions_message)
          (output : serverless_v2_platform_versions_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_serverless_v2_platform_versions_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : serverless_v2_platform_versions_message) =
    match output.serverless_v2_platform_versions with Some items -> items | None -> []
end

module DescribeSourceRegions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_source_regions_message) -> [])
      ~input_serializer:(fun (request : describe_source_regions_message) ->
        describe_source_regions_message_to_query [] request)
      ~action:"DescribeSourceRegions" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:source_region_message_of_xml ~error_deserializer

  let request context (request : describe_source_regions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_source_regions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_source_regions_message) (output : source_region_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_source_regions_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : source_region_message) =
    match output.source_regions with Some items -> items | None -> []
end

module DescribeTenantDatabases = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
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
      ~endpoint_params:(fun (_ : describe_tenant_databases_message) -> [])
      ~input_serializer:(fun (request : describe_tenant_databases_message) ->
        describe_tenant_databases_message_to_query [] request)
      ~action:"DescribeTenantDatabases" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:tenant_databases_message_of_xml ~error_deserializer

  let request context (request : describe_tenant_databases_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_tenant_databases_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_tenant_databases_message) (output : tenant_databases_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_tenant_databases_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : tenant_databases_message) =
    match output.tenant_databases with Some items -> items | None -> []
end

module DescribeValidDBInstanceModifications = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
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

module DisableHttpEndpoint = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ -> "com.amazonaws.rds#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.rds#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidResourceStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_resource_state_fault_of_xml
        with
        | Ok s -> `InvalidResourceStateFault s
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
      ~endpoint_params:(fun (_ : disable_http_endpoint_request) -> [])
      ~input_serializer:(fun (request : disable_http_endpoint_request) ->
        disable_http_endpoint_request_to_query [] request)
      ~action:"DisableHttpEndpoint" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:disable_http_endpoint_response_of_xml ~error_deserializer

  let request context (request : disable_http_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disable_http_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module DownloadDBLogFilePortion = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBInstanceNotReadyFault _ -> "com.amazonaws.rds#DBInstanceNotReadyFault"
    | `DBLogFileNotFoundFault _ -> "com.amazonaws.rds#DBLogFileNotFoundFault"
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
    | "DBInstanceNotReady" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_ready_fault_of_xml
        with
        | Ok s -> `DBInstanceNotReadyFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBLogFileNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_log_file_not_found_fault_of_xml
        with
        | Ok s -> `DBLogFileNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : download_db_log_file_portion_message) -> [])
      ~input_serializer:(fun (request : download_db_log_file_portion_message) ->
        download_db_log_file_portion_message_to_query [] request)
      ~action:"DownloadDBLogFilePortion" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:download_db_log_file_portion_details_of_xml ~error_deserializer

  let request context (request : download_db_log_file_portion_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : download_db_log_file_portion_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : download_db_log_file_portion_message)
          (output : download_db_log_file_portion_details)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : download_db_log_file_portion_message) =
    Smaws_Lib.Direct.pages context paginator input
end

module EnableHttpEndpoint = struct
  let error_to_string = function
    | `InvalidResourceStateFault _ -> "com.amazonaws.rds#InvalidResourceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.rds#ResourceNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidResourceStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_resource_state_fault_of_xml
        with
        | Ok s -> `InvalidResourceStateFault s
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
      ~endpoint_params:(fun (_ : enable_http_endpoint_request) -> [])
      ~input_serializer:(fun (request : enable_http_endpoint_request) ->
        enable_http_endpoint_request_to_query [] request)
      ~action:"EnableHttpEndpoint" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:enable_http_endpoint_response_of_xml ~error_deserializer

  let request context (request : enable_http_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : enable_http_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module FailoverDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.rds#GlobalClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.rds#InvalidGlobalClusterStateFault"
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
    | `BlueGreenDeploymentNotFoundFault _ -> "com.amazonaws.rds#BlueGreenDeploymentNotFoundFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBProxyEndpointNotFoundFault _ -> "com.amazonaws.rds#DBProxyEndpointNotFoundFault"
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `DBProxyTargetGroupNotFoundFault _ -> "com.amazonaws.rds#DBProxyTargetGroupNotFoundFault"
    | `DBShardGroupNotFoundFault _ -> "com.amazonaws.rds#DBShardGroupNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | `DBSnapshotTenantDatabaseNotFoundFault _ ->
        "com.amazonaws.rds#DBSnapshotTenantDatabaseNotFoundFault"
    | `IntegrationNotFoundFault _ -> "com.amazonaws.rds#IntegrationNotFoundFault"
    | `TenantDatabaseNotFoundFault _ -> "com.amazonaws.rds#TenantDatabaseNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "BlueGreenDeploymentNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:blue_green_deployment_not_found_fault_of_xml
        with
        | Ok s -> `BlueGreenDeploymentNotFoundFault s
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
    | "DBProxyEndpointNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_endpoint_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyEndpointNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_group_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyTargetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBShardGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_shard_group_not_found_fault_of_xml
        with
        | Ok s -> `DBShardGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotTenantDatabaseNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_tenant_database_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotTenantDatabaseNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IntegrationNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_not_found_fault_of_xml
        with
        | Ok s -> `IntegrationNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TenantDatabaseNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_not_found_fault_of_xml
        with
        | Ok s -> `TenantDatabaseNotFoundFault s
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

module ModifyActivityStream = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.rds#ResourceNotFoundFault"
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
      ~endpoint_params:(fun (_ : modify_activity_stream_request) -> [])
      ~input_serializer:(fun (request : modify_activity_stream_request) ->
        modify_activity_stream_request_to_query [] request)
      ~action:"ModifyActivityStream" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:modify_activity_stream_response_of_xml ~error_deserializer

  let request context (request : modify_activity_stream_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_activity_stream_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCertificates = struct
  let error_to_string = function
    | `CertificateNotFoundFault _ -> "com.amazonaws.rds#CertificateNotFoundFault"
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
      ~endpoint_params:(fun (_ : modify_certificates_message) -> [])
      ~input_serializer:(fun (request : modify_certificates_message) ->
        modify_certificates_message_to_query [] request)
      ~action:"ModifyCertificates" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:modify_certificates_result_of_xml ~error_deserializer

  let request context (request : modify_certificates_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_certificates_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCurrentDBClusterCapacity = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `InvalidDBClusterCapacityFault _ -> "com.amazonaws.rds#InvalidDBClusterCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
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
    | "InvalidDBClusterCapacityFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InvalidDBClusterCapacityFault s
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
      ~endpoint_params:(fun (_ : modify_current_db_cluster_capacity_message) -> [])
      ~input_serializer:(fun (request : modify_current_db_cluster_capacity_message) ->
        modify_current_db_cluster_capacity_message_to_query [] request)
      ~action:"ModifyCurrentDBClusterCapacity"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_cluster_capacity_info_of_xml ~error_deserializer

  let request context (request : modify_current_db_cluster_capacity_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_current_db_cluster_capacity_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCustomDBEngineVersion = struct
  let error_to_string = function
    | `CustomDBEngineVersionNotFoundFault _ ->
        "com.amazonaws.rds#CustomDBEngineVersionNotFoundFault"
    | `InvalidCustomDBEngineVersionStateFault _ ->
        "com.amazonaws.rds#InvalidCustomDBEngineVersionStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CustomDBEngineVersionNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:custom_db_engine_version_not_found_fault_of_xml
        with
        | Ok s -> `CustomDBEngineVersionNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCustomDBEngineVersionStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_custom_db_engine_version_state_fault_of_xml
        with
        | Ok s -> `InvalidCustomDBEngineVersionStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_custom_db_engine_version_message) -> [])
      ~input_serializer:(fun (request : modify_custom_db_engine_version_message) ->
        modify_custom_db_engine_version_message_to_query [] request)
      ~action:"ModifyCustomDBEngineVersion" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_engine_version_of_xml ~error_deserializer

  let request context (request : modify_custom_db_engine_version_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_custom_db_engine_version_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBCluster = struct
  let error_to_string = function
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.rds#DBClusterAlreadyExistsFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.rds#DBClusterParameterGroupNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.rds#DBInstanceAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.rds#DomainNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidDBSecurityGroupStateFault _ -> "com.amazonaws.rds#InvalidDBSecurityGroupStateFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.rds#InvalidDBSubnetGroupStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.rds#InvalidGlobalClusterStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotAvailableFault _ -> "com.amazonaws.rds#StorageTypeNotAvailableFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "StorageTypeNotAvailableFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_type_not_available_fault_of_xml
        with
        | Ok s -> `StorageTypeNotAvailableFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "StorageTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_type_not_supported_fault_of_xml
        with
        | Ok s -> `StorageTypeNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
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
    | `DBClusterEndpointNotFoundFault _ -> "com.amazonaws.rds#DBClusterEndpointNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBClusterEndpointStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterEndpointStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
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
      ~service ~output_deserializer:db_cluster_endpoint_of_xml ~error_deserializer

  let request context (request : modify_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_cluster_endpoint_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBClusterParameterGroup = struct
  let error_to_string = function
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ -> "com.amazonaws.rds#InvalidDBParameterGroupStateFault"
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
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBClusterSnapshotNotFoundFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterSnapshotStateFault"
    | `SharedSnapshotQuotaExceededFault _ -> "com.amazonaws.rds#SharedSnapshotQuotaExceededFault"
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
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.rds#AuthorizationNotFoundFault"
    | `BackupPolicyNotFoundFault _ -> "com.amazonaws.rds#BackupPolicyNotFoundFault"
    | `CertificateNotFoundFault _ -> "com.amazonaws.rds#CertificateNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.rds#DBInstanceAlreadyExistsFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.rds#DBSecurityGroupNotFoundFault"
    | `DBUpgradeDependencyFailureFault _ -> "com.amazonaws.rds#DBUpgradeDependencyFailureFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.rds#DomainNotFoundFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBInstanceCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidDBSecurityGroupStateFault _ -> "com.amazonaws.rds#InvalidDBSecurityGroupStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `ProvisionedIopsNotAvailableInAZFault _ ->
        "com.amazonaws.rds#ProvisionedIopsNotAvailableInAZFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | `TenantDatabaseQuotaExceededFault _ -> "com.amazonaws.rds#TenantDatabaseQuotaExceededFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "BackupPolicyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:backup_policy_not_found_fault_of_xml
        with
        | Ok s -> `BackupPolicyNotFoundFault s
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
    | "TenantDatabaseQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_quota_exceeded_fault_of_xml
        with
        | Ok s -> `TenantDatabaseQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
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
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ -> "com.amazonaws.rds#InvalidDBParameterGroupStateFault"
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

module ModifyDBProxy = struct
  let error_to_string = function
    | `DBProxyAlreadyExistsFault _ -> "com.amazonaws.rds#DBProxyAlreadyExistsFault"
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `InvalidDBProxyStateFault _ -> "com.amazonaws.rds#InvalidDBProxyStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_already_exists_fault_of_xml
        with
        | Ok s -> `DBProxyAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBProxyStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_db_proxy_request) -> [])
      ~input_serializer:(fun (request : modify_db_proxy_request) ->
        modify_db_proxy_request_to_query [] request)
      ~action:"ModifyDBProxy" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:modify_db_proxy_response_of_xml ~error_deserializer

  let request context (request : modify_db_proxy_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_proxy_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBProxyEndpoint = struct
  let error_to_string = function
    | `DBProxyEndpointAlreadyExistsFault _ -> "com.amazonaws.rds#DBProxyEndpointAlreadyExistsFault"
    | `DBProxyEndpointNotFoundFault _ -> "com.amazonaws.rds#DBProxyEndpointNotFoundFault"
    | `InvalidDBProxyEndpointStateFault _ -> "com.amazonaws.rds#InvalidDBProxyEndpointStateFault"
    | `InvalidDBProxyStateFault _ -> "com.amazonaws.rds#InvalidDBProxyStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyEndpointAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_endpoint_already_exists_fault_of_xml
        with
        | Ok s -> `DBProxyEndpointAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyEndpointNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_endpoint_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyEndpointNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBProxyEndpointStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_endpoint_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyEndpointStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBProxyStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_db_proxy_endpoint_request) -> [])
      ~input_serializer:(fun (request : modify_db_proxy_endpoint_request) ->
        modify_db_proxy_endpoint_request_to_query [] request)
      ~action:"ModifyDBProxyEndpoint" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:modify_db_proxy_endpoint_response_of_xml ~error_deserializer

  let request context (request : modify_db_proxy_endpoint_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_proxy_endpoint_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBProxyTargetGroup = struct
  let error_to_string = function
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `DBProxyTargetGroupNotFoundFault _ -> "com.amazonaws.rds#DBProxyTargetGroupNotFoundFault"
    | `InvalidDBProxyStateFault _ -> "com.amazonaws.rds#InvalidDBProxyStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_group_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyTargetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBProxyStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_db_proxy_target_group_request) -> [])
      ~input_serializer:(fun (request : modify_db_proxy_target_group_request) ->
        modify_db_proxy_target_group_request_to_query [] request)
      ~action:"ModifyDBProxyTargetGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:modify_db_proxy_target_group_response_of_xml ~error_deserializer

  let request context (request : modify_db_proxy_target_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_proxy_target_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBRecommendation = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_db_recommendation_message) -> [])
      ~input_serializer:(fun (request : modify_db_recommendation_message) ->
        modify_db_recommendation_message_to_query [] request)
      ~action:"ModifyDBRecommendation" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:db_recommendation_message_of_xml ~error_deserializer

  let request context (request : modify_db_recommendation_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_recommendation_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBShardGroup = struct
  let error_to_string = function
    | `DBShardGroupAlreadyExistsFault _ -> "com.amazonaws.rds#DBShardGroupAlreadyExistsFault"
    | `DBShardGroupNotFoundFault _ -> "com.amazonaws.rds#DBShardGroupNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBShardGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_shard_group_already_exists_fault_of_xml
        with
        | Ok s -> `DBShardGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBShardGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_shard_group_not_found_fault_of_xml
        with
        | Ok s -> `DBShardGroupNotFoundFault s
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
      ~endpoint_params:(fun (_ : modify_db_shard_group_message) -> [])
      ~input_serializer:(fun (request : modify_db_shard_group_message) ->
        modify_db_shard_group_message_to_query [] request)
      ~action:"ModifyDBShardGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_shard_group_of_xml ~error_deserializer

  let request context (request : modify_db_shard_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_shard_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBSnapshot = struct
  let error_to_string = function
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.rds#InvalidDBSnapshotStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSnapshotState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_db_snapshot_message) -> [])
      ~input_serializer:(fun (request : modify_db_snapshot_message) ->
        modify_db_snapshot_message_to_query [] request)
      ~action:"ModifyDBSnapshot" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:modify_db_snapshot_result_of_xml ~error_deserializer

  let request context (request : modify_db_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBSnapshotAttribute = struct
  let error_to_string = function
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.rds#InvalidDBSnapshotStateFault"
    | `SharedSnapshotQuotaExceededFault _ -> "com.amazonaws.rds#SharedSnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSnapshotState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSnapshotStateFault s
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
      ~endpoint_params:(fun (_ : modify_db_snapshot_attribute_message) -> [])
      ~input_serializer:(fun (request : modify_db_snapshot_attribute_message) ->
        modify_db_snapshot_attribute_message_to_query [] request)
      ~action:"ModifyDBSnapshotAttribute" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:modify_db_snapshot_attribute_result_of_xml ~error_deserializer

  let request context (request : modify_db_snapshot_attribute_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_db_snapshot_attribute_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyDBSubnetGroup = struct
  let error_to_string = function
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.rds#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `DBSubnetQuotaExceededFault _ -> "com.amazonaws.rds#DBSubnetQuotaExceededFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.rds#InvalidDBSubnetGroupStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `SubnetAlreadyInUse _ -> "com.amazonaws.rds#SubnetAlreadyInUse"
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
        "com.amazonaws.rds#EventSubscriptionQuotaExceededFault"
    | `SNSInvalidTopicFault _ -> "com.amazonaws.rds#SNSInvalidTopicFault"
    | `SNSNoAuthorizationFault _ -> "com.amazonaws.rds#SNSNoAuthorizationFault"
    | `SNSTopicArnNotFoundFault _ -> "com.amazonaws.rds#SNSTopicArnNotFoundFault"
    | `SubscriptionCategoryNotFoundFault _ -> "com.amazonaws.rds#SubscriptionCategoryNotFoundFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.rds#SubscriptionNotFoundFault"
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
    | `GlobalClusterAlreadyExistsFault _ -> "com.amazonaws.rds#GlobalClusterAlreadyExistsFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.rds#GlobalClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.rds#InvalidGlobalClusterStateFault"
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

module ModifyIntegration = struct
  let error_to_string = function
    | `IntegrationConflictOperationFault _ -> "com.amazonaws.rds#IntegrationConflictOperationFault"
    | `IntegrationNotFoundFault _ -> "com.amazonaws.rds#IntegrationNotFoundFault"
    | `InvalidIntegrationStateFault _ -> "com.amazonaws.rds#InvalidIntegrationStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "IntegrationConflictOperationFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_conflict_operation_fault_of_xml
        with
        | Ok s -> `IntegrationConflictOperationFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IntegrationNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_not_found_fault_of_xml
        with
        | Ok s -> `IntegrationNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidIntegrationStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_integration_state_fault_of_xml
        with
        | Ok s -> `InvalidIntegrationStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_integration_message) -> [])
      ~input_serializer:(fun (request : modify_integration_message) ->
        modify_integration_message_to_query [] request)
      ~action:"ModifyIntegration" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:integration_of_xml ~error_deserializer

  let request context (request : modify_integration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_integration_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyOptionGroup = struct
  let error_to_string = function
    | `InvalidOptionGroupStateFault _ -> "com.amazonaws.rds#InvalidOptionGroupStateFault"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidOptionGroupStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_option_group_state_fault_of_xml
        with
        | Ok s -> `InvalidOptionGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "OptionGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_not_found_fault_of_xml
        with
        | Ok s -> `OptionGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_option_group_message) -> [])
      ~input_serializer:(fun (request : modify_option_group_message) ->
        modify_option_group_message_to_query [] request)
      ~action:"ModifyOptionGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:modify_option_group_result_of_xml ~error_deserializer

  let request context (request : modify_option_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_option_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyTenantDatabase = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `TenantDatabaseAlreadyExistsFault _ -> "com.amazonaws.rds#TenantDatabaseAlreadyExistsFault"
    | `TenantDatabaseNotFoundFault _ -> "com.amazonaws.rds#TenantDatabaseNotFoundFault"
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
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TenantDatabaseAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_already_exists_fault_of_xml
        with
        | Ok s -> `TenantDatabaseAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TenantDatabaseNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_not_found_fault_of_xml
        with
        | Ok s -> `TenantDatabaseNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_tenant_database_message) -> [])
      ~input_serializer:(fun (request : modify_tenant_database_message) ->
        modify_tenant_database_message_to_query [] request)
      ~action:"ModifyTenantDatabase" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:modify_tenant_database_result_of_xml ~error_deserializer

  let request context (request : modify_tenant_database_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_tenant_database_message) =
    Smaws_Lib.Direct.call context operation request
end

module PromoteReadReplica = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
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
      ~endpoint_params:(fun (_ : promote_read_replica_message) -> [])
      ~input_serializer:(fun (request : promote_read_replica_message) ->
        promote_read_replica_message_to_query [] request)
      ~action:"PromoteReadReplica" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:promote_read_replica_result_of_xml ~error_deserializer

  let request context (request : promote_read_replica_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : promote_read_replica_message) =
    Smaws_Lib.Direct.call context operation request
end

module PromoteReadReplicaDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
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

module PurchaseReservedDBInstancesOffering = struct
  let error_to_string = function
    | `ReservedDBInstanceAlreadyExistsFault _ ->
        "com.amazonaws.rds#ReservedDBInstanceAlreadyExistsFault"
    | `ReservedDBInstanceQuotaExceededFault _ ->
        "com.amazonaws.rds#ReservedDBInstanceQuotaExceededFault"
    | `ReservedDBInstancesOfferingNotFoundFault _ ->
        "com.amazonaws.rds#ReservedDBInstancesOfferingNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ReservedDBInstanceAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_db_instance_already_exists_fault_of_xml
        with
        | Ok s -> `ReservedDBInstanceAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReservedDBInstanceQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_db_instance_quota_exceeded_fault_of_xml
        with
        | Ok s -> `ReservedDBInstanceQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReservedDBInstancesOfferingNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_db_instances_offering_not_found_fault_of_xml
        with
        | Ok s -> `ReservedDBInstancesOfferingNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : purchase_reserved_db_instances_offering_message) -> [])
      ~input_serializer:(fun (request : purchase_reserved_db_instances_offering_message) ->
        purchase_reserved_db_instances_offering_message_to_query [] request)
      ~action:"PurchaseReservedDBInstancesOffering"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:purchase_reserved_db_instances_offering_result_of_xml ~error_deserializer

  let request context (request : purchase_reserved_db_instances_offering_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : purchase_reserved_db_instances_offering_message) =
    Smaws_Lib.Direct.call context operation request
end

module RebootDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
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
      ~endpoint_params:(fun (_ : reboot_db_cluster_message) -> [])
      ~input_serializer:(fun (request : reboot_db_cluster_message) ->
        reboot_db_cluster_message_to_query [] request)
      ~action:"RebootDBCluster" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:reboot_db_cluster_result_of_xml ~error_deserializer

  let request context (request : reboot_db_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_db_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module RebootDBInstance = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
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
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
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

module RebootDBShardGroup = struct
  let error_to_string = function
    | `DBShardGroupNotFoundFault _ -> "com.amazonaws.rds#DBShardGroupNotFoundFault"
    | `InvalidDBShardGroupStateFault _ -> "com.amazonaws.rds#InvalidDBShardGroupStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBShardGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_shard_group_not_found_fault_of_xml
        with
        | Ok s -> `DBShardGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBShardGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_shard_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBShardGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : reboot_db_shard_group_message) -> [])
      ~input_serializer:(fun (request : reboot_db_shard_group_message) ->
        reboot_db_shard_group_message_to_query [] request)
      ~action:"RebootDBShardGroup" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:db_shard_group_of_xml ~error_deserializer

  let request context (request : reboot_db_shard_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_db_shard_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module RegisterDBProxyTargets = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `DBProxyTargetAlreadyRegisteredFault _ ->
        "com.amazonaws.rds#DBProxyTargetAlreadyRegisteredFault"
    | `DBProxyTargetGroupNotFoundFault _ -> "com.amazonaws.rds#DBProxyTargetGroupNotFoundFault"
    | `InsufficientAvailableIPsInSubnetFault _ ->
        "com.amazonaws.rds#InsufficientAvailableIPsInSubnetFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidDBProxyStateFault _ -> "com.amazonaws.rds#InvalidDBProxyStateFault"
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
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetAlreadyRegisteredFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_already_registered_fault_of_xml
        with
        | Ok s -> `DBProxyTargetAlreadyRegisteredFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_group_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyTargetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientAvailableIPsInSubnetFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_available_i_ps_in_subnet_fault_of_xml
        with
        | Ok s -> `InsufficientAvailableIPsInSubnetFault s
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
    | "InvalidDBProxyStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_proxy_state_fault_of_xml
        with
        | Ok s -> `InvalidDBProxyStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : register_db_proxy_targets_request) -> [])
      ~input_serializer:(fun (request : register_db_proxy_targets_request) ->
        register_db_proxy_targets_request_to_query [] request)
      ~action:"RegisterDBProxyTargets" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:register_db_proxy_targets_response_of_xml ~error_deserializer

  let request context (request : register_db_proxy_targets_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : register_db_proxy_targets_request) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveFromGlobalCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.rds#GlobalClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.rds#InvalidGlobalClusterStateFault"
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
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBClusterRoleNotFoundFault _ -> "com.amazonaws.rds#DBClusterRoleNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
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

module RemoveRoleFromDBInstance = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBInstanceRoleNotFoundFault _ -> "com.amazonaws.rds#DBInstanceRoleNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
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
    | "DBInstanceRoleNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_role_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceRoleNotFoundFault s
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
      ~endpoint_params:(fun (_ : remove_role_from_db_instance_message) -> [])
      ~input_serializer:(fun (request : remove_role_from_db_instance_message) ->
        remove_role_from_db_instance_message_to_query [] request)
      ~action:"RemoveRoleFromDBInstance" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml
      ~error_deserializer

  let request context (request : remove_role_from_db_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_role_from_db_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveSourceIdentifierFromSubscription = struct
  let error_to_string = function
    | `SourceNotFoundFault _ -> "com.amazonaws.rds#SourceNotFoundFault"
    | `SubscriptionNotFoundFault _ -> "com.amazonaws.rds#SubscriptionNotFoundFault"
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
    | `BlueGreenDeploymentNotFoundFault _ -> "com.amazonaws.rds#BlueGreenDeploymentNotFoundFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBProxyEndpointNotFoundFault _ -> "com.amazonaws.rds#DBProxyEndpointNotFoundFault"
    | `DBProxyNotFoundFault _ -> "com.amazonaws.rds#DBProxyNotFoundFault"
    | `DBProxyTargetGroupNotFoundFault _ -> "com.amazonaws.rds#DBProxyTargetGroupNotFoundFault"
    | `DBShardGroupNotFoundFault _ -> "com.amazonaws.rds#DBShardGroupNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | `DBSnapshotTenantDatabaseNotFoundFault _ ->
        "com.amazonaws.rds#DBSnapshotTenantDatabaseNotFoundFault"
    | `IntegrationNotFoundFault _ -> "com.amazonaws.rds#IntegrationNotFoundFault"
    | `InvalidDBClusterEndpointStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterEndpointStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `TenantDatabaseNotFoundFault _ -> "com.amazonaws.rds#TenantDatabaseNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "BlueGreenDeploymentNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:blue_green_deployment_not_found_fault_of_xml
        with
        | Ok s -> `BlueGreenDeploymentNotFoundFault s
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
    | "DBProxyEndpointNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_endpoint_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyEndpointNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBProxyTargetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_proxy_target_group_not_found_fault_of_xml
        with
        | Ok s -> `DBProxyTargetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBShardGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_shard_group_not_found_fault_of_xml
        with
        | Ok s -> `DBShardGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBSnapshotTenantDatabaseNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_tenant_database_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotTenantDatabaseNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IntegrationNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:integration_not_found_fault_of_xml
        with
        | Ok s -> `IntegrationNotFoundFault s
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
    | "TenantDatabaseNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_not_found_fault_of_xml
        with
        | Ok s -> `TenantDatabaseNotFoundFault s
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
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ -> "com.amazonaws.rds#InvalidDBParameterGroupStateFault"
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
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `InvalidDBParameterGroupStateFault _ -> "com.amazonaws.rds#InvalidDBParameterGroupStateFault"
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

module RestoreDBClusterFromS3 = struct
  let error_to_string = function
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.rds#DBClusterAlreadyExistsFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.rds#DBClusterParameterGroupNotFoundFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.rds#DBClusterQuotaExceededFault"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.rds#DomainNotFoundFault"
    | `InsufficientStorageClusterCapacityFault _ ->
        "com.amazonaws.rds#InsufficientStorageClusterCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBSubnetGroupStateFault _ -> "com.amazonaws.rds#InvalidDBSubnetGroupStateFault"
    | `InvalidS3BucketFault _ -> "com.amazonaws.rds#InvalidS3BucketFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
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
    | "InvalidDBSubnetGroupStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_subnet_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSubnetGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidS3BucketFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_s3_bucket_fault_of_xml
        with
        | Ok s -> `InvalidS3BucketFault s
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
      ~endpoint_params:(fun (_ : restore_db_cluster_from_s3_message) -> [])
      ~input_serializer:(fun (request : restore_db_cluster_from_s3_message) ->
        restore_db_cluster_from_s3_message_to_query [] request)
      ~action:"RestoreDBClusterFromS3" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:restore_db_cluster_from_s3_result_of_xml ~error_deserializer

  let request context (request : restore_db_cluster_from_s3_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_db_cluster_from_s3_message) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreDBClusterFromSnapshot = struct
  let error_to_string = function
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.rds#DBClusterAlreadyExistsFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.rds#DBClusterParameterGroupNotFoundFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.rds#DBClusterQuotaExceededFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBClusterSnapshotNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.rds#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.rds#DomainNotFoundFault"
    | `InsufficientDBClusterCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBClusterCapacityFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBInstanceCapacityFault"
    | `InsufficientStorageClusterCapacityFault _ ->
        "com.amazonaws.rds#InsufficientStorageClusterCapacityFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.rds#InvalidDBSnapshotStateFault"
    | `InvalidRestoreFault _ -> "com.amazonaws.rds#InvalidRestoreFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "InsufficientDBClusterCapacityFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_db_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientDBClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientDBInstanceCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_db_instance_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientDBInstanceCapacityFault s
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
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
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
    | "StorageTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_type_not_supported_fault_of_xml
        with
        | Ok s -> `StorageTypeNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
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
    | `DBClusterAlreadyExistsFault _ -> "com.amazonaws.rds#DBClusterAlreadyExistsFault"
    | `DBClusterAutomatedBackupNotFoundFault _ ->
        "com.amazonaws.rds#DBClusterAutomatedBackupNotFoundFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBClusterParameterGroupNotFoundFault _ ->
        "com.amazonaws.rds#DBClusterParameterGroupNotFoundFault"
    | `DBClusterQuotaExceededFault _ -> "com.amazonaws.rds#DBClusterQuotaExceededFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBClusterSnapshotNotFoundFault"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.rds#DomainNotFoundFault"
    | `InsufficientDBClusterCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBClusterCapacityFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBInstanceCapacityFault"
    | `InsufficientStorageClusterCapacityFault _ ->
        "com.amazonaws.rds#InsufficientStorageClusterCapacityFault"
    | `InvalidDBClusterSnapshotStateFault _ ->
        "com.amazonaws.rds#InvalidDBClusterSnapshotStateFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.rds#InvalidDBSnapshotStateFault"
    | `InvalidRestoreFault _ -> "com.amazonaws.rds#InvalidRestoreFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "DBClusterAutomatedBackupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_automated_backup_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterAutomatedBackupNotFoundFault s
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
    | "DomainNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:domain_not_found_fault_of_xml
        with
        | Ok s -> `DomainNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientDBClusterCapacityFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_db_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientDBClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientDBInstanceCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_db_instance_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientDBInstanceCapacityFault s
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
    | "StorageTypeNotSupported" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:storage_type_not_supported_fault_of_xml
        with
        | Ok s -> `StorageTypeNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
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

module RestoreDBInstanceFromDBSnapshot = struct
  let error_to_string = function
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.rds#AuthorizationNotFoundFault"
    | `BackupPolicyNotFoundFault _ -> "com.amazonaws.rds#BackupPolicyNotFoundFault"
    | `CertificateNotFoundFault _ -> "com.amazonaws.rds#CertificateNotFoundFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBClusterSnapshotNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.rds#DBInstanceAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.rds#DBSecurityGroupNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.rds#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.rds#DomainNotFoundFault"
    | `InstanceQuotaExceededFault _ -> "com.amazonaws.rds#InstanceQuotaExceededFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBInstanceCapacityFault"
    | `InvalidDBSnapshotStateFault _ -> "com.amazonaws.rds#InvalidDBSnapshotStateFault"
    | `InvalidRestoreFault _ -> "com.amazonaws.rds#InvalidRestoreFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `ProvisionedIopsNotAvailableInAZFault _ ->
        "com.amazonaws.rds#ProvisionedIopsNotAvailableInAZFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | `TenantDatabaseQuotaExceededFault _ -> "com.amazonaws.rds#TenantDatabaseQuotaExceededFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "BackupPolicyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:backup_policy_not_found_fault_of_xml
        with
        | Ok s -> `BackupPolicyNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CertificateNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:certificate_not_found_fault_of_xml
        with
        | Ok s -> `CertificateNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBClusterSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_cluster_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBClusterSnapshotNotFoundFault s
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
    | "DBSnapshotNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `DBSnapshotNotFoundFault s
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
    | "TenantDatabaseQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_quota_exceeded_fault_of_xml
        with
        | Ok s -> `TenantDatabaseQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : restore_db_instance_from_db_snapshot_message) -> [])
      ~input_serializer:(fun (request : restore_db_instance_from_db_snapshot_message) ->
        restore_db_instance_from_db_snapshot_message_to_query [] request)
      ~action:"RestoreDBInstanceFromDBSnapshot"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:restore_db_instance_from_db_snapshot_result_of_xml ~error_deserializer

  let request context (request : restore_db_instance_from_db_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_db_instance_from_db_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreDBInstanceFromS3 = struct
  let error_to_string = function
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.rds#AuthorizationNotFoundFault"
    | `BackupPolicyNotFoundFault _ -> "com.amazonaws.rds#BackupPolicyNotFoundFault"
    | `CertificateNotFoundFault _ -> "com.amazonaws.rds#CertificateNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.rds#DBInstanceAlreadyExistsFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.rds#DBSecurityGroupNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.rds#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `InstanceQuotaExceededFault _ -> "com.amazonaws.rds#InstanceQuotaExceededFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBInstanceCapacityFault"
    | `InvalidS3BucketFault _ -> "com.amazonaws.rds#InvalidS3BucketFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `ProvisionedIopsNotAvailableInAZFault _ ->
        "com.amazonaws.rds#ProvisionedIopsNotAvailableInAZFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "BackupPolicyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:backup_policy_not_found_fault_of_xml
        with
        | Ok s -> `BackupPolicyNotFoundFault s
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
    | "InvalidS3BucketFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_s3_bucket_fault_of_xml
        with
        | Ok s -> `InvalidS3BucketFault s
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
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : restore_db_instance_from_s3_message) -> [])
      ~input_serializer:(fun (request : restore_db_instance_from_s3_message) ->
        restore_db_instance_from_s3_message_to_query [] request)
      ~action:"RestoreDBInstanceFromS3" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:restore_db_instance_from_s3_result_of_xml ~error_deserializer

  let request context (request : restore_db_instance_from_s3_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_db_instance_from_s3_message) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreDBInstanceToPointInTime = struct
  let error_to_string = function
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.rds#AuthorizationNotFoundFault"
    | `BackupPolicyNotFoundFault _ -> "com.amazonaws.rds#BackupPolicyNotFoundFault"
    | `CertificateNotFoundFault _ -> "com.amazonaws.rds#CertificateNotFoundFault"
    | `DBInstanceAlreadyExistsFault _ -> "com.amazonaws.rds#DBInstanceAlreadyExistsFault"
    | `DBInstanceAutomatedBackupNotFoundFault _ ->
        "com.amazonaws.rds#DBInstanceAutomatedBackupNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBParameterGroupNotFoundFault _ -> "com.amazonaws.rds#DBParameterGroupNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.rds#DBSecurityGroupNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.rds#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `DomainNotFoundFault _ -> "com.amazonaws.rds#DomainNotFoundFault"
    | `InstanceQuotaExceededFault _ -> "com.amazonaws.rds#InstanceQuotaExceededFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBInstanceCapacityFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidRestoreFault _ -> "com.amazonaws.rds#InvalidRestoreFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `NetworkTypeNotSupported _ -> "com.amazonaws.rds#NetworkTypeNotSupported"
    | `OptionGroupNotFoundFault _ -> "com.amazonaws.rds#OptionGroupNotFoundFault"
    | `PointInTimeRestoreNotEnabledFault _ -> "com.amazonaws.rds#PointInTimeRestoreNotEnabledFault"
    | `ProvisionedIopsNotAvailableInAZFault _ ->
        "com.amazonaws.rds#ProvisionedIopsNotAvailableInAZFault"
    | `StorageQuotaExceededFault _ -> "com.amazonaws.rds#StorageQuotaExceededFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | `TenantDatabaseQuotaExceededFault _ -> "com.amazonaws.rds#TenantDatabaseQuotaExceededFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "BackupPolicyNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:backup_policy_not_found_fault_of_xml
        with
        | Ok s -> `BackupPolicyNotFoundFault s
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
    | "DBInstanceAutomatedBackupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_automated_backup_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceAutomatedBackupNotFoundFault s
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
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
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
    | "OptionGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:option_group_not_found_fault_of_xml
        with
        | Ok s -> `OptionGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "PointInTimeRestoreNotEnabled" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:point_in_time_restore_not_enabled_fault_of_xml
        with
        | Ok s -> `PointInTimeRestoreNotEnabledFault s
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
    | "TenantDatabaseQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tenant_database_quota_exceeded_fault_of_xml
        with
        | Ok s -> `TenantDatabaseQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : restore_db_instance_to_point_in_time_message) -> [])
      ~input_serializer:(fun (request : restore_db_instance_to_point_in_time_message) ->
        restore_db_instance_to_point_in_time_message_to_query [] request)
      ~action:"RestoreDBInstanceToPointInTime"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:restore_db_instance_to_point_in_time_result_of_xml ~error_deserializer

  let request context (request : restore_db_instance_to_point_in_time_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_db_instance_to_point_in_time_message) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeDBSecurityGroupIngress = struct
  let error_to_string = function
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.rds#AuthorizationNotFoundFault"
    | `DBSecurityGroupNotFoundFault _ -> "com.amazonaws.rds#DBSecurityGroupNotFoundFault"
    | `InvalidDBSecurityGroupStateFault _ -> "com.amazonaws.rds#InvalidDBSecurityGroupStateFault"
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
    | "DBSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_security_group_not_found_fault_of_xml
        with
        | Ok s -> `DBSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBSecurityGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_security_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBSecurityGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : revoke_db_security_group_ingress_message) -> [])
      ~input_serializer:(fun (request : revoke_db_security_group_ingress_message) ->
        revoke_db_security_group_ingress_message_to_query [] request)
      ~action:"RevokeDBSecurityGroupIngress"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:revoke_db_security_group_ingress_result_of_xml ~error_deserializer

  let request context (request : revoke_db_security_group_ingress_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_db_security_group_ingress_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartActivityStream = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.rds#ResourceNotFoundFault"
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
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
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
      ~endpoint_params:(fun (_ : start_activity_stream_request) -> [])
      ~input_serializer:(fun (request : start_activity_stream_request) ->
        start_activity_stream_request_to_query [] request)
      ~action:"StartActivityStream" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:start_activity_stream_response_of_xml ~error_deserializer

  let request context (request : start_activity_stream_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_activity_stream_request) =
    Smaws_Lib.Direct.call context operation request
end

module StartDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidDBShardGroupStateFault _ -> "com.amazonaws.rds#InvalidDBShardGroupStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "InvalidDBShardGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_shard_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBShardGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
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

module StartDBInstance = struct
  let error_to_string = function
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.rds#AuthorizationNotFoundFault"
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBSubnetGroupDoesNotCoverEnoughAZs _ ->
        "com.amazonaws.rds#DBSubnetGroupDoesNotCoverEnoughAZs"
    | `DBSubnetGroupNotFoundFault _ -> "com.amazonaws.rds#DBSubnetGroupNotFoundFault"
    | `InsufficientDBInstanceCapacityFault _ ->
        "com.amazonaws.rds#InsufficientDBInstanceCapacityFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.rds#InvalidSubnet"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.rds#InvalidVPCNetworkStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `VpcEncryptionControlViolationException _ ->
        "com.amazonaws.rds#VpcEncryptionControlViolationException"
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
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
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
    | "VpcEncryptionControlViolationException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:vpc_encryption_control_violation_exception_of_xml
        with
        | Ok s -> `VpcEncryptionControlViolationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : start_db_instance_message) -> [])
      ~input_serializer:(fun (request : start_db_instance_message) ->
        start_db_instance_message_to_query [] request)
      ~action:"StartDBInstance" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:start_db_instance_result_of_xml ~error_deserializer

  let request context (request : start_db_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_db_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartDBInstanceAutomatedBackupsReplication = struct
  let error_to_string = function
    | `DBInstanceAutomatedBackupQuotaExceededFault _ ->
        "com.amazonaws.rds#DBInstanceAutomatedBackupQuotaExceededFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBInstanceAutomatedBackupStateFault _ ->
        "com.amazonaws.rds#InvalidDBInstanceAutomatedBackupStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
    | `StorageTypeNotSupportedFault _ -> "com.amazonaws.rds#StorageTypeNotSupportedFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DBInstanceAutomatedBackupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_automated_backup_quota_exceeded_fault_of_xml
        with
        | Ok s -> `DBInstanceAutomatedBackupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DBInstanceNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:db_instance_not_found_fault_of_xml
        with
        | Ok s -> `DBInstanceNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceAutomatedBackupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_automated_backup_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceAutomatedBackupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidDBInstanceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_instance_state_fault_of_xml
        with
        | Ok s -> `InvalidDBInstanceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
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
      ~endpoint_params:(fun (_ : start_db_instance_automated_backups_replication_message) -> [])
      ~input_serializer:(fun (request : start_db_instance_automated_backups_replication_message) ->
        start_db_instance_automated_backups_replication_message_to_query [] request)
      ~action:"StartDBInstanceAutomatedBackupsReplication"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:start_db_instance_automated_backups_replication_result_of_xml
      ~error_deserializer

  let request context (request : start_db_instance_automated_backups_replication_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : start_db_instance_automated_backups_replication_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartExportTask = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBClusterSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBClusterSnapshotNotFoundFault"
    | `DBSnapshotNotFoundFault _ -> "com.amazonaws.rds#DBSnapshotNotFoundFault"
    | `ExportTaskAlreadyExistsFault _ -> "com.amazonaws.rds#ExportTaskAlreadyExistsFault"
    | `IamRoleMissingPermissionsFault _ -> "com.amazonaws.rds#IamRoleMissingPermissionsFault"
    | `IamRoleNotFoundFault _ -> "com.amazonaws.rds#IamRoleNotFoundFault"
    | `InvalidExportOnlyFault _ -> "com.amazonaws.rds#InvalidExportOnlyFault"
    | `InvalidExportSourceStateFault _ -> "com.amazonaws.rds#InvalidExportSourceStateFault"
    | `InvalidS3BucketFault _ -> "com.amazonaws.rds#InvalidS3BucketFault"
    | `KMSKeyNotAccessibleFault _ -> "com.amazonaws.rds#KMSKeyNotAccessibleFault"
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
    | "ExportTaskAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:export_task_already_exists_fault_of_xml
        with
        | Ok s -> `ExportTaskAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IamRoleMissingPermissions" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:iam_role_missing_permissions_fault_of_xml
        with
        | Ok s -> `IamRoleMissingPermissionsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "IamRoleNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:iam_role_not_found_fault_of_xml
        with
        | Ok s -> `IamRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidExportOnly" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_export_only_fault_of_xml
        with
        | Ok s -> `InvalidExportOnlyFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidExportSourceState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_export_source_state_fault_of_xml
        with
        | Ok s -> `InvalidExportSourceStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidS3BucketFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_s3_bucket_fault_of_xml
        with
        | Ok s -> `InvalidS3BucketFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "KMSKeyNotAccessibleFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:kms_key_not_accessible_fault_of_xml
        with
        | Ok s -> `KMSKeyNotAccessibleFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : start_export_task_message) -> [])
      ~input_serializer:(fun (request : start_export_task_message) ->
        start_export_task_message_to_query [] request)
      ~action:"StartExportTask" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:export_task_of_xml ~error_deserializer

  let request context (request : start_export_task_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_export_task_message) =
    Smaws_Lib.Direct.call context operation request
end

module StopActivityStream = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `ResourceNotFoundFault _ -> "com.amazonaws.rds#ResourceNotFoundFault"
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
      ~endpoint_params:(fun (_ : stop_activity_stream_request) -> [])
      ~input_serializer:(fun (request : stop_activity_stream_request) ->
        stop_activity_stream_request_to_query [] request)
      ~action:"StopActivityStream" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:stop_activity_stream_response_of_xml ~error_deserializer

  let request context (request : stop_activity_stream_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_activity_stream_request) =
    Smaws_Lib.Direct.call context operation request
end

module StopDBCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `InvalidDBShardGroupStateFault _ -> "com.amazonaws.rds#InvalidDBShardGroupStateFault"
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
    | "InvalidDBShardGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_db_shard_group_state_fault_of_xml
        with
        | Ok s -> `InvalidDBShardGroupStateFault s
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

module StopDBInstance = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `DBSnapshotAlreadyExistsFault _ -> "com.amazonaws.rds#DBSnapshotAlreadyExistsFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.rds#SnapshotQuotaExceededFault"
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
      ~endpoint_params:(fun (_ : stop_db_instance_message) -> [])
      ~input_serializer:(fun (request : stop_db_instance_message) ->
        stop_db_instance_message_to_query [] request)
      ~action:"StopDBInstance" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:stop_db_instance_result_of_xml ~error_deserializer

  let request context (request : stop_db_instance_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_db_instance_message) =
    Smaws_Lib.Direct.call context operation request
end

module StopDBInstanceAutomatedBackupsReplication = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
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
      ~endpoint_params:(fun (_ : stop_db_instance_automated_backups_replication_message) -> [])
      ~input_serializer:(fun (request : stop_db_instance_automated_backups_replication_message) ->
        stop_db_instance_automated_backups_replication_message_to_query [] request)
      ~action:"StopDBInstanceAutomatedBackupsReplication"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:stop_db_instance_automated_backups_replication_result_of_xml
      ~error_deserializer

  let request context (request : stop_db_instance_automated_backups_replication_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : stop_db_instance_automated_backups_replication_message) =
    Smaws_Lib.Direct.call context operation request
end

module SwitchoverBlueGreenDeployment = struct
  let error_to_string = function
    | `BlueGreenDeploymentNotFoundFault _ -> "com.amazonaws.rds#BlueGreenDeploymentNotFoundFault"
    | `InvalidBlueGreenDeploymentStateFault _ ->
        "com.amazonaws.rds#InvalidBlueGreenDeploymentStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "BlueGreenDeploymentNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:blue_green_deployment_not_found_fault_of_xml
        with
        | Ok s -> `BlueGreenDeploymentNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidBlueGreenDeploymentStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_blue_green_deployment_state_fault_of_xml
        with
        | Ok s -> `InvalidBlueGreenDeploymentStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : switchover_blue_green_deployment_request) -> [])
      ~input_serializer:(fun (request : switchover_blue_green_deployment_request) ->
        switchover_blue_green_deployment_request_to_query [] request)
      ~action:"SwitchoverBlueGreenDeployment"
      ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/" ~service
      ~output_deserializer:switchover_blue_green_deployment_response_of_xml ~error_deserializer

  let request context (request : switchover_blue_green_deployment_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : switchover_blue_green_deployment_request) =
    Smaws_Lib.Direct.call context operation request
end

module SwitchoverGlobalCluster = struct
  let error_to_string = function
    | `DBClusterNotFoundFault _ -> "com.amazonaws.rds#DBClusterNotFoundFault"
    | `GlobalClusterNotFoundFault _ -> "com.amazonaws.rds#GlobalClusterNotFoundFault"
    | `InvalidDBClusterStateFault _ -> "com.amazonaws.rds#InvalidDBClusterStateFault"
    | `InvalidGlobalClusterStateFault _ -> "com.amazonaws.rds#InvalidGlobalClusterStateFault"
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

module SwitchoverReadReplica = struct
  let error_to_string = function
    | `DBInstanceNotFoundFault _ -> "com.amazonaws.rds#DBInstanceNotFoundFault"
    | `InvalidDBInstanceStateFault _ -> "com.amazonaws.rds#InvalidDBInstanceStateFault"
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
      ~endpoint_params:(fun (_ : switchover_read_replica_message) -> [])
      ~input_serializer:(fun (request : switchover_read_replica_message) ->
        switchover_read_replica_message_to_query [] request)
      ~action:"SwitchoverReadReplica" ~xmlNamespace:"http://rds.amazonaws.com/doc/2014-10-31/"
      ~service ~output_deserializer:switchover_read_replica_result_of_xml ~error_deserializer

  let request context (request : switchover_read_replica_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : switchover_read_replica_message) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_db_cluster_snapshot_message (x : db_cluster_snapshot_message) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DBClusterSnapshots",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_cluster_snapshot_list v)
            x.db_cluster_snapshots );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_db_cluster_snapshot_list (x : db_cluster_snapshot_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_cluster_snapshot v) x)

  and jmespath_of_db_cluster_snapshot (x : db_cluster_snapshot) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DBSystemId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.db_system_id
        );
        ( "DbClusterResourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_resource_id );
        ( "StorageThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.storage_throughput );
        ( "StorageType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.storage_type
        );
        ("TagList", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tag_list);
        ( "IAMDatabaseAuthenticationEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.iam_database_authentication_enabled );
        ( "SourceDBClusterSnapshotArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.source_db_cluster_snapshot_arn );
        ( "DBClusterSnapshotArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_snapshot_arn );
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "PreferredBackupWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_backup_window );
        ( "BackupRetentionPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.backup_retention_period );
        ( "StorageEncryptionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_storage_encryption_type v)
            x.storage_encryption_type );
        ( "StorageEncrypted",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.storage_encrypted );
        ( "PercentProgress",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.percent_progress );
        ( "SnapshotType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.snapshot_type
        );
        ( "LicenseModel",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.license_model
        );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "MasterUsername",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.master_username );
        ( "ClusterCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.cluster_create_time );
        ("VpcId", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.vpc_id);
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "AllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.allocated_storage );
        ( "EngineMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_mode );
        ( "Engine",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine );
        ( "SnapshotCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.snapshot_create_time );
        ( "DBClusterIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_identifier );
        ( "DBClusterSnapshotIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_snapshot_identifier );
        ( "AvailabilityZones",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_availability_zones v)
            x.availability_zones );
      ]

  and jmespath_of_tag_list (x : tag_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tag v) x)

  and jmespath_of_tag (x : tag) =
    Smaws_Lib.Jmespath.Object
      [
        ("Value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ("Key", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.key);
      ]

  and jmespath_of_storage_encryption_type (x : storage_encryption_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SSE -> "sse-rds"
      | CMK -> "sse-kms"
      | UNENCRYPTED -> "none"
      | Unknown_value v -> v)

  and jmespath_of_availability_zones (x : availability_zones) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_db_cluster_message (x : db_cluster_message) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DBClusters",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_db_cluster_list v) x.db_clusters
        );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_db_cluster_list (x : db_cluster_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_cluster v) x)

  and jmespath_of_db_cluster (x : db_cluster) =
    Smaws_Lib.Jmespath.Object
      [
        ( "InternetAccessGatewayEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.internet_access_gateway_enabled );
        ( "VPCNetworkingEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.vpc_networking_enabled );
        ( "EngineLifecycleSupport",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.engine_lifecycle_support );
        ( "CertificateDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_certificate_details v)
            x.certificate_details );
        ( "ClusterScalabilityType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cluster_scalability_type v)
            x.cluster_scalability_type );
        ( "LimitlessDatabase",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_limitless_database v)
            x.limitless_database );
        ( "AwsBackupRecoveryPointArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.aws_backup_recovery_point_arn );
        ( "LocalWriteForwardingStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_local_write_forwarding_status v)
            x.local_write_forwarding_status );
        ( "MasterUserSecret",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_master_user_secret v)
            x.master_user_secret );
        ( "DBSystemId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.db_system_id
        );
        ( "PerformanceInsightsRetentionPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.performance_insights_retention_period );
        ( "PerformanceInsightsKMSKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.performance_insights_kms_key_id );
        ( "PerformanceInsightsEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.performance_insights_enabled );
        ( "DatabaseInsightsMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_database_insights_mode v)
            x.database_insights_mode );
        ( "MonitoringRoleArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.monitoring_role_arn );
        ( "MonitoringInterval",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.monitoring_interval );
        ( "ServerlessV2PlatformVersion",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.serverless_v2_platform_version );
        ( "ServerlessV2ScalingConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_serverless_v2_scaling_configuration_info v)
            x.serverless_v2_scaling_configuration );
        ( "AutomaticRestartTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.automatic_restart_time );
        ( "NetworkType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.network_type
        );
        ( "GlobalWriteForwardingRequested",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.global_write_forwarding_requested );
        ( "GlobalWriteForwardingStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_write_forwarding_status v)
            x.global_write_forwarding_status );
        ( "GlobalClusterIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.global_cluster_identifier );
        ("TagList", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tag_list);
        ( "DomainMemberships",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_domain_membership_list v)
            x.domain_memberships );
        ( "CrossAccountClone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.cross_account_clone );
        ( "CopyTagsToSnapshot",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.copy_tags_to_snapshot );
        ( "ActivityStreamKinesisStreamName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.activity_stream_kinesis_stream_name );
        ( "ActivityStreamKmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.activity_stream_kms_key_id );
        ( "ActivityStreamStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_activity_stream_status v)
            x.activity_stream_status );
        ( "ActivityStreamMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_activity_stream_mode v)
            x.activity_stream_mode );
        ( "HttpEndpointEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.http_endpoint_enabled );
        ( "DeletionProtection",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.deletion_protection );
        ( "AutoMinorVersionUpgrade",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.auto_minor_version_upgrade );
        ( "PubliclyAccessible",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.publicly_accessible );
        ( "IOOptimizedNextAllowedModificationTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.io_optimized_next_allowed_modification_time );
        ( "StorageThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.storage_throughput );
        ( "Iops",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.iops );
        ( "StorageType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.storage_type
        );
        ( "DBClusterInstanceClass",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_instance_class );
        ( "RdsCustomClusterConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_rds_custom_cluster_configuration v)
            x.rds_custom_cluster_configuration );
        ( "ScalingConfigurationInfo",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_scaling_configuration_info v)
            x.scaling_configuration_info );
        ( "EngineMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_mode );
        ( "PendingModifiedValues",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cluster_pending_modified_values v)
            x.pending_modified_values );
        ( "Capacity",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.capacity
        );
        ( "EnabledCloudwatchLogsExports",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_type_list v)
            x.enabled_cloudwatch_logs_exports );
        ( "BacktrackConsumedChangeRecords",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.backtrack_consumed_change_records );
        ( "BacktrackWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int64 v)
            x.backtrack_window );
        ( "EarliestBacktrackTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.earliest_backtrack_time );
        ( "ClusterCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.cluster_create_time );
        ( "CloneGroupId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.clone_group_id
        );
        ( "IAMDatabaseAuthenticationEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.iam_database_authentication_enabled );
        ( "AssociatedRoles",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_cluster_roles v)
            x.associated_roles );
        ( "DBClusterArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.db_cluster_arn
        );
        ( "DbClusterResourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_resource_id );
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "StorageEncryptionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_storage_encryption_type v)
            x.storage_encryption_type );
        ( "StorageEncrypted",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.storage_encrypted );
        ( "HostedZoneId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.hosted_zone_id
        );
        ( "VpcSecurityGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_vpc_security_group_membership_list v)
            x.vpc_security_groups );
        ( "DBClusterMembers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_cluster_member_list v)
            x.db_cluster_members );
        ( "StatusInfos",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_cluster_status_info_list v)
            x.status_infos );
        ( "ReadReplicaIdentifiers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_read_replica_identifier_list v)
            x.read_replica_identifiers );
        ( "ReplicationSourceIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_source_identifier );
        ( "UpgradeRolloutOrder",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_upgrade_rollout_order v)
            x.upgrade_rollout_order );
        ( "PreferredMaintenanceWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_maintenance_window );
        ( "PreferredBackupWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_backup_window );
        ( "DBClusterOptionGroupMemberships",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_cluster_option_group_memberships v)
            x.db_cluster_option_group_memberships );
        ( "MasterUsername",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.master_username );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "LatestRestorableTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.latest_restorable_time );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "Engine",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine );
        ( "MultiAZ",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.multi_a_z );
        ( "CustomEndpoints",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.custom_endpoints
        );
        ( "ReaderEndpoint",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.reader_endpoint );
        ( "Endpoint",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.endpoint );
        ( "EarliestRestorableTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.earliest_restorable_time );
        ( "PercentProgress",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.percent_progress );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "DBSubnetGroup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_subnet_group );
        ( "DBClusterParameterGroup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_parameter_group );
        ( "DBClusterIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_identifier );
        ( "DatabaseName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.database_name
        );
        ( "CharacterSetName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.character_set_name );
        ( "BackupRetentionPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.backup_retention_period );
        ( "AvailabilityZones",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_availability_zones v)
            x.availability_zones );
        ( "AllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.allocated_storage );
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

  and jmespath_of_cluster_scalability_type (x : cluster_scalability_type) =
    Smaws_Lib.Jmespath.String
      (match x with LIMITLESS -> "limitless" | STANDARD -> "standard" | Unknown_value v -> v)

  and jmespath_of_limitless_database (x : limitless_database) =
    Smaws_Lib.Jmespath.Object
      [
        ( "MinRequiredACU",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Number v)
            x.min_required_ac_u );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_limitless_database_status v)
            x.status );
      ]

  and jmespath_of_limitless_database_status (x : limitless_database_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ERROR -> "error"
      | MODIFYING_MAX_CAPACITY -> "modifying-max-capacity"
      | DISABLING -> "disabling"
      | ENABLING -> "enabling"
      | DISABLED -> "disabled"
      | ENABLED -> "enabled"
      | NOT_IN_USE -> "not-in-use"
      | ACTIVE -> "active"
      | Unknown_value v -> v)

  and jmespath_of_local_write_forwarding_status (x : local_write_forwarding_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | REQUESTED -> "requested"
      | DISABLING -> "disabling"
      | ENABLING -> "enabling"
      | DISABLED -> "disabled"
      | ENABLED -> "enabled"
      | Unknown_value v -> v)

  and jmespath_of_master_user_secret (x : master_user_secret) =
    Smaws_Lib.Jmespath.Object
      [
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "SecretStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.secret_status
        );
        ( "SecretArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.secret_arn );
      ]

  and jmespath_of_database_insights_mode (x : database_insights_mode) =
    Smaws_Lib.Jmespath.String
      (match x with ADVANCED -> "advanced" | STANDARD -> "standard" | Unknown_value v -> v)

  and jmespath_of_serverless_v2_scaling_configuration_info
      (x : serverless_v2_scaling_configuration_info) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SecondsUntilAutoPause",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.seconds_until_auto_pause );
        ( "MaxCapacity",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.max_capacity
        );
        ( "MinCapacity",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Number v) x.min_capacity
        );
      ]

  and jmespath_of_write_forwarding_status (x : write_forwarding_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | UNKNOWN -> "unknown"
      | DISABLING -> "disabling"
      | ENABLING -> "enabling"
      | DISABLED -> "disabled"
      | ENABLED -> "enabled"
      | Unknown_value v -> v)

  and jmespath_of_domain_membership_list (x : domain_membership_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_domain_membership v) x)

  and jmespath_of_domain_membership (x : domain_membership) =
    Smaws_Lib.Jmespath.Object
      [
        ("DnsIps", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_string_list v) x.dns_ips);
        ( "AuthSecretArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.auth_secret_arn );
        ("OU", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.o_u);
        ( "IAMRoleName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.iam_role_name
        );
        ("FQDN", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.fqd_n);
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "Domain",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.domain );
      ]

  and jmespath_of_string_list (x : string_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_activity_stream_status (x : activity_stream_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Stopping -> "stopping"
      | Started -> "started"
      | Starting -> "starting"
      | Stopped -> "stopped"
      | Unknown_value v -> v)

  and jmespath_of_activity_stream_mode (x : activity_stream_mode) =
    Smaws_Lib.Jmespath.String
      (match x with Async -> "async" | Sync -> "sync" | Unknown_value v -> v)

  and jmespath_of_rds_custom_cluster_configuration (x : rds_custom_cluster_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ReplicaMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_replica_mode v) x.replica_mode );
        ( "TransitGatewayMulticastDomainId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.transit_gateway_multicast_domain_id );
        ( "InterconnectSubnetId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.interconnect_subnet_id );
      ]

  and jmespath_of_replica_mode (x : replica_mode) =
    Smaws_Lib.Jmespath.String
      (match x with
      | MOUNTED -> "mounted"
      | OPEN_READ_ONLY -> "open-read-only"
      | Unknown_value v -> v)

  and jmespath_of_scaling_configuration_info (x : scaling_configuration_info) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SecondsBeforeTimeout",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.seconds_before_timeout );
        ( "TimeoutAction",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.timeout_action
        );
        ( "SecondsUntilAutoPause",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.seconds_until_auto_pause );
        ( "AutoPause",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.auto_pause );
        ( "MaxCapacity",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_capacity );
        ( "MinCapacity",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.min_capacity );
      ]

  and jmespath_of_cluster_pending_modified_values (x : cluster_pending_modified_values) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CertificateDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_certificate_details v)
            x.certificate_details );
        ( "Iops",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.iops );
        ( "RdsCustomClusterConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_rds_custom_cluster_configuration v)
            x.rds_custom_cluster_configuration );
        ( "AllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.allocated_storage );
        ( "StorageType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.storage_type
        );
        ( "BackupRetentionPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.backup_retention_period );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "IAMDatabaseAuthenticationEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.iam_database_authentication_enabled );
        ( "MasterUserPassword",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.master_user_password );
        ( "DBClusterIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_identifier );
        ( "PendingCloudwatchLogsExports",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_pending_cloudwatch_logs_exports v)
            x.pending_cloudwatch_logs_exports );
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

  and jmespath_of_log_type_list (x : log_type_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_db_cluster_roles (x : db_cluster_roles) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_cluster_role v) x)

  and jmespath_of_db_cluster_role (x : db_cluster_role) =
    Smaws_Lib.Jmespath.Object
      [
        ( "FeatureName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.feature_name
        );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "RoleArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.role_arn );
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

  and jmespath_of_db_cluster_member_list (x : db_cluster_member_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_cluster_member v) x)

  and jmespath_of_db_cluster_member (x : db_cluster_member) =
    Smaws_Lib.Jmespath.Object
      [
        ( "PromotionTier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.promotion_tier );
        ( "DBClusterParameterGroupStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_parameter_group_status );
        ( "IsClusterWriter",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.is_cluster_writer );
        ( "DBInstanceIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_identifier );
      ]

  and jmespath_of_db_cluster_status_info_list (x : db_cluster_status_info_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_cluster_status_info v) x)

  and jmespath_of_db_cluster_status_info (x : db_cluster_status_info) =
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

  and jmespath_of_read_replica_identifier_list (x : read_replica_identifier_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_upgrade_rollout_order (x : upgrade_rollout_order) =
    Smaws_Lib.Jmespath.String
      (match x with LAST -> "last" | SECOND -> "second" | FIRST -> "first" | Unknown_value v -> v)

  and jmespath_of_db_cluster_option_group_memberships (x : db_cluster_option_group_memberships) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_cluster_option_group_status v) x)

  and jmespath_of_db_cluster_option_group_status (x : db_cluster_option_group_status) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "DBClusterOptionGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_cluster_option_group_name );
      ]

  and jmespath_of_db_instance_message (x : db_instance_message) =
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
        ( "StorageVolumeStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.storage_volume_status );
        ( "AdditionalStorageVolumes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_additional_storage_volumes_output_list v)
            x.additional_storage_volumes );
        ( "EngineLifecycleSupport",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.engine_lifecycle_support );
        ( "IsStorageConfigUpgradeAvailable",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.is_storage_config_upgrade_available );
        ( "DedicatedLogVolume",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.dedicated_log_volume );
        ( "MultiTenant",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.multi_tenant );
        ( "PercentProgress",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.percent_progress );
        ( "ReadReplicaSourceDBClusterIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.read_replica_source_db_cluster_identifier );
        ( "MasterUserSecret",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_master_user_secret v)
            x.master_user_secret );
        ( "DBSystemId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.db_system_id
        );
        ( "CertificateDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_certificate_details v)
            x.certificate_details );
        ( "ActivityStreamPolicyStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_activity_stream_policy_status v)
            x.activity_stream_policy_status );
        ( "CustomIamInstanceProfile",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.custom_iam_instance_profile );
        ( "AutomaticRestartTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.automatic_restart_time );
        ( "BackupTarget",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.backup_target
        );
        ( "DBInstanceAutomatedBackupsReplications",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_instance_automated_backups_replication_list v)
            x.db_instance_automated_backups_replications );
        ( "AwsBackupRecoveryPointArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.aws_backup_recovery_point_arn );
        ( "ActivityStreamEngineNativeAuditFieldsIncluded",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.activity_stream_engine_native_audit_fields_included );
        ( "ActivityStreamMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_activity_stream_mode v)
            x.activity_stream_mode );
        ( "ActivityStreamKinesisStreamName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.activity_stream_kinesis_stream_name );
        ( "ActivityStreamKmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.activity_stream_kms_key_id );
        ( "ActivityStreamStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_activity_stream_status v)
            x.activity_stream_status );
        ( "NetworkType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.network_type
        );
        ( "CustomerOwnedIpEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.customer_owned_ip_enabled );
        ( "ResumeFullAutomationModeTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.resume_full_automation_mode_time );
        ( "AutomationMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_automation_mode v)
            x.automation_mode );
        ("TagList", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tag_list);
        ( "MaxAllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_allocated_storage );
        ( "ListenerEndpoint",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_endpoint v) x.listener_endpoint
        );
        ( "AssociatedRoles",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_instance_roles v)
            x.associated_roles );
        ( "DeletionProtection",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.deletion_protection );
        ( "ProcessorFeatures",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_processor_feature_list v)
            x.processor_features );
        ( "EnabledCloudwatchLogsExports",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_type_list v)
            x.enabled_cloudwatch_logs_exports );
        ( "PerformanceInsightsRetentionPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.performance_insights_retention_period );
        ( "PerformanceInsightsKMSKeyId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.performance_insights_kms_key_id );
        ( "PerformanceInsightsEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.performance_insights_enabled );
        ( "DatabaseInsightsMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_database_insights_mode v)
            x.database_insights_mode );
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
        ( "StorageEncryptionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_storage_encryption_type v)
            x.storage_encryption_type );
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
        ( "NcharCharacterSetName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.nchar_character_set_name );
        ( "CharacterSetName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.character_set_name );
        ( "OptionGroupMemberships",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_option_group_membership_list v)
            x.option_group_memberships );
        ( "StorageThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.storage_throughput );
        ( "Iops",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.iops );
        ( "LicenseModel",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.license_model
        );
        ( "ReplicaMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_replica_mode v) x.replica_mode );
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
        ( "UpgradeRolloutOrder",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_upgrade_rollout_order v)
            x.upgrade_rollout_order );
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

  and jmespath_of_additional_storage_volumes_output_list
      (x : additional_storage_volumes_output_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_additional_storage_volume_output v) x)

  and jmespath_of_additional_storage_volume_output (x : additional_storage_volume_output) =
    Smaws_Lib.Jmespath.Object
      [
        ( "StorageType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.storage_type
        );
        ( "StorageThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.storage_throughput );
        ( "MaxAllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_allocated_storage );
        ( "IOPS",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.iop_s );
        ( "AllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.allocated_storage );
        ( "StorageVolumeStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.storage_volume_status );
        ( "VolumeName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.volume_name );
      ]

  and jmespath_of_activity_stream_policy_status (x : activity_stream_policy_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | Unlocking_policy -> "unlocking-policy"
      | Locking_policy -> "locking-policy"
      | Unlocked -> "unlocked"
      | Locked -> "locked"
      | Unknown_value v -> v)

  and jmespath_of_db_instance_automated_backups_replication_list
      (x : db_instance_automated_backups_replication_list) =
    Smaws_Lib.Jmespath.List
      (List.map (fun v -> jmespath_of_db_instance_automated_backups_replication v) x)

  and jmespath_of_db_instance_automated_backups_replication
      (x : db_instance_automated_backups_replication) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DBInstanceAutomatedBackupsArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_automated_backups_arn );
      ]

  and jmespath_of_automation_mode (x : automation_mode) =
    Smaws_Lib.Jmespath.String
      (match x with ALL_PAUSED -> "all-paused" | FULL -> "full" | Unknown_value v -> v)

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

  and jmespath_of_db_instance_roles (x : db_instance_roles) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_instance_role v) x)

  and jmespath_of_db_instance_role (x : db_instance_role) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "FeatureName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.feature_name
        );
        ( "RoleArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.role_arn );
      ]

  and jmespath_of_processor_feature_list (x : processor_feature_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_processor_feature v) x)

  and jmespath_of_processor_feature (x : processor_feature) =
    Smaws_Lib.Jmespath.Object
      [
        ("Value", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.value);
        ("Name", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.name);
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
        ( "AdditionalStorageVolumes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_additional_storage_volumes_list v)
            x.additional_storage_volumes );
        ( "Engine",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine );
        ( "DedicatedLogVolume",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.dedicated_log_volume );
        ( "IAMDatabaseAuthenticationEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.iam_database_authentication_enabled );
        ( "MultiTenant",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.multi_tenant );
        ( "ResumeFullAutomationModeTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.resume_full_automation_mode_time );
        ( "AutomationMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_automation_mode v)
            x.automation_mode );
        ( "ProcessorFeatures",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_processor_feature_list v)
            x.processor_features );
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
        ( "StorageThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.storage_throughput );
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

  and jmespath_of_additional_storage_volumes_list (x : additional_storage_volumes_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_additional_storage_volume v) x)

  and jmespath_of_additional_storage_volume (x : additional_storage_volume) =
    Smaws_Lib.Jmespath.Object
      [
        ( "StorageType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.storage_type
        );
        ( "StorageThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.storage_throughput );
        ( "MaxAllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.max_allocated_storage );
        ( "IOPS",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.iop_s );
        ( "AllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.allocated_storage );
        ("VolumeName", Smaws_Lib.Jmespath.String x.volume_name);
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

  and jmespath_of_subnet_list (x : subnet_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_subnet v) x)

  and jmespath_of_subnet (x : subnet) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SubnetStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.subnet_status
        );
        ( "SubnetOutpost",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_outpost v) x.subnet_outpost );
        ( "SubnetAvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_availability_zone v)
            x.subnet_availability_zone );
        ( "SubnetIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.subnet_identifier );
      ]

  and jmespath_of_outpost (x : outpost) =
    Smaws_Lib.Jmespath.Object
      [ ("Arn", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.arn) ]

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

  and jmespath_of_db_snapshot_message (x : db_snapshot_message) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DBSnapshots",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_db_snapshot_list v)
            x.db_snapshots );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_db_snapshot_list (x : db_snapshot_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_db_snapshot v) x)

  and jmespath_of_db_snapshot (x : db_snapshot) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SnapshotAvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.snapshot_availability_zone );
        ( "AdditionalStorageVolumes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_additional_storage_volumes_list v)
            x.additional_storage_volumes );
        ( "DedicatedLogVolume",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.dedicated_log_volume );
        ( "MultiTenant",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.multi_tenant );
        ( "DBSystemId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.db_system_id
        );
        ( "SnapshotDatabaseTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.snapshot_database_time );
        ( "OriginalSnapshotCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.original_snapshot_create_time );
        ( "SnapshotTarget",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.snapshot_target );
        ("TagList", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tag_list);
        ( "DbiResourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.dbi_resource_id );
        ( "ProcessorFeatures",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_processor_feature_list v)
            x.processor_features );
        ( "IAMDatabaseAuthenticationEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.iam_database_authentication_enabled );
        ( "Timezone",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.timezone );
        ( "DBSnapshotArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_snapshot_arn );
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "PreferredBackupWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_backup_window );
        ( "BackupRetentionPeriod",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.backup_retention_period );
        ( "StorageEncryptionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_storage_encryption_type v)
            x.storage_encryption_type );
        ( "Encrypted",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.encrypted );
        ( "TdeCredentialArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.tde_credential_arn );
        ( "StorageType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.storage_type
        );
        ( "SourceDBSnapshotIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.source_db_snapshot_identifier );
        ( "SourceRegion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.source_region
        );
        ( "PercentProgress",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.percent_progress );
        ( "OptionGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.option_group_name );
        ( "StorageThroughput",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.storage_throughput );
        ( "Iops",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.iops );
        ( "SnapshotType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.snapshot_type
        );
        ( "LicenseModel",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.license_model
        );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "MasterUsername",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.master_username );
        ( "InstanceCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.instance_create_time );
        ("VpcId", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.vpc_id);
        ( "AvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.availability_zone );
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "AllocatedStorage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.allocated_storage );
        ( "Engine",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine );
        ( "SnapshotCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.snapshot_create_time );
        ( "DBInstanceIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_identifier );
        ( "DBSnapshotIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_snapshot_identifier );
      ]

  and jmespath_of_tenant_databases_message (x : tenant_databases_message) =
    Smaws_Lib.Jmespath.Object
      [
        ( "TenantDatabases",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_tenant_databases_list v)
            x.tenant_databases );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_tenant_databases_list (x : tenant_databases_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_tenant_database v) x)

  and jmespath_of_tenant_database (x : tenant_database) =
    Smaws_Lib.Jmespath.Object
      [
        ("TagList", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_tag_list v) x.tag_list);
        ( "MasterUserSecret",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_master_user_secret v)
            x.master_user_secret );
        ( "PendingModifiedValues",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_tenant_database_pending_modified_values v)
            x.pending_modified_values );
        ( "DeletionProtection",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.deletion_protection );
        ( "NcharCharacterSetName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.nchar_character_set_name );
        ( "CharacterSetName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.character_set_name );
        ( "TenantDatabaseARN",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.tenant_database_ar_n );
        ( "TenantDatabaseResourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.tenant_database_resource_id );
        ( "DbiResourceId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.dbi_resource_id );
        ( "MasterUsername",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.master_username );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "TenantDBName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.tenant_db_name
        );
        ( "DBInstanceIdentifier",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.db_instance_identifier );
        ( "TenantDatabaseCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.tenant_database_create_time );
      ]

  and jmespath_of_tenant_database_pending_modified_values
      (x : tenant_database_pending_modified_values) =
    Smaws_Lib.Jmespath.Object
      [
        ( "TenantDBName",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.tenant_db_name
        );
        ( "MasterUserPassword",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.master_user_password );
      ]

  let db_cluster_snapshot_available =
    {
      Smaws_Lib.Waiter.name = "DBClusterSnapshotAvailable";
      operation = DescribeDBClusterSnapshots.operation;
      to_jmespath = jmespath_of_db_cluster_snapshot_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusterSnapshots[].Status";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusterSnapshots[].Status";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusterSnapshots[].Status";
                  expected = "deleting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusterSnapshots[].Status";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusterSnapshots[].Status";
                  expected = "incompatible-restore";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusterSnapshots[].Status";
                  expected = "incompatible-parameters";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_db_cluster_snapshot_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait db_cluster_snapshot_available input

  let db_cluster_snapshot_deleted =
    {
      Smaws_Lib.Waiter.name = "DBClusterSnapshotDeleted";
      operation = DescribeDBClusterSnapshots.operation;
      to_jmespath = jmespath_of_db_cluster_snapshot_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(DBClusterSnapshots) == `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "DBClusterSnapshotNotFoundFault";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusterSnapshots[].Status";
                  expected = "creating";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusterSnapshots[].Status";
                  expected = "modifying";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusterSnapshots[].Status";
                  expected = "rebooting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusterSnapshots[].Status";
                  expected = "resetting-master-credentials";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_db_cluster_snapshot_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait db_cluster_snapshot_deleted input

  let db_cluster_available =
    {
      Smaws_Lib.Waiter.name = "DBClusterAvailable";
      operation = DescribeDBClusters.operation;
      to_jmespath = jmespath_of_db_cluster_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusters[].Status";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusters[].Status";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusters[].Status";
                  expected = "deleting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusters[].Status";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusters[].Status";
                  expected = "incompatible-restore";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusters[].Status";
                  expected = "incompatible-parameters";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_db_cluster_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait db_cluster_available input

  let db_cluster_deleted =
    {
      Smaws_Lib.Waiter.name = "DBClusterDeleted";
      operation = DescribeDBClusters.operation;
      to_jmespath = jmespath_of_db_cluster_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(DBClusters) == `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "DBClusterNotFoundFault";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusters[].Status";
                  expected = "creating";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusters[].Status";
                  expected = "modifying";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusters[].Status";
                  expected = "rebooting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBClusters[].Status";
                  expected = "resetting-master-credentials";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_db_cluster_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait db_cluster_deleted input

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
      max_delay = 1800.;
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
                  path = "length(DBInstances) == `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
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
      max_delay = 1800.;
    }

  let wait_until_db_instance_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait db_instance_deleted input

  let db_snapshot_available =
    {
      Smaws_Lib.Waiter.name = "DBSnapshotAvailable";
      operation = DescribeDBSnapshots.operation;
      to_jmespath = jmespath_of_db_snapshot_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBSnapshots[].Status";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBSnapshots[].Status";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBSnapshots[].Status";
                  expected = "deleting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBSnapshots[].Status";
                  expected = "failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBSnapshots[].Status";
                  expected = "incompatible-restore";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBSnapshots[].Status";
                  expected = "incompatible-parameters";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_db_snapshot_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait db_snapshot_available input

  let db_snapshot_deleted =
    {
      Smaws_Lib.Waiter.name = "DBSnapshotDeleted";
      operation = DescribeDBSnapshots.operation;
      to_jmespath = jmespath_of_db_snapshot_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(DBSnapshots) == `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "DBSnapshotNotFound";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBSnapshots[].Status";
                  expected = "creating";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBSnapshots[].Status";
                  expected = "modifying";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBSnapshots[].Status";
                  expected = "rebooting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "DBSnapshots[].Status";
                  expected = "resetting-master-credentials";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_db_snapshot_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait db_snapshot_deleted input

  let tenant_database_available =
    {
      Smaws_Lib.Waiter.name = "TenantDatabaseAvailable";
      operation = DescribeTenantDatabases.operation;
      to_jmespath = jmespath_of_tenant_databases_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TenantDatabases[].Status";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TenantDatabases[].Status";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TenantDatabases[].Status";
                  expected = "incompatible-parameters";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "TenantDatabases[].Status";
                  expected = "incompatible-restore";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_tenant_database_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait tenant_database_available input

  let tenant_database_deleted =
    {
      Smaws_Lib.Waiter.name = "TenantDatabaseDeleted";
      operation = DescribeTenantDatabases.operation;
      to_jmespath = jmespath_of_tenant_databases_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "length(TenantDatabases) == `0`";
                  expected = "true";
                  comparator = Smaws_Lib.Waiter.Boolean_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "DBInstanceNotFoundFault";
          };
        ];
      min_delay = 30.;
      max_delay = 1800.;
    }

  let wait_until_tenant_database_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait tenant_database_deleted input
end
