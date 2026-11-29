open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ServiceUpdateNotFoundFault of service_update_not_found_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidSnapshotStateFault of invalid_snapshot_state_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SnapshotAlreadyExistsFault of snapshot_already_exists_fault
    | `SnapshotNotFoundFault of snapshot_not_found_fault
    | `SnapshotQuotaExceededFault of snapshot_quota_exceeded_fault
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded
    | `ACLAlreadyExistsFault of acl_already_exists_fault
    | `ACLQuotaExceededFault of acl_quota_exceeded_fault
    | `DefaultUserRequired of default_user_required
    | `DuplicateUserNameFault of duplicate_user_name_fault
    | `UserNotFoundFault of user_not_found_fault
    | `ACLNotFoundFault of acl_not_found_fault
    | `ClusterAlreadyExistsFault of cluster_already_exists_fault
    | `ClusterQuotaForCustomerExceededFault of cluster_quota_for_customer_exceeded_fault
    | `InsufficientClusterCapacityFault of insufficient_cluster_capacity_fault
    | `InvalidACLStateFault of invalid_acl_state_fault
    | `InvalidCredentialsException of invalid_credentials_exception
    | `InvalidMultiRegionClusterStateFault of invalid_multi_region_cluster_state_fault
    | `InvalidVPCNetworkStateFault of invalid_vpc_network_state_fault
    | `MultiRegionClusterNotFoundFault of multi_region_cluster_not_found_fault
    | `NodeQuotaForClusterExceededFault of node_quota_for_cluster_exceeded_fault
    | `NodeQuotaForCustomerExceededFault of node_quota_for_customer_exceeded_fault
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ShardsPerClusterQuotaExceededFault of shards_per_cluster_quota_exceeded_fault
    | `SubnetGroupNotFoundFault of subnet_group_not_found_fault
    | `MultiRegionClusterAlreadyExistsFault of multi_region_cluster_already_exists_fault
    | `MultiRegionParameterGroupNotFoundFault of multi_region_parameter_group_not_found_fault
    | `InvalidParameterGroupStateFault of invalid_parameter_group_state_fault
    | `ParameterGroupAlreadyExistsFault of parameter_group_already_exists_fault
    | `ParameterGroupQuotaExceededFault of parameter_group_quota_exceeded_fault
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `InvalidClusterStateFault of invalid_cluster_state_fault
    | `InvalidSubnet of invalid_subnet
    | `SubnetGroupAlreadyExistsFault of subnet_group_already_exists_fault
    | `SubnetGroupQuotaExceededFault of subnet_group_quota_exceeded_fault
    | `SubnetNotAllowedFault of subnet_not_allowed_fault
    | `SubnetQuotaExceededFault of subnet_quota_exceeded_fault
    | `UserAlreadyExistsFault of user_already_exists_fault
    | `UserQuotaExceededFault of user_quota_exceeded_fault
    | `SubnetGroupInUseFault of subnet_group_in_use_fault
    | `InvalidUserStateFault of invalid_user_state_fault
    | `ReservedNodeNotFoundFault of reserved_node_not_found_fault
    | `ReservedNodesOfferingNotFoundFault of reserved_nodes_offering_not_found_fault
    | `APICallRateForCustomerExceededFault of api_call_rate_for_customer_exceeded_fault
    | `InvalidKMSKeyFault of invalid_kms_key_fault
    | `ShardNotFoundFault of shard_not_found_fault
    | `TestFailoverNotAvailableFault of test_failover_not_available_fault
    | `InvalidARNFault of invalid_arn_fault
    | `ReservedNodeAlreadyExistsFault of reserved_node_already_exists_fault
    | `ReservedNodeQuotaExceededFault of reserved_node_quota_exceeded_fault
    | `TagNotFoundFault of tag_not_found_fault
    | `InvalidNodeStateFault of invalid_node_state_fault
    | `NoOperationFault of no_operation_fault
    | `SubnetInUse of subnet_in_use ]

  let error_to_string = function
    | `InvalidParameterValueException _ -> "com.amazonaws.memorydb#InvalidParameterValueException"
    | `ServiceUpdateNotFoundFault _ -> "com.amazonaws.memorydb#ServiceUpdateNotFoundFault"
    | `InvalidParameterCombinationException _ ->
        "com.amazonaws.memorydb#InvalidParameterCombinationException"
    | `InvalidSnapshotStateFault _ -> "com.amazonaws.memorydb#InvalidSnapshotStateFault"
    | `ServiceLinkedRoleNotFoundFault _ -> "com.amazonaws.memorydb#ServiceLinkedRoleNotFoundFault"
    | `SnapshotAlreadyExistsFault _ -> "com.amazonaws.memorydb#SnapshotAlreadyExistsFault"
    | `SnapshotNotFoundFault _ -> "com.amazonaws.memorydb#SnapshotNotFoundFault"
    | `SnapshotQuotaExceededFault _ -> "com.amazonaws.memorydb#SnapshotQuotaExceededFault"
    | `TagQuotaPerResourceExceeded _ -> "com.amazonaws.memorydb#TagQuotaPerResourceExceeded"
    | `ACLAlreadyExistsFault _ -> "com.amazonaws.memorydb#ACLAlreadyExistsFault"
    | `ACLQuotaExceededFault _ -> "com.amazonaws.memorydb#ACLQuotaExceededFault"
    | `DefaultUserRequired _ -> "com.amazonaws.memorydb#DefaultUserRequired"
    | `DuplicateUserNameFault _ -> "com.amazonaws.memorydb#DuplicateUserNameFault"
    | `UserNotFoundFault _ -> "com.amazonaws.memorydb#UserNotFoundFault"
    | `ACLNotFoundFault _ -> "com.amazonaws.memorydb#ACLNotFoundFault"
    | `ClusterAlreadyExistsFault _ -> "com.amazonaws.memorydb#ClusterAlreadyExistsFault"
    | `ClusterQuotaForCustomerExceededFault _ ->
        "com.amazonaws.memorydb#ClusterQuotaForCustomerExceededFault"
    | `InsufficientClusterCapacityFault _ ->
        "com.amazonaws.memorydb#InsufficientClusterCapacityFault"
    | `InvalidACLStateFault _ -> "com.amazonaws.memorydb#InvalidACLStateFault"
    | `InvalidCredentialsException _ -> "com.amazonaws.memorydb#InvalidCredentialsException"
    | `InvalidMultiRegionClusterStateFault _ ->
        "com.amazonaws.memorydb#InvalidMultiRegionClusterStateFault"
    | `InvalidVPCNetworkStateFault _ -> "com.amazonaws.memorydb#InvalidVPCNetworkStateFault"
    | `MultiRegionClusterNotFoundFault _ -> "com.amazonaws.memorydb#MultiRegionClusterNotFoundFault"
    | `NodeQuotaForClusterExceededFault _ ->
        "com.amazonaws.memorydb#NodeQuotaForClusterExceededFault"
    | `NodeQuotaForCustomerExceededFault _ ->
        "com.amazonaws.memorydb#NodeQuotaForCustomerExceededFault"
    | `ParameterGroupNotFoundFault _ -> "com.amazonaws.memorydb#ParameterGroupNotFoundFault"
    | `ShardsPerClusterQuotaExceededFault _ ->
        "com.amazonaws.memorydb#ShardsPerClusterQuotaExceededFault"
    | `SubnetGroupNotFoundFault _ -> "com.amazonaws.memorydb#SubnetGroupNotFoundFault"
    | `MultiRegionClusterAlreadyExistsFault _ ->
        "com.amazonaws.memorydb#MultiRegionClusterAlreadyExistsFault"
    | `MultiRegionParameterGroupNotFoundFault _ ->
        "com.amazonaws.memorydb#MultiRegionParameterGroupNotFoundFault"
    | `InvalidParameterGroupStateFault _ -> "com.amazonaws.memorydb#InvalidParameterGroupStateFault"
    | `ParameterGroupAlreadyExistsFault _ ->
        "com.amazonaws.memorydb#ParameterGroupAlreadyExistsFault"
    | `ParameterGroupQuotaExceededFault _ ->
        "com.amazonaws.memorydb#ParameterGroupQuotaExceededFault"
    | `ClusterNotFoundFault _ -> "com.amazonaws.memorydb#ClusterNotFoundFault"
    | `InvalidClusterStateFault _ -> "com.amazonaws.memorydb#InvalidClusterStateFault"
    | `InvalidSubnet _ -> "com.amazonaws.memorydb#InvalidSubnet"
    | `SubnetGroupAlreadyExistsFault _ -> "com.amazonaws.memorydb#SubnetGroupAlreadyExistsFault"
    | `SubnetGroupQuotaExceededFault _ -> "com.amazonaws.memorydb#SubnetGroupQuotaExceededFault"
    | `SubnetNotAllowedFault _ -> "com.amazonaws.memorydb#SubnetNotAllowedFault"
    | `SubnetQuotaExceededFault _ -> "com.amazonaws.memorydb#SubnetQuotaExceededFault"
    | `UserAlreadyExistsFault _ -> "com.amazonaws.memorydb#UserAlreadyExistsFault"
    | `UserQuotaExceededFault _ -> "com.amazonaws.memorydb#UserQuotaExceededFault"
    | `SubnetGroupInUseFault _ -> "com.amazonaws.memorydb#SubnetGroupInUseFault"
    | `InvalidUserStateFault _ -> "com.amazonaws.memorydb#InvalidUserStateFault"
    | `ReservedNodeNotFoundFault _ -> "com.amazonaws.memorydb#ReservedNodeNotFoundFault"
    | `ReservedNodesOfferingNotFoundFault _ ->
        "com.amazonaws.memorydb#ReservedNodesOfferingNotFoundFault"
    | `APICallRateForCustomerExceededFault _ ->
        "com.amazonaws.memorydb#APICallRateForCustomerExceededFault"
    | `InvalidKMSKeyFault _ -> "com.amazonaws.memorydb#InvalidKMSKeyFault"
    | `ShardNotFoundFault _ -> "com.amazonaws.memorydb#ShardNotFoundFault"
    | `TestFailoverNotAvailableFault _ -> "com.amazonaws.memorydb#TestFailoverNotAvailableFault"
    | `InvalidARNFault _ -> "com.amazonaws.memorydb#InvalidARNFault"
    | `ReservedNodeAlreadyExistsFault _ -> "com.amazonaws.memorydb#ReservedNodeAlreadyExistsFault"
    | `ReservedNodeQuotaExceededFault _ -> "com.amazonaws.memorydb#ReservedNodeQuotaExceededFault"
    | `TagNotFoundFault _ -> "com.amazonaws.memorydb#TagNotFoundFault"
    | `InvalidNodeStateFault _ -> "com.amazonaws.memorydb#InvalidNodeStateFault"
    | `NoOperationFault _ -> "com.amazonaws.memorydb#NoOperationFault"
    | `SubnetInUse _ -> "com.amazonaws.memorydb#SubnetInUse"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "InvalidParameterValueException" ->
          `InvalidParameterValueException
            (Json_deserializers.invalid_parameter_value_exception_of_yojson tree path)
      | _, "ServiceUpdateNotFoundFault" ->
          `ServiceUpdateNotFoundFault
            (Json_deserializers.service_update_not_found_fault_of_yojson tree path)
      | _, "InvalidParameterCombinationException" ->
          `InvalidParameterCombinationException
            (Json_deserializers.invalid_parameter_combination_exception_of_yojson tree path)
      | _, "InvalidSnapshotStateFault" ->
          `InvalidSnapshotStateFault
            (Json_deserializers.invalid_snapshot_state_fault_of_yojson tree path)
      | _, "ServiceLinkedRoleNotFoundFault" ->
          `ServiceLinkedRoleNotFoundFault
            (Json_deserializers.service_linked_role_not_found_fault_of_yojson tree path)
      | _, "SnapshotAlreadyExistsFault" ->
          `SnapshotAlreadyExistsFault
            (Json_deserializers.snapshot_already_exists_fault_of_yojson tree path)
      | _, "SnapshotNotFoundFault" ->
          `SnapshotNotFoundFault (Json_deserializers.snapshot_not_found_fault_of_yojson tree path)
      | _, "SnapshotQuotaExceededFault" ->
          `SnapshotQuotaExceededFault
            (Json_deserializers.snapshot_quota_exceeded_fault_of_yojson tree path)
      | _, "TagQuotaPerResourceExceeded" ->
          `TagQuotaPerResourceExceeded
            (Json_deserializers.tag_quota_per_resource_exceeded_of_yojson tree path)
      | _, "ACLAlreadyExistsFault" ->
          `ACLAlreadyExistsFault (Json_deserializers.acl_already_exists_fault_of_yojson tree path)
      | _, "ACLQuotaExceededFault" ->
          `ACLQuotaExceededFault (Json_deserializers.acl_quota_exceeded_fault_of_yojson tree path)
      | _, "DefaultUserRequired" ->
          `DefaultUserRequired (Json_deserializers.default_user_required_of_yojson tree path)
      | _, "DuplicateUserNameFault" ->
          `DuplicateUserNameFault (Json_deserializers.duplicate_user_name_fault_of_yojson tree path)
      | _, "UserNotFoundFault" ->
          `UserNotFoundFault (Json_deserializers.user_not_found_fault_of_yojson tree path)
      | _, "ACLNotFoundFault" ->
          `ACLNotFoundFault (Json_deserializers.acl_not_found_fault_of_yojson tree path)
      | _, "ClusterAlreadyExistsFault" ->
          `ClusterAlreadyExistsFault
            (Json_deserializers.cluster_already_exists_fault_of_yojson tree path)
      | _, "ClusterQuotaForCustomerExceededFault" ->
          `ClusterQuotaForCustomerExceededFault
            (Json_deserializers.cluster_quota_for_customer_exceeded_fault_of_yojson tree path)
      | _, "InsufficientClusterCapacityFault" ->
          `InsufficientClusterCapacityFault
            (Json_deserializers.insufficient_cluster_capacity_fault_of_yojson tree path)
      | _, "InvalidACLStateFault" ->
          `InvalidACLStateFault (Json_deserializers.invalid_acl_state_fault_of_yojson tree path)
      | _, "InvalidCredentialsException" ->
          `InvalidCredentialsException
            (Json_deserializers.invalid_credentials_exception_of_yojson tree path)
      | _, "InvalidMultiRegionClusterStateFault" ->
          `InvalidMultiRegionClusterStateFault
            (Json_deserializers.invalid_multi_region_cluster_state_fault_of_yojson tree path)
      | _, "InvalidVPCNetworkStateFault" ->
          `InvalidVPCNetworkStateFault
            (Json_deserializers.invalid_vpc_network_state_fault_of_yojson tree path)
      | _, "MultiRegionClusterNotFoundFault" ->
          `MultiRegionClusterNotFoundFault
            (Json_deserializers.multi_region_cluster_not_found_fault_of_yojson tree path)
      | _, "NodeQuotaForClusterExceededFault" ->
          `NodeQuotaForClusterExceededFault
            (Json_deserializers.node_quota_for_cluster_exceeded_fault_of_yojson tree path)
      | _, "NodeQuotaForCustomerExceededFault" ->
          `NodeQuotaForCustomerExceededFault
            (Json_deserializers.node_quota_for_customer_exceeded_fault_of_yojson tree path)
      | _, "ParameterGroupNotFoundFault" ->
          `ParameterGroupNotFoundFault
            (Json_deserializers.parameter_group_not_found_fault_of_yojson tree path)
      | _, "ShardsPerClusterQuotaExceededFault" ->
          `ShardsPerClusterQuotaExceededFault
            (Json_deserializers.shards_per_cluster_quota_exceeded_fault_of_yojson tree path)
      | _, "SubnetGroupNotFoundFault" ->
          `SubnetGroupNotFoundFault
            (Json_deserializers.subnet_group_not_found_fault_of_yojson tree path)
      | _, "MultiRegionClusterAlreadyExistsFault" ->
          `MultiRegionClusterAlreadyExistsFault
            (Json_deserializers.multi_region_cluster_already_exists_fault_of_yojson tree path)
      | _, "MultiRegionParameterGroupNotFoundFault" ->
          `MultiRegionParameterGroupNotFoundFault
            (Json_deserializers.multi_region_parameter_group_not_found_fault_of_yojson tree path)
      | _, "InvalidParameterGroupStateFault" ->
          `InvalidParameterGroupStateFault
            (Json_deserializers.invalid_parameter_group_state_fault_of_yojson tree path)
      | _, "ParameterGroupAlreadyExistsFault" ->
          `ParameterGroupAlreadyExistsFault
            (Json_deserializers.parameter_group_already_exists_fault_of_yojson tree path)
      | _, "ParameterGroupQuotaExceededFault" ->
          `ParameterGroupQuotaExceededFault
            (Json_deserializers.parameter_group_quota_exceeded_fault_of_yojson tree path)
      | _, "ClusterNotFoundFault" ->
          `ClusterNotFoundFault (Json_deserializers.cluster_not_found_fault_of_yojson tree path)
      | _, "InvalidClusterStateFault" ->
          `InvalidClusterStateFault
            (Json_deserializers.invalid_cluster_state_fault_of_yojson tree path)
      | _, "InvalidSubnet" -> `InvalidSubnet (Json_deserializers.invalid_subnet_of_yojson tree path)
      | _, "SubnetGroupAlreadyExistsFault" ->
          `SubnetGroupAlreadyExistsFault
            (Json_deserializers.subnet_group_already_exists_fault_of_yojson tree path)
      | _, "SubnetGroupQuotaExceededFault" ->
          `SubnetGroupQuotaExceededFault
            (Json_deserializers.subnet_group_quota_exceeded_fault_of_yojson tree path)
      | _, "SubnetNotAllowedFault" ->
          `SubnetNotAllowedFault (Json_deserializers.subnet_not_allowed_fault_of_yojson tree path)
      | _, "SubnetQuotaExceededFault" ->
          `SubnetQuotaExceededFault
            (Json_deserializers.subnet_quota_exceeded_fault_of_yojson tree path)
      | _, "UserAlreadyExistsFault" ->
          `UserAlreadyExistsFault (Json_deserializers.user_already_exists_fault_of_yojson tree path)
      | _, "UserQuotaExceededFault" ->
          `UserQuotaExceededFault (Json_deserializers.user_quota_exceeded_fault_of_yojson tree path)
      | _, "SubnetGroupInUseFault" ->
          `SubnetGroupInUseFault (Json_deserializers.subnet_group_in_use_fault_of_yojson tree path)
      | _, "InvalidUserStateFault" ->
          `InvalidUserStateFault (Json_deserializers.invalid_user_state_fault_of_yojson tree path)
      | _, "ReservedNodeNotFoundFault" ->
          `ReservedNodeNotFoundFault
            (Json_deserializers.reserved_node_not_found_fault_of_yojson tree path)
      | _, "ReservedNodesOfferingNotFoundFault" ->
          `ReservedNodesOfferingNotFoundFault
            (Json_deserializers.reserved_nodes_offering_not_found_fault_of_yojson tree path)
      | _, "APICallRateForCustomerExceededFault" ->
          `APICallRateForCustomerExceededFault
            (Json_deserializers.api_call_rate_for_customer_exceeded_fault_of_yojson tree path)
      | _, "InvalidKMSKeyFault" ->
          `InvalidKMSKeyFault (Json_deserializers.invalid_kms_key_fault_of_yojson tree path)
      | _, "ShardNotFoundFault" ->
          `ShardNotFoundFault (Json_deserializers.shard_not_found_fault_of_yojson tree path)
      | _, "TestFailoverNotAvailableFault" ->
          `TestFailoverNotAvailableFault
            (Json_deserializers.test_failover_not_available_fault_of_yojson tree path)
      | _, "InvalidARNFault" ->
          `InvalidARNFault (Json_deserializers.invalid_arn_fault_of_yojson tree path)
      | _, "ReservedNodeAlreadyExistsFault" ->
          `ReservedNodeAlreadyExistsFault
            (Json_deserializers.reserved_node_already_exists_fault_of_yojson tree path)
      | _, "ReservedNodeQuotaExceededFault" ->
          `ReservedNodeQuotaExceededFault
            (Json_deserializers.reserved_node_quota_exceeded_fault_of_yojson tree path)
      | _, "TagNotFoundFault" ->
          `TagNotFoundFault (Json_deserializers.tag_not_found_fault_of_yojson tree path)
      | _, "InvalidNodeStateFault" ->
          `InvalidNodeStateFault (Json_deserializers.invalid_node_state_fault_of_yojson tree path)
      | _, "NoOperationFault" ->
          `NoOperationFault (Json_deserializers.no_operation_fault_of_yojson tree path)
      | _, "SubnetInUse" -> `SubnetInUse (Json_deserializers.subnet_in_use_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module BatchUpdateCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ServiceUpdateNotFoundFault of service_update_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : batch_update_cluster_request) -> [])
      ~input_serializer:(fun (request : batch_update_cluster_request) ->
        Json_serializers.batch_update_cluster_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.BatchUpdateCluster" ~service
      ~output_deserializer:Json_deserializers.batch_update_cluster_response_of_yojson
      ~error_deserializer

  let request context (request : batch_update_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : batch_update_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module CopySnapshot = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidSnapshotStateFault of invalid_snapshot_state_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SnapshotAlreadyExistsFault of snapshot_already_exists_fault
    | `SnapshotNotFoundFault of snapshot_not_found_fault
    | `SnapshotQuotaExceededFault of snapshot_quota_exceeded_fault
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : copy_snapshot_request) -> [])
      ~input_serializer:(fun (request : copy_snapshot_request) ->
        Json_serializers.copy_snapshot_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.CopySnapshot" ~service
      ~output_deserializer:Json_deserializers.copy_snapshot_response_of_yojson ~error_deserializer

  let request context (request : copy_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : copy_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ACLAlreadyExistsFault of acl_already_exists_fault
    | `ACLQuotaExceededFault of acl_quota_exceeded_fault
    | `DefaultUserRequired of default_user_required
    | `DuplicateUserNameFault of duplicate_user_name_fault
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded
    | `UserNotFoundFault of user_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_acl_request) -> [])
      ~input_serializer:(fun (request : create_acl_request) ->
        Json_serializers.create_acl_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.CreateACL" ~service
      ~output_deserializer:Json_deserializers.create_acl_response_of_yojson ~error_deserializer

  let request context (request : create_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ACLNotFoundFault of acl_not_found_fault
    | `ClusterAlreadyExistsFault of cluster_already_exists_fault
    | `ClusterQuotaForCustomerExceededFault of cluster_quota_for_customer_exceeded_fault
    | `InsufficientClusterCapacityFault of insufficient_cluster_capacity_fault
    | `InvalidACLStateFault of invalid_acl_state_fault
    | `InvalidCredentialsException of invalid_credentials_exception
    | `InvalidMultiRegionClusterStateFault of invalid_multi_region_cluster_state_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidVPCNetworkStateFault of invalid_vpc_network_state_fault
    | `MultiRegionClusterNotFoundFault of multi_region_cluster_not_found_fault
    | `NodeQuotaForClusterExceededFault of node_quota_for_cluster_exceeded_fault
    | `NodeQuotaForCustomerExceededFault of node_quota_for_customer_exceeded_fault
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `ShardsPerClusterQuotaExceededFault of shards_per_cluster_quota_exceeded_fault
    | `SubnetGroupNotFoundFault of subnet_group_not_found_fault
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_cluster_request) -> [])
      ~input_serializer:(fun (request : create_cluster_request) ->
        Json_serializers.create_cluster_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.CreateCluster" ~service
      ~output_deserializer:Json_deserializers.create_cluster_response_of_yojson ~error_deserializer

  let request context (request : create_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateMultiRegionCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClusterQuotaForCustomerExceededFault of cluster_quota_for_customer_exceeded_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MultiRegionClusterAlreadyExistsFault of multi_region_cluster_already_exists_fault
    | `MultiRegionParameterGroupNotFoundFault of multi_region_parameter_group_not_found_fault
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_multi_region_cluster_request) -> [])
      ~input_serializer:(fun (request : create_multi_region_cluster_request) ->
        Json_serializers.create_multi_region_cluster_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.CreateMultiRegionCluster" ~service
      ~output_deserializer:Json_deserializers.create_multi_region_cluster_response_of_yojson
      ~error_deserializer

  let request context (request : create_multi_region_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_multi_region_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateParameterGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterGroupStateFault of invalid_parameter_group_state_fault
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ParameterGroupAlreadyExistsFault of parameter_group_already_exists_fault
    | `ParameterGroupQuotaExceededFault of parameter_group_quota_exceeded_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_parameter_group_request) -> [])
      ~input_serializer:(fun (request : create_parameter_group_request) ->
        Json_serializers.create_parameter_group_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.CreateParameterGroup" ~service
      ~output_deserializer:Json_deserializers.create_parameter_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_parameter_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_parameter_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSnapshot = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `InvalidClusterStateFault of invalid_cluster_state_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SnapshotAlreadyExistsFault of snapshot_already_exists_fault
    | `SnapshotQuotaExceededFault of snapshot_quota_exceeded_fault
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_snapshot_request) -> [])
      ~input_serializer:(fun (request : create_snapshot_request) ->
        Json_serializers.create_snapshot_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.CreateSnapshot" ~service
      ~output_deserializer:Json_deserializers.create_snapshot_response_of_yojson ~error_deserializer

  let request context (request : create_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateSubnetGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidSubnet of invalid_subnet
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SubnetGroupAlreadyExistsFault of subnet_group_already_exists_fault
    | `SubnetGroupQuotaExceededFault of subnet_group_quota_exceeded_fault
    | `SubnetNotAllowedFault of subnet_not_allowed_fault
    | `SubnetQuotaExceededFault of subnet_quota_exceeded_fault
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_subnet_group_request) -> [])
      ~input_serializer:(fun (request : create_subnet_group_request) ->
        Json_serializers.create_subnet_group_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.CreateSubnetGroup" ~service
      ~output_deserializer:Json_deserializers.create_subnet_group_response_of_yojson
      ~error_deserializer

  let request context (request : create_subnet_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_subnet_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module CreateUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `DuplicateUserNameFault of duplicate_user_name_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded
    | `UserAlreadyExistsFault of user_already_exists_fault
    | `UserQuotaExceededFault of user_quota_exceeded_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : create_user_request) -> [])
      ~input_serializer:(fun (request : create_user_request) ->
        Json_serializers.create_user_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.CreateUser" ~service
      ~output_deserializer:Json_deserializers.create_user_response_of_yojson ~error_deserializer

  let request context (request : create_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ACLNotFoundFault of acl_not_found_fault
    | `InvalidACLStateFault of invalid_acl_state_fault
    | `InvalidParameterValueException of invalid_parameter_value_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_acl_request) -> [])
      ~input_serializer:(fun (request : delete_acl_request) ->
        Json_serializers.delete_acl_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DeleteACL" ~service
      ~output_deserializer:Json_deserializers.delete_acl_response_of_yojson ~error_deserializer

  let request context (request : delete_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `InvalidClusterStateFault of invalid_cluster_state_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SnapshotAlreadyExistsFault of snapshot_already_exists_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_cluster_request) -> [])
      ~input_serializer:(fun (request : delete_cluster_request) ->
        Json_serializers.delete_cluster_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DeleteCluster" ~service
      ~output_deserializer:Json_deserializers.delete_cluster_response_of_yojson ~error_deserializer

  let request context (request : delete_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteMultiRegionCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidMultiRegionClusterStateFault of invalid_multi_region_cluster_state_fault
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MultiRegionClusterNotFoundFault of multi_region_cluster_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_multi_region_cluster_request) -> [])
      ~input_serializer:(fun (request : delete_multi_region_cluster_request) ->
        Json_serializers.delete_multi_region_cluster_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DeleteMultiRegionCluster" ~service
      ~output_deserializer:Json_deserializers.delete_multi_region_cluster_response_of_yojson
      ~error_deserializer

  let request context (request : delete_multi_region_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_multi_region_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteParameterGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterGroupStateFault of invalid_parameter_group_state_fault
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_parameter_group_request) -> [])
      ~input_serializer:(fun (request : delete_parameter_group_request) ->
        Json_serializers.delete_parameter_group_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DeleteParameterGroup" ~service
      ~output_deserializer:Json_deserializers.delete_parameter_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_parameter_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_parameter_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSnapshot = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidSnapshotStateFault of invalid_snapshot_state_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SnapshotNotFoundFault of snapshot_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_snapshot_request) -> [])
      ~input_serializer:(fun (request : delete_snapshot_request) ->
        Json_serializers.delete_snapshot_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DeleteSnapshot" ~service
      ~output_deserializer:Json_deserializers.delete_snapshot_response_of_yojson ~error_deserializer

  let request context (request : delete_snapshot_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_snapshot_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteSubnetGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SubnetGroupInUseFault of subnet_group_in_use_fault
    | `SubnetGroupNotFoundFault of subnet_group_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_subnet_group_request) -> [])
      ~input_serializer:(fun (request : delete_subnet_group_request) ->
        Json_serializers.delete_subnet_group_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DeleteSubnetGroup" ~service
      ~output_deserializer:Json_deserializers.delete_subnet_group_response_of_yojson
      ~error_deserializer

  let request context (request : delete_subnet_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_subnet_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidUserStateFault of invalid_user_state_fault
    | `UserNotFoundFault of user_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : delete_user_request) -> [])
      ~input_serializer:(fun (request : delete_user_request) ->
        Json_serializers.delete_user_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DeleteUser" ~service
      ~output_deserializer:Json_deserializers.delete_user_response_of_yojson ~error_deserializer

  let request context (request : delete_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_user_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeACLs = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ACLNotFoundFault of acl_not_found_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_ac_ls_request) -> [])
      ~input_serializer:(fun (request : describe_ac_ls_request) ->
        Json_serializers.describe_ac_ls_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeACLs" ~service
      ~output_deserializer:Json_deserializers.describe_ac_ls_response_of_yojson ~error_deserializer

  let request context (request : describe_ac_ls_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_ac_ls_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_ac_ls_request) (output : describe_ac_ls_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_ac_ls_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_ac_ls_response) =
    match output.ac_ls with Some items -> items | None -> []
end

module DescribeClusters = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_clusters_request) -> [])
      ~input_serializer:(fun (request : describe_clusters_request) ->
        Json_serializers.describe_clusters_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeClusters" ~service
      ~output_deserializer:Json_deserializers.describe_clusters_response_of_yojson
      ~error_deserializer

  let request context (request : describe_clusters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_clusters_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_clusters_request) (output : describe_clusters_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_clusters_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_clusters_response) =
    match output.clusters with Some items -> items | None -> []
end

module DescribeEngineVersions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_engine_versions_request) -> [])
      ~input_serializer:(fun (request : describe_engine_versions_request) ->
        Json_serializers.describe_engine_versions_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeEngineVersions" ~service
      ~output_deserializer:Json_deserializers.describe_engine_versions_response_of_yojson
      ~error_deserializer

  let request context (request : describe_engine_versions_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_engine_versions_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_engine_versions_request)
          (output : describe_engine_versions_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_engine_versions_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_engine_versions_response) =
    match output.engine_versions with Some items -> items | None -> []
end

module DescribeEvents = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_events_request) -> [])
      ~input_serializer:(fun (request : describe_events_request) ->
        Json_serializers.describe_events_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeEvents" ~service
      ~output_deserializer:Json_deserializers.describe_events_response_of_yojson ~error_deserializer

  let request context (request : describe_events_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_events_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_events_request) (output : describe_events_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_events_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_events_response) =
    match output.events with Some items -> items | None -> []
end

module DescribeMultiRegionClusters = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MultiRegionClusterNotFoundFault of multi_region_cluster_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_multi_region_clusters_request) -> [])
      ~input_serializer:(fun (request : describe_multi_region_clusters_request) ->
        Json_serializers.describe_multi_region_clusters_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeMultiRegionClusters" ~service
      ~output_deserializer:Json_deserializers.describe_multi_region_clusters_response_of_yojson
      ~error_deserializer

  let request context (request : describe_multi_region_clusters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_multi_region_clusters_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_multi_region_clusters_request)
          (output : describe_multi_region_clusters_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_multi_region_clusters_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_multi_region_clusters_response) =
    match output.multi_region_clusters with Some items -> items | None -> []
end

module DescribeMultiRegionParameterGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MultiRegionParameterGroupNotFoundFault of multi_region_parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_multi_region_parameter_groups_request) -> [])
      ~input_serializer:(fun (request : describe_multi_region_parameter_groups_request) ->
        Json_serializers.describe_multi_region_parameter_groups_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeMultiRegionParameterGroups" ~service
      ~output_deserializer:
        Json_deserializers.describe_multi_region_parameter_groups_response_of_yojson
      ~error_deserializer

  let request context (request : describe_multi_region_parameter_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_multi_region_parameter_groups_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeMultiRegionParameters = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MultiRegionParameterGroupNotFoundFault of multi_region_parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_multi_region_parameters_request) -> [])
      ~input_serializer:(fun (request : describe_multi_region_parameters_request) ->
        Json_serializers.describe_multi_region_parameters_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeMultiRegionParameters" ~service
      ~output_deserializer:Json_deserializers.describe_multi_region_parameters_response_of_yojson
      ~error_deserializer

  let request context (request : describe_multi_region_parameters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_multi_region_parameters_request) =
    Smaws_Lib.Direct.call context operation request
end

module DescribeParameterGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_parameter_groups_request) -> [])
      ~input_serializer:(fun (request : describe_parameter_groups_request) ->
        Json_serializers.describe_parameter_groups_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeParameterGroups" ~service
      ~output_deserializer:Json_deserializers.describe_parameter_groups_response_of_yojson
      ~error_deserializer

  let request context (request : describe_parameter_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_parameter_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_parameter_groups_request)
          (output : describe_parameter_groups_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_parameter_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_parameter_groups_response) =
    match output.parameter_groups with Some items -> items | None -> []
end

module DescribeParameters = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_parameters_request) -> [])
      ~input_serializer:(fun (request : describe_parameters_request) ->
        Json_serializers.describe_parameters_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeParameters" ~service
      ~output_deserializer:Json_deserializers.describe_parameters_response_of_yojson
      ~error_deserializer

  let request context (request : describe_parameters_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_parameters_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_parameters_request) (output : describe_parameters_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_parameters_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_parameters_response) =
    match output.parameters with Some items -> items | None -> []
end

module DescribeReservedNodes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ReservedNodeNotFoundFault of reserved_node_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_reserved_nodes_request) -> [])
      ~input_serializer:(fun (request : describe_reserved_nodes_request) ->
        Json_serializers.describe_reserved_nodes_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeReservedNodes" ~service
      ~output_deserializer:Json_deserializers.describe_reserved_nodes_response_of_yojson
      ~error_deserializer

  let request context (request : describe_reserved_nodes_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_nodes_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_reserved_nodes_request)
          (output : describe_reserved_nodes_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_reserved_nodes_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_reserved_nodes_response) =
    match output.reserved_nodes with Some items -> items | None -> []
end

module DescribeReservedNodesOfferings = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ReservedNodesOfferingNotFoundFault of reserved_nodes_offering_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_reserved_nodes_offerings_request) -> [])
      ~input_serializer:(fun (request : describe_reserved_nodes_offerings_request) ->
        Json_serializers.describe_reserved_nodes_offerings_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeReservedNodesOfferings" ~service
      ~output_deserializer:Json_deserializers.describe_reserved_nodes_offerings_response_of_yojson
      ~error_deserializer

  let request context (request : describe_reserved_nodes_offerings_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_reserved_nodes_offerings_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_reserved_nodes_offerings_request)
          (output : describe_reserved_nodes_offerings_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_reserved_nodes_offerings_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_reserved_nodes_offerings_response) =
    match output.reserved_nodes_offerings with Some items -> items | None -> []
end

module DescribeServiceUpdates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_service_updates_request) -> [])
      ~input_serializer:(fun (request : describe_service_updates_request) ->
        Json_serializers.describe_service_updates_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeServiceUpdates" ~service
      ~output_deserializer:Json_deserializers.describe_service_updates_response_of_yojson
      ~error_deserializer

  let request context (request : describe_service_updates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_service_updates_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_service_updates_request)
          (output : describe_service_updates_response)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_service_updates_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_service_updates_response) =
    match output.service_updates with Some items -> items | None -> []
end

module DescribeSnapshots = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SnapshotNotFoundFault of snapshot_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_snapshots_request) -> [])
      ~input_serializer:(fun (request : describe_snapshots_request) ->
        Json_serializers.describe_snapshots_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeSnapshots" ~service
      ~output_deserializer:Json_deserializers.describe_snapshots_response_of_yojson
      ~error_deserializer

  let request context (request : describe_snapshots_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_snapshots_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_snapshots_request) (output : describe_snapshots_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_snapshots_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_snapshots_response) =
    match output.snapshots with Some items -> items | None -> []
end

module DescribeSubnetGroups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SubnetGroupNotFoundFault of subnet_group_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_subnet_groups_request) -> [])
      ~input_serializer:(fun (request : describe_subnet_groups_request) ->
        Json_serializers.describe_subnet_groups_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeSubnetGroups" ~service
      ~output_deserializer:Json_deserializers.describe_subnet_groups_response_of_yojson
      ~error_deserializer

  let request context (request : describe_subnet_groups_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_subnet_groups_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_subnet_groups_request) (output : describe_subnet_groups_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_subnet_groups_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_subnet_groups_response) =
    match output.subnet_groups with Some items -> items | None -> []
end

module DescribeUsers = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `UserNotFoundFault of user_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : describe_users_request) -> [])
      ~input_serializer:(fun (request : describe_users_request) ->
        Json_serializers.describe_users_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.DescribeUsers" ~service
      ~output_deserializer:Json_deserializers.describe_users_response_of_yojson ~error_deserializer

  let request context (request : describe_users_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : describe_users_request) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : describe_users_request) (output : describe_users_response) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : describe_users_request) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : describe_users_response) =
    match output.users with Some items -> items | None -> []
