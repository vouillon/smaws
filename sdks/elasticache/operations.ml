open Types
open Service_metadata
open Query_deserializers
open Query_serializers

module AddTagsToResource = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `CacheSubnetGroupNotFoundFault _ -> "com.amazonaws.elasticache#CacheSubnetGroupNotFoundFault"
    | `InvalidARNFault _ -> "com.amazonaws.elasticache#InvalidARNFault"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `InvalidServerlessCacheSnapshotStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheSnapshotStateFault"
    | `InvalidServerlessCacheStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheStateFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `ReservedCacheNodeNotFoundFault _ ->
        "com.amazonaws.elasticache#ReservedCacheNodeNotFoundFault"
    | `ServerlessCacheNotFoundFault _ -> "com.amazonaws.elasticache#ServerlessCacheNotFoundFault"
    | `ServerlessCacheSnapshotNotFoundFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotNotFoundFault"
    | `SnapshotNotFoundFault _ -> "com.amazonaws.elasticache#SnapshotNotFoundFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | `UserGroupNotFoundFault _ -> "com.amazonaws.elasticache#UserGroupNotFoundFault"
    | `UserNotFoundFault _ -> "com.amazonaws.elasticache#UserNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidARN" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_arn_fault_of_xml
        with
        | Ok s -> `InvalidARNFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReservedCacheNodeNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_cache_node_not_found_fault_of_xml
        with
        | Ok s -> `ReservedCacheNodeNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_not_found_fault_of_xml
        with
        | Ok s -> `SnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_not_found_fault_of_xml
        with
        | Ok s -> `UserGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_not_found_fault_of_xml
        with
        | Ok s -> `UserNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : add_tags_to_resource_message) -> [])
      ~input_serializer:(fun (request : add_tags_to_resource_message) ->
        add_tags_to_resource_message_to_query [] request)
      ~action:"AddTagsToResource" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:tag_list_message_of_xml ~error_deserializer

  let request context (request : add_tags_to_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : add_tags_to_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module AuthorizeCacheSecurityGroupIngress = struct
  let error_to_string = function
    | `AuthorizationAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#AuthorizationAlreadyExistsFault"
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `InvalidCacheSecurityGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidCacheSecurityGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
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
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheSecurityGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_security_group_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheSecurityGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : authorize_cache_security_group_ingress_message) -> [])
      ~input_serializer:(fun (request : authorize_cache_security_group_ingress_message) ->
        authorize_cache_security_group_ingress_message_to_query [] request)
      ~action:"AuthorizeCacheSecurityGroupIngress"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:authorize_cache_security_group_ingress_result_of_xml ~error_deserializer

  let request context (request : authorize_cache_security_group_ingress_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : authorize_cache_security_group_ingress_message) =
    Smaws_Lib.Direct.call context operation request
end

module BatchApplyUpdateAction = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ServiceUpdateNotFoundFault _ -> "com.amazonaws.elasticache#ServiceUpdateNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceUpdateNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_update_not_found_fault_of_xml
        with
        | Ok s -> `ServiceUpdateNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : batch_apply_update_action_message) -> [])
      ~input_serializer:(fun (request : batch_apply_update_action_message) ->
        batch_apply_update_action_message_to_query [] request)
      ~action:"BatchApplyUpdateAction"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:update_action_results_message_of_xml ~error_deserializer

  let request context (request : batch_apply_update_action_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_apply_update_action_message) =
    Smaws_Lib.Direct.call context operation request
end

module BatchStopUpdateAction = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ServiceUpdateNotFoundFault _ -> "com.amazonaws.elasticache#ServiceUpdateNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceUpdateNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_update_not_found_fault_of_xml
        with
        | Ok s -> `ServiceUpdateNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : batch_stop_update_action_message) -> [])
      ~input_serializer:(fun (request : batch_stop_update_action_message) ->
        batch_stop_update_action_message_to_query [] request)
      ~action:"BatchStopUpdateAction"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:update_action_results_message_of_xml ~error_deserializer

  let request context (request : batch_stop_update_action_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_stop_update_action_message) =
    Smaws_Lib.Direct.call context operation request
end

