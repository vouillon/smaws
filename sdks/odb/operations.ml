open Types
open Service_metadata

module Errors = struct
  type t =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string = function
    | `AccessDeniedException _ -> "com.amazonaws.odb#AccessDeniedException"
    | `ConflictException _ -> "com.amazonaws.odb#ConflictException"
    | `InternalServerException _ -> "com.amazonaws.odb#InternalServerException"
    | `ResourceNotFoundException _ -> "com.amazonaws.odb#ResourceNotFoundException"
    | `ServiceQuotaExceededException _ -> "com.amazonaws.odb#ServiceQuotaExceededException"
    | `ThrottlingException _ -> "com.amazonaws.odb#ThrottlingException"
    | `ValidationException _ -> "com.amazonaws.odb#ValidationException"
    | #Smaws_Lib.Protocols.AwsJson.error as e -> Smaws_Lib.Protocols.AwsJson.error_to_string e

  let error_deserializer tree path =
    let handler handler tree path = function
      | _, "AccessDeniedException" ->
          `AccessDeniedException (Json_deserializers.access_denied_exception_of_yojson tree path)
      | _, "ConflictException" ->
          `ConflictException (Json_deserializers.conflict_exception_of_yojson tree path)
      | _, "InternalServerException" ->
          `InternalServerException
            (Json_deserializers.internal_server_exception_of_yojson tree path)
      | _, "ResourceNotFoundException" ->
          `ResourceNotFoundException
            (Json_deserializers.resource_not_found_exception_of_yojson tree path)
      | _, "ServiceQuotaExceededException" ->
          `ServiceQuotaExceededException
            (Json_deserializers.service_quota_exceeded_exception_of_yojson tree path)
      | _, "ThrottlingException" ->
          `ThrottlingException (Json_deserializers.throttling_exception_of_yojson tree path)
      | _, "ValidationException" ->
          `ValidationException (Json_deserializers.validation_exception_of_yojson tree path)
      | _type -> handler tree path _type
    in
    Smaws_Lib.Protocols.AwsJson.(
      error_deserializer (handler Smaws_Lib.Protocols.AwsJson.Errors.default_handler) tree path)
end

module CreateAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : create_autonomous_database_input) ->
           Json_serializers.create_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.CreateAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.create_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : create_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAutonomousDatabaseBackup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_autonomous_database_backup_input) -> [])
         ~input_serializer:(fun (request : create_autonomous_database_backup_input) ->
           Json_serializers.create_autonomous_database_backup_input_to_yojson request)
         ~shape_name:"Odb.CreateAutonomousDatabaseBackup" ~service
         ~output_deserializer:Json_deserializers.create_autonomous_database_backup_output_of_yojson
         ~error_deserializer)

  let request context (request : create_autonomous_database_backup_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_autonomous_database_backup_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateAutonomousDatabaseWallet = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_autonomous_database_wallet_input) -> [])
         ~input_serializer:(fun (request : create_autonomous_database_wallet_input) ->
           Json_serializers.create_autonomous_database_wallet_input_to_yojson request)
         ~shape_name:"Odb.CreateAutonomousDatabaseWallet" ~service
         ~output_deserializer:Json_deserializers.create_autonomous_database_wallet_output_of_yojson
         ~error_deserializer)

  let request context (request : create_autonomous_database_wallet_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_autonomous_database_wallet_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCloudAutonomousVmCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_cloud_autonomous_vm_cluster_input) -> [])
         ~input_serializer:(fun (request : create_cloud_autonomous_vm_cluster_input) ->
           Json_serializers.create_cloud_autonomous_vm_cluster_input_to_yojson request)
         ~shape_name:"Odb.CreateCloudAutonomousVmCluster" ~service
         ~output_deserializer:Json_deserializers.create_cloud_autonomous_vm_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : create_cloud_autonomous_vm_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cloud_autonomous_vm_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCloudExadataInfrastructure = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_cloud_exadata_infrastructure_input) -> [])
         ~input_serializer:(fun (request : create_cloud_exadata_infrastructure_input) ->
           Json_serializers.create_cloud_exadata_infrastructure_input_to_yojson request)
         ~shape_name:"Odb.CreateCloudExadataInfrastructure" ~service
         ~output_deserializer:
           Json_deserializers.create_cloud_exadata_infrastructure_output_of_yojson
         ~error_deserializer)

  let request context (request : create_cloud_exadata_infrastructure_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cloud_exadata_infrastructure_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateCloudVmCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)
  let error_deserializer tree path = Errors.error_deserializer tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_cloud_vm_cluster_input) -> [])
         ~input_serializer:(fun (request : create_cloud_vm_cluster_input) ->
           Json_serializers.create_cloud_vm_cluster_input_to_yojson request)
         ~shape_name:"Odb.CreateCloudVmCluster" ~service
         ~output_deserializer:Json_deserializers.create_cloud_vm_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : create_cloud_vm_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_cloud_vm_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOdbNetwork = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_odb_network_input) -> [])
         ~input_serializer:(fun (request : create_odb_network_input) ->
           Json_serializers.create_odb_network_input_to_yojson request)
         ~shape_name:"Odb.CreateOdbNetwork" ~service
         ~output_deserializer:Json_deserializers.create_odb_network_output_of_yojson
         ~error_deserializer)

  let request context (request : create_odb_network_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_odb_network_input) =
    Smaws_Lib.Direct.call context operation request