end

module FailoverShard = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `APICallRateForCustomerExceededFault of api_call_rate_for_customer_exceeded_fault
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `InvalidClusterStateFault of invalid_cluster_state_fault
    | `InvalidKMSKeyFault of invalid_kms_key_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ShardNotFoundFault of shard_not_found_fault
    | `TestFailoverNotAvailableFault of test_failover_not_available_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : failover_shard_request) -> [])
      ~input_serializer:(fun (request : failover_shard_request) ->
        Json_serializers.failover_shard_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.FailoverShard" ~service
      ~output_deserializer:Json_deserializers.failover_shard_response_of_yojson ~error_deserializer

  let request context (request : failover_shard_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : failover_shard_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAllowedMultiRegionClusterUpdates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MultiRegionClusterNotFoundFault of multi_region_cluster_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_allowed_multi_region_cluster_updates_request) -> [])
      ~input_serializer:(fun (request : list_allowed_multi_region_cluster_updates_request) ->
        Json_serializers.list_allowed_multi_region_cluster_updates_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.ListAllowedMultiRegionClusterUpdates" ~service
      ~output_deserializer:
        Json_deserializers.list_allowed_multi_region_cluster_updates_response_of_yojson
      ~error_deserializer

  let request context (request : list_allowed_multi_region_cluster_updates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_allowed_multi_region_cluster_updates_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListAllowedNodeTypeUpdates = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_allowed_node_type_updates_request) -> [])
      ~input_serializer:(fun (request : list_allowed_node_type_updates_request) ->
        Json_serializers.list_allowed_node_type_updates_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.ListAllowedNodeTypeUpdates" ~service
      ~output_deserializer:Json_deserializers.list_allowed_node_type_updates_response_of_yojson
      ~error_deserializer

  let request context (request : list_allowed_node_type_updates_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_allowed_node_type_updates_request) =
    Smaws_Lib.Direct.call context operation request
end

module ListTags = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ACLNotFoundFault of acl_not_found_fault
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `InvalidARNFault of invalid_arn_fault
    | `InvalidClusterStateFault of invalid_cluster_state_fault
    | `MultiRegionClusterNotFoundFault of multi_region_cluster_not_found_fault
    | `MultiRegionParameterGroupNotFoundFault of multi_region_parameter_group_not_found_fault
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SnapshotNotFoundFault of snapshot_not_found_fault
    | `SubnetGroupNotFoundFault of subnet_group_not_found_fault
    | `UserNotFoundFault of user_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_request) -> [])
      ~input_serializer:(fun (request : list_tags_request) ->
        Json_serializers.list_tags_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.ListTags" ~service
      ~output_deserializer:Json_deserializers.list_tags_response_of_yojson ~error_deserializer

  let request context (request : list_tags_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_request) =
    Smaws_Lib.Direct.call context operation request
end

module PurchaseReservedNodesOffering = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ReservedNodeAlreadyExistsFault of reserved_node_already_exists_fault
    | `ReservedNodeQuotaExceededFault of reserved_node_quota_exceeded_fault
    | `ReservedNodesOfferingNotFoundFault of reserved_nodes_offering_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : purchase_reserved_nodes_offering_request) -> [])
      ~input_serializer:(fun (request : purchase_reserved_nodes_offering_request) ->
        Json_serializers.purchase_reserved_nodes_offering_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.PurchaseReservedNodesOffering" ~service
      ~output_deserializer:Json_deserializers.purchase_reserved_nodes_offering_response_of_yojson
      ~error_deserializer

  let request context (request : purchase_reserved_nodes_offering_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : purchase_reserved_nodes_offering_request) =
    Smaws_Lib.Direct.call context operation request
end

module ResetParameterGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterGroupStateFault of invalid_parameter_group_state_fault
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : reset_parameter_group_request) -> [])
      ~input_serializer:(fun (request : reset_parameter_group_request) ->
        Json_serializers.reset_parameter_group_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.ResetParameterGroup" ~service
      ~output_deserializer:Json_deserializers.reset_parameter_group_response_of_yojson
      ~error_deserializer

  let request context (request : reset_parameter_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reset_parameter_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ACLNotFoundFault of acl_not_found_fault
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `InvalidARNFault of invalid_arn_fault
    | `InvalidClusterStateFault of invalid_cluster_state_fault
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MultiRegionClusterNotFoundFault of multi_region_cluster_not_found_fault
    | `MultiRegionParameterGroupNotFoundFault of multi_region_parameter_group_not_found_fault
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SnapshotNotFoundFault of snapshot_not_found_fault
    | `SubnetGroupNotFoundFault of subnet_group_not_found_fault
    | `TagQuotaPerResourceExceeded of tag_quota_per_resource_exceeded
    | `UserNotFoundFault of user_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : tag_resource_request) -> [])
      ~input_serializer:(fun (request : tag_resource_request) ->
        Json_serializers.tag_resource_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ACLNotFoundFault of acl_not_found_fault
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `InvalidARNFault of invalid_arn_fault
    | `InvalidClusterStateFault of invalid_cluster_state_fault
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MultiRegionClusterNotFoundFault of multi_region_cluster_not_found_fault
    | `MultiRegionParameterGroupNotFoundFault of multi_region_parameter_group_not_found_fault
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SnapshotNotFoundFault of snapshot_not_found_fault
    | `SubnetGroupNotFoundFault of subnet_group_not_found_fault
    | `TagNotFoundFault of tag_not_found_fault
    | `UserNotFoundFault of user_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : untag_resource_request) -> [])
      ~input_serializer:(fun (request : untag_resource_request) ->
        Json_serializers.untag_resource_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateACL = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ACLNotFoundFault of acl_not_found_fault
    | `DefaultUserRequired of default_user_required
    | `DuplicateUserNameFault of duplicate_user_name_fault
    | `InvalidACLStateFault of invalid_acl_state_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `UserNotFoundFault of user_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_acl_request) -> [])
      ~input_serializer:(fun (request : update_acl_request) ->
        Json_serializers.update_acl_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.UpdateACL" ~service
      ~output_deserializer:Json_deserializers.update_acl_response_of_yojson ~error_deserializer

  let request context (request : update_acl_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_acl_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ACLNotFoundFault of acl_not_found_fault
    | `ClusterNotFoundFault of cluster_not_found_fault
    | `ClusterQuotaForCustomerExceededFault of cluster_quota_for_customer_exceeded_fault
    | `InvalidACLStateFault of invalid_acl_state_fault
    | `InvalidClusterStateFault of invalid_cluster_state_fault
    | `InvalidKMSKeyFault of invalid_kms_key_fault
    | `InvalidNodeStateFault of invalid_node_state_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidVPCNetworkStateFault of invalid_vpc_network_state_fault
    | `NodeQuotaForClusterExceededFault of node_quota_for_cluster_exceeded_fault
    | `NodeQuotaForCustomerExceededFault of node_quota_for_customer_exceeded_fault
    | `NoOperationFault of no_operation_fault
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `ShardsPerClusterQuotaExceededFault of shards_per_cluster_quota_exceeded_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_cluster_request) -> [])
      ~input_serializer:(fun (request : update_cluster_request) ->
        Json_serializers.update_cluster_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.UpdateCluster" ~service
      ~output_deserializer:Json_deserializers.update_cluster_response_of_yojson ~error_deserializer

  let request context (request : update_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateMultiRegionCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidMultiRegionClusterStateFault of invalid_multi_region_cluster_state_fault
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `MultiRegionClusterNotFoundFault of multi_region_cluster_not_found_fault
    | `MultiRegionParameterGroupNotFoundFault of multi_region_parameter_group_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_multi_region_cluster_request) -> [])
      ~input_serializer:(fun (request : update_multi_region_cluster_request) ->
        Json_serializers.update_multi_region_cluster_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.UpdateMultiRegionCluster" ~service
      ~output_deserializer:Json_deserializers.update_multi_region_cluster_response_of_yojson
      ~error_deserializer

  let request context (request : update_multi_region_cluster_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_multi_region_cluster_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateParameterGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterGroupStateFault of invalid_parameter_group_state_fault
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `ParameterGroupNotFoundFault of parameter_group_not_found_fault
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_parameter_group_request) -> [])
      ~input_serializer:(fun (request : update_parameter_group_request) ->
        Json_serializers.update_parameter_group_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.UpdateParameterGroup" ~service
      ~output_deserializer:Json_deserializers.update_parameter_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_parameter_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_parameter_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateSubnetGroup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidSubnet of invalid_subnet
    | `ServiceLinkedRoleNotFoundFault of service_linked_role_not_found_fault
    | `SubnetGroupNotFoundFault of subnet_group_not_found_fault
    | `SubnetInUse of subnet_in_use
    | `SubnetNotAllowedFault of subnet_not_allowed_fault
    | `SubnetQuotaExceededFault of subnet_quota_exceeded_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_subnet_group_request) -> [])
      ~input_serializer:(fun (request : update_subnet_group_request) ->
        Json_serializers.update_subnet_group_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.UpdateSubnetGroup" ~service
      ~output_deserializer:Json_deserializers.update_subnet_group_response_of_yojson
      ~error_deserializer

  let request context (request : update_subnet_group_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_subnet_group_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateUser = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `InvalidParameterCombinationException of invalid_parameter_combination_exception
    | `InvalidParameterValueException of invalid_parameter_value_exception
    | `InvalidUserStateFault of invalid_user_state_fault
    | `UserNotFoundFault of user_not_found_fault ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : update_user_request) -> [])
      ~input_serializer:(fun (request : update_user_request) ->
        Json_serializers.update_user_request_to_yojson request)
      ~shape_name:"AmazonMemoryDB.UpdateUser" ~service
      ~output_deserializer:Json_deserializers.update_user_response_of_yojson ~error_deserializer

  let request context (request : update_user_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_user_request) =
    Smaws_Lib.Direct.call context operation request
end