module CompleteMigration = struct
  let error_to_string = function
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `ReplicationGroupNotUnderMigrationFault _ ->
        "com.amazonaws.elasticache#ReplicationGroupNotUnderMigrationFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotUnderMigrationFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_under_migration_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotUnderMigrationFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : complete_migration_message) -> [])
      ~input_serializer:(fun (request : complete_migration_message) ->
        complete_migration_message_to_query [] request)
      ~action:"CompleteMigration" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:complete_migration_response_of_xml ~error_deserializer

  let request context (request : complete_migration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : complete_migration_message) =
    Smaws_Lib.Direct.call context operation request
end

module CopyServerlessCacheSnapshot = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidServerlessCacheSnapshotStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheSnapshotStateFault"
    | `ServerlessCacheSnapshotAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotAlreadyExistsFault"
    | `ServerlessCacheSnapshotNotFoundFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotNotFoundFault"
    | `ServerlessCacheSnapshotQuotaExceededFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotQuotaExceededFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : copy_serverless_cache_snapshot_request) -> [])
      ~input_serializer:(fun (request : copy_serverless_cache_snapshot_request) ->
        copy_serverless_cache_snapshot_request_to_query [] request)
      ~action:"CopyServerlessCacheSnapshot"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:copy_serverless_cache_snapshot_response_of_xml ~error_deserializer

  let request context (request : copy_serverless_cache_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_serverless_cache_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CopySnapshot = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidSnapshotStateFault _ -> "com.amazonaws.elasticache#InvalidSnapshotStateFault"
    | `SnapshotAlreadyExistsFault _ -> "com.amazonaws.elasticache#SnapshotAlreadyExistsFault"
    | `SnapshotNotFoundFault _ -> "com.amazonaws.elasticache#SnapshotNotFoundFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.elasticache#SnapshotQuotaExceededFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSnapshotState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `SnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_not_found_fault_of_xml
        with
        | Ok s -> `SnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `SnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : copy_snapshot_message) -> [])
      ~input_serializer:(fun (request : copy_snapshot_message) ->
        copy_snapshot_message_to_query [] request)
      ~action:"CopySnapshot" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:copy_snapshot_result_of_xml ~error_deserializer

  let request context (request : copy_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCacheCluster = struct
  let error_to_string = function
    | `CacheClusterAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#CacheClusterAlreadyExistsFault"
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `CacheSubnetGroupNotFoundFault _ -> "com.amazonaws.elasticache#CacheSubnetGroupNotFoundFault"
    | `ClusterQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#ClusterQuotaForCustomerExceededFault"
    | `InsufficientCacheClusterCapacityFault _ ->
        "com.amazonaws.elasticache#InsufficientCacheClusterCapacityFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.elasticache#InvalidVPCNetworkStateFault"
    | `NodeQuotaForClusterExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForClusterExceededFault"
    | `NodeQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForCustomerExceededFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_already_exists_fault_of_xml
        with
        | Ok s -> `CacheClusterAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ClusterQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cluster_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `ClusterQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientCacheClusterCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_cache_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientCacheClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForClusterExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_cluster_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForClusterExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_cache_cluster_message) -> [])
      ~input_serializer:(fun (request : create_cache_cluster_message) ->
        create_cache_cluster_message_to_query [] request)
      ~action:"CreateCacheCluster" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:create_cache_cluster_result_of_xml ~error_deserializer

  let request context (request : create_cache_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cache_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCacheParameterGroup = struct
  let error_to_string = function
    | `CacheParameterGroupAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupAlreadyExistsFault"
    | `CacheParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupQuotaExceededFault"
    | `InvalidCacheParameterGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidCacheParameterGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheParameterGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_already_exists_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheParameterGroupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheParameterGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_parameter_group_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheParameterGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_cache_parameter_group_message) -> [])
      ~input_serializer:(fun (request : create_cache_parameter_group_message) ->
        create_cache_parameter_group_message_to_query [] request)
      ~action:"CreateCacheParameterGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:create_cache_parameter_group_result_of_xml ~error_deserializer

  let request context (request : create_cache_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cache_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCacheSecurityGroup = struct
  let error_to_string = function
    | `CacheSecurityGroupAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupAlreadyExistsFault"
    | `CacheSecurityGroupQuotaExceededFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupQuotaExceededFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheSecurityGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_already_exists_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "QuotaExceeded.CacheSecurityGroup" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_cache_security_group_message) -> [])
      ~input_serializer:(fun (request : create_cache_security_group_message) ->
        create_cache_security_group_message_to_query [] request)
      ~action:"CreateCacheSecurityGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:create_cache_security_group_result_of_xml ~error_deserializer

  let request context (request : create_cache_security_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cache_security_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCacheSubnetGroup = struct
  let error_to_string = function
    | `CacheSubnetGroupAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#CacheSubnetGroupAlreadyExistsFault"
    | `CacheSubnetGroupQuotaExceededFault _ ->
        "com.amazonaws.elasticache#CacheSubnetGroupQuotaExceededFault"
    | `CacheSubnetQuotaExceededFault _ -> "com.amazonaws.elasticache#CacheSubnetQuotaExceededFault"
    | `InvalidSubnet _ -> "com.amazonaws.elasticache#InvalidSubnet"
    | `SubnetNotAllowedFault _ -> "com.amazonaws.elasticache#SubnetNotAllowedFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheSubnetGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_already_exists_fault_of_xml
        with
        | Ok s -> `CacheSubnetGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSubnetGroupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `CacheSubnetGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSubnetQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_quota_exceeded_fault_of_xml
        with
        | Ok s -> `CacheSubnetQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSubnet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_subnet_of_xml
        with
        | Ok s -> `InvalidSubnet s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubnetNotAllowedFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subnet_not_allowed_fault_of_xml
        with
        | Ok s -> `SubnetNotAllowedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_cache_subnet_group_message) -> [])
      ~input_serializer:(fun (request : create_cache_subnet_group_message) ->
        create_cache_subnet_group_message_to_query [] request)
      ~action:"CreateCacheSubnetGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:create_cache_subnet_group_result_of_xml ~error_deserializer

  let request context (request : create_cache_subnet_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cache_subnet_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateGlobalReplicationGroup = struct
  let error_to_string = function
    | `GlobalReplicationGroupAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#GlobalReplicationGroupAlreadyExistsFault"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalReplicationGroupAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_replication_group_already_exists_fault_of_xml
        with
        | Ok s -> `GlobalReplicationGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_global_replication_group_message) -> [])
      ~input_serializer:(fun (request : create_global_replication_group_message) ->
        create_global_replication_group_message_to_query [] request)
      ~action:"CreateGlobalReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:create_global_replication_group_result_of_xml ~error_deserializer

  let request context (request : create_global_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_global_replication_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateReplicationGroup = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `CacheSubnetGroupNotFoundFault _ -> "com.amazonaws.elasticache#CacheSubnetGroupNotFoundFault"
    | `ClusterQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#ClusterQuotaForCustomerExceededFault"
    | `GlobalReplicationGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#GlobalReplicationGroupNotFoundFault"
    | `InsufficientCacheClusterCapacityFault _ ->
        "com.amazonaws.elasticache#InsufficientCacheClusterCapacityFault"
    | `InvalidCacheClusterStateFault _ -> "com.amazonaws.elasticache#InvalidCacheClusterStateFault"
    | `InvalidGlobalReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidGlobalReplicationGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidUserGroupStateFault _ -> "com.amazonaws.elasticache#InvalidUserGroupStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.elasticache#InvalidVPCNetworkStateFault"
    | `NodeGroupsPerReplicationGroupQuotaExceededFault _ ->
        "com.amazonaws.elasticache#NodeGroupsPerReplicationGroupQuotaExceededFault"
    | `NodeQuotaForClusterExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForClusterExceededFault"
    | `NodeQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForCustomerExceededFault"
    | `ReplicationGroupAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#ReplicationGroupAlreadyExistsFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | `UserGroupNotFoundFault _ -> "com.amazonaws.elasticache#UserGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ClusterQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cluster_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `ClusterQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "GlobalReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_replication_group_not_found_fault_of_xml
        with
        | Ok s -> `GlobalReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientCacheClusterCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_cache_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientCacheClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheClusterState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidUserGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_user_group_state_fault_of_xml
        with
        | Ok s -> `InvalidUserGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeGroupsPerReplicationGroupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_groups_per_replication_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `NodeGroupsPerReplicationGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForClusterExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_cluster_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForClusterExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_already_exists_fault_of_xml
        with
        | Ok s -> `ReplicationGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_not_found_fault_of_xml
        with
        | Ok s -> `UserGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_replication_group_message) -> [])
      ~input_serializer:(fun (request : create_replication_group_message) ->
        create_replication_group_message_to_query [] request)
      ~action:"CreateReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:create_replication_group_result_of_xml ~error_deserializer

  let request context (request : create_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_replication_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateServerlessCache = struct
  let error_to_string = function
    | `InvalidCredentialsException _ -> "com.amazonaws.elasticache#InvalidCredentialsException"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidServerlessCacheStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheStateFault"
    | `InvalidUserGroupStateFault _ -> "com.amazonaws.elasticache#InvalidUserGroupStateFault"
    | `ServerlessCacheAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheAlreadyExistsFault"
    | `ServerlessCacheNotFoundFault _ -> "com.amazonaws.elasticache#ServerlessCacheNotFoundFault"
    | `ServerlessCacheQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheQuotaForCustomerExceededFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | `UserGroupNotFoundFault _ -> "com.amazonaws.elasticache#UserGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidCredentialsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_credentials_exception_of_xml
        with
        | Ok s -> `InvalidCredentialsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidUserGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_user_group_state_fault_of_xml
        with
        | Ok s -> `InvalidUserGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_already_exists_fault_of_xml
        with
        | Ok s -> `ServerlessCacheAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheQuotaForCustomerExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `ServerlessCacheQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_not_found_fault_of_xml
        with
        | Ok s -> `UserGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_serverless_cache_request) -> [])
      ~input_serializer:(fun (request : create_serverless_cache_request) ->
        create_serverless_cache_request_to_query [] request)
      ~action:"CreateServerlessCache"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:create_serverless_cache_response_of_xml ~error_deserializer

  let request context (request : create_serverless_cache_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_serverless_cache_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateServerlessCacheSnapshot = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidServerlessCacheStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheStateFault"
    | `ServerlessCacheNotFoundFault _ -> "com.amazonaws.elasticache#ServerlessCacheNotFoundFault"
    | `ServerlessCacheSnapshotAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotAlreadyExistsFault"
    | `ServerlessCacheSnapshotQuotaExceededFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotQuotaExceededFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_serverless_cache_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_serverless_cache_snapshot_request) ->
        create_serverless_cache_snapshot_request_to_query [] request)
      ~action:"CreateServerlessCacheSnapshot"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:create_serverless_cache_snapshot_response_of_xml ~error_deserializer

  let request context (request : create_serverless_cache_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_serverless_cache_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSnapshot = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `InvalidCacheClusterStateFault _ -> "com.amazonaws.elasticache#InvalidCacheClusterStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `SnapshotAlreadyExistsFault _ -> "com.amazonaws.elasticache#SnapshotAlreadyExistsFault"
    | `SnapshotFeatureNotSupportedFault _ ->
        "com.amazonaws.elasticache#SnapshotFeatureNotSupportedFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.elasticache#SnapshotQuotaExceededFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheClusterState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `SnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotFeatureNotSupportedFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_feature_not_supported_fault_of_xml
        with
        | Ok s -> `SnapshotFeatureNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `SnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_snapshot_message) -> [])
      ~input_serializer:(fun (request : create_snapshot_message) ->
        create_snapshot_message_to_query [] request)
      ~action:"CreateSnapshot" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:create_snapshot_result_of_xml ~error_deserializer

  let request context (request : create_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUser = struct
  let error_to_string = function
    | `DuplicateUserNameFault _ -> "com.amazonaws.elasticache#DuplicateUserNameFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | `UserAlreadyExistsFault _ -> "com.amazonaws.elasticache#UserAlreadyExistsFault"
    | `UserQuotaExceededFault _ -> "com.amazonaws.elasticache#UserQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DuplicateUserName" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:duplicate_user_name_fault_of_xml
        with
        | Ok s -> `DuplicateUserNameFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_already_exists_fault_of_xml
        with
        | Ok s -> `UserAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_quota_exceeded_fault_of_xml
        with
        | Ok s -> `UserQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_user_message) -> [])
      ~input_serializer:(fun (request : create_user_message) ->
        create_user_message_to_query [] request)
      ~action:"CreateUser" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:user_of_xml ~error_deserializer

  let request context (request : create_user_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_message) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUserGroup = struct
  let error_to_string = function
    | `DefaultUserRequired _ -> "com.amazonaws.elasticache#DefaultUserRequired"
    | `DuplicateUserNameFault _ -> "com.amazonaws.elasticache#DuplicateUserNameFault"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | `UserGroupAlreadyExistsFault _ -> "com.amazonaws.elasticache#UserGroupAlreadyExistsFault"
    | `UserGroupQuotaExceededFault _ -> "com.amazonaws.elasticache#UserGroupQuotaExceededFault"
    | `UserNotFoundFault _ -> "com.amazonaws.elasticache#UserNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DefaultUserRequired" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:default_user_required_of_xml
        with
        | Ok s -> `DefaultUserRequired s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DuplicateUserName" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:duplicate_user_name_fault_of_xml
        with
        | Ok s -> `DuplicateUserNameFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_already_exists_fault_of_xml
        with
        | Ok s -> `UserGroupAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `UserGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_not_found_fault_of_xml
        with
        | Ok s -> `UserNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : create_user_group_message) -> [])
      ~input_serializer:(fun (request : create_user_group_message) ->
        create_user_group_message_to_query [] request)
      ~action:"CreateUserGroup" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:user_group_of_xml ~error_deserializer

  let request context (request : create_user_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DecreaseNodeGroupsInGlobalReplicationGroup = struct
  let error_to_string = function
    | `GlobalReplicationGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#GlobalReplicationGroupNotFoundFault"
    | `InvalidGlobalReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidGlobalReplicationGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_replication_group_not_found_fault_of_xml
        with
        | Ok s -> `GlobalReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : decrease_node_groups_in_global_replication_group_message) -> [])
      ~input_serializer:(fun (request : decrease_node_groups_in_global_replication_group_message) ->
        decrease_node_groups_in_global_replication_group_message_to_query [] request)
      ~action:"DecreaseNodeGroupsInGlobalReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:decrease_node_groups_in_global_replication_group_result_of_xml
      ~error_deserializer

  let request context (request : decrease_node_groups_in_global_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : decrease_node_groups_in_global_replication_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DecreaseReplicaCount = struct
  let error_to_string = function
    | `ClusterQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#ClusterQuotaForCustomerExceededFault"
    | `InsufficientCacheClusterCapacityFault _ ->
        "com.amazonaws.elasticache#InsufficientCacheClusterCapacityFault"
    | `InvalidCacheClusterStateFault _ -> "com.amazonaws.elasticache#InvalidCacheClusterStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.elasticache#InvalidVPCNetworkStateFault"
    | `NodeGroupsPerReplicationGroupQuotaExceededFault _ ->
        "com.amazonaws.elasticache#NodeGroupsPerReplicationGroupQuotaExceededFault"
    | `NodeQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForCustomerExceededFault"
    | `NoOperationFault _ -> "com.amazonaws.elasticache#NoOperationFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ClusterQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cluster_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `ClusterQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientCacheClusterCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_cache_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientCacheClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheClusterState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeGroupsPerReplicationGroupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_groups_per_replication_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `NodeGroupsPerReplicationGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoOperationFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_operation_fault_of_xml
        with
        | Ok s -> `NoOperationFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : decrease_replica_count_message) -> [])
      ~input_serializer:(fun (request : decrease_replica_count_message) ->
        decrease_replica_count_message_to_query [] request)
      ~action:"DecreaseReplicaCount"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:decrease_replica_count_result_of_xml ~error_deserializer

  let request context (request : decrease_replica_count_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : decrease_replica_count_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCacheCluster = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `InvalidCacheClusterStateFault _ -> "com.amazonaws.elasticache#InvalidCacheClusterStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `SnapshotAlreadyExistsFault _ -> "com.amazonaws.elasticache#SnapshotAlreadyExistsFault"
    | `SnapshotFeatureNotSupportedFault _ ->
        "com.amazonaws.elasticache#SnapshotFeatureNotSupportedFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.elasticache#SnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheClusterState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `SnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotFeatureNotSupportedFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_feature_not_supported_fault_of_xml
        with
        | Ok s -> `SnapshotFeatureNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `SnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_cache_cluster_message) -> [])
      ~input_serializer:(fun (request : delete_cache_cluster_message) ->
        delete_cache_cluster_message_to_query [] request)
      ~action:"DeleteCacheCluster" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:delete_cache_cluster_result_of_xml ~error_deserializer

  let request context (request : delete_cache_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cache_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCacheParameterGroup = struct
  let error_to_string = function
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `InvalidCacheParameterGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidCacheParameterGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheParameterGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_parameter_group_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheParameterGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_cache_parameter_group_message) -> [])
      ~input_serializer:(fun (request : delete_cache_parameter_group_message) ->
        delete_cache_parameter_group_message_to_query [] request)
      ~action:"DeleteCacheParameterGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_cache_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cache_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCacheSecurityGroup = struct
  let error_to_string = function
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `InvalidCacheSecurityGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidCacheSecurityGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheSecurityGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_security_group_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheSecurityGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_cache_security_group_message) -> [])
      ~input_serializer:(fun (request : delete_cache_security_group_message) ->
        delete_cache_security_group_message_to_query [] request)
      ~action:"DeleteCacheSecurityGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_cache_security_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cache_security_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCacheSubnetGroup = struct
  let error_to_string = function
    | `CacheSubnetGroupInUse _ -> "com.amazonaws.elasticache#CacheSubnetGroupInUse"
    | `CacheSubnetGroupNotFoundFault _ -> "com.amazonaws.elasticache#CacheSubnetGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheSubnetGroupInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_in_use_of_xml
        with
        | Ok s -> `CacheSubnetGroupInUse s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_cache_subnet_group_message) -> [])
      ~input_serializer:(fun (request : delete_cache_subnet_group_message) ->
        delete_cache_subnet_group_message_to_query [] request)
      ~action:"DeleteCacheSubnetGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:Smaws_Lib.Smithy_api.Query_deserializers.unit__of_xml ~error_deserializer

  let request context (request : delete_cache_subnet_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cache_subnet_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteGlobalReplicationGroup = struct
  let error_to_string = function
    | `GlobalReplicationGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#GlobalReplicationGroupNotFoundFault"
    | `InvalidGlobalReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidGlobalReplicationGroupStateFault"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_replication_group_not_found_fault_of_xml
        with
        | Ok s -> `GlobalReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_global_replication_group_message) -> [])
      ~input_serializer:(fun (request : delete_global_replication_group_message) ->
        delete_global_replication_group_message_to_query [] request)
      ~action:"DeleteGlobalReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:delete_global_replication_group_result_of_xml ~error_deserializer

  let request context (request : delete_global_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_global_replication_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteReplicationGroup = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `SnapshotAlreadyExistsFault _ -> "com.amazonaws.elasticache#SnapshotAlreadyExistsFault"
    | `SnapshotFeatureNotSupportedFault _ ->
        "com.amazonaws.elasticache#SnapshotFeatureNotSupportedFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.elasticache#SnapshotQuotaExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `SnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotFeatureNotSupportedFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_feature_not_supported_fault_of_xml
        with
        | Ok s -> `SnapshotFeatureNotSupportedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_quota_exceeded_fault_of_xml
        with
        | Ok s -> `SnapshotQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_replication_group_message) -> [])
      ~input_serializer:(fun (request : delete_replication_group_message) ->
        delete_replication_group_message_to_query [] request)
      ~action:"DeleteReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:delete_replication_group_result_of_xml ~error_deserializer

  let request context (request : delete_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_replication_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServerlessCache = struct
  let error_to_string = function
    | `InvalidCredentialsException _ -> "com.amazonaws.elasticache#InvalidCredentialsException"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidServerlessCacheStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheStateFault"
    | `ServerlessCacheNotFoundFault _ -> "com.amazonaws.elasticache#ServerlessCacheNotFoundFault"
    | `ServerlessCacheSnapshotAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotAlreadyExistsFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidCredentialsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_credentials_exception_of_xml
        with
        | Ok s -> `InvalidCredentialsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotAlreadyExistsFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_already_exists_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_serverless_cache_request) -> [])
      ~input_serializer:(fun (request : delete_serverless_cache_request) ->
        delete_serverless_cache_request_to_query [] request)
      ~action:"DeleteServerlessCache"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:delete_serverless_cache_response_of_xml ~error_deserializer

  let request context (request : delete_serverless_cache_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_serverless_cache_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteServerlessCacheSnapshot = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidServerlessCacheSnapshotStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheSnapshotStateFault"
    | `ServerlessCacheSnapshotNotFoundFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotNotFoundFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_serverless_cache_snapshot_request) -> [])
      ~input_serializer:(fun (request : delete_serverless_cache_snapshot_request) ->
        delete_serverless_cache_snapshot_request_to_query [] request)
      ~action:"DeleteServerlessCacheSnapshot"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:delete_serverless_cache_snapshot_response_of_xml ~error_deserializer

  let request context (request : delete_serverless_cache_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_serverless_cache_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSnapshot = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidSnapshotStateFault _ -> "com.amazonaws.elasticache#InvalidSnapshotStateFault"
    | `SnapshotNotFoundFault _ -> "com.amazonaws.elasticache#SnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSnapshotState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_not_found_fault_of_xml
        with
        | Ok s -> `SnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_snapshot_message) -> [])
      ~input_serializer:(fun (request : delete_snapshot_message) ->
        delete_snapshot_message_to_query [] request)
      ~action:"DeleteSnapshot" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:delete_snapshot_result_of_xml ~error_deserializer

  let request context (request : delete_snapshot_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_snapshot_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUser = struct
  let error_to_string = function
    | `DefaultUserAssociatedToUserGroupFault _ ->
        "com.amazonaws.elasticache#DefaultUserAssociatedToUserGroupFault"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidUserStateFault _ -> "com.amazonaws.elasticache#InvalidUserStateFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `UserNotFoundFault _ -> "com.amazonaws.elasticache#UserNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DefaultUserAssociatedToUserGroup" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:default_user_associated_to_user_group_fault_of_xml
        with
        | Ok s -> `DefaultUserAssociatedToUserGroupFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidUserState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_user_state_fault_of_xml
        with
        | Ok s -> `InvalidUserStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_not_found_fault_of_xml
        with
        | Ok s -> `UserNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_user_message) -> [])
      ~input_serializer:(fun (request : delete_user_message) ->
        delete_user_message_to_query [] request)
      ~action:"DeleteUser" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:user_of_xml ~error_deserializer

  let request context (request : delete_user_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_message) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUserGroup = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidUserGroupStateFault _ -> "com.amazonaws.elasticache#InvalidUserGroupStateFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `UserGroupNotFoundFault _ -> "com.amazonaws.elasticache#UserGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidUserGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_user_group_state_fault_of_xml
        with
        | Ok s -> `InvalidUserGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_not_found_fault_of_xml
        with
        | Ok s -> `UserGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : delete_user_group_message) -> [])
      ~input_serializer:(fun (request : delete_user_group_message) ->
        delete_user_group_message_to_query [] request)
      ~action:"DeleteUserGroup" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:user_group_of_xml ~error_deserializer

  let request context (request : delete_user_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeCacheClusters = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_cache_clusters_message) -> [])
      ~input_serializer:(fun (request : describe_cache_clusters_message) ->
        describe_cache_clusters_message_to_query [] request)
      ~action:"DescribeCacheClusters"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:cache_cluster_message_of_xml ~error_deserializer

  let request context (request : describe_cache_clusters_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cache_clusters_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_cache_clusters_message) (output : cache_cluster_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_cache_clusters_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : cache_cluster_message) =
    match output.cache_clusters with Some items -> items | None -> []