end

module CreateOdbPeeringConnection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : create_odb_peering_connection_input) -> [])
         ~input_serializer:(fun (request : create_odb_peering_connection_input) ->
           Json_serializers.create_odb_peering_connection_input_to_yojson request)
         ~shape_name:"Odb.CreateOdbPeeringConnection" ~service
         ~output_deserializer:Json_deserializers.create_odb_peering_connection_output_of_yojson
         ~error_deserializer)

  let request context (request : create_odb_peering_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : create_odb_peering_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : delete_autonomous_database_input) ->
           Json_serializers.delete_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.DeleteAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.delete_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteAutonomousDatabaseBackup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_autonomous_database_backup_input) -> [])
         ~input_serializer:(fun (request : delete_autonomous_database_backup_input) ->
           Json_serializers.delete_autonomous_database_backup_input_to_yojson request)
         ~shape_name:"Odb.DeleteAutonomousDatabaseBackup" ~service
         ~output_deserializer:Json_deserializers.delete_autonomous_database_backup_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_autonomous_database_backup_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_autonomous_database_backup_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCloudAutonomousVmCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_cloud_autonomous_vm_cluster_input) -> [])
         ~input_serializer:(fun (request : delete_cloud_autonomous_vm_cluster_input) ->
           Json_serializers.delete_cloud_autonomous_vm_cluster_input_to_yojson request)
         ~shape_name:"Odb.DeleteCloudAutonomousVmCluster" ~service
         ~output_deserializer:Json_deserializers.delete_cloud_autonomous_vm_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_cloud_autonomous_vm_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cloud_autonomous_vm_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCloudExadataInfrastructure = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_cloud_exadata_infrastructure_input) -> [])
         ~input_serializer:(fun (request : delete_cloud_exadata_infrastructure_input) ->
           Json_serializers.delete_cloud_exadata_infrastructure_input_to_yojson request)
         ~shape_name:"Odb.DeleteCloudExadataInfrastructure" ~service
         ~output_deserializer:
           Json_deserializers.delete_cloud_exadata_infrastructure_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_cloud_exadata_infrastructure_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cloud_exadata_infrastructure_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteCloudVmCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_cloud_vm_cluster_input) -> [])
         ~input_serializer:(fun (request : delete_cloud_vm_cluster_input) ->
           Json_serializers.delete_cloud_vm_cluster_input_to_yojson request)
         ~shape_name:"Odb.DeleteCloudVmCluster" ~service
         ~output_deserializer:Json_deserializers.delete_cloud_vm_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_cloud_vm_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_cloud_vm_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOdbNetwork = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_odb_network_input) -> [])
         ~input_serializer:(fun (request : delete_odb_network_input) ->
           Json_serializers.delete_odb_network_input_to_yojson request)
         ~shape_name:"Odb.DeleteOdbNetwork" ~service
         ~output_deserializer:Json_deserializers.delete_odb_network_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_odb_network_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_odb_network_input) =
    Smaws_Lib.Direct.call context operation request
end

module DeleteOdbPeeringConnection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : delete_odb_peering_connection_input) -> [])
         ~input_serializer:(fun (request : delete_odb_peering_connection_input) ->
           Json_serializers.delete_odb_peering_connection_input_to_yojson request)
         ~shape_name:"Odb.DeleteOdbPeeringConnection" ~service
         ~output_deserializer:Json_deserializers.delete_odb_peering_connection_output_of_yojson
         ~error_deserializer)

  let request context (request : delete_odb_peering_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : delete_odb_peering_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module FailoverAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : failover_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : failover_autonomous_database_input) ->
           Json_serializers.failover_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.FailoverAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.failover_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : failover_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : failover_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : get_autonomous_database_input) ->
           Json_serializers.get_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.GetAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.get_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : get_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAutonomousDatabaseBackup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_autonomous_database_backup_input) -> [])
         ~input_serializer:(fun (request : get_autonomous_database_backup_input) ->
           Json_serializers.get_autonomous_database_backup_input_to_yojson request)
         ~shape_name:"Odb.GetAutonomousDatabaseBackup" ~service
         ~output_deserializer:Json_deserializers.get_autonomous_database_backup_output_of_yojson
         ~error_deserializer)

  let request context (request : get_autonomous_database_backup_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_autonomous_database_backup_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetAutonomousDatabaseWalletDetails = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_autonomous_database_wallet_details_input) -> [])
         ~input_serializer:(fun (request : get_autonomous_database_wallet_details_input) ->
           Json_serializers.get_autonomous_database_wallet_details_input_to_yojson request)
         ~shape_name:"Odb.GetAutonomousDatabaseWalletDetails" ~service
         ~output_deserializer:
           Json_deserializers.get_autonomous_database_wallet_details_output_of_yojson
         ~error_deserializer)

  let request context (request : get_autonomous_database_wallet_details_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_autonomous_database_wallet_details_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetCloudAutonomousVmCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_cloud_autonomous_vm_cluster_input) -> [])
         ~input_serializer:(fun (request : get_cloud_autonomous_vm_cluster_input) ->
           Json_serializers.get_cloud_autonomous_vm_cluster_input_to_yojson request)
         ~shape_name:"Odb.GetCloudAutonomousVmCluster" ~service
         ~output_deserializer:Json_deserializers.get_cloud_autonomous_vm_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : get_cloud_autonomous_vm_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cloud_autonomous_vm_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetCloudExadataInfrastructure = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_cloud_exadata_infrastructure_input) -> [])
         ~input_serializer:(fun (request : get_cloud_exadata_infrastructure_input) ->
           Json_serializers.get_cloud_exadata_infrastructure_input_to_yojson request)
         ~shape_name:"Odb.GetCloudExadataInfrastructure" ~service
         ~output_deserializer:Json_deserializers.get_cloud_exadata_infrastructure_output_of_yojson
         ~error_deserializer)

  let request context (request : get_cloud_exadata_infrastructure_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cloud_exadata_infrastructure_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetCloudExadataInfrastructureUnallocatedResources = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_cloud_exadata_infrastructure_unallocated_resources_input) ->
           [])
         ~input_serializer:(fun
             (request : get_cloud_exadata_infrastructure_unallocated_resources_input) ->
           Json_serializers.get_cloud_exadata_infrastructure_unallocated_resources_input_to_yojson
             request)
         ~shape_name:"Odb.GetCloudExadataInfrastructureUnallocatedResources" ~service
         ~output_deserializer:
           Json_deserializers
           .get_cloud_exadata_infrastructure_unallocated_resources_output_of_yojson
         ~error_deserializer)

  let request context (request : get_cloud_exadata_infrastructure_unallocated_resources_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context
      (request : get_cloud_exadata_infrastructure_unallocated_resources_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetCloudVmCluster = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_cloud_vm_cluster_input) -> [])
         ~input_serializer:(fun (request : get_cloud_vm_cluster_input) ->
           Json_serializers.get_cloud_vm_cluster_input_to_yojson request)
         ~shape_name:"Odb.GetCloudVmCluster" ~service
         ~output_deserializer:Json_deserializers.get_cloud_vm_cluster_output_of_yojson
         ~error_deserializer)

  let request context (request : get_cloud_vm_cluster_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_cloud_vm_cluster_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDbNode = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_db_node_input) -> [])
         ~input_serializer:(fun (request : get_db_node_input) ->
           Json_serializers.get_db_node_input_to_yojson request)
         ~shape_name:"Odb.GetDbNode" ~service
         ~output_deserializer:Json_deserializers.get_db_node_output_of_yojson ~error_deserializer)

  let request context (request : get_db_node_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_db_node_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetDbServer = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_db_server_input) -> [])
         ~input_serializer:(fun (request : get_db_server_input) ->
           Json_serializers.get_db_server_input_to_yojson request)
         ~shape_name:"Odb.GetDbServer" ~service
         ~output_deserializer:Json_deserializers.get_db_server_output_of_yojson ~error_deserializer)

  let request context (request : get_db_server_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_db_server_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetOdbNetwork = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_odb_network_input) -> [])
         ~input_serializer:(fun (request : get_odb_network_input) ->
           Json_serializers.get_odb_network_input_to_yojson request)
         ~shape_name:"Odb.GetOdbNetwork" ~service
         ~output_deserializer:Json_deserializers.get_odb_network_output_of_yojson
         ~error_deserializer)

  let request context (request : get_odb_network_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_odb_network_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetOdbPeeringConnection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_odb_peering_connection_input) -> [])
         ~input_serializer:(fun (request : get_odb_peering_connection_input) ->
           Json_serializers.get_odb_peering_connection_input_to_yojson request)
         ~shape_name:"Odb.GetOdbPeeringConnection" ~service
         ~output_deserializer:Json_deserializers.get_odb_peering_connection_output_of_yojson
         ~error_deserializer)

  let request context (request : get_odb_peering_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_odb_peering_connection_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListAutonomousDatabaseBackups = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_autonomous_database_backups_input) -> [])
         ~input_serializer:(fun (request : list_autonomous_database_backups_input) ->
           Json_serializers.list_autonomous_database_backups_input_to_yojson request)
         ~shape_name:"Odb.ListAutonomousDatabaseBackups" ~service
         ~output_deserializer:Json_deserializers.list_autonomous_database_backups_output_of_yojson
         ~error_deserializer)

  let request context (request : list_autonomous_database_backups_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_autonomous_database_backups_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_autonomous_database_backups_input)
          (output : list_autonomous_database_backups_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_autonomous_database_backups_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_autonomous_database_backups_output) =
    match Some output.autonomous_database_backups with Some items -> items | None -> []