end

module DescribeCacheEngineVersions = struct
  let error_to_string = Smaws_Lib.Protocols.AwsQuery.error_to_string

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body:_ =
    Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_cache_engine_versions_message) -> [])
      ~input_serializer:(fun (request : describe_cache_engine_versions_message) ->
        describe_cache_engine_versions_message_to_query [] request)
      ~action:"DescribeCacheEngineVersions"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:cache_engine_version_message_of_xml ~error_deserializer

  let request context (request : describe_cache_engine_versions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cache_engine_versions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_cache_engine_versions_message)
          (output : cache_engine_version_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_cache_engine_versions_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : cache_engine_version_message) =
    match output.cache_engine_versions with Some items -> items | None -> []
end

module DescribeCacheParameterGroups = struct
  let error_to_string = function
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_cache_parameter_groups_message) -> [])
      ~input_serializer:(fun (request : describe_cache_parameter_groups_message) ->
        describe_cache_parameter_groups_message_to_query [] request)
      ~action:"DescribeCacheParameterGroups"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:cache_parameter_groups_message_of_xml ~error_deserializer

  let request context (request : describe_cache_parameter_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cache_parameter_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_cache_parameter_groups_message)
          (output : cache_parameter_groups_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_cache_parameter_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : cache_parameter_groups_message) =
    match output.cache_parameter_groups with Some items -> items | None -> []
end

module DescribeCacheParameters = struct
  let error_to_string = function
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_cache_parameters_message) -> [])
      ~input_serializer:(fun (request : describe_cache_parameters_message) ->
        describe_cache_parameters_message_to_query [] request)
      ~action:"DescribeCacheParameters"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:cache_parameter_group_details_of_xml ~error_deserializer

  let request context (request : describe_cache_parameters_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cache_parameters_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_cache_parameters_message) (output : cache_parameter_group_details) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_cache_parameters_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : cache_parameter_group_details) =
    match output.parameters with Some items -> items | None -> []
end

module DescribeCacheSecurityGroups = struct
  let error_to_string = function
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_cache_security_groups_message) -> [])
      ~input_serializer:(fun (request : describe_cache_security_groups_message) ->
        describe_cache_security_groups_message_to_query [] request)
      ~action:"DescribeCacheSecurityGroups"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:cache_security_group_message_of_xml ~error_deserializer

  let request context (request : describe_cache_security_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cache_security_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_cache_security_groups_message)
          (output : cache_security_group_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_cache_security_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : cache_security_group_message) =
    match output.cache_security_groups with Some items -> items | None -> []
end

module DescribeCacheSubnetGroups = struct
  let error_to_string = function
    | `CacheSubnetGroupNotFoundFault _ -> "com.amazonaws.elasticache#CacheSubnetGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_cache_subnet_groups_message) -> [])
      ~input_serializer:(fun (request : describe_cache_subnet_groups_message) ->
        describe_cache_subnet_groups_message_to_query [] request)
      ~action:"DescribeCacheSubnetGroups"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:cache_subnet_group_message_of_xml ~error_deserializer

  let request context (request : describe_cache_subnet_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_cache_subnet_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_cache_subnet_groups_message) (output : cache_subnet_group_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_cache_subnet_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : cache_subnet_group_message) =
    match output.cache_subnet_groups with Some items -> items | None -> []
end

module DescribeEngineDefaultParameters = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_engine_default_parameters_message) -> [])
      ~input_serializer:(fun (request : describe_engine_default_parameters_message) ->
        describe_engine_default_parameters_message_to_query [] request)
      ~action:"DescribeEngineDefaultParameters"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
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

module DescribeEvents = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_events_message) -> [])
      ~input_serializer:(fun (request : describe_events_message) ->
        describe_events_message_to_query [] request)
      ~action:"DescribeEvents" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:events_message_of_xml ~error_deserializer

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

module DescribeGlobalReplicationGroups = struct
  let error_to_string = function
    | `GlobalReplicationGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#GlobalReplicationGroupNotFoundFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_replication_group_not_found_fault_of_xml
        with
        | Ok s -> `GlobalReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_global_replication_groups_message) -> [])
      ~input_serializer:(fun (request : describe_global_replication_groups_message) ->
        describe_global_replication_groups_message_to_query [] request)
      ~action:"DescribeGlobalReplicationGroups"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:describe_global_replication_groups_result_of_xml ~error_deserializer

  let request context (request : describe_global_replication_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_global_replication_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_global_replication_groups_message)
          (output : describe_global_replication_groups_result)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_global_replication_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_global_replication_groups_result) =
    match output.global_replication_groups with Some items -> items | None -> []
end

module DescribeReplicationGroups = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_replication_groups_message) -> [])
      ~input_serializer:(fun (request : describe_replication_groups_message) ->
        describe_replication_groups_message_to_query [] request)
      ~action:"DescribeReplicationGroups"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:replication_group_message_of_xml ~error_deserializer

  let request context (request : describe_replication_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_replication_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_replication_groups_message) (output : replication_group_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_replication_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : replication_group_message) =
    match output.replication_groups with Some items -> items | None -> []
end

module DescribeReservedCacheNodes = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ReservedCacheNodeNotFoundFault _ ->
        "com.amazonaws.elasticache#ReservedCacheNodeNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReservedCacheNodeNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_cache_node_not_found_fault_of_xml
        with
        | Ok s -> `ReservedCacheNodeNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_reserved_cache_nodes_message) -> [])
      ~input_serializer:(fun (request : describe_reserved_cache_nodes_message) ->
        describe_reserved_cache_nodes_message_to_query [] request)
      ~action:"DescribeReservedCacheNodes"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:reserved_cache_node_message_of_xml ~error_deserializer

  let request context (request : describe_reserved_cache_nodes_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_cache_nodes_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_reserved_cache_nodes_message)
          (output : reserved_cache_node_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_reserved_cache_nodes_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : reserved_cache_node_message) =
    match output.reserved_cache_nodes with Some items -> items | None -> []
end

module DescribeReservedCacheNodesOfferings = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ReservedCacheNodesOfferingNotFoundFault _ ->
        "com.amazonaws.elasticache#ReservedCacheNodesOfferingNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReservedCacheNodesOfferingNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_cache_nodes_offering_not_found_fault_of_xml
        with
        | Ok s -> `ReservedCacheNodesOfferingNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_reserved_cache_nodes_offerings_message) -> [])
      ~input_serializer:(fun (request : describe_reserved_cache_nodes_offerings_message) ->
        describe_reserved_cache_nodes_offerings_message_to_query [] request)
      ~action:"DescribeReservedCacheNodesOfferings"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:reserved_cache_nodes_offering_message_of_xml ~error_deserializer

  let request context (request : describe_reserved_cache_nodes_offerings_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_cache_nodes_offerings_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_reserved_cache_nodes_offerings_message)
          (output : reserved_cache_nodes_offering_message)
        ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_reserved_cache_nodes_offerings_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : reserved_cache_nodes_offering_message) =
    match output.reserved_cache_nodes_offerings with Some items -> items | None -> []
end

module DescribeServerlessCacheSnapshots = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ServerlessCacheNotFoundFault _ -> "com.amazonaws.elasticache#ServerlessCacheNotFoundFault"
    | `ServerlessCacheSnapshotNotFoundFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_serverless_cache_snapshots_request) -> [])
      ~input_serializer:(fun (request : describe_serverless_cache_snapshots_request) ->
        describe_serverless_cache_snapshots_request_to_query [] request)
      ~action:"DescribeServerlessCacheSnapshots"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:describe_serverless_cache_snapshots_response_of_xml ~error_deserializer

  let request context (request : describe_serverless_cache_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_serverless_cache_snapshots_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_serverless_cache_snapshots_request)
          (output : describe_serverless_cache_snapshots_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_serverless_cache_snapshots_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_serverless_cache_snapshots_response) =
    match output.serverless_cache_snapshots with Some items -> items | None -> []
end

module DescribeServerlessCaches = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ServerlessCacheNotFoundFault _ -> "com.amazonaws.elasticache#ServerlessCacheNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_serverless_caches_request) -> [])
      ~input_serializer:(fun (request : describe_serverless_caches_request) ->
        describe_serverless_caches_request_to_query [] request)
      ~action:"DescribeServerlessCaches"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:describe_serverless_caches_response_of_xml ~error_deserializer

  let request context (request : describe_serverless_caches_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_serverless_caches_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_serverless_caches_request)
          (output : describe_serverless_caches_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_serverless_caches_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_serverless_caches_response) =
    match output.serverless_caches with Some items -> items | None -> []
end

module DescribeServiceUpdates = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ServiceUpdateNotFoundFault _ -> "com.amazonaws.elasticache#ServiceUpdateNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceUpdateNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_update_not_found_fault_of_xml
        with
        | Ok s -> `ServiceUpdateNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_service_updates_message) -> [])
      ~input_serializer:(fun (request : describe_service_updates_message) ->
        describe_service_updates_message_to_query [] request)
      ~action:"DescribeServiceUpdates"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:service_updates_message_of_xml ~error_deserializer

  let request context (request : describe_service_updates_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_service_updates_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_service_updates_message) (output : service_updates_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_service_updates_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : service_updates_message) =
    match output.service_updates with Some items -> items | None -> []
end

module DescribeSnapshots = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `SnapshotNotFoundFault _ -> "com.amazonaws.elasticache#SnapshotNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_not_found_fault_of_xml
        with
        | Ok s -> `SnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_snapshots_message) -> [])
      ~input_serializer:(fun (request : describe_snapshots_message) ->
        describe_snapshots_message_to_query [] request)
      ~action:"DescribeSnapshots" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:describe_snapshots_list_message_of_xml ~error_deserializer

  let request context (request : describe_snapshots_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_snapshots_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_snapshots_message) (output : describe_snapshots_list_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_snapshots_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_snapshots_list_message) =
    match output.snapshots with Some items -> items | None -> []
end

module DescribeUpdateActions = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_update_actions_message) -> [])
      ~input_serializer:(fun (request : describe_update_actions_message) ->
        describe_update_actions_message_to_query [] request)
      ~action:"DescribeUpdateActions"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:update_actions_message_of_xml ~error_deserializer

  let request context (request : describe_update_actions_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_update_actions_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_update_actions_message) (output : update_actions_message) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_update_actions_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : update_actions_message) =
    match output.update_actions with Some items -> items | None -> []
end

module DescribeUserGroups = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `UserGroupNotFoundFault _ -> "com.amazonaws.elasticache#UserGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_not_found_fault_of_xml
        with
        | Ok s -> `UserGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_user_groups_message) -> [])
      ~input_serializer:(fun (request : describe_user_groups_message) ->
        describe_user_groups_message_to_query [] request)
      ~action:"DescribeUserGroups" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:describe_user_groups_result_of_xml ~error_deserializer

  let request context (request : describe_user_groups_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_user_groups_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_user_groups_message) (output : describe_user_groups_result) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_user_groups_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_user_groups_result) =
    match output.user_groups with Some items -> items | None -> []
end

module DescribeUsers = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `UserNotFoundFault _ -> "com.amazonaws.elasticache#UserNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_not_found_fault_of_xml
        with
        | Ok s -> `UserNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : describe_users_message) -> [])
      ~input_serializer:(fun (request : describe_users_message) ->
        describe_users_message_to_query [] request)
      ~action:"DescribeUsers" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:describe_users_result_of_xml ~error_deserializer

  let request context (request : describe_users_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_users_message) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_users_message) (output : describe_users_result) ->
          match output.marker with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.marker = Some token -> None
          | Some token -> Some { input with marker = Some token });
    }

  let pages context (input : describe_users_message) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_users_result) =
    match output.users with Some items -> items | None -> []
end

module DisassociateGlobalReplicationGroup = struct
  let error_to_string = function
    | `GlobalReplicationGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#GlobalReplicationGroupNotFoundFault"
    | `InvalidGlobalReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidGlobalReplicationGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_replication_group_not_found_fault_of_xml
        with
        | Ok s -> `GlobalReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : disassociate_global_replication_group_message) -> [])
      ~input_serializer:(fun (request : disassociate_global_replication_group_message) ->
        disassociate_global_replication_group_message_to_query [] request)
      ~action:"DisassociateGlobalReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:disassociate_global_replication_group_result_of_xml ~error_deserializer

  let request context (request : disassociate_global_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_global_replication_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ExportServerlessCacheSnapshot = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidServerlessCacheSnapshotStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheSnapshotStateFault"
    | `ServerlessCacheSnapshotNotFoundFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotNotFoundFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : export_serverless_cache_snapshot_request) -> [])
      ~input_serializer:(fun (request : export_serverless_cache_snapshot_request) ->
        export_serverless_cache_snapshot_request_to_query [] request)
      ~action:"ExportServerlessCacheSnapshot"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:export_serverless_cache_snapshot_response_of_xml ~error_deserializer

  let request context (request : export_serverless_cache_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : export_serverless_cache_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module FailoverGlobalReplicationGroup = struct
  let error_to_string = function
    | `GlobalReplicationGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#GlobalReplicationGroupNotFoundFault"
    | `InvalidGlobalReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidGlobalReplicationGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_replication_group_not_found_fault_of_xml
        with
        | Ok s -> `GlobalReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : failover_global_replication_group_message) -> [])
      ~input_serializer:(fun (request : failover_global_replication_group_message) ->
        failover_global_replication_group_message_to_query [] request)
      ~action:"FailoverGlobalReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:failover_global_replication_group_result_of_xml ~error_deserializer

  let request context (request : failover_global_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : failover_global_replication_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module IncreaseNodeGroupsInGlobalReplicationGroup = struct
  let error_to_string = function
    | `GlobalReplicationGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#GlobalReplicationGroupNotFoundFault"
    | `InvalidGlobalReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidGlobalReplicationGroupStateFault"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_replication_group_not_found_fault_of_xml
        with
        | Ok s -> `GlobalReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : increase_node_groups_in_global_replication_group_message) -> [])
      ~input_serializer:(fun (request : increase_node_groups_in_global_replication_group_message) ->
        increase_node_groups_in_global_replication_group_message_to_query [] request)
      ~action:"IncreaseNodeGroupsInGlobalReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:increase_node_groups_in_global_replication_group_result_of_xml
      ~error_deserializer

  let request context (request : increase_node_groups_in_global_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : increase_node_groups_in_global_replication_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module IncreaseReplicaCount = struct
  let error_to_string = function
    | `ClusterQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#ClusterQuotaForCustomerExceededFault"
    | `InsufficientCacheClusterCapacityFault _ ->
        "com.amazonaws.elasticache#InsufficientCacheClusterCapacityFault"
    | `InvalidCacheClusterStateFault _ -> "com.amazonaws.elasticache#InvalidCacheClusterStateFault"
    | `InvalidKMSKeyFault _ -> "com.amazonaws.elasticache#InvalidKMSKeyFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.elasticache#InvalidVPCNetworkStateFault"
    | `NodeGroupsPerReplicationGroupQuotaExceededFault _ ->
        "com.amazonaws.elasticache#NodeGroupsPerReplicationGroupQuotaExceededFault"
    | `NodeQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForCustomerExceededFault"
    | `NoOperationFault _ -> "com.amazonaws.elasticache#NoOperationFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "ClusterQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cluster_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `ClusterQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientCacheClusterCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_cache_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientCacheClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheClusterState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidKMSKeyFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_kms_key_fault_of_xml
        with
        | Ok s -> `InvalidKMSKeyFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeGroupsPerReplicationGroupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_groups_per_replication_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `NodeGroupsPerReplicationGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NoOperationFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:no_operation_fault_of_xml
        with
        | Ok s -> `NoOperationFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : increase_replica_count_message) -> [])
      ~input_serializer:(fun (request : increase_replica_count_message) ->
        increase_replica_count_message_to_query [] request)
      ~action:"IncreaseReplicaCount"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:increase_replica_count_result_of_xml ~error_deserializer

  let request context (request : increase_replica_count_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : increase_replica_count_message) =
    Smaws_Lib.Direct.call context operation request
end

module ListAllowedNodeTypeModifications = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_allowed_node_type_modifications_message) -> [])
      ~input_serializer:(fun (request : list_allowed_node_type_modifications_message) ->
        list_allowed_node_type_modifications_message_to_query [] request)
      ~action:"ListAllowedNodeTypeModifications"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:allowed_node_type_modifications_message_of_xml ~error_deserializer

  let request context (request : list_allowed_node_type_modifications_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_allowed_node_type_modifications_message) =
    Smaws_Lib.Direct.call context operation request