end

module ListAutonomousDatabaseClones = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_autonomous_database_clones_input) -> [])
         ~input_serializer:(fun (request : list_autonomous_database_clones_input) ->
           Json_serializers.list_autonomous_database_clones_input_to_yojson request)
         ~shape_name:"Odb.ListAutonomousDatabaseClones" ~service
         ~output_deserializer:Json_deserializers.list_autonomous_database_clones_output_of_yojson
         ~error_deserializer)

  let request context (request : list_autonomous_database_clones_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_autonomous_database_clones_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_autonomous_database_clones_input)
          (output : list_autonomous_database_clones_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_autonomous_database_clones_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_autonomous_database_clones_output) =
    match Some output.autonomous_database_clones with Some items -> items | None -> []
end

module ListAutonomousDatabasePeers = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_autonomous_database_peers_input) -> [])
         ~input_serializer:(fun (request : list_autonomous_database_peers_input) ->
           Json_serializers.list_autonomous_database_peers_input_to_yojson request)
         ~shape_name:"Odb.ListAutonomousDatabasePeers" ~service
         ~output_deserializer:Json_deserializers.list_autonomous_database_peers_output_of_yojson
         ~error_deserializer)

  let request context (request : list_autonomous_database_peers_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_autonomous_database_peers_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_autonomous_database_peers_input)
          (output : list_autonomous_database_peers_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_autonomous_database_peers_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_autonomous_database_peers_output) =
    match Some output.autonomous_database_peers with Some items -> items | None -> []
end

module ListAutonomousDatabases = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_autonomous_databases_input) -> [])
         ~input_serializer:(fun (request : list_autonomous_databases_input) ->
           Json_serializers.list_autonomous_databases_input_to_yojson request)
         ~shape_name:"Odb.ListAutonomousDatabases" ~service
         ~output_deserializer:Json_deserializers.list_autonomous_databases_output_of_yojson
         ~error_deserializer)

  let request context (request : list_autonomous_databases_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_autonomous_databases_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_autonomous_databases_input)
          (output : list_autonomous_databases_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_autonomous_databases_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_autonomous_databases_output) =
    match Some output.autonomous_databases with Some items -> items | None -> []
end

module ListAutonomousVirtualMachines = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_autonomous_virtual_machines_input) -> [])
         ~input_serializer:(fun (request : list_autonomous_virtual_machines_input) ->
           Json_serializers.list_autonomous_virtual_machines_input_to_yojson request)
         ~shape_name:"Odb.ListAutonomousVirtualMachines" ~service
         ~output_deserializer:Json_deserializers.list_autonomous_virtual_machines_output_of_yojson
         ~error_deserializer)

  let request context (request : list_autonomous_virtual_machines_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_autonomous_virtual_machines_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_autonomous_virtual_machines_input)
          (output : list_autonomous_virtual_machines_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_autonomous_virtual_machines_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_autonomous_virtual_machines_output) =
    match Some output.autonomous_virtual_machines with Some items -> items | None -> []
end