end

module ListTagsForResource = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `CacheSubnetGroupNotFoundFault _ -> "com.amazonaws.elasticache#CacheSubnetGroupNotFoundFault"
    | `InvalidARNFault _ -> "com.amazonaws.elasticache#InvalidARNFault"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `InvalidServerlessCacheSnapshotStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheSnapshotStateFault"
    | `InvalidServerlessCacheStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheStateFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `ReservedCacheNodeNotFoundFault _ ->
        "com.amazonaws.elasticache#ReservedCacheNodeNotFoundFault"
    | `ServerlessCacheNotFoundFault _ -> "com.amazonaws.elasticache#ServerlessCacheNotFoundFault"
    | `ServerlessCacheSnapshotNotFoundFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotNotFoundFault"
    | `SnapshotNotFoundFault _ -> "com.amazonaws.elasticache#SnapshotNotFoundFault"
    | `UserGroupNotFoundFault _ -> "com.amazonaws.elasticache#UserGroupNotFoundFault"
    | `UserNotFoundFault _ -> "com.amazonaws.elasticache#UserNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidARN" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_arn_fault_of_xml
        with
        | Ok s -> `InvalidARNFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReservedCacheNodeNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_cache_node_not_found_fault_of_xml
        with
        | Ok s -> `ReservedCacheNodeNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_not_found_fault_of_xml
        with
        | Ok s -> `SnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_not_found_fault_of_xml
        with
        | Ok s -> `UserGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_not_found_fault_of_xml
        with
        | Ok s -> `UserNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_message) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_message) ->
        list_tags_for_resource_message_to_query [] request)
      ~action:"ListTagsForResource" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:tag_list_message_of_xml ~error_deserializer

  let request context (request : list_tags_for_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCacheCluster = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `InsufficientCacheClusterCapacityFault _ ->
        "com.amazonaws.elasticache#InsufficientCacheClusterCapacityFault"
    | `InvalidCacheClusterStateFault _ -> "com.amazonaws.elasticache#InvalidCacheClusterStateFault"
    | `InvalidCacheSecurityGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidCacheSecurityGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.elasticache#InvalidVPCNetworkStateFault"
    | `NodeQuotaForClusterExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForClusterExceededFault"
    | `NodeQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForCustomerExceededFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientCacheClusterCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_cache_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientCacheClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheClusterState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheSecurityGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_security_group_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheSecurityGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForClusterExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_cluster_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForClusterExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_cache_cluster_message) -> [])
      ~input_serializer:(fun (request : modify_cache_cluster_message) ->
        modify_cache_cluster_message_to_query [] request)
      ~action:"ModifyCacheCluster" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:modify_cache_cluster_result_of_xml ~error_deserializer

  let request context (request : modify_cache_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_cache_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCacheParameterGroup = struct
  let error_to_string = function
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `InvalidCacheParameterGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidCacheParameterGroupStateFault"
    | `InvalidGlobalReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidGlobalReplicationGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheParameterGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_parameter_group_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheParameterGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_cache_parameter_group_message) -> [])
      ~input_serializer:(fun (request : modify_cache_parameter_group_message) ->
        modify_cache_parameter_group_message_to_query [] request)
      ~action:"ModifyCacheParameterGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:cache_parameter_group_name_message_of_xml ~error_deserializer

  let request context (request : modify_cache_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_cache_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyCacheSubnetGroup = struct
  let error_to_string = function
    | `CacheSubnetGroupNotFoundFault _ -> "com.amazonaws.elasticache#CacheSubnetGroupNotFoundFault"
    | `CacheSubnetQuotaExceededFault _ -> "com.amazonaws.elasticache#CacheSubnetQuotaExceededFault"
    | `InvalidSubnet _ -> "com.amazonaws.elasticache#InvalidSubnet"
    | `SubnetInUse _ -> "com.amazonaws.elasticache#SubnetInUse"
    | `SubnetNotAllowedFault _ -> "com.amazonaws.elasticache#SubnetNotAllowedFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSubnetQuotaExceededFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_quota_exceeded_fault_of_xml
        with
        | Ok s -> `CacheSubnetQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidSubnet" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_subnet_of_xml
        with
        | Ok s -> `InvalidSubnet s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubnetInUse" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subnet_in_use_of_xml
        with
        | Ok s -> `SubnetInUse s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SubnetNotAllowedFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:subnet_not_allowed_fault_of_xml
        with
        | Ok s -> `SubnetNotAllowedFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_cache_subnet_group_message) -> [])
      ~input_serializer:(fun (request : modify_cache_subnet_group_message) ->
        modify_cache_subnet_group_message_to_query [] request)
      ~action:"ModifyCacheSubnetGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:modify_cache_subnet_group_result_of_xml ~error_deserializer

  let request context (request : modify_cache_subnet_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_cache_subnet_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyGlobalReplicationGroup = struct
  let error_to_string = function
    | `GlobalReplicationGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#GlobalReplicationGroupNotFoundFault"
    | `InvalidGlobalReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidGlobalReplicationGroupStateFault"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_replication_group_not_found_fault_of_xml
        with
        | Ok s -> `GlobalReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_global_replication_group_message) -> [])
      ~input_serializer:(fun (request : modify_global_replication_group_message) ->
        modify_global_replication_group_message_to_query [] request)
      ~action:"ModifyGlobalReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:modify_global_replication_group_result_of_xml ~error_deserializer

  let request context (request : modify_global_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_global_replication_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyReplicationGroup = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `InsufficientCacheClusterCapacityFault _ ->
        "com.amazonaws.elasticache#InsufficientCacheClusterCapacityFault"
    | `InvalidCacheClusterStateFault _ -> "com.amazonaws.elasticache#InvalidCacheClusterStateFault"
    | `InvalidCacheSecurityGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidCacheSecurityGroupStateFault"
    | `InvalidKMSKeyFault _ -> "com.amazonaws.elasticache#InvalidKMSKeyFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `InvalidUserGroupStateFault _ -> "com.amazonaws.elasticache#InvalidUserGroupStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.elasticache#InvalidVPCNetworkStateFault"
    | `NodeQuotaForClusterExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForClusterExceededFault"
    | `NodeQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForCustomerExceededFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `UserGroupNotFoundFault _ -> "com.amazonaws.elasticache#UserGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InsufficientCacheClusterCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_cache_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientCacheClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheClusterState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheSecurityGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_security_group_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheSecurityGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidKMSKeyFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_kms_key_fault_of_xml
        with
        | Ok s -> `InvalidKMSKeyFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidUserGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_user_group_state_fault_of_xml
        with
        | Ok s -> `InvalidUserGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForClusterExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_cluster_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForClusterExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_not_found_fault_of_xml
        with
        | Ok s -> `UserGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_replication_group_message) -> [])
      ~input_serializer:(fun (request : modify_replication_group_message) ->
        modify_replication_group_message_to_query [] request)
      ~action:"ModifyReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:modify_replication_group_result_of_xml ~error_deserializer

  let request context (request : modify_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_replication_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyReplicationGroupShardConfiguration = struct
  let error_to_string = function
    | `InsufficientCacheClusterCapacityFault _ ->
        "com.amazonaws.elasticache#InsufficientCacheClusterCapacityFault"
    | `InvalidCacheClusterStateFault _ -> "com.amazonaws.elasticache#InvalidCacheClusterStateFault"
    | `InvalidKMSKeyFault _ -> "com.amazonaws.elasticache#InvalidKMSKeyFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.elasticache#InvalidVPCNetworkStateFault"
    | `NodeGroupsPerReplicationGroupQuotaExceededFault _ ->
        "com.amazonaws.elasticache#NodeGroupsPerReplicationGroupQuotaExceededFault"
    | `NodeQuotaForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#NodeQuotaForCustomerExceededFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InsufficientCacheClusterCapacity" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:insufficient_cache_cluster_capacity_fault_of_xml
        with
        | Ok s -> `InsufficientCacheClusterCapacityFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheClusterState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidKMSKeyFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_kms_key_fault_of_xml
        with
        | Ok s -> `InvalidKMSKeyFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidVPCNetworkStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_vpc_network_state_fault_of_xml
        with
        | Ok s -> `InvalidVPCNetworkStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeGroupsPerReplicationGroupQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_groups_per_replication_group_quota_exceeded_fault_of_xml
        with
        | Ok s -> `NodeGroupsPerReplicationGroupQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeQuotaForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_quota_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `NodeQuotaForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_replication_group_shard_configuration_message) -> [])
      ~input_serializer:(fun (request : modify_replication_group_shard_configuration_message) ->
        modify_replication_group_shard_configuration_message_to_query [] request)
      ~action:"ModifyReplicationGroupShardConfiguration"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:modify_replication_group_shard_configuration_result_of_xml
      ~error_deserializer

  let request context (request : modify_replication_group_shard_configuration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_replication_group_shard_configuration_message)
      =
    Smaws_Lib.Direct.call context operation request
end

module ModifyServerlessCache = struct
  let error_to_string = function
    | `InvalidCredentialsException _ -> "com.amazonaws.elasticache#InvalidCredentialsException"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidServerlessCacheStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheStateFault"
    | `InvalidUserGroupStateFault _ -> "com.amazonaws.elasticache#InvalidUserGroupStateFault"
    | `ServerlessCacheNotFoundFault _ -> "com.amazonaws.elasticache#ServerlessCacheNotFoundFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `UserGroupNotFoundFault _ -> "com.amazonaws.elasticache#UserGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidCredentialsException" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_credentials_exception_of_xml
        with
        | Ok s -> `InvalidCredentialsException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidUserGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_user_group_state_fault_of_xml
        with
        | Ok s -> `InvalidUserGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_not_found_fault_of_xml
        with
        | Ok s -> `UserGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_serverless_cache_request) -> [])
      ~input_serializer:(fun (request : modify_serverless_cache_request) ->
        modify_serverless_cache_request_to_query [] request)
      ~action:"ModifyServerlessCache"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:modify_serverless_cache_response_of_xml ~error_deserializer

  let request context (request : modify_serverless_cache_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_serverless_cache_request) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyUser = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidUserStateFault _ -> "com.amazonaws.elasticache#InvalidUserStateFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `UserNotFoundFault _ -> "com.amazonaws.elasticache#UserNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidUserState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_user_state_fault_of_xml
        with
        | Ok s -> `InvalidUserStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_not_found_fault_of_xml
        with
        | Ok s -> `UserNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_user_message) -> [])
      ~input_serializer:(fun (request : modify_user_message) ->
        modify_user_message_to_query [] request)
      ~action:"ModifyUser" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:user_of_xml ~error_deserializer

  let request context (request : modify_user_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_user_message) =
    Smaws_Lib.Direct.call context operation request
end