module ListCloudAutonomousVmClusters = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_cloud_autonomous_vm_clusters_input) -> [])
         ~input_serializer:(fun (request : list_cloud_autonomous_vm_clusters_input) ->
           Json_serializers.list_cloud_autonomous_vm_clusters_input_to_yojson request)
         ~shape_name:"Odb.ListCloudAutonomousVmClusters" ~service
         ~output_deserializer:Json_deserializers.list_cloud_autonomous_vm_clusters_output_of_yojson
         ~error_deserializer)

  let request context (request : list_cloud_autonomous_vm_clusters_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cloud_autonomous_vm_clusters_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cloud_autonomous_vm_clusters_input)
          (output : list_cloud_autonomous_vm_clusters_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cloud_autonomous_vm_clusters_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cloud_autonomous_vm_clusters_output) =
    match Some output.cloud_autonomous_vm_clusters with Some items -> items | None -> []
end

module ListCloudExadataInfrastructures = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_cloud_exadata_infrastructures_input) -> [])
         ~input_serializer:(fun (request : list_cloud_exadata_infrastructures_input) ->
           Json_serializers.list_cloud_exadata_infrastructures_input_to_yojson request)
         ~shape_name:"Odb.ListCloudExadataInfrastructures" ~service
         ~output_deserializer:Json_deserializers.list_cloud_exadata_infrastructures_output_of_yojson
         ~error_deserializer)

  let request context (request : list_cloud_exadata_infrastructures_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cloud_exadata_infrastructures_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cloud_exadata_infrastructures_input)
          (output : list_cloud_exadata_infrastructures_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cloud_exadata_infrastructures_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cloud_exadata_infrastructures_output) =
    match Some output.cloud_exadata_infrastructures with Some items -> items | None -> []
end

module ListCloudVmClusters = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_cloud_vm_clusters_input) -> [])
         ~input_serializer:(fun (request : list_cloud_vm_clusters_input) ->
           Json_serializers.list_cloud_vm_clusters_input_to_yojson request)
         ~shape_name:"Odb.ListCloudVmClusters" ~service
         ~output_deserializer:Json_deserializers.list_cloud_vm_clusters_output_of_yojson
         ~error_deserializer)

  let request context (request : list_cloud_vm_clusters_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_cloud_vm_clusters_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_cloud_vm_clusters_input) (output : list_cloud_vm_clusters_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_cloud_vm_clusters_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_cloud_vm_clusters_output) =
    match Some output.cloud_vm_clusters with Some items -> items | None -> []
end

module ListDbNodes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_db_nodes_input) -> [])
         ~input_serializer:(fun (request : list_db_nodes_input) ->
           Json_serializers.list_db_nodes_input_to_yojson request)
         ~shape_name:"Odb.ListDbNodes" ~service
         ~output_deserializer:Json_deserializers.list_db_nodes_output_of_yojson ~error_deserializer)

  let request context (request : list_db_nodes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_db_nodes_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_db_nodes_input) (output : list_db_nodes_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_db_nodes_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_db_nodes_output) =
    match Some output.db_nodes with Some items -> items | None -> []
end

module ListDbServers = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_db_servers_input) -> [])
         ~input_serializer:(fun (request : list_db_servers_input) ->
           Json_serializers.list_db_servers_input_to_yojson request)
         ~shape_name:"Odb.ListDbServers" ~service
         ~output_deserializer:Json_deserializers.list_db_servers_output_of_yojson
         ~error_deserializer)

  let request context (request : list_db_servers_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_db_servers_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_db_servers_input) (output : list_db_servers_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_db_servers_input) = Smaws_Lib.Direct.pages context paginator input

  let items (output : list_db_servers_output) =
    match Some output.db_servers with Some items -> items | None -> []
end

module ListOdbNetworks = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_odb_networks_input) -> [])
         ~input_serializer:(fun (request : list_odb_networks_input) ->
           Json_serializers.list_odb_networks_input_to_yojson request)
         ~shape_name:"Odb.ListOdbNetworks" ~service
         ~output_deserializer:Json_deserializers.list_odb_networks_output_of_yojson
         ~error_deserializer)

  let request context (request : list_odb_networks_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_odb_networks_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_odb_networks_input) (output : list_odb_networks_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_odb_networks_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_odb_networks_output) =
    match Some output.odb_networks with Some items -> items | None -> []
end

module ListOdbPeeringConnections = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_odb_peering_connections_input) -> [])
         ~input_serializer:(fun (request : list_odb_peering_connections_input) ->
           Json_serializers.list_odb_peering_connections_input_to_yojson request)
         ~shape_name:"Odb.ListOdbPeeringConnections" ~service
         ~output_deserializer:Json_deserializers.list_odb_peering_connections_output_of_yojson
         ~error_deserializer)

  let request context (request : list_odb_peering_connections_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_odb_peering_connections_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_odb_peering_connections_input)
          (output : list_odb_peering_connections_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_odb_peering_connections_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_odb_peering_connections_output) =
    match Some output.odb_peering_connections with Some items -> items | None -> []
end

module AcceptMarketplaceRegistration = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : accept_marketplace_registration_input) -> [])
         ~input_serializer:(fun (request : accept_marketplace_registration_input) ->
           Json_serializers.accept_marketplace_registration_input_to_yojson request)
         ~shape_name:"Odb.AcceptMarketplaceRegistration" ~service
         ~output_deserializer:Json_deserializers.accept_marketplace_registration_output_of_yojson
         ~error_deserializer)

  let request context (request : accept_marketplace_registration_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : accept_marketplace_registration_input) =
    Smaws_Lib.Direct.call context operation request
end

module AssociateIamRoleToResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : associate_iam_role_to_resource_input) -> [])
         ~input_serializer:(fun (request : associate_iam_role_to_resource_input) ->
           Json_serializers.associate_iam_role_to_resource_input_to_yojson request)
         ~shape_name:"Odb.AssociateIamRoleToResource" ~service
         ~output_deserializer:Json_deserializers.associate_iam_role_to_resource_output_of_yojson
         ~error_deserializer)

  let request context (request : associate_iam_role_to_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : associate_iam_role_to_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module DisassociateIamRoleFromResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : disassociate_iam_role_from_resource_input) -> [])
         ~input_serializer:(fun (request : disassociate_iam_role_from_resource_input) ->
           Json_serializers.disassociate_iam_role_from_resource_input_to_yojson request)
         ~shape_name:"Odb.DisassociateIamRoleFromResource" ~service
         ~output_deserializer:
           Json_deserializers.disassociate_iam_role_from_resource_output_of_yojson
         ~error_deserializer)

  let request context (request : disassociate_iam_role_from_resource_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : disassociate_iam_role_from_resource_input) =
    Smaws_Lib.Direct.call context operation request
end

module GetOciOnboardingStatus = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : get_oci_onboarding_status_input) -> [])
         ~input_serializer:(fun (request : get_oci_onboarding_status_input) ->
           Json_serializers.get_oci_onboarding_status_input_to_yojson request)
         ~shape_name:"Odb.GetOciOnboardingStatus" ~service
         ~output_deserializer:Json_deserializers.get_oci_onboarding_status_output_of_yojson
         ~error_deserializer)

  let request context (request : get_oci_onboarding_status_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : get_oci_onboarding_status_input) =
    Smaws_Lib.Direct.call context operation request
end

module InitializeService = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : initialize_service_input) -> [])
         ~input_serializer:(fun (request : initialize_service_input) ->
           Json_serializers.initialize_service_input_to_yojson request)
         ~shape_name:"Odb.InitializeService" ~service
         ~output_deserializer:Json_deserializers.initialize_service_output_of_yojson
         ~error_deserializer)

  let request context (request : initialize_service_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : initialize_service_input) =
    Smaws_Lib.Direct.call context operation request
end

module ListAutonomousDatabaseCharacterSets = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_autonomous_database_character_sets_input) -> [])
         ~input_serializer:(fun (request : list_autonomous_database_character_sets_input) ->
           Json_serializers.list_autonomous_database_character_sets_input_to_yojson request)
         ~shape_name:"Odb.ListAutonomousDatabaseCharacterSets" ~service
         ~output_deserializer:
           Json_deserializers.list_autonomous_database_character_sets_output_of_yojson
         ~error_deserializer)

  let request context (request : list_autonomous_database_character_sets_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_autonomous_database_character_sets_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_autonomous_database_character_sets_input)
          (output : list_autonomous_database_character_sets_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_autonomous_database_character_sets_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_autonomous_database_character_sets_output) =
    match Some output.autonomous_database_character_sets with Some items -> items | None -> []
end

module ListAutonomousDatabaseVersions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_autonomous_database_versions_input) -> [])
         ~input_serializer:(fun (request : list_autonomous_database_versions_input) ->
           Json_serializers.list_autonomous_database_versions_input_to_yojson request)
         ~shape_name:"Odb.ListAutonomousDatabaseVersions" ~service
         ~output_deserializer:Json_deserializers.list_autonomous_database_versions_output_of_yojson
         ~error_deserializer)

  let request context (request : list_autonomous_database_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_autonomous_database_versions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_autonomous_database_versions_input)
          (output : list_autonomous_database_versions_output)
        ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_autonomous_database_versions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_autonomous_database_versions_output) =
    match Some output.autonomous_database_versions with Some items -> items | None -> []
end