module ModifyUserGroup = struct
  let error_to_string = function
    | `DefaultUserRequired _ -> "com.amazonaws.elasticache#DefaultUserRequired"
    | `DuplicateUserNameFault _ -> "com.amazonaws.elasticache#DuplicateUserNameFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidUserGroupStateFault _ -> "com.amazonaws.elasticache#InvalidUserGroupStateFault"
    | `ServiceLinkedRoleNotFoundFault _ ->
        "com.amazonaws.elasticache#ServiceLinkedRoleNotFoundFault"
    | `UserGroupNotFoundFault _ -> "com.amazonaws.elasticache#UserGroupNotFoundFault"
    | `UserNotFoundFault _ -> "com.amazonaws.elasticache#UserNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "DefaultUserRequired" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:default_user_required_of_xml
        with
        | Ok s -> `DefaultUserRequired s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "DuplicateUserName" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:duplicate_user_name_fault_of_xml
        with
        | Ok s -> `DuplicateUserNameFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidUserGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_user_group_state_fault_of_xml
        with
        | Ok s -> `InvalidUserGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServiceLinkedRoleNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:service_linked_role_not_found_fault_of_xml
        with
        | Ok s -> `ServiceLinkedRoleNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_not_found_fault_of_xml
        with
        | Ok s -> `UserGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_not_found_fault_of_xml
        with
        | Ok s -> `UserNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : modify_user_group_message) -> [])
      ~input_serializer:(fun (request : modify_user_group_message) ->
        modify_user_group_message_to_query [] request)
      ~action:"ModifyUserGroup" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:user_group_of_xml ~error_deserializer

  let request context (request : modify_user_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : modify_user_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module PurchaseReservedCacheNodesOffering = struct
  let error_to_string = function
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `ReservedCacheNodeAlreadyExistsFault _ ->
        "com.amazonaws.elasticache#ReservedCacheNodeAlreadyExistsFault"
    | `ReservedCacheNodeQuotaExceededFault _ ->
        "com.amazonaws.elasticache#ReservedCacheNodeQuotaExceededFault"
    | `ReservedCacheNodesOfferingNotFoundFault _ ->
        "com.amazonaws.elasticache#ReservedCacheNodesOfferingNotFoundFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.elasticache#TagQuotaPerResourceExceeded"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReservedCacheNodeAlreadyExists" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_cache_node_already_exists_fault_of_xml
        with
        | Ok s -> `ReservedCacheNodeAlreadyExistsFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReservedCacheNodeQuotaExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_cache_node_quota_exceeded_fault_of_xml
        with
        | Ok s -> `ReservedCacheNodeQuotaExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReservedCacheNodesOfferingNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_cache_nodes_offering_not_found_fault_of_xml
        with
        | Ok s -> `ReservedCacheNodesOfferingNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagQuotaPerResourceExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_quota_per_resource_exceeded_of_xml
        with
        | Ok s -> `TagQuotaPerResourceExceeded s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : purchase_reserved_cache_nodes_offering_message) -> [])
      ~input_serializer:(fun (request : purchase_reserved_cache_nodes_offering_message) ->
        purchase_reserved_cache_nodes_offering_message_to_query [] request)
      ~action:"PurchaseReservedCacheNodesOffering"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:purchase_reserved_cache_nodes_offering_result_of_xml ~error_deserializer

  let request context (request : purchase_reserved_cache_nodes_offering_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : purchase_reserved_cache_nodes_offering_message) =
    Smaws_Lib.Direct.call context operation request
end

module RebalanceSlotsInGlobalReplicationGroup = struct
  let error_to_string = function
    | `GlobalReplicationGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#GlobalReplicationGroupNotFoundFault"
    | `InvalidGlobalReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidGlobalReplicationGroupStateFault"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "GlobalReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:global_replication_group_not_found_fault_of_xml
        with
        | Ok s -> `GlobalReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : rebalance_slots_in_global_replication_group_message) -> [])
      ~input_serializer:(fun (request : rebalance_slots_in_global_replication_group_message) ->
        rebalance_slots_in_global_replication_group_message_to_query [] request)
      ~action:"RebalanceSlotsInGlobalReplicationGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:rebalance_slots_in_global_replication_group_result_of_xml
      ~error_deserializer

  let request context (request : rebalance_slots_in_global_replication_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : rebalance_slots_in_global_replication_group_message)
      =
    Smaws_Lib.Direct.call context operation request
end

module RebootCacheCluster = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `InvalidCacheClusterStateFault _ -> "com.amazonaws.elasticache#InvalidCacheClusterStateFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheClusterState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : reboot_cache_cluster_message) -> [])
      ~input_serializer:(fun (request : reboot_cache_cluster_message) ->
        reboot_cache_cluster_message_to_query [] request)
      ~action:"RebootCacheCluster" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:reboot_cache_cluster_result_of_xml ~error_deserializer

  let request context (request : reboot_cache_cluster_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_cache_cluster_message) =
    Smaws_Lib.Direct.call context operation request
end

module RemoveTagsFromResource = struct
  let error_to_string = function
    | `CacheClusterNotFoundFault _ -> "com.amazonaws.elasticache#CacheClusterNotFoundFault"
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `CacheSubnetGroupNotFoundFault _ -> "com.amazonaws.elasticache#CacheSubnetGroupNotFoundFault"
    | `InvalidARNFault _ -> "com.amazonaws.elasticache#InvalidARNFault"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `InvalidServerlessCacheSnapshotStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheSnapshotStateFault"
    | `InvalidServerlessCacheStateFault _ ->
        "com.amazonaws.elasticache#InvalidServerlessCacheStateFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `ReservedCacheNodeNotFoundFault _ ->
        "com.amazonaws.elasticache#ReservedCacheNodeNotFoundFault"
    | `ServerlessCacheNotFoundFault _ -> "com.amazonaws.elasticache#ServerlessCacheNotFoundFault"
    | `ServerlessCacheSnapshotNotFoundFault _ ->
        "com.amazonaws.elasticache#ServerlessCacheSnapshotNotFoundFault"
    | `SnapshotNotFoundFault _ -> "com.amazonaws.elasticache#SnapshotNotFoundFault"
    | `TagNotFoundFault _ -> "com.amazonaws.elasticache#TagNotFoundFault"
    | `UserGroupNotFoundFault _ -> "com.amazonaws.elasticache#UserGroupNotFoundFault"
    | `UserNotFoundFault _ -> "com.amazonaws.elasticache#UserNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheClusterNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_cluster_not_found_fault_of_xml
        with
        | Ok s -> `CacheClusterNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "CacheSubnetGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_subnet_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSubnetGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidARN" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_arn_fault_of_xml
        with
        | Ok s -> `InvalidARNFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheSnapshotStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_snapshot_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheSnapshotStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidServerlessCacheStateFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_serverless_cache_state_fault_of_xml
        with
        | Ok s -> `InvalidServerlessCacheStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReservedCacheNodeNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:reserved_cache_node_not_found_fault_of_xml
        with
        | Ok s -> `ReservedCacheNodeNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ServerlessCacheSnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:serverless_cache_snapshot_not_found_fault_of_xml
        with
        | Ok s -> `ServerlessCacheSnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "SnapshotNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:snapshot_not_found_fault_of_xml
        with
        | Ok s -> `SnapshotNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TagNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:tag_not_found_fault_of_xml
        with
        | Ok s -> `TagNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_group_not_found_fault_of_xml
        with
        | Ok s -> `UserGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "UserNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:user_not_found_fault_of_xml
        with
        | Ok s -> `UserNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : remove_tags_from_resource_message) -> [])
      ~input_serializer:(fun (request : remove_tags_from_resource_message) ->
        remove_tags_from_resource_message_to_query [] request)
      ~action:"RemoveTagsFromResource"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:tag_list_message_of_xml ~error_deserializer

  let request context (request : remove_tags_from_resource_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : remove_tags_from_resource_message) =
    Smaws_Lib.Direct.call context operation request
end

module ResetCacheParameterGroup = struct
  let error_to_string = function
    | `CacheParameterGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheParameterGroupNotFoundFault"
    | `InvalidCacheParameterGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidCacheParameterGroupStateFault"
    | `InvalidGlobalReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidGlobalReplicationGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "CacheParameterGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_parameter_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheParameterGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheParameterGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_parameter_group_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheParameterGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidGlobalReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_global_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidGlobalReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : reset_cache_parameter_group_message) -> [])
      ~input_serializer:(fun (request : reset_cache_parameter_group_message) ->
        reset_cache_parameter_group_message_to_query [] request)
      ~action:"ResetCacheParameterGroup"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:cache_parameter_group_name_message_of_xml ~error_deserializer

  let request context (request : reset_cache_parameter_group_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_cache_parameter_group_message) =
    Smaws_Lib.Direct.call context operation request
end

module RevokeCacheSecurityGroupIngress = struct
  let error_to_string = function
    | `AuthorizationNotFoundFault _ -> "com.amazonaws.elasticache#AuthorizationNotFoundFault"
    | `CacheSecurityGroupNotFoundFault _ ->
        "com.amazonaws.elasticache#CacheSecurityGroupNotFoundFault"
    | `InvalidCacheSecurityGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidCacheSecurityGroupStateFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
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
    | "CacheSecurityGroupNotFound" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:cache_security_group_not_found_fault_of_xml
        with
        | Ok s -> `CacheSecurityGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheSecurityGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_security_group_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheSecurityGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : revoke_cache_security_group_ingress_message) -> [])
      ~input_serializer:(fun (request : revoke_cache_security_group_ingress_message) ->
        revoke_cache_security_group_ingress_message_to_query [] request)
      ~action:"RevokeCacheSecurityGroupIngress"
      ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/" ~service
      ~output_deserializer:revoke_cache_security_group_ingress_result_of_xml ~error_deserializer

  let request context (request : revoke_cache_security_group_ingress_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : revoke_cache_security_group_ingress_message) =
    Smaws_Lib.Direct.call context operation request
end

module StartMigration = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `ReplicationGroupAlreadyUnderMigrationFault _ ->
        "com.amazonaws.elasticache#ReplicationGroupAlreadyUnderMigrationFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupAlreadyUnderMigrationFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_already_under_migration_fault_of_xml
        with
        | Ok s -> `ReplicationGroupAlreadyUnderMigrationFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : start_migration_message) -> [])
      ~input_serializer:(fun (request : start_migration_message) ->
        start_migration_message_to_query [] request)
      ~action:"StartMigration" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:start_migration_response_of_xml ~error_deserializer

  let request context (request : start_migration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_migration_message) =
    Smaws_Lib.Direct.call context operation request
end

module TestFailover = struct
  let error_to_string = function
    | `APICallRateForCustomerExceededFault _ ->
        "com.amazonaws.elasticache#APICallRateForCustomerExceededFault"
    | `InvalidCacheClusterStateFault _ -> "com.amazonaws.elasticache#InvalidCacheClusterStateFault"
    | `InvalidKMSKeyFault _ -> "com.amazonaws.elasticache#InvalidKMSKeyFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.elasticache#InvalidParameterCombinationException"
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `NodeGroupNotFoundFault _ -> "com.amazonaws.elasticache#NodeGroupNotFoundFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | `TestFailoverNotAvailableFault _ -> "com.amazonaws.elasticache#TestFailoverNotAvailableFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "APICallRateForCustomerExceeded" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:api_call_rate_for_customer_exceeded_fault_of_xml
        with
        | Ok s -> `APICallRateForCustomerExceededFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidCacheClusterState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_cache_cluster_state_fault_of_xml
        with
        | Ok s -> `InvalidCacheClusterStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidKMSKeyFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_kms_key_fault_of_xml
        with
        | Ok s -> `InvalidKMSKeyFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterCombination" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_combination_exception_of_xml
        with
        | Ok s -> `InvalidParameterCombinationException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "NodeGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:node_group_not_found_fault_of_xml
        with
        | Ok s -> `NodeGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "TestFailoverNotAvailableFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:test_failover_not_available_fault_of_xml
        with
        | Ok s -> `TestFailoverNotAvailableFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : test_failover_message) -> [])
      ~input_serializer:(fun (request : test_failover_message) ->
        test_failover_message_to_query [] request)
      ~action:"TestFailover" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:test_failover_result_of_xml ~error_deserializer

  let request context (request : test_failover_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_failover_message) =
    Smaws_Lib.Direct.call context operation request