module ListDbSystemShapes = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_db_system_shapes_input) -> [])
         ~input_serializer:(fun (request : list_db_system_shapes_input) ->
           Json_serializers.list_db_system_shapes_input_to_yojson request)
         ~shape_name:"Odb.ListDbSystemShapes" ~service
         ~output_deserializer:Json_deserializers.list_db_system_shapes_output_of_yojson
         ~error_deserializer)

  let request context (request : list_db_system_shapes_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_db_system_shapes_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_db_system_shapes_input) (output : list_db_system_shapes_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_db_system_shapes_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_db_system_shapes_output) =
    match Some output.db_system_shapes with Some items -> items | None -> []
end

module ListGiVersions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_gi_versions_input) -> [])
         ~input_serializer:(fun (request : list_gi_versions_input) ->
           Json_serializers.list_gi_versions_input_to_yojson request)
         ~shape_name:"Odb.ListGiVersions" ~service
         ~output_deserializer:Json_deserializers.list_gi_versions_output_of_yojson
         ~error_deserializer)

  let request context (request : list_gi_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_gi_versions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_gi_versions_input) (output : list_gi_versions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_gi_versions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_gi_versions_output) =
    match Some output.gi_versions with Some items -> items | None -> []
end

module ListSystemVersions = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : list_system_versions_input) -> [])
         ~input_serializer:(fun (request : list_system_versions_input) ->
           Json_serializers.list_system_versions_input_to_yojson request)
         ~shape_name:"Odb.ListSystemVersions" ~service
         ~output_deserializer:Json_deserializers.list_system_versions_output_of_yojson
         ~error_deserializer)

  let request context (request : list_system_versions_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_system_versions_input) =
    Smaws_Lib.Direct.call context operation request

  let paginator =
    {
      Smaws_Lib.Paginator.operation;
      next =
        (fun (input : list_system_versions_input) (output : list_system_versions_output) ->
          match output.next_token with
          | None -> None
          | Some token when token = "" -> None
          | Some token when input.next_token = Some token -> None
          | Some token -> Some { input with next_token = Some token });
    }

  let pages context (input : list_system_versions_input) =
    Smaws_Lib.Direct.pages context paginator input

  let items (output : list_system_versions_output) =
    match Some output.system_versions with Some items -> items | None -> []
end

module ListTagsForResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Protocols.AwsJson.operation
      ~endpoint_params:(fun (_ : list_tags_for_resource_request) -> [])
      ~input_serializer:(fun (request : list_tags_for_resource_request) ->
        Json_serializers.list_tags_for_resource_request_to_yojson request)
      ~shape_name:"Odb.ListTagsForResource" ~service
      ~output_deserializer:Json_deserializers.list_tags_for_resource_response_of_yojson
      ~error_deserializer

  let request context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : list_tags_for_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module RebootAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : reboot_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : reboot_autonomous_database_input) ->
           Json_serializers.reboot_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.RebootAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.reboot_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : reboot_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module RebootDbNode = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : reboot_db_node_input) -> [])
         ~input_serializer:(fun (request : reboot_db_node_input) ->
           Json_serializers.reboot_db_node_input_to_yojson request)
         ~shape_name:"Odb.RebootDbNode" ~service
         ~output_deserializer:Json_deserializers.reboot_db_node_output_of_yojson ~error_deserializer)

  let request context (request : reboot_db_node_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : reboot_db_node_input) =
    Smaws_Lib.Direct.call context operation request
end

module RestoreAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : restore_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : restore_autonomous_database_input) ->
           Json_serializers.restore_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.RestoreAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.restore_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : restore_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : restore_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module ShrinkAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : shrink_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : shrink_autonomous_database_input) ->
           Json_serializers.shrink_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.ShrinkAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.shrink_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : shrink_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : shrink_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : start_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : start_autonomous_database_input) ->
           Json_serializers.start_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.StartAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.start_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : start_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module StartDbNode = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : start_db_node_input) -> [])
         ~input_serializer:(fun (request : start_db_node_input) ->
           Json_serializers.start_db_node_input_to_yojson request)
         ~shape_name:"Odb.StartDbNode" ~service
         ~output_deserializer:Json_deserializers.start_db_node_output_of_yojson ~error_deserializer)

  let request context (request : start_db_node_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : start_db_node_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : stop_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : stop_autonomous_database_input) ->
           Json_serializers.stop_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.StopAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.stop_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : stop_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module StopDbNode = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : stop_db_node_input) -> [])
         ~input_serializer:(fun (request : stop_db_node_input) ->
           Json_serializers.stop_db_node_input_to_yojson request)
         ~shape_name:"Odb.StopDbNode" ~service
         ~output_deserializer:Json_deserializers.stop_db_node_output_of_yojson ~error_deserializer)

  let request context (request : stop_db_node_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : stop_db_node_input) =
    Smaws_Lib.Direct.call context operation request
end

module SwitchoverAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : switchover_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : switchover_autonomous_database_input) ->
           Json_serializers.switchover_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.SwitchoverAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.switchover_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : switchover_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : switchover_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module TagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception
    | `ServiceQuotaExceededException of service_quota_exceeded_exception ]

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
      ~shape_name:"Odb.TagResource" ~service
      ~output_deserializer:Json_deserializers.tag_resource_response_of_yojson ~error_deserializer

  let request context (request : tag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : tag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UntagResource = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `ResourceNotFoundException of resource_not_found_exception ]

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
      ~shape_name:"Odb.UntagResource" ~service
      ~output_deserializer:Json_deserializers.untag_resource_response_of_yojson ~error_deserializer

  let request context (request : untag_resource_request) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : untag_resource_request) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAutonomousDatabase = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_autonomous_database_input) -> [])
         ~input_serializer:(fun (request : update_autonomous_database_input) ->
           Json_serializers.update_autonomous_database_input_to_yojson request)
         ~shape_name:"Odb.UpdateAutonomousDatabase" ~service
         ~output_deserializer:Json_deserializers.update_autonomous_database_output_of_yojson
         ~error_deserializer)

  let request context (request : update_autonomous_database_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_autonomous_database_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateAutonomousDatabaseBackup = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_autonomous_database_backup_input) -> [])
         ~input_serializer:(fun (request : update_autonomous_database_backup_input) ->
           Json_serializers.update_autonomous_database_backup_input_to_yojson request)
         ~shape_name:"Odb.UpdateAutonomousDatabaseBackup" ~service
         ~output_deserializer:Json_deserializers.update_autonomous_database_backup_output_of_yojson
         ~error_deserializer)

  let request context (request : update_autonomous_database_backup_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_autonomous_database_backup_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateCloudExadataInfrastructure = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_cloud_exadata_infrastructure_input) -> [])
         ~input_serializer:(fun (request : update_cloud_exadata_infrastructure_input) ->
           Json_serializers.update_cloud_exadata_infrastructure_input_to_yojson request)
         ~shape_name:"Odb.UpdateCloudExadataInfrastructure" ~service
         ~output_deserializer:
           Json_deserializers.update_cloud_exadata_infrastructure_output_of_yojson
         ~error_deserializer)

  let request context (request : update_cloud_exadata_infrastructure_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_cloud_exadata_infrastructure_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateOdbNetwork = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_odb_network_input) -> [])
         ~input_serializer:(fun (request : update_odb_network_input) ->
           Json_serializers.update_odb_network_input_to_yojson request)
         ~shape_name:"Odb.UpdateOdbNetwork" ~service
         ~output_deserializer:Json_deserializers.update_odb_network_output_of_yojson
         ~error_deserializer)

  let request context (request : update_odb_network_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_odb_network_input) =
    Smaws_Lib.Direct.call context operation request
end

module UpdateOdbPeeringConnection = struct
  type errors =
    [ Smaws_Lib.Protocols.AwsJson.error
    | `AccessDeniedException of access_denied_exception
    | `ConflictException of conflict_exception
    | `InternalServerException of internal_server_exception
    | `ResourceNotFoundException of resource_not_found_exception
    | `ThrottlingException of throttling_exception
    | `ValidationException of validation_exception ]

  let error_to_string (e : errors) = Errors.error_to_string (e :> Errors.t)

  let error_deserializer tree path =
    match (Errors.error_deserializer tree path : Errors.t) with
    | #errors as e -> (e :> [> errors ])
    | _ ->
        let open Smaws_Lib.Protocols.AwsJson in
        error_deserializer Errors.default_handler tree path

  let operation =
    Smaws_Lib.Operation.with_retryable_errors
      [ ("InternalServerException", false) ]
      (Smaws_Lib.Protocols.AwsJson.operation
         ~endpoint_params:(fun (_ : update_odb_peering_connection_input) -> [])
         ~input_serializer:(fun (request : update_odb_peering_connection_input) ->
           Json_serializers.update_odb_peering_connection_input_to_yojson request)
         ~shape_name:"Odb.UpdateOdbPeeringConnection" ~service
         ~output_deserializer:Json_deserializers.update_odb_peering_connection_output_of_yojson
         ~error_deserializer)

  let request context (request : update_odb_peering_connection_input) =
    Smaws_Lib.Direct.request context operation request

  let request_with_metadata context (request : update_odb_peering_connection_input) =
    Smaws_Lib.Direct.call context operation request
end