end

module TestMigration = struct
  let error_to_string = function
    | `InvalidParameterValueException _ ->
        "com.amazonaws.elasticache#InvalidParameterValueException"
    | `InvalidReplicationGroupStateFault _ ->
        "com.amazonaws.elasticache#InvalidReplicationGroupStateFault"
    | `ReplicationGroupAlreadyUnderMigrationFault _ ->
        "com.amazonaws.elasticache#ReplicationGroupAlreadyUnderMigrationFault"
    | `ReplicationGroupNotFoundFault _ -> "com.amazonaws.elasticache#ReplicationGroupNotFoundFault"
    | #Smaws_Lib.Protocols.AwsQuery.error as e -> Smaws_Lib.Protocols.AwsQuery.error_to_string e

  let error_deserializer (error : Smaws_Lib.Protocols.AwsQuery.Error.t) ~body =
    match error.Smaws_Lib.Protocols.AwsQuery.Error.code with
    | "InvalidParameterValue" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_parameter_value_exception_of_xml
        with
        | Ok s -> `InvalidParameterValueException s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "InvalidReplicationGroupState" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:invalid_replication_group_state_fault_of_xml
        with
        | Ok s -> `InvalidReplicationGroupStateFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupAlreadyUnderMigrationFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_already_under_migration_fault_of_xml
        with
        | Ok s -> `ReplicationGroupAlreadyUnderMigrationFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | "ReplicationGroupNotFoundFault" -> (
        match
          Smaws_Lib.Protocols.AwsQuery.Response.parse_error_struct ~body
            ~structParser:replication_group_not_found_fault_of_xml
        with
        | Ok s -> `ReplicationGroupNotFoundFault s
        | Error (Smaws_Lib.Xml.Parse.XmlParseError msg) -> `XmlParseError msg)
    | _ -> Smaws_Lib.Protocols.AwsQuery.Errors.default_handler error

  let operation =
    Smaws_Lib.Protocols.AwsQuery.operation
      ~endpoint_params:(fun (_ : test_migration_message) -> [])
      ~input_serializer:(fun (request : test_migration_message) ->
        test_migration_message_to_query [] request)
      ~action:"TestMigration" ~xmlNamespace:"http://elasticache.amazonaws.com/doc/2015-02-02/"
      ~service ~output_deserializer:test_migration_response_of_xml ~error_deserializer

  let request context (request : test_migration_message) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : test_migration_message) =
    Smaws_Lib.Direct.call context operation request
end

module Waiters = struct
  let rec jmespath_of_cache_cluster_message (x : cache_cluster_message) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CacheClusters",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cache_cluster_list v)
            x.cache_clusters );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_cache_cluster_list (x : cache_cluster_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_cache_cluster v) x)

  and jmespath_of_cache_cluster (x : cache_cluster) =
    Smaws_Lib.Jmespath.Object
      [
        ( "TransitEncryptionMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_transit_encryption_mode v)
            x.transit_encryption_mode );
        ( "IpDiscovery",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_ip_discovery v) x.ip_discovery );
        ( "NetworkType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_network_type v) x.network_type );
        ( "LogDeliveryConfigurations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_delivery_configuration_list v)
            x.log_delivery_configurations );
        ( "ReplicationGroupLogDeliveryEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.replication_group_log_delivery_enabled );
        ("ARN", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.ar_n);
        ( "AtRestEncryptionEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.at_rest_encryption_enabled );
        ( "TransitEncryptionEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.transit_encryption_enabled );
        ( "AuthTokenLastModifiedDate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.auth_token_last_modified_date );
        ( "AuthTokenEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.auth_token_enabled );
        ( "SnapshotWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.snapshot_window );
        ( "SnapshotRetentionLimit",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.snapshot_retention_limit );
        ( "ReplicationGroupId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_group_id );
        ( "SecurityGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_security_group_membership_list v)
            x.security_groups );
        ( "AutoMinorVersionUpgrade",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.auto_minor_version_upgrade );
        ( "CacheNodes",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_cache_node_list v) x.cache_nodes
        );
        ( "CacheSubnetGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cache_subnet_group_name );
        ( "CacheParameterGroup",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cache_parameter_group_status v)
            x.cache_parameter_group );
        ( "CacheSecurityGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cache_security_group_membership_list v)
            x.cache_security_groups );
        ( "NotificationConfiguration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_notification_configuration v)
            x.notification_configuration );
        ( "PendingModifiedValues",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_pending_modified_values v)
            x.pending_modified_values );
        ( "PreferredMaintenanceWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_maintenance_window );
        ( "CacheClusterCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.cache_cluster_create_time );
        ( "PreferredOutpostArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_outpost_arn );
        ( "PreferredAvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_availability_zone );
        ( "NumCacheNodes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.num_cache_nodes );
        ( "CacheClusterStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cache_cluster_status );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "Engine",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine );
        ( "CacheNodeType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cache_node_type );
        ( "ClientDownloadLandingPage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.client_download_landing_page );
        ( "ConfigurationEndpoint",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_endpoint v)
            x.configuration_endpoint );
        ( "CacheClusterId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cache_cluster_id );
      ]

  and jmespath_of_transit_encryption_mode (x : transit_encryption_mode) =
    Smaws_Lib.Jmespath.String
      (match x with REQUIRED -> "required" | PREFERRED -> "preferred" | Unknown_value v -> v)

  and jmespath_of_ip_discovery (x : ip_discovery) =
    Smaws_Lib.Jmespath.String
      (match x with IPV6 -> "ipv6" | IPV4 -> "ipv4" | Unknown_value v -> v)

  and jmespath_of_network_type (x : network_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DUAL_STACK -> "dual_stack"
      | IPV6 -> "ipv6"
      | IPV4 -> "ipv4"
      | Unknown_value v -> v)

  and jmespath_of_log_delivery_configuration_list (x : log_delivery_configuration_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_log_delivery_configuration v) x)

  and jmespath_of_log_delivery_configuration (x : log_delivery_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Message",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.message );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_delivery_configuration_status v)
            x.status );
        ( "LogFormat",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_log_format v) x.log_format );
        ( "DestinationDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_destination_details v)
            x.destination_details );
        ( "DestinationType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_destination_type v)
            x.destination_type );
        ("LogType", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_log_type v) x.log_type);
      ]

  and jmespath_of_log_delivery_configuration_status (x : log_delivery_configuration_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | ERROR -> "error"
      | DISABLING -> "disabling"
      | MODIFYING -> "modifying"
      | ENABLING -> "enabling"
      | ACTIVE -> "active"
      | Unknown_value v -> v)

  and jmespath_of_log_format (x : log_format) =
    Smaws_Lib.Jmespath.String
      (match x with JSON -> "json" | TEXT -> "text" | Unknown_value v -> v)

  and jmespath_of_destination_details (x : destination_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "KinesisFirehoseDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_kinesis_firehose_destination_details v)
            x.kinesis_firehose_details );
        ( "CloudWatchLogsDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cloud_watch_logs_destination_details v)
            x.cloud_watch_logs_details );
      ]

  and jmespath_of_kinesis_firehose_destination_details (x : kinesis_firehose_destination_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "DeliveryStream",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.delivery_stream );
      ]

  and jmespath_of_cloud_watch_logs_destination_details (x : cloud_watch_logs_destination_details) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LogGroup",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.log_group );
      ]

  and jmespath_of_destination_type (x : destination_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | KinesisFirehose -> "kinesis-firehose"
      | CloudWatchLogs -> "cloudwatch-logs"
      | Unknown_value v -> v)

  and jmespath_of_log_type (x : log_type) =
    Smaws_Lib.Jmespath.String
      (match x with ENGINE_LOG -> "engine-log" | SLOW_LOG -> "slow-log" | Unknown_value v -> v)

  and jmespath_of_security_group_membership_list (x : security_group_membership_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_security_group_membership v) x)

  and jmespath_of_security_group_membership (x : security_group_membership) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "SecurityGroupId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.security_group_id );
      ]

  and jmespath_of_cache_node_list (x : cache_node_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_cache_node v) x)

  and jmespath_of_cache_node (x : cache_node) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CustomerOutpostArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.customer_outpost_arn );
        ( "CustomerAvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.customer_availability_zone );
        ( "SourceCacheNodeId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.source_cache_node_id );
        ( "ParameterGroupStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.parameter_group_status );
        ("Endpoint", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_endpoint v) x.endpoint);
        ( "CacheNodeCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.cache_node_create_time );
        ( "CacheNodeStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cache_node_status );
        ( "CacheNodeId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cache_node_id
        );
      ]

  and jmespath_of_endpoint (x : endpoint) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Port",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Waiter.Convert.of_int v) x.port );
        ( "Address",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.address );
      ]

  and jmespath_of_cache_parameter_group_status (x : cache_parameter_group_status) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CacheNodeIdsToReboot",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cache_node_ids_list v)
            x.cache_node_ids_to_reboot );
        ( "ParameterApplyStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.parameter_apply_status );
        ( "CacheParameterGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cache_parameter_group_name );
      ]

  and jmespath_of_cache_node_ids_list (x : cache_node_ids_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_cache_security_group_membership_list (x : cache_security_group_membership_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_cache_security_group_membership v) x)

  and jmespath_of_cache_security_group_membership (x : cache_security_group_membership) =
    Smaws_Lib.Jmespath.Object
      [
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "CacheSecurityGroupName",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cache_security_group_name );
      ]

  and jmespath_of_notification_configuration (x : notification_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "TopicStatus",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.topic_status
        );
        ( "TopicArn",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.topic_arn );
      ]

  and jmespath_of_pending_modified_values (x : pending_modified_values) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ScaleConfig",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_scale_config v) x.scale_config );
        ( "TransitEncryptionMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_transit_encryption_mode v)
            x.transit_encryption_mode );
        ( "TransitEncryptionEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.transit_encryption_enabled );
        ( "LogDeliveryConfigurations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_pending_log_delivery_configuration_list v)
            x.log_delivery_configurations );
        ( "AuthTokenStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_auth_token_update_status v)
            x.auth_token_status );
        ( "CacheNodeType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cache_node_type );
        ( "EngineVersion",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine_version
        );
        ( "CacheNodeIdsToRemove",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cache_node_ids_list v)
            x.cache_node_ids_to_remove );
        ( "NumCacheNodes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.num_cache_nodes );
      ]

  and jmespath_of_scale_config (x : scale_config) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ScaleIntervalMinutes",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.scale_interval_minutes );
        ( "ScalePercentage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.scale_percentage );
      ]

  and jmespath_of_pending_log_delivery_configuration_list
      (x : pending_log_delivery_configuration_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_pending_log_delivery_configuration v) x)

  and jmespath_of_pending_log_delivery_configuration (x : pending_log_delivery_configuration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "LogFormat",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_log_format v) x.log_format );
        ( "DestinationDetails",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_destination_details v)
            x.destination_details );
        ( "DestinationType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_destination_type v)
            x.destination_type );
        ("LogType", Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_log_type v) x.log_type);
      ]

  and jmespath_of_auth_token_update_status (x : auth_token_update_status) =
    Smaws_Lib.Jmespath.String
      (match x with ROTATING -> "ROTATING" | SETTING -> "SETTING" | Unknown_value v -> v)

  and jmespath_of_replication_group_message (x : replication_group_message) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ReplicationGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_group_list v)
            x.replication_groups );
        ( "Marker",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.marker );
      ]

  and jmespath_of_replication_group_list (x : replication_group_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_replication_group v) x)

  and jmespath_of_replication_group (x : replication_group) =
    Smaws_Lib.Jmespath.Object
      [
        ( "EffectiveDurability",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_effective_durability v)
            x.effective_durability );
        ( "Durability",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_durability v) x.durability );
        ( "Engine",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.engine );
        ( "ClusterMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_cluster_mode v) x.cluster_mode );
        ( "TransitEncryptionMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_transit_encryption_mode v)
            x.transit_encryption_mode );
        ( "IpDiscovery",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_ip_discovery v) x.ip_discovery );
        ( "NetworkType",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_network_type v) x.network_type );
        ( "AutoMinorVersionUpgrade",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.auto_minor_version_upgrade );
        ( "DataTiering",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_data_tiering_status v)
            x.data_tiering );
        ( "ReplicationGroupCreateTime",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.replication_group_create_time );
        ( "LogDeliveryConfigurations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_log_delivery_configuration_list v)
            x.log_delivery_configurations );
        ( "UserGroupIds",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_user_group_id_list v)
            x.user_group_ids );
        ("ARN", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.ar_n);
        ( "StorageEncryptionType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_storage_encryption_type v)
            x.storage_encryption_type );
        ( "KmsKeyId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.kms_key_id );
        ( "MemberClustersOutpostArns",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_group_outpost_arn_list v)
            x.member_clusters_outpost_arns );
        ( "AtRestEncryptionEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.at_rest_encryption_enabled );
        ( "TransitEncryptionEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.transit_encryption_enabled );
        ( "AuthTokenLastModifiedDate",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_timestamp v)
            x.auth_token_last_modified_date );
        ( "AuthTokenEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.auth_token_enabled );
        ( "CacheNodeType",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cache_node_type );
        ( "ClusterEnabled",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.Bool v) x.cluster_enabled
        );
        ( "SnapshotWindow",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.snapshot_window );
        ( "SnapshotRetentionLimit",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Waiter.Convert.of_int v)
            x.snapshot_retention_limit );
        ( "ConfigurationEndpoint",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_endpoint v)
            x.configuration_endpoint );
        ( "MultiAZ",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_multi_az_status v) x.multi_a_z );
        ( "AutomaticFailover",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_automatic_failover_status v)
            x.automatic_failover );
        ( "SnapshottingClusterId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.snapshotting_cluster_id );
        ( "NodeGroups",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_node_group_list v) x.node_groups
        );
        ( "MemberClusters",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_cluster_id_list v)
            x.member_clusters );
        ( "PendingModifiedValues",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_replication_group_pending_modified_values v)
            x.pending_modified_values );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "GlobalReplicationGroupInfo",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_global_replication_group_info v)
            x.global_replication_group_info );
        ( "Description",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.description );
        ( "ReplicationGroupId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.replication_group_id );
      ]

  and jmespath_of_effective_durability (x : effective_durability) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DISABLED -> "disabled"
      | SYNC -> "sync"
      | ASYNC -> "async"
      | Unknown_value v -> v)

  and jmespath_of_durability (x : durability) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DISABLED -> "disabled"
      | SYNC -> "sync"
      | ASYNC -> "async"
      | DEFAULT -> "default"
      | Unknown_value v -> v)

  and jmespath_of_cluster_mode (x : cluster_mode) =
    Smaws_Lib.Jmespath.String
      (match x with
      | COMPATIBLE -> "compatible"
      | DISABLED -> "disabled"
      | ENABLED -> "enabled"
      | Unknown_value v -> v)

  and jmespath_of_data_tiering_status (x : data_tiering_status) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "disabled" | ENABLED -> "enabled" | Unknown_value v -> v)

  and jmespath_of_user_group_id_list (x : user_group_id_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_storage_encryption_type (x : storage_encryption_type) =
    Smaws_Lib.Jmespath.String
      (match x with
      | SSE_KMS -> "sse-kms"
      | SSE_ELASTICACHE -> "sse-elasticache"
      | NONE -> "none"
      | Unknown_value v -> v)

  and jmespath_of_replication_group_outpost_arn_list (x : replication_group_outpost_arn_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_multi_az_status (x : multi_az_status) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "disabled" | ENABLED -> "enabled" | Unknown_value v -> v)

  and jmespath_of_automatic_failover_status (x : automatic_failover_status) =
    Smaws_Lib.Jmespath.String
      (match x with
      | DISABLING -> "disabling"
      | ENABLING -> "enabling"
      | DISABLED -> "disabled"
      | ENABLED -> "enabled"
      | Unknown_value v -> v)

  and jmespath_of_node_group_list (x : node_group_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_node_group v) x)

  and jmespath_of_node_group (x : node_group) =
    Smaws_Lib.Jmespath.Object
      [
        ( "NodeGroupMembers",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_node_group_member_list v)
            x.node_group_members );
        ("Slots", Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.slots);
        ( "ReaderEndpoint",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_endpoint v) x.reader_endpoint );
        ( "PrimaryEndpoint",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_endpoint v) x.primary_endpoint );
        ( "Status",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.status );
        ( "NodeGroupId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.node_group_id
        );
      ]

  and jmespath_of_node_group_member_list (x : node_group_member_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> jmespath_of_node_group_member v) x)

  and jmespath_of_node_group_member (x : node_group_member) =
    Smaws_Lib.Jmespath.Object
      [
        ( "CurrentRole",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.current_role
        );
        ( "PreferredOutpostArn",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_outpost_arn );
        ( "PreferredAvailabilityZone",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.preferred_availability_zone );
        ( "ReadEndpoint",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_endpoint v) x.read_endpoint );
        ( "CacheNodeId",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> Smaws_Lib.Jmespath.String v) x.cache_node_id
        );
        ( "CacheClusterId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.cache_cluster_id );
      ]

  and jmespath_of_cluster_id_list (x : cluster_id_list) =
    Smaws_Lib.Jmespath.List (List.map (fun v -> Smaws_Lib.Jmespath.String v) x)

  and jmespath_of_replication_group_pending_modified_values
      (x : replication_group_pending_modified_values) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ClusterMode",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_cluster_mode v) x.cluster_mode );
        ( "TransitEncryptionMode",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_transit_encryption_mode v)
            x.transit_encryption_mode );
        ( "TransitEncryptionEnabled",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Bool v)
            x.transit_encryption_enabled );
        ( "LogDeliveryConfigurations",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_pending_log_delivery_configuration_list v)
            x.log_delivery_configurations );
        ( "UserGroups",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_user_groups_update_status v)
            x.user_groups );
        ( "AuthTokenStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_auth_token_update_status v)
            x.auth_token_status );
        ( "Resharding",
          Smaws_Lib.Waiter.Convert.of_option (fun v -> jmespath_of_resharding_status v) x.resharding
        );
        ( "AutomaticFailoverStatus",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_pending_automatic_failover_status v)
            x.automatic_failover_status );
        ( "PrimaryClusterId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.primary_cluster_id );
      ]

  and jmespath_of_user_groups_update_status (x : user_groups_update_status) =
    Smaws_Lib.Jmespath.Object
      [
        ( "UserGroupIdsToRemove",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_user_group_id_list v)
            x.user_group_ids_to_remove );
        ( "UserGroupIdsToAdd",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_user_group_id_list v)
            x.user_group_ids_to_add );
      ]

  and jmespath_of_resharding_status (x : resharding_status) =
    Smaws_Lib.Jmespath.Object
      [
        ( "SlotMigration",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> jmespath_of_slot_migration v)
            x.slot_migration );
      ]

  and jmespath_of_slot_migration (x : slot_migration) =
    Smaws_Lib.Jmespath.Object
      [
        ( "ProgressPercentage",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.Number v)
            x.progress_percentage );
      ]

  and jmespath_of_pending_automatic_failover_status (x : pending_automatic_failover_status) =
    Smaws_Lib.Jmespath.String
      (match x with DISABLED -> "disabled" | ENABLED -> "enabled" | Unknown_value v -> v)

  and jmespath_of_global_replication_group_info (x : global_replication_group_info) =
    Smaws_Lib.Jmespath.Object
      [
        ( "GlobalReplicationGroupMemberRole",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.global_replication_group_member_role );
        ( "GlobalReplicationGroupId",
          Smaws_Lib.Waiter.Convert.of_option
            (fun v -> Smaws_Lib.Jmespath.String v)
            x.global_replication_group_id );
      ]

  let cache_cluster_available =
    {
      Smaws_Lib.Waiter.name = "CacheClusterAvailable";
      operation = DescribeCacheClusters.operation;
      to_jmespath = jmespath_of_cache_cluster_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "deleting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "incompatible-network";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "restore-failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_cache_cluster_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait cache_cluster_available input

  let cache_cluster_deleted =
    {
      Smaws_Lib.Waiter.name = "CacheClusterDeleted";
      operation = DescribeCacheClusters.operation;
      to_jmespath = jmespath_of_cache_cluster_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "CacheClusterNotFound";
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "creating";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "incompatible-network";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "modifying";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "restore-failed";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "CacheClusters[].CacheClusterStatus";
                  expected = "snapshotting";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_cache_cluster_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait cache_cluster_deleted input

  let replication_group_available =
    {
      Smaws_Lib.Waiter.name = "ReplicationGroupAvailable";
      operation = DescribeReplicationGroups.operation;
      to_jmespath = jmespath_of_replication_group_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationGroups[].Status";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationGroups[].Status";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_replication_group_available context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait replication_group_available input

  let replication_group_deleted =
    {
      Smaws_Lib.Waiter.name = "ReplicationGroupDeleted";
      operation = DescribeReplicationGroups.operation;
      to_jmespath = jmespath_of_replication_group_message;
      acceptors =
        [
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationGroups[].Status";
                  expected = "deleted";
                  comparator = Smaws_Lib.Waiter.All_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Failure;
            matcher =
              Smaws_Lib.Waiter.Output
                {
                  path = "ReplicationGroups[].Status";
                  expected = "available";
                  comparator = Smaws_Lib.Waiter.Any_string_equals;
                };
          };
          {
            Smaws_Lib.Waiter.state = Smaws_Lib.Waiter.Success;
            matcher = Smaws_Lib.Waiter.Error_type "ReplicationGroupNotFoundFault";
          };
        ];
      min_delay = 15.;
      max_delay = 120.;
    }

  let wait_until_replication_group_deleted context ~max_wait input =
    Smaws_Lib.Direct.wait context ~max_wait replication_group_deleted input
end
